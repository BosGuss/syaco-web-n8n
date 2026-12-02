"""
SyaCo Workflow Sync Utility
Syncs workflow JSON files in workflows/ into:
1. n8n's PostgreSQL database (n8n database)
2. n8n's SQLite database (n8n_data/database.sqlite as local fallback)

Updates workflow_entity, workflow_history, workflow_published_version, and triggers.

Usage:
  python scripts/sync-workflows.py          # Syncs all 3 production workflows
  python scripts/sync-workflows.py flow1    # Syncs Flow 1 only
  python scripts/sync-workflows.py flow2    # Syncs Flow 2 only
  python scripts/sync-workflows.py flow3    # Syncs Flow 3 only
"""

import sqlite3
import json
import uuid
import datetime
import os
import sys
import subprocess

if hasattr(sys.stdout, 'reconfigure'):
    try:
        sys.stdout.reconfigure(encoding='utf-8')
    except Exception:
        pass

SQLITE_PATH = r'n8n_data/database.sqlite'
POSTGRES_SQL_PATH = r'n8n_data/sync_workflows.sql'

ALL_WORKFLOWS = [
    r'workflows/flow1-solution-discovery.json',
    r'workflows/flow2-content-publisher.json',
    r'workflows/flow3-community-lead-assistant.json'
]

def escape_sql_val(val):
    if val is None:
        return 'NULL'
    if isinstance(val, bool):
        return 'TRUE' if val else 'FALSE'
    if isinstance(val, (int, float)):
        return str(val)
    raw = str(val)
    # Encode non-ASCII strings (e.g. Thai node names) via pure-ASCII UTF-8 hex
    # so piping through Windows PowerShell never corrupts character encoding.
    if any(ord(ch) > 127 for ch in raw):
        hex_str = raw.encode('utf-8').hex()
        return f"convert_from(decode('{hex_str}', 'hex'), 'UTF8')"
    s = raw.replace("'", "''")
    return f"'{s}'"

def sync_workflow_sqlite(cursor, wf_data, wf_path):
    name = wf_data['name']
    nodes_json = json.dumps(wf_data.get('nodes', []))
    connections_json = json.dumps(wf_data.get('connections', {}))
    settings_json = json.dumps(wf_data.get('settings', {}))
    static_data = json.dumps(wf_data.get('staticData')) if wf_data.get('staticData') else None
    pin_data = json.dumps(wf_data.get('pinData', {}))
    meta_json = json.dumps(wf_data.get('meta', {}))

    cursor.execute("SELECT id FROM workflow_entity WHERE name=?", (name,))
    row = cursor.fetchone()
    if not row:
        wf_id = str(uuid.uuid4())[:16]
        is_new = True
    else:
        wf_id = row[0]
        is_new = False

    new_version_id = str(uuid.uuid4())
    now_str = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S.%f")[:-3]

    if is_new:
        cursor.execute("""
        INSERT INTO workflow_entity (id, name, active, nodes, connections, settings, staticData, pinData, versionId, activeVersionId, triggerCount, meta, createdAt, updatedAt)
        VALUES (?, ?, 1, ?, ?, ?, ?, ?, ?, ?, 1, ?, ?, ?)
        """, (wf_id, name, nodes_json, connections_json, settings_json, static_data, pin_data, new_version_id, new_version_id, meta_json, now_str, now_str))
    else:
        cursor.execute("""
        UPDATE workflow_entity
        SET nodes=?, connections=?, settings=?, staticData=?, pinData=?, meta=?, versionId=?, activeVersionId=?, updatedAt=?
        WHERE id=?
        """, (nodes_json, connections_json, settings_json, static_data, pin_data, meta_json, new_version_id, new_version_id, now_str, wf_id))

    try:
        cursor.execute("""
        INSERT INTO workflow_history (versionId, workflowId, nodes, connections, name, createdAt, updatedAt, authors)
        VALUES (?, ?, ?, ?, ?, ?, ?, 'Antigravity Agent')
        """, (new_version_id, wf_id, nodes_json, connections_json, name, now_str, now_str))
    except Exception:
        pass

    try:
        cursor.execute("SELECT workflowId FROM workflow_published_version WHERE workflowId=?", (wf_id,))
        if cursor.fetchone():
            cursor.execute("UPDATE workflow_published_version SET publishedVersionId=?, createdAt=?, updatedAt=? WHERE workflowId=?", (new_version_id, now_str, now_str, wf_id))
        else:
            cursor.execute("INSERT INTO workflow_published_version (workflowId, publishedVersionId, createdAt, updatedAt) VALUES (?, ?, ?, ?)", (wf_id, new_version_id, now_str, now_str))
    except Exception:
        pass

    trigger_nodes = []
    for node in wf_data.get('nodes', []):
        if node.get('disabled') is True:
            continue
        node_type = node.get('type', '')
        if 'webhook' in node_type.lower():
            trigger_nodes.append((node.get('id'), 'persisted'))
        elif 'schedule' in node_type.lower() or 'poll' in node_type.lower():
            trigger_nodes.append((node.get('id'), 'in-memory'))

    try:
        cursor.execute("UPDATE workflow_entity SET triggerCount=? WHERE id=?", (len(trigger_nodes), wf_id))
        valid_node_ids = [t[0] for t in trigger_nodes]
        if valid_node_ids:
            placeholders = ','.join('?' for _ in valid_node_ids)
            cursor.execute(f"DELETE FROM workflow_publication_trigger_status WHERE workflowId=? AND nodeId NOT IN ({placeholders})", [wf_id] + valid_node_ids)
        else:
            cursor.execute("DELETE FROM workflow_publication_trigger_status WHERE workflowId=?", (wf_id,))

        for node_id, kind in trigger_nodes:
            cursor.execute("""
            INSERT INTO workflow_publication_trigger_status (workflowId, nodeId, versionId, status, errorMessage, createdAt, updatedAt, triggerKind)
            VALUES (?, ?, ?, 'activated', NULL, ?, ?, ?)
            ON CONFLICT(workflowId, nodeId) DO UPDATE SET
              versionId=excluded.versionId,
              status=excluded.status,
              errorMessage=NULL,
              updatedAt=excluded.updatedAt,
              triggerKind=excluded.triggerKind
            """, (wf_id, node_id, new_version_id, now_str, now_str, kind))

        cursor.execute("DELETE FROM workflow_publication_retry_state WHERE workflowId=?", (wf_id,))
        cursor.execute("DELETE FROM workflow_publication_outbox WHERE workflowId=? AND status='failed'", (wf_id,))
    except Exception:
        pass

    return wf_id, new_version_id, trigger_nodes

def generate_postgres_sql(wf_data, wf_id, ver_id, trigger_nodes):
    name = wf_data['name']
    nodes_json = json.dumps(wf_data.get('nodes', []))
    connections_json = json.dumps(wf_data.get('connections', {}))
    settings_json = json.dumps(wf_data.get('settings', {}))
    static_data = json.dumps(wf_data.get('staticData')) if wf_data.get('staticData') else None
    pin_data = json.dumps(wf_data.get('pinData', {}))
    meta_json = json.dumps(wf_data.get('meta', {}))
    now_str = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S.%f")[:-3]
    trig_count = len(trigger_nodes)

    lines = []
    # 1. Insert/Update workflow_entity with activeVersionId = NULL first to satisfy circular FK
    lines.append(f"""
    INSERT INTO "workflow_entity" ("id", "name", "active", "nodes", "connections", "settings", "staticData", "pinData", "versionId", "activeVersionId", "triggerCount", "meta", "createdAt", "updatedAt")
    VALUES ({escape_sql_val(wf_id)}, {escape_sql_val(name)}, TRUE, {escape_sql_val(nodes_json)}::json, {escape_sql_val(connections_json)}::json, {escape_sql_val(settings_json)}::json, {escape_sql_val(static_data)}::json, {escape_sql_val(pin_data)}::json, {escape_sql_val(ver_id)}, NULL, {trig_count}, {escape_sql_val(meta_json)}::json, {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(now_str)}::timestamptz)
    ON CONFLICT ("id") DO UPDATE SET
      "name" = EXCLUDED."name",
      "active" = EXCLUDED."active",
      "nodes" = EXCLUDED."nodes",
      "connections" = EXCLUDED."connections",
      "settings" = EXCLUDED."settings",
      "versionId" = EXCLUDED."versionId",
      "triggerCount" = EXCLUDED."triggerCount",
      "updatedAt" = EXCLUDED."updatedAt";
    """)

    # 2. Insert workflow_history
    lines.append(f"""
    INSERT INTO "workflow_history" ("versionId", "workflowId", "authors", "createdAt", "updatedAt", "nodes", "connections", "name")
    VALUES ({escape_sql_val(ver_id)}, {escape_sql_val(wf_id)}, 'Antigravity Agent', {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(nodes_json)}::json, {escape_sql_val(connections_json)}::json, {escape_sql_val(name)})
    ON CONFLICT ("versionId") DO NOTHING;
    """)

    # 3. Update activeVersionId
    lines.append(f"""
    UPDATE "workflow_entity" SET "activeVersionId" = {escape_sql_val(ver_id)} WHERE "id" = {escape_sql_val(wf_id)};
    """)

    # 4. Shared workflow
    lines.append(f"""
    INSERT INTO "shared_workflow" ("workflowId", "projectId", "role", "createdAt", "updatedAt")
    VALUES ({escape_sql_val(wf_id)}, 'fTmrDZq0AVhIHWUd', 'workflow:owner', {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(now_str)}::timestamptz)
    ON CONFLICT ("workflowId", "projectId") DO NOTHING;
    """)

    # 5. Published version
    lines.append(f"""
    INSERT INTO "workflow_published_version" ("workflowId", "publishedVersionId", "createdAt", "updatedAt")
    VALUES ({escape_sql_val(wf_id)}, {escape_sql_val(ver_id)}, {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(now_str)}::timestamptz)
    ON CONFLICT ("workflowId") DO UPDATE SET
      "publishedVersionId" = EXCLUDED."publishedVersionId",
      "updatedAt" = EXCLUDED."updatedAt";
    """)

    # 6. Triggers
    valid_ids = [f"'{t[0]}'" for t in trigger_nodes]
    if valid_ids:
        lines.append(f'DELETE FROM "workflow_publication_trigger_status" WHERE "workflowId" = {escape_sql_val(wf_id)} AND "nodeId" NOT IN ({", ".join(valid_ids)});')
    else:
        lines.append(f'DELETE FROM "workflow_publication_trigger_status" WHERE "workflowId" = {escape_sql_val(wf_id)};')

    for node_id, kind in trigger_nodes:
        lines.append(f"""
        INSERT INTO "workflow_publication_trigger_status" ("workflowId", "nodeId", "versionId", "status", "errorMessage", "createdAt", "updatedAt", "triggerKind")
        VALUES ({escape_sql_val(wf_id)}, {escape_sql_val(node_id)}, {escape_sql_val(ver_id)}, 'activated', NULL, {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(now_str)}::timestamptz, {escape_sql_val(kind)})
        ON CONFLICT ("workflowId", "nodeId") DO UPDATE SET
          "versionId" = EXCLUDED."versionId",
          "status" = 'activated',
          "errorMessage" = NULL,
          "updatedAt" = EXCLUDED."updatedAt",
          "triggerKind" = EXCLUDED."triggerKind";
        """)

    # 7. Webhook Entity Routing
    for node in wf_data.get('nodes', []):
        if node.get('disabled') is True:
            continue
        if 'webhook' in node.get('type', '').lower():
            params = node.get('parameters', {})
            webhook_path = params.get('path', '')
            method = params.get('httpMethod', 'GET')
            node_name = node.get('name', '')
            webhook_id = node.get('webhookId', webhook_path)
            if webhook_path:
                lines.append(f"""
                INSERT INTO "webhook_entity" ("workflowId", "webhookPath", "method", "node", "webhookId", "pathLength")
                VALUES ({escape_sql_val(wf_id)}, {escape_sql_val(webhook_path)}, {escape_sql_val(method)}, {escape_sql_val(node_name)}, {escape_sql_val(webhook_id)}, NULL)
                ON CONFLICT ("webhookPath", "method") DO UPDATE SET
                  "node" = EXCLUDED."node",
                  "workflowId" = EXCLUDED."workflowId",
                  "webhookId" = EXCLUDED."webhookId";
                """)

    return '\n'.join(lines)

def main():
    targets = []
    if len(sys.argv) > 1:
        arg = sys.argv[1].lower()
        for p in ALL_WORKFLOWS:
            if arg in p.lower():
                targets.append(p)
        if not targets:
            print(f"[ERROR] No matching workflow found for '{sys.argv[1]}'. Available: flow1, flow2, flow3")
            sys.exit(1)
    else:
        targets = ALL_WORKFLOWS

    # SQLite sync (local fallback)
    conn = None
    if os.path.exists(SQLITE_PATH):
        try:
            conn = sqlite3.connect(SQLITE_PATH)
        except Exception:
            conn = None

    cursor = conn.cursor() if conn else None

    # Fixed IDs mapping for production workflows
    WF_IDS = {
        'flow1': '475dbc08-2252-45',
        'flow2': 'c693e161-63c9-4a',
        'flow3': 'Sg2alI4qwUwcESfL'
    }

    all_pg_sql = ["SET client_encoding = 'UTF8';", "BEGIN;"]
    synced_names = []

    for wf_path in targets:
        if not os.path.exists(wf_path):
            print(f"[ERROR] Workflow file not found: {wf_path}")
            continue

        with open(wf_path, 'r', encoding='utf-8') as f:
            wf_data = json.load(f)

        name = wf_data['name']
        synced_names.append(name)

        # Detect fixed ID or fallback
        wf_id = None
        for k, v in WF_IDS.items():
            if k in wf_path.lower():
                wf_id = v
                break
        if not wf_id:
            wf_id = str(uuid.uuid4())[:16]

        ver_id = str(uuid.uuid4())

        trigger_nodes = []
        for node in wf_data.get('nodes', []):
            if node.get('disabled') is True:
                continue
            node_type = node.get('type', '')
            if 'webhook' in node_type.lower():
                trigger_nodes.append((node.get('id'), 'persisted'))
            elif 'schedule' in node_type.lower() or 'poll' in node_type.lower():
                trigger_nodes.append((node.get('id'), 'in-memory'))

        if cursor:
            sync_workflow_sqlite(cursor, wf_data, wf_path)

        pg_sql = generate_postgres_sql(wf_data, wf_id, ver_id, trigger_nodes)
        all_pg_sql.append(pg_sql)

    if conn:
        conn.commit()
        conn.close()

    all_pg_sql.append("COMMIT;")
    full_sql = '\n'.join(all_pg_sql)

    with open(POSTGRES_SQL_PATH, 'w', encoding='utf-8') as f:
        f.write(full_sql)

    # Apply to PostgreSQL container if available
    pg_applied = False
    try:
        res = subprocess.run(
            ['docker', 'exec', '-i', 'n8n-sandbox-postgres-1', 'psql', '-U', 'postgres', '-d', 'n8n'],
            input=full_sql, text=True, capture_output=True, encoding='utf-8'
        )
        if res.returncode == 0:
            pg_applied = True
    except Exception:
        pg_applied = False

    print("=" * 60)
    print(f"✓ Workflows processed: {len(synced_names)}")
    for n in synced_names:
        print(f"  • {n}")
    if pg_applied:
        print(f"✓ Successfully synced to PostgreSQL (database 'n8n') via container.")
    else:
        print(f"✓ Generated PostgreSQL sync script: {POSTGRES_SQL_PATH}")
        print("  (Run 'cmd /c \"docker exec -i n8n-sandbox-postgres-1 psql -U postgres -d n8n < n8n_data\\sync_workflows.sql\"' if applying manually)")
    if conn:
        print(f"✓ Updated local SQLite replica ({SQLITE_PATH}).")
    print("=" * 60)

if __name__ == '__main__':
    main()
