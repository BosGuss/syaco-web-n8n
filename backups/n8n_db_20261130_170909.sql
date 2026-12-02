--
-- PostgreSQL database dump
--

\restrict heeHF4DuxvBcaogB6hpof4mIvobR1mKGMvqrnNVAUgO0lcbEUaBjXTZvQZWo5rr

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.project DROP CONSTRAINT IF EXISTS "projects_creatorId_foreign";
ALTER TABLE IF EXISTS ONLY public.workflows_tags DROP CONSTRAINT IF EXISTS fk_workflows_tags_workflow_id;
ALTER TABLE IF EXISTS ONLY public.workflows_tags DROP CONSTRAINT IF EXISTS fk_workflows_tags_tag_id;
ALTER TABLE IF EXISTS ONLY public.workflow_entity DROP CONSTRAINT IF EXISTS fk_workflow_parent_folder;
ALTER TABLE IF EXISTS ONLY public.webhook_entity DROP CONSTRAINT IF EXISTS fk_webhook_entity_workflow_id;
ALTER TABLE IF EXISTS ONLY public.execution_entity DROP CONSTRAINT IF EXISTS fk_execution_entity_workflow_id;
ALTER TABLE IF EXISTS ONLY public.execution_data DROP CONSTRAINT IF EXISTS execution_data_fk;
ALTER TABLE IF EXISTS ONLY public.credentials_entity DROP CONSTRAINT IF EXISTS "credentials_entity_resolverId_foreign";
ALTER TABLE IF EXISTS ONLY public.auth_identity DROP CONSTRAINT IF EXISTS "auth_identity_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_workflow DROP CONSTRAINT IF EXISTS "FK_workflow_review_request_workflow_baselineVersionId";
ALTER TABLE IF EXISTS ONLY public.test_run DROP CONSTRAINT IF EXISTS "FK_test_run_evaluation_config_id";
ALTER TABLE IF EXISTS ONLY public.test_run DROP CONSTRAINT IF EXISTS "FK_test_run_collection_id";
ALTER TABLE IF EXISTS ONLY public.role_scope DROP CONSTRAINT IF EXISTS "FK_scope";
ALTER TABLE IF EXISTS ONLY public.scheduled_task DROP CONSTRAINT IF EXISTS "FK_scheduled_task_jobId";
ALTER TABLE IF EXISTS ONLY public.role_scope DROP CONSTRAINT IF EXISTS "FK_role";
ALTER TABLE IF EXISTS ONLY public.promotion_connection DROP CONSTRAINT IF EXISTS "FK_promotion_connection_providerId";
ALTER TABLE IF EXISTS ONLY public.promotion_connection_project DROP CONSTRAINT IF EXISTS "FK_promotion_connection_project_projectId";
ALTER TABLE IF EXISTS ONLY public.promotion_connection_project DROP CONSTRAINT IF EXISTS "FK_promotion_connection_project_connectionId";
ALTER TABLE IF EXISTS ONLY public.promotion_config DROP CONSTRAINT IF EXISTS "FK_promotion_config_connectionId";
ALTER TABLE IF EXISTS ONLY public.poller_state DROP CONSTRAINT IF EXISTS "FK_poller_state_workflowId";
ALTER TABLE IF EXISTS ONLY public.instance_credential_assignment DROP CONSTRAINT IF EXISTS "FK_instance_credential_assignment_credential";
ALTER TABLE IF EXISTS ONLY public.instance_ai_threads DROP CONSTRAINT IF EXISTS "FK_instance_ai_threads_projectId";
ALTER TABLE IF EXISTS ONLY public.agent_credential_dependency DROP CONSTRAINT IF EXISTS "FK_fec7ee37062350d6a4a2979327d";
ALTER TABLE IF EXISTS ONLY public.evaluation_config DROP CONSTRAINT IF EXISTS "FK_fd7542bb123074760285dc1bbf3";
ALTER TABLE IF EXISTS ONLY public.workflow_review_activity DROP CONSTRAINT IF EXISTS "FK_fcf78b037a72fc7aa01ab237e08";
ALTER TABLE IF EXISTS ONLY public.agent_task_definition DROP CONSTRAINT IF EXISTS "FK_f45d0535a2ed59b6c2dd6da98a0";
ALTER TABLE IF EXISTS ONLY public.evaluation_collection DROP CONSTRAINT IF EXISTS "FK_f4561f38b5a22a4f090d5cd3eae";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_candidates DROP CONSTRAINT IF EXISTS "FK_f1857f6716aa258393dd6f33243";
ALTER TABLE IF EXISTS ONLY public.agent_execution_threads DROP CONSTRAINT IF EXISTS "FK_f00b52d74fe11838e1fe086deea";
ALTER TABLE IF EXISTS ONLY public.workflow_publication_trigger_status DROP CONSTRAINT IF EXISTS "FK_ef1994db9d0ac1b6a5c89b5f729";
ALTER TABLE IF EXISTS ONLY public.agent_eval_dataset DROP CONSTRAINT IF EXISTS "FK_eda9e5fa5558d3f16bc2f6c21b6";
ALTER TABLE IF EXISTS ONLY public."user" DROP CONSTRAINT IF EXISTS "FK_eaea92ee7bfb9c1b6cd01505d56";
ALTER TABLE IF EXISTS ONLY public.chat_hub_sessions DROP CONSTRAINT IF EXISTS "FK_e9ecf8ede7d989fcd18790fe36a";
ALTER TABLE IF EXISTS ONLY public.ai_preference DROP CONSTRAINT IF EXISTS "FK_e9059770c01bfda6062d78d9f8e";
ALTER TABLE IF EXISTS ONLY public.agent_chat_subscriptions DROP CONSTRAINT IF EXISTS "FK_e79153bd179c011e779d5016796";
ALTER TABLE IF EXISTS ONLY public.agent_execution_message_links DROP CONSTRAINT IF EXISTS "FK_e78f470a036d01f9e395d53bb59";
ALTER TABLE IF EXISTS ONLY public.chat_hub_session_tools DROP CONSTRAINT IF EXISTS "FK_e649bf1295f4ed8d4299ed290f9";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_e5d1fa722c5a8d38ac204746662";
ALTER TABLE IF EXISTS ONLY public.agent_workflow_dependency DROP CONSTRAINT IF EXISTS "FK_e5511a5e9eab71b7e516bdc04e9";
ALTER TABLE IF EXISTS ONLY public.test_case_execution DROP CONSTRAINT IF EXISTS "FK_e48965fac35d0f5b9e7f51d8c44";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_workflow DROP CONSTRAINT IF EXISTS "FK_e44b652e6dc99ef1364a2d85504";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_e22538eb50a71a17954cd7e076c";
ALTER TABLE IF EXISTS ONLY public.user_api_keys DROP CONSTRAINT IF EXISTS "FK_e131705cbbc8fb589889b02d457";
ALTER TABLE IF EXISTS ONLY public.agent_eval_rating DROP CONSTRAINT IF EXISTS "FK_e06a7408573a3e152e673977d2c";
ALTER TABLE IF EXISTS ONLY public.instance_ai_pending_confirmations DROP CONSTRAINT IF EXISTS "FK_df5fd25c8bbfd2b042602600d8e";
ALTER TABLE IF EXISTS ONLY public.workflow_published_version DROP CONSTRAINT IF EXISTS "FK_df3428a541b802d6a63ac56e330";
ALTER TABLE IF EXISTS ONLY public.role_mapping_rule_project DROP CONSTRAINT IF EXISTS "FK_dd7ce4dfa09e95b36a626bd9de3";
ALTER TABLE IF EXISTS ONLY public.folder_tag DROP CONSTRAINT IF EXISTS "FK_dc88164176283de80af47621746";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observations DROP CONSTRAINT IF EXISTS "FK_daef2195a4a846eb70eed15e039";
ALTER TABLE IF EXISTS ONLY public.shared_workflow DROP CONSTRAINT IF EXISTS "FK_daa206a04983d47d0a9c34649ce";
ALTER TABLE IF EXISTS ONLY public.test_run DROP CONSTRAINT IF EXISTS "FK_d6870d3b6e4c185d33926f423c8";
ALTER TABLE IF EXISTS ONLY public.evaluation_collection DROP CONSTRAINT IF EXISTS "FK_d634a0c93fd7de68a87eab951b2";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_entry DROP CONSTRAINT IF EXISTS "FK_d61a12235d268a49af6a3c09c13";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observations DROP CONSTRAINT IF EXISTS "FK_d54fc84a6c8ac91b5e0db0378a4";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request DROP CONSTRAINT IF EXISTS "FK_d53ef208e6055f328dd7b897e51";
ALTER TABLE IF EXISTS ONLY public.agent_background_job DROP CONSTRAINT IF EXISTS "FK_d46c6f00730c2ef8bcb6ee24b67";
ALTER TABLE IF EXISTS ONLY public.agents_observations DROP CONSTRAINT IF EXISTS "FK_d206432be97b7ed88d187479b1b";
ALTER TABLE IF EXISTS ONLY public.chat_hub_sessions DROP CONSTRAINT IF EXISTS "FK_chat_hub_sessions_agentId";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_chat_hub_messages_agentId";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_sources DROP CONSTRAINT IF EXISTS "FK_cb7c15d22fd068a0806aa57fc03";
ALTER TABLE IF EXISTS ONLY public.project_relation DROP CONSTRAINT IF EXISTS "FK_c6b99592dc96b0d836d7a21db91";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_sources DROP CONSTRAINT IF EXISTS "FK_c38e8a57a36b880e39a52ada2e8";
ALTER TABLE IF EXISTS ONLY public.data_table DROP CONSTRAINT IF EXISTS "FK_c2a794257dee48af7c9abf681de";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_authors DROP CONSTRAINT IF EXISTS "FK_c255ae5087010c1ab73ac8684af";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request DROP CONSTRAINT IF EXISTS "FK_c218d1df94adc3b169dee3cc06c";
ALTER TABLE IF EXISTS ONLY public.execution_annotation_tags DROP CONSTRAINT IF EXISTS "FK_c1519757391996eb06064f0e7c8";
ALTER TABLE IF EXISTS ONLY public.workflow_publish_history DROP CONSTRAINT IF EXISTS "FK_c01316f8c2d7101ec4fa9809267";
ALTER TABLE IF EXISTS ONLY public.agent_execution_message_links DROP CONSTRAINT IF EXISTS "FK_be7d0a2fd1360c9fa09baf84f60";
ALTER TABLE IF EXISTS ONLY public.project_secrets_provider_access DROP CONSTRAINT IF EXISTS "FK_bd264b81209355b543878deedb1";
ALTER TABLE IF EXISTS ONLY public.role_mapping_rule DROP CONSTRAINT IF EXISTS "FK_bb66e404c35996b0d6946177501";
ALTER TABLE IF EXISTS ONLY public.instance_ai_pending_confirmations DROP CONSTRAINT IF EXISTS "FK_ba67ee8dc311830a2eea89b6e96";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_reviewers DROP CONSTRAINT IF EXISTS "FK_ba29e1cc5cdba43ce7b810b3ddd";
ALTER TABLE IF EXISTS ONLY public.chat_hub_tools DROP CONSTRAINT IF EXISTS "FK_b8030b47af9213f1fd15450fb7f";
ALTER TABLE IF EXISTS ONLY public.workflow_publication_trigger_status DROP CONSTRAINT IF EXISTS "FK_b7b496d8d1a21158c65f475cd88";
ALTER TABLE IF EXISTS ONLY public.agent_task_run_lock DROP CONSTRAINT IF EXISTS "FK_b57a2862ae869aab24e54cefd48";
ALTER TABLE IF EXISTS ONLY public.workflow_publish_history DROP CONSTRAINT IF EXISTS "FK_b4cfbc7556d07f36ca177f5e473";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_candidates DROP CONSTRAINT IF EXISTS "FK_b3d0f5fe54565580bc1f5febb6e";
ALTER TABLE IF EXISTS ONLY public.oauth_refresh_tokens DROP CONSTRAINT IF EXISTS "FK_b388696ce4d8be7ffbe8d3e4b69";
ALTER TABLE IF EXISTS ONLY public.agent_execution_threads DROP CONSTRAINT IF EXISTS "FK_agent_execution_threads_owner";
ALTER TABLE IF EXISTS ONLY public.ai_preference DROP CONSTRAINT IF EXISTS "FK_aeb2ce3354b55bd61c8d7e17169";
ALTER TABLE IF EXISTS ONLY public.agent_execution DROP CONSTRAINT IF EXISTS "FK_add2432fb6034cc18b6af299dce";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_acf8926098f063cdbbad8497fd1";
ALTER TABLE IF EXISTS ONLY public.agent_files DROP CONSTRAINT IF EXISTS "FK_aca4514cb500494b64356c2e164";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_candidates DROP CONSTRAINT IF EXISTS "FK_ac7ada75df7cc8ced228921d5a9";
ALTER TABLE IF EXISTS ONLY public.oauth_authorization_codes DROP CONSTRAINT IF EXISTS "FK_aa8d3560484944c19bdf79ffa16";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_authors DROP CONSTRAINT IF EXISTS "FK_a9c79ab0c352aa0496c39ea56a4";
ALTER TABLE IF EXISTS ONLY public.folder DROP CONSTRAINT IF EXISTS "FK_a8260b0b36939c6247f385b8221";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observations DROP CONSTRAINT IF EXISTS "FK_a80e0ee839a2f10ba4b86e19998";
ALTER TABLE IF EXISTS ONLY public.agent_message_queue DROP CONSTRAINT IF EXISTS "FK_a74f9154a59430986112d70cb16";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_entry DROP CONSTRAINT IF EXISTS "FK_a6d1dd080958304a47a02952aab";
ALTER TABLE IF EXISTS ONLY public.oauth_refresh_tokens DROP CONSTRAINT IF EXISTS "FK_a699f3ed9fd0c1b19bc2608ac53";
ALTER TABLE IF EXISTS ONLY public.oauth_user_consents DROP CONSTRAINT IF EXISTS "FK_a651acea2f6c97f8c4514935486";
ALTER TABLE IF EXISTS ONLY public.workflow_dependency DROP CONSTRAINT IF EXISTS "FK_a4ff2d9b9628ea988fa9e7d0bf8";
ALTER TABLE IF EXISTS ONLY public.evaluation_collection DROP CONSTRAINT IF EXISTS "FK_a48ce930c3bc7604894b8f0eaad";
ALTER TABLE IF EXISTS ONLY public.shared_workflow DROP CONSTRAINT IF EXISTS "FK_a45ea5f27bcfdc21af9b4188560";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_user_entry DROP CONSTRAINT IF EXISTS "FK_a36dc616fabc3f736bb82410a22";
ALTER TABLE IF EXISTS ONLY public.execution_annotation_tags DROP CONSTRAINT IF EXISTS "FK_a3697779b366e131b2bbdae2976";
ALTER TABLE IF EXISTS ONLY public.agents DROP CONSTRAINT IF EXISTS "FK_a30d560207c4071d98aa03c179c";
ALTER TABLE IF EXISTS ONLY public.agent_workflow_dependency DROP CONSTRAINT IF EXISTS "FK_a2694df196a66064edbdbe38b94";
ALTER TABLE IF EXISTS ONLY public.chat_hub_sessions DROP CONSTRAINT IF EXISTS "FK_9f9293d9f552496c40e0d1a8f80";
ALTER TABLE IF EXISTS ONLY public.agent_eval_dataset DROP CONSTRAINT IF EXISTS "FK_9d3a6fd750f7746de453cf4d5ed";
ALTER TABLE IF EXISTS ONLY public.workflow_review_activity_comment DROP CONSTRAINT IF EXISTS "FK_9cfac4b106553d0930a1962bea0";
ALTER TABLE IF EXISTS ONLY public.agent_eval_rating DROP CONSTRAINT IF EXISTS "FK_9cadae6591c64498f1b58a2cef3";
ALTER TABLE IF EXISTS ONLY public.chat_hub_agents DROP CONSTRAINT IF EXISTS "FK_9c61ad497dcbae499c96a6a78ba";
ALTER TABLE IF EXISTS ONLY public.execution_annotations DROP CONSTRAINT IF EXISTS "FK_97f863fa83c4786f19565084960";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_locks DROP CONSTRAINT IF EXISTS "FK_9594c0983cfee1c8ff49b05848b";
ALTER TABLE IF EXISTS ONLY public.folder_tag DROP CONSTRAINT IF EXISTS "FK_94a60854e06f2897b2e0d39edba";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_user_entry DROP CONSTRAINT IF EXISTS "FK_945ba70b342a066d1306b12ccd2";
ALTER TABLE IF EXISTS ONLY public.agents DROP CONSTRAINT IF EXISTS "FK_940597dfe9753375309ce6aeea0";
ALTER TABLE IF EXISTS ONLY public.data_table_column DROP CONSTRAINT IF EXISTS "FK_930b6e8faaf88294cef23484160";
ALTER TABLE IF EXISTS ONLY public.instance_ai_thread_grants DROP CONSTRAINT IF EXISTS "FK_908202dbc0a9b52f669c11d730c";
ALTER TABLE IF EXISTS ONLY public.test_case_execution DROP CONSTRAINT IF EXISTS "FK_8e4b4774db42f1e6dda3452b2af";
ALTER TABLE IF EXISTS ONLY public.trusted_key DROP CONSTRAINT IF EXISTS "FK_8c2938d746943dd8f608d23c891";
ALTER TABLE IF EXISTS ONLY public.instance_ai_iteration_logs DROP CONSTRAINT IF EXISTS "FK_8bfcc6c51fd3d69b1eae8aebd49";
ALTER TABLE IF EXISTS ONLY public.instance_ai_mcp_registry_connections DROP CONSTRAINT IF EXISTS "FK_8b42c08a531d76410980c639a5b";
ALTER TABLE IF EXISTS ONLY public.migration_finding DROP CONSTRAINT IF EXISTS "FK_88d7006b4ae5e8fd891189886be";
ALTER TABLE IF EXISTS ONLY public.agent_history DROP CONSTRAINT IF EXISTS "FK_87cd5a8da20304b089ea2f83fec";
ALTER TABLE IF EXISTS ONLY public.agents_observation_cursors DROP CONSTRAINT IF EXISTS "FK_87aa187d27ea67eafd164905154";
ALTER TABLE IF EXISTS ONLY public.agent_history DROP CONSTRAINT IF EXISTS "FK_8771675f44c58fb40e0feb9ee35";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_sources DROP CONSTRAINT IF EXISTS "FK_87640d646b020c3be8e16cd0fa6";
ALTER TABLE IF EXISTS ONLY public.ai_builder_temporary_workflow DROP CONSTRAINT IF EXISTS "FK_85a87a1ba0f61999fe11dc56325";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_reviewers DROP CONSTRAINT IF EXISTS "FK_81d0a2584aa4e8e5e0d6aa68f32";
ALTER TABLE IF EXISTS ONLY public.shared_credentials DROP CONSTRAINT IF EXISTS "FK_812c2852270da1247756e77f5a4";
ALTER TABLE IF EXISTS ONLY public.folder DROP CONSTRAINT IF EXISTS "FK_804ea52f6729e3940498bd54d78";
ALTER TABLE IF EXISTS ONLY public.chat_hub_sessions DROP CONSTRAINT IF EXISTS "FK_7bc13b4c7e6afbfaf9be326c189";
ALTER TABLE IF EXISTS ONLY public.workflow_publication_retry_state DROP CONSTRAINT IF EXISTS "FK_7b73bc41b329a0d7ad736f79bb2";
ALTER TABLE IF EXISTS ONLY public.agent_channel_status DROP CONSTRAINT IF EXISTS "FK_7a723e6aad04d88057dea6a21f4";
ALTER TABLE IF EXISTS ONLY public.workflow_builder_session DROP CONSTRAINT IF EXISTS "FK_7983c618db48f47bf5a4cc1e1e4";
ALTER TABLE IF EXISTS ONLY public.oauth_access_tokens DROP CONSTRAINT IF EXISTS "FK_78b26968132b7e5e45b75876481";
ALTER TABLE IF EXISTS ONLY public.installed_nodes DROP CONSTRAINT IF EXISTS "FK_73f857fc5dce682cef8a99c11dbddbc969618951";
ALTER TABLE IF EXISTS ONLY public.type_availability_policy_scope DROP CONSTRAINT IF EXISTS "FK_73c152c542cea477208c3106193";
ALTER TABLE IF EXISTS ONLY public.oauth_access_tokens DROP CONSTRAINT IF EXISTS "FK_7234a36d8e49a1fa85095328845";
ALTER TABLE IF EXISTS ONLY public.project_pool_settings DROP CONSTRAINT IF EXISTS "FK_6f5617b5fb0db43f92e39f5b626";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_user_entry DROP CONSTRAINT IF EXISTS "FK_6edec973a6450990977bb854c38";
ALTER TABLE IF EXISTS ONLY public.workflow_publish_history DROP CONSTRAINT IF EXISTS "FK_6eab5bd9eedabe9c54bd879fc40";
ALTER TABLE IF EXISTS ONLY public.insights_raw DROP CONSTRAINT IF EXISTS "FK_6e2e33741adef2a7c5d66befa4e";
ALTER TABLE IF EXISTS ONLY public.activity_event DROP CONSTRAINT IF EXISTS "FK_6bf94d5542661d2e1b9e0c41436";
ALTER TABLE IF EXISTS ONLY public.agents_observation_locks DROP CONSTRAINT IF EXISTS "FK_6b55089892e447c2f82e5ec60ed";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_6afb260449dd7a9b85355d4e0c9";
ALTER TABLE IF EXISTS ONLY public.agent_credential_dependency DROP CONSTRAINT IF EXISTS "FK_6a6948884969cb4204a1975578b";
ALTER TABLE IF EXISTS ONLY public.type_availability_policy_attachment DROP CONSTRAINT IF EXISTS "FK_674705e4c8a3d3eb0736f8e8eee";
ALTER TABLE IF EXISTS ONLY public.chat_hub_session_tools DROP CONSTRAINT IF EXISTS "FK_6596a328affd8d4967ffb303eee";
ALTER TABLE IF EXISTS ONLY public.agents_observation_cursors DROP CONSTRAINT IF EXISTS "FK_64e92819f4b413661ed6e2c3c3d";
ALTER TABLE IF EXISTS ONLY public.oauth_authorization_codes DROP CONSTRAINT IF EXISTS "FK_64d965bd072ea24fb6da55468cd";
ALTER TABLE IF EXISTS ONLY public.insights_by_period DROP CONSTRAINT IF EXISTS "FK_6414cfed98daabbfdd61a1cfbc0";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_workflow DROP CONSTRAINT IF EXISTS "FK_619f5b0544bcec60c3387e82f2f";
ALTER TABLE IF EXISTS ONLY public.project_relation DROP CONSTRAINT IF EXISTS "FK_61448d56d61802b5dfde5cdb002";
ALTER TABLE IF EXISTS ONLY public.workflow_review_activity DROP CONSTRAINT IF EXISTS "FK_61048bf6220dd354c955a9d9379";
ALTER TABLE IF EXISTS ONLY public.project_relation DROP CONSTRAINT IF EXISTS "FK_5f0643f6717905a05164090dde7";
ALTER TABLE IF EXISTS ONLY public.credential_dependency DROP CONSTRAINT IF EXISTS "FK_5ec8e8c8d3539f3696cf73b43bf";
ALTER TABLE IF EXISTS ONLY public.agent_checkpoints DROP CONSTRAINT IF EXISTS "FK_5e31c210f896d539964bf99fe32";
ALTER TABLE IF EXISTS ONLY public.workflow_published_version DROP CONSTRAINT IF EXISTS "FK_5c76fb7ee939fe2530374d3f75a";
ALTER TABLE IF EXISTS ONLY public.agent_chat_attachments DROP CONSTRAINT IF EXISTS "FK_5c048535b2132b40dfed2e640e5";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observation_cursors DROP CONSTRAINT IF EXISTS "FK_5b6319b2e9a37c1064a72428f9a";
ALTER TABLE IF EXISTS ONLY public.agent_eval_run DROP CONSTRAINT IF EXISTS "FK_54ee897f442cc7393a6d6165334";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_candidates DROP CONSTRAINT IF EXISTS "FK_5123f71435736664d2676084a85";
ALTER TABLE IF EXISTS ONLY public.agents_observations DROP CONSTRAINT IF EXISTS "FK_501e2d1701a10e24fb69ab5fc5f";
ALTER TABLE IF EXISTS ONLY public.ai_preference DROP CONSTRAINT IF EXISTS "FK_4ea340a1847ad0e40a0b0360fe4";
ALTER TABLE IF EXISTS ONLY public.agents_observations DROP CONSTRAINT IF EXISTS "FK_4cfd8a70ebb0a5b0cf047dca3cf";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_sources DROP CONSTRAINT IF EXISTS "FK_4706f6223313959b7437a2b48df";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_sources DROP CONSTRAINT IF EXISTS "FK_451d387a182fa8dd8002dfc3a77";
ALTER TABLE IF EXISTS ONLY public.chat_hub_agents DROP CONSTRAINT IF EXISTS "FK_441ba2caba11e077ce3fbfa2cd8";
ALTER TABLE IF EXISTS ONLY public.chat_hub_agent_tools DROP CONSTRAINT IF EXISTS "FK_43e70f04c53344f82483d0570f6";
ALTER TABLE IF EXISTS ONLY public.variables DROP CONSTRAINT IF EXISTS "FK_42f6c766f9f9d2edcc15bdd6e9b";
ALTER TABLE IF EXISTS ONLY public.agent_chat_attachments DROP CONSTRAINT IF EXISTS "FK_41c246c30af3d2108d93e15dd5e";
ALTER TABLE IF EXISTS ONLY public.shared_credentials DROP CONSTRAINT IF EXISTS "FK_416f66fc846c7c442970c094ccf";
ALTER TABLE IF EXISTS ONLY public.instance_ai_thread_tabs DROP CONSTRAINT IF EXISTS "FK_4109834dc3cb1c77748ed11e13a";
ALTER TABLE IF EXISTS ONLY public.agent_eval_result DROP CONSTRAINT IF EXISTS "FK_40a2d1248a6d984f442de2fac1b";
ALTER TABLE IF EXISTS ONLY public.instance_ai_thread_grants DROP CONSTRAINT IF EXISTS "FK_401b94abf83d1ac7a841f31330e";
ALTER TABLE IF EXISTS ONLY public.workflow_review_activity_comment DROP CONSTRAINT IF EXISTS "FK_3cd755e8ce44ee49bdf7e9222ec";
ALTER TABLE IF EXISTS ONLY public.agent_eval_run DROP CONSTRAINT IF EXISTS "FK_39ca447735d378e365f4227abff";
ALTER TABLE IF EXISTS ONLY public.ai_builder_temporary_workflow DROP CONSTRAINT IF EXISTS "FK_39b07732e819fb561d74c38763f";
ALTER TABLE IF EXISTS ONLY public.role_mapping_rule_project DROP CONSTRAINT IF EXISTS "FK_35a78869286c65d9330d02b88f5";
ALTER TABLE IF EXISTS ONLY public.instance_ai_events DROP CONSTRAINT IF EXISTS "FK_35909c5576a4a6c1d6a6fb71caa";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observational_memory DROP CONSTRAINT IF EXISTS "FK_34018c303885cd37093458e6409";
ALTER TABLE IF EXISTS ONLY public.execution_metadata DROP CONSTRAINT IF EXISTS "FK_31d0b4c93fb85ced26f6005cda3";
ALTER TABLE IF EXISTS ONLY public.chat_hub_agent_tools DROP CONSTRAINT IF EXISTS "FK_2b53d796b3dbae91b1a9553c048";
ALTER TABLE IF EXISTS ONLY public.instance_ai_checkpoints DROP CONSTRAINT IF EXISTS "FK_2b23f3f24a70bebb990203b011e";
ALTER TABLE IF EXISTS ONLY public.activity_event DROP CONSTRAINT IF EXISTS "FK_29654477f37189453b353d3f46a";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entries DROP CONSTRAINT IF EXISTS "FK_28e981fb675e9b44ce02f0ec1dd";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request DROP CONSTRAINT IF EXISTS "FK_2817c3a0245197b498818c447cb";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_25c9736e7f769f3a005eef4b372";
ALTER TABLE IF EXISTS ONLY public.insights_metadata DROP CONSTRAINT IF EXISTS "FK_2375a1eda085adb16b24615b69c";
ALTER TABLE IF EXISTS ONLY public.agent_message_queue DROP CONSTRAINT IF EXISTS "FK_2349d84b4f2a660fc264f38fef3";
ALTER TABLE IF EXISTS ONLY public.oauth_user_consents DROP CONSTRAINT IF EXISTS "FK_21e6c3c2d78a097478fae6aaefa";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request DROP CONSTRAINT IF EXISTS "FK_21d5f5a831d2e38960030bb4f60";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "FK_1f4998c8a7dec9e00a9ab15550e";
ALTER TABLE IF EXISTS ONLY public.instance_ai_messages DROP CONSTRAINT IF EXISTS "FK_1eeb64cb9d66a927988de759e6e";
ALTER TABLE IF EXISTS ONLY public.instance_ai_mcp_registry_connections DROP CONSTRAINT IF EXISTS "FK_1e826120e7e53ebc4681f026de8";
ALTER TABLE IF EXISTS ONLY public.workflow_history DROP CONSTRAINT IF EXISTS "FK_1e31657f5fe46816c34be7c1b4b";
ALTER TABLE IF EXISTS ONLY public.user_favorites DROP CONSTRAINT IF EXISTS "FK_1dd5c393ad0517be3c31a7af836";
ALTER TABLE IF EXISTS ONLY public.insights_metadata DROP CONSTRAINT IF EXISTS "FK_1d8ab99d5861c9388d2dc1cf733";
ALTER TABLE IF EXISTS ONLY public.instance_ai_mcp_registry_connections DROP CONSTRAINT IF EXISTS "FK_1d25707354d2012da256eb2ec0a";
ALTER TABLE IF EXISTS ONLY public.agent_task_snapshot DROP CONSTRAINT IF EXISTS "FK_1acedce6690392ef1611cca8b88";
ALTER TABLE IF EXISTS ONLY public.project_secrets_provider_access DROP CONSTRAINT IF EXISTS "FK_18e5c27d2524b1638b292904e48";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entries DROP CONSTRAINT IF EXISTS "FK_1443a75e59adbfb796071d66393";
ALTER TABLE IF EXISTS ONLY public.agents_observations DROP CONSTRAINT IF EXISTS "FK_127ee1078ffa952bb37b511efad";
ALTER TABLE IF EXISTS ONLY public.type_availability_policy_attachment DROP CONSTRAINT IF EXISTS "FK_118709fc9fe21d3406f81665a53";
ALTER TABLE IF EXISTS ONLY public.instance_ai_thread_tabs DROP CONSTRAINT IF EXISTS "FK_1087a0774e95922e3b5c9af8dd0";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observation_locks DROP CONSTRAINT IF EXISTS "FK_103e2e5f454860b28ea05a82c74";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_workflow DROP CONSTRAINT IF EXISTS "FK_0f6f0f2c6d46b806fee02962ac2";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entries DROP CONSTRAINT IF EXISTS "FK_0edf1226b77ddc525eae4938079";
ALTER TABLE IF EXISTS ONLY public.agent_execution_threads DROP CONSTRAINT IF EXISTS "FK_0e2f8bf92a7a9c88b89670f701c";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_locks DROP CONSTRAINT IF EXISTS "FK_0ccf6d9ea6f44fa1c264fc2f795";
ALTER TABLE IF EXISTS ONLY public.instance_ai_pending_confirmations DROP CONSTRAINT IF EXISTS "FK_0babdf6e3b897a86fe4678355eb";
ALTER TABLE IF EXISTS ONLY public.agents_messages DROP CONSTRAINT IF EXISTS "FK_0a8057a61afabd2999608ffd0d9";
ALTER TABLE IF EXISTS ONLY public.agents_observation_locks DROP CONSTRAINT IF EXISTS "FK_093e44ae20f2518e97d83a95433";
ALTER TABLE IF EXISTS ONLY public.workflow_entity DROP CONSTRAINT IF EXISTS "FK_08d6c67b7f722b0039d9d5ed620";
ALTER TABLE IF EXISTS ONLY public.processed_data DROP CONSTRAINT IF EXISTS "FK_06a69a7032c97a763c2c7599464";
ALTER TABLE IF EXISTS ONLY public.agent_execution_threads DROP CONSTRAINT IF EXISTS "FK_0468a9dc35597314e641d4722aa";
ALTER TABLE IF EXISTS ONLY public.workflow_builder_session DROP CONSTRAINT IF EXISTS "FK_00290cdeee4d4d7db84709be936";
DROP TRIGGER IF EXISTS workflow_version_increment ON public.workflow_entity;
DROP TRIGGER IF EXISTS prevent_deployment_key_truncate ON public.deployment_key;
DROP TRIGGER IF EXISTS prevent_deployment_key_delete ON public.deployment_key;
DROP INDEX IF EXISTS public.variables_project_key_unique;
DROP INDEX IF EXISTS public.variables_global_key_unique;
DROP INDEX IF EXISTS public.user_role_idx;
DROP INDEX IF EXISTS public.uq_type_availability_policy_scope_project;
DROP INDEX IF EXISTS public.uq_type_availability_policy_scope_instance;
DROP INDEX IF EXISTS public.uq_type_availability_attachment_slot;
DROP INDEX IF EXISTS public.project_relation_role_project_idx;
DROP INDEX IF EXISTS public.project_relation_role_idx;
DROP INDEX IF EXISTS public.pk_workflow_entity_id;
DROP INDEX IF EXISTS public.pk_tag_entity_id;
DROP INDEX IF EXISTS public.pk_credentials_entity_id;
DROP INDEX IF EXISTS public.idx_workflows_tags_workflow_id;
DROP INDEX IF EXISTS public.idx_execution_entity_workflow_id_started_at;
DROP INDEX IF EXISTS public.idx_execution_entity_wait_till_status_deleted_at;
DROP INDEX IF EXISTS public.idx_execution_entity_stopped_at_status_deleted_at;
DROP INDEX IF EXISTS public.idx_812eb05f7451ca757fb98444ce;
DROP INDEX IF EXISTS public.idx_16f4436789e804e3e1c9eeb240;
DROP INDEX IF EXISTS public.idx_07fde106c0b471d8cc80a64fc8;
DROP INDEX IF EXISTS public."UQ_workflow_review_request_workflow_request_workflow";
DROP INDEX IF EXISTS public."IDX_workflow_statistics_workflow_name";
DROP INDEX IF EXISTS public."IDX_workflow_review_request_workflow_workflow_request";
DROP INDEX IF EXISTS public."IDX_workflow_review_request_reviewers_user";
DROP INDEX IF EXISTS public."IDX_workflow_review_request_project_state";
DROP INDEX IF EXISTS public."IDX_workflow_review_request_authors_user";
DROP INDEX IF EXISTS public."IDX_workflow_review_activity_request";
DROP INDEX IF EXISTS public."IDX_workflow_review_activity_comment_activity";
DROP INDEX IF EXISTS public."IDX_workflow_publication_outbox_active_workflow_status";
DROP INDEX IF EXISTS public."IDX_workflow_entity_sourceWorkflowId";
DROP INDEX IF EXISTS public."IDX_workflow_entity_name";
DROP INDEX IF EXISTS public."IDX_workflow_dependency_publishedVersionId";
DROP INDEX IF EXISTS public."IDX_type_availability_policy_kind_createdAt_id";
DROP INDEX IF EXISTS public."IDX_test_run_evaluationConfigId";
DROP INDEX IF EXISTS public."IDX_test_run_collectionId";
DROP INDEX IF EXISTS public."IDX_shared_workflow_projectId";
DROP INDEX IF EXISTS public."IDX_secrets_provider_connection_providerKey";
DROP INDEX IF EXISTS public."IDX_scheduled_task_runAt";
DROP INDEX IF EXISTS public."IDX_scheduled_task_missedAfter";
DROP INDEX IF EXISTS public."IDX_scheduled_task_leaseExpiresAt";
DROP INDEX IF EXISTS public."IDX_scheduled_task_jobId_scheduledFor";
DROP INDEX IF EXISTS public."IDX_scheduled_task_finishedAt";
DROP INDEX IF EXISTS public."IDX_scheduled_job_ownerType_ownerId_ownerMemberId";
DROP INDEX IF EXISTS public."IDX_scheduled_job_nextRunAt";
DROP INDEX IF EXISTS public."IDX_scheduled_job_name";
DROP INDEX IF EXISTS public."IDX_scheduled_job_concurrencyLimit";
DROP INDEX IF EXISTS public."IDX_role_scope_scopeSlug";
DROP INDEX IF EXISTS public."IDX_promotion_connection_scope";
DROP INDEX IF EXISTS public."IDX_promotion_config_connectionId_direction";
DROP INDEX IF EXISTS public."IDX_instance_monitoring_report_reportDate";
DROP INDEX IF EXISTS public."IDX_instance_ai_threads_resourceId_updatedAt_id";
DROP INDEX IF EXISTS public."IDX_instance_ai_threads_projectId";
DROP INDEX IF EXISTS public."IDX_insights_raw_timestamp_id";
DROP INDEX IF EXISTS public."IDX_fec7ee37062350d6a4a2979327";
DROP INDEX IF EXISTS public."IDX_fd7542bb123074760285dc1bbf";
DROP INDEX IF EXISTS public."IDX_fc7bf858660bfafd19181e8e35";
DROP INDEX IF EXISTS public."IDX_f9573af4ed653f13b0ba1f7b12";
DROP INDEX IF EXISTS public."IDX_f45d0535a2ed59b6c2dd6da98a";
DROP INDEX IF EXISTS public."IDX_f36dea4d38fe92e0e8f44d5a56";
DROP INDEX IF EXISTS public."IDX_f1857f6716aa258393dd6f3324";
DROP INDEX IF EXISTS public."IDX_execution_entity_workflowId_status_id";
DROP INDEX IF EXISTS public."IDX_execution_entity_deletedAt";
DROP INDEX IF EXISTS public."IDX_execution_entity_deduplicationKey";
DROP INDEX IF EXISTS public."IDX_e9059770c01bfda6062d78d9f8";
DROP INDEX IF EXISTS public."IDX_e7fe1cfda990c14a445937d0b9";
DROP INDEX IF EXISTS public."IDX_e48a201071ab85d9d09119d640";
DROP INDEX IF EXISTS public."IDX_e43e630272995a93dfeb94ab3e";
DROP INDEX IF EXISTS public."IDX_e3e49861a5452db63b036a2561";
DROP INDEX IF EXISTS public."IDX_df5fd25c8bbfd2b042602600d8";
DROP INDEX IF EXISTS public."IDX_deployment_key_signing_jwt_active";
DROP INDEX IF EXISTS public."IDX_deployment_key_signing_hmac_active";
DROP INDEX IF EXISTS public."IDX_deployment_key_signing_binary_data_active";
DROP INDEX IF EXISTS public."IDX_deployment_key_jwe_private_key_active";
DROP INDEX IF EXISTS public."IDX_deployment_key_instance_id_active";
DROP INDEX IF EXISTS public."IDX_deployment_key_data_encryption_active";
DROP INDEX IF EXISTS public."IDX_daef2195a4a846eb70eed15e03";
DROP INDEX IF EXISTS public."IDX_d7a4aba7440449865e2b924377";
DROP INDEX IF EXISTS public."IDX_d6870d3b6e4c185d33926f423c";
DROP INDEX IF EXISTS public."IDX_d634a0c93fd7de68a87eab951b";
DROP INDEX IF EXISTS public."IDX_d61a12235d268a49af6a3c09c1";
DROP INDEX IF EXISTS public."IDX_d46c6f00730c2ef8bcb6ee24b6";
DROP INDEX IF EXISTS public."IDX_credentials_entity_is_global";
DROP INDEX IF EXISTS public."IDX_credential_dependency_credentialId_dependencyType_dependenc";
DROP INDEX IF EXISTS public."IDX_chat_hub_sessions_owner_lastmsg_id";
DROP INDEX IF EXISTS public."IDX_chat_hub_messages_sessionId";
DROP INDEX IF EXISTS public."IDX_cec8eea3bf49551482ccb4933e";
DROP INDEX IF EXISTS public."IDX_cb7c15d22fd068a0806aa57fc0";
DROP INDEX IF EXISTS public."IDX_c75ec632fe0b5b1905edb9cd7f";
DROP INDEX IF EXISTS public."IDX_c1db6ea2d031cc49100535e6c6";
DROP INDEX IF EXISTS public."IDX_c1519757391996eb06064f0e7c";
DROP INDEX IF EXISTS public."IDX_be9d0eca0b19fb93d4eb74b327";
DROP INDEX IF EXISTS public."IDX_be7d0a2fd1360c9fa09baf84f6";
DROP INDEX IF EXISTS public."IDX_bb66e404c35996b0d694617750";
DROP INDEX IF EXISTS public."IDX_ba67ee8dc311830a2eea89b6e9";
DROP INDEX IF EXISTS public."IDX_agents_projectId";
DROP INDEX IF EXISTS public."IDX_agents_messages_threadId_createdAt";
DROP INDEX IF EXISTS public."IDX_agents_messages_resourceId_threadId";
DROP INDEX IF EXISTS public."IDX_agents_messages_model_context";
DROP INDEX IF EXISTS public."IDX_agents_memory_entry_sources_candidateId";
DROP INDEX IF EXISTS public."IDX_agents_mem_src_candidate_unique";
DROP INDEX IF EXISTS public."IDX_agent_message_queue_threadId";
DROP INDEX IF EXISTS public."IDX_agent_files_agentId_fileName";
DROP INDEX IF EXISTS public."IDX_agent_files_agentId_binaryDataId";
DROP INDEX IF EXISTS public."IDX_agent_execution_threads_taskVersionId";
DROP INDEX IF EXISTS public."IDX_agent_execution_threads_ownerId";
DROP INDEX IF EXISTS public."IDX_agent_execution_status";
DROP INDEX IF EXISTS public."IDX_agent_checkpoints_threadId";
DROP INDEX IF EXISTS public."IDX_agent_checkpoints_thread";
DROP INDEX IF EXISTS public."IDX_agent_background_job_timeoutAt";
DROP INDEX IF EXISTS public."IDX_agent_background_job_parentThreadId";
DROP INDEX IF EXISTS public."IDX_agent_background_job_childExecutionId";
DROP INDEX IF EXISTS public."IDX_aff2807b31eccbafe59d0474f0";
DROP INDEX IF EXISTS public."IDX_ae51b54c4bb430cf92f48b623f";
DROP INDEX IF EXISTS public."IDX_activity_event_user";
DROP INDEX IF EXISTS public."IDX_activity_event_project";
DROP INDEX IF EXISTS public."IDX_ac7ada75df7cc8ced228921d5a";
DROP INDEX IF EXISTS public."IDX_a80e0ee839a2f10ba4b86e1999";
DROP INDEX IF EXISTS public."IDX_a7c67724df9ef3d12f6da773c1";
DROP INDEX IF EXISTS public."IDX_a680ac96aae02dc887bbaac512";
DROP INDEX IF EXISTS public."IDX_a4ff2d9b9628ea988fa9e7d0bf";
DROP INDEX IF EXISTS public."IDX_a48ce930c3bc7604894b8f0eaa";
DROP INDEX IF EXISTS public."IDX_a371ee6b8e0ebb5635f8baa46d";
DROP INDEX IF EXISTS public."IDX_a36dc616fabc3f736bb82410a2";
DROP INDEX IF EXISTS public."IDX_a3697779b366e131b2bbdae297";
DROP INDEX IF EXISTS public."IDX_a353ac251315ef0af6ad3c9f0a";
DROP INDEX IF EXISTS public."IDX_a30d560207c4071d98aa03c179";
DROP INDEX IF EXISTS public."IDX_a2694df196a66064edbdbe38b9";
DROP INDEX IF EXISTS public."IDX_a03e04e94bea8439dd166d4b52";
DROP INDEX IF EXISTS public."IDX_UniqueRoleDisplayName";
DROP INDEX IF EXISTS public."IDX_9d3a6fd750f7746de453cf4d5e";
DROP INDEX IF EXISTS public."IDX_9cadae6591c64498f1b58a2cef";
DROP INDEX IF EXISTS public."IDX_9c9ee9df586e60bb723234e499";
DROP INDEX IF EXISTS public."IDX_9917feaa6ed5705046432b117f";
DROP INDEX IF EXISTS public."IDX_97f863fa83c4786f1956508496";
DROP INDEX IF EXISTS public."IDX_9626b8dc1bee96a86a3ee09d73";
DROP INDEX IF EXISTS public."IDX_9594c0983cfee1c8ff49b05848";
DROP INDEX IF EXISTS public."IDX_93d62baabe9858816b5adafb44";
DROP INDEX IF EXISTS public."IDX_92f13cb6bc694227e069447f7b";
DROP INDEX IF EXISTS public."IDX_91ee85fa9619dd6776725e117b";
DROP INDEX IF EXISTS public."IDX_8e4b4774db42f1e6dda3452b2a";
DROP INDEX IF EXISTS public."IDX_8d6481028c7d874ef4d2eabff9";
DROP INDEX IF EXISTS public."IDX_88d7006b4ae5e8fd891189886b";
DROP INDEX IF EXISTS public."IDX_87cd5a8da20304b089ea2f83fe";
DROP INDEX IF EXISTS public."IDX_87aa187d27ea67eafd16490515";
DROP INDEX IF EXISTS public."IDX_7e9556f25f995653997be3322b";
DROP INDEX IF EXISTS public."IDX_76e212c6867fbaa06bf0decd6f";
DROP INDEX IF EXISTS public."IDX_768189b506cc26c4fe878b87cb";
DROP INDEX IF EXISTS public."IDX_6edec973a6450990977bb854c3";
DROP INDEX IF EXISTS public."IDX_6dc22e132cf1a34e5bca672b99";
DROP INDEX IF EXISTS public."IDX_6b55089892e447c2f82e5ec60e";
DROP INDEX IF EXISTS public."IDX_6806b43c8a0d11460f0c2552eb";
DROP INDEX IF EXISTS public."IDX_674705e4c8a3d3eb0736f8e8ee";
DROP INDEX IF EXISTS public."IDX_63d7bbae72c767cf162d459fcc";
DROP INDEX IF EXISTS public."IDX_63d3c3a68b9cebf05f967f0b1c";
DROP INDEX IF EXISTS public."IDX_62476b94b56d9dc7ed9ed75d3d";
DROP INDEX IF EXISTS public."IDX_61448d56d61802b5dfde5cdb00";
DROP INDEX IF EXISTS public."IDX_60b6a84299eeb3f671dfec7693";
DROP INDEX IF EXISTS public."IDX_5f0643f6717905a05164090dde";
DROP INDEX IF EXISTS public."IDX_5ec8e8c8d3539f3696cf73b43b";
DROP INDEX IF EXISTS public."IDX_5e31c210f896d539964bf99fe3";
DROP INDEX IF EXISTS public."IDX_56900edc3cfd16612e2ef2c6a8";
DROP INDEX IF EXISTS public."IDX_54fa1b94f34a409beafae567a4";
DROP INDEX IF EXISTS public."IDX_5123f71435736664d2676084a8";
DROP INDEX IF EXISTS public."IDX_501e2d1701a10e24fb69ab5fc5";
DROP INDEX IF EXISTS public."IDX_4ea340a1847ad0e40a0b0360fe";
DROP INDEX IF EXISTS public."IDX_4cfd8a70ebb0a5b0cf047dca3c";
DROP INDEX IF EXISTS public."IDX_4c72ebdb265d1775bf61147af0";
DROP INDEX IF EXISTS public."IDX_45dafc48fe2ce95eac30fc8ffd";
DROP INDEX IF EXISTS public."IDX_451d387a182fa8dd8002dfc3a7";
DROP INDEX IF EXISTS public."IDX_4109834dc3cb1c77748ed11e13";
DROP INDEX IF EXISTS public."IDX_40a2d1248a6d984f442de2fac1";
DROP INDEX IF EXISTS public."IDX_401b94abf83d1ac7a841f31330";
DROP INDEX IF EXISTS public."IDX_39ca447735d378e365f4227abf";
DROP INDEX IF EXISTS public."IDX_39b07732e819fb561d74c38763";
DROP INDEX IF EXISTS public."IDX_35a78869286c65d9330d02b88f";
DROP INDEX IF EXISTS public."IDX_32cdd799675715fb1d2a8683e9";
DROP INDEX IF EXISTS public."IDX_2c579b1068b66359de1b4d2de5";
DROP INDEX IF EXISTS public."IDX_2b23f3f24a70bebb990203b011";
DROP INDEX IF EXISTS public."IDX_2349d84b4f2a660fc264f38fef";
DROP INDEX IF EXISTS public."IDX_1ef35bac35d20bdae979d917a3";
DROP INDEX IF EXISTS public."IDX_1eeb64cb9d66a927988de759e6";
DROP INDEX IF EXISTS public."IDX_1e31657f5fe46816c34be7c1b4";
DROP INDEX IF EXISTS public."IDX_1dd5c393ad0517be3c31a7af83";
DROP INDEX IF EXISTS public."IDX_1d8ab99d5861c9388d2dc1cf73";
DROP INDEX IF EXISTS public."IDX_1d11050a381548c42c32cc25c4";
DROP INDEX IF EXISTS public."IDX_16db3adb7b19df1ee55ff06b27";
DROP INDEX IF EXISTS public."IDX_14f68deffaf858465715995508";
DROP INDEX IF EXISTS public."IDX_1443a75e59adbfb796071d6639";
DROP INDEX IF EXISTS public."IDX_127ee1078ffa952bb37b511efa";
DROP INDEX IF EXISTS public."IDX_10fe500ee8877351841799369b";
DROP INDEX IF EXISTS public."IDX_0edf1226b77ddc525eae493807";
DROP INDEX IF EXISTS public."IDX_0e2f8bf92a7a9c88b89670f701";
DROP INDEX IF EXISTS public."IDX_0d5db648188d338df7fb2a8064";
DROP INDEX IF EXISTS public."IDX_0babdf6e3b897a86fe4678355e";
DROP INDEX IF EXISTS public."IDX_07cb1e4a302629c5fa5d74d2bb";
DROP INDEX IF EXISTS public."IDX_070b5de842ece9ccdda0d9738b";
DROP INDEX IF EXISTS public."IDX_0468a9dc35597314e641d4722a";
DROP INDEX IF EXISTS public."IDX_02751202c9a2ad75f2d8e14f5e";
ALTER TABLE IF EXISTS ONLY public.workflow_statistics DROP CONSTRAINT IF EXISTS workflow_statistics_pkey;
ALTER TABLE IF EXISTS ONLY public.workflow_statistics_delta DROP CONSTRAINT IF EXISTS workflow_statistics_delta_pkey;
ALTER TABLE IF EXISTS ONLY public.workflow_entity DROP CONSTRAINT IF EXISTS workflow_entity_pkey;
ALTER TABLE IF EXISTS ONLY public.variables DROP CONSTRAINT IF EXISTS variables_pkey;
ALTER TABLE IF EXISTS ONLY public.tag_entity DROP CONSTRAINT IF EXISTS tag_entity_pkey;
ALTER TABLE IF EXISTS ONLY public.workflows_tags DROP CONSTRAINT IF EXISTS pk_workflows_tags;
ALTER TABLE IF EXISTS ONLY public.execution_entity DROP CONSTRAINT IF EXISTS pk_e3e63bbf986767844bbe1166d4e;
ALTER TABLE IF EXISTS ONLY public.execution_data DROP CONSTRAINT IF EXISTS execution_data_pkey;
ALTER TABLE IF EXISTS ONLY public.event_destinations DROP CONSTRAINT IF EXISTS event_destinations_pkey;
ALTER TABLE IF EXISTS ONLY public.credentials_entity DROP CONSTRAINT IF EXISTS credentials_entity_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_provider_sync_history DROP CONSTRAINT IF EXISTS auth_provider_sync_history_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_identity DROP CONSTRAINT IF EXISTS auth_identity_pkey;
ALTER TABLE IF EXISTS ONLY public.workflow_builder_session DROP CONSTRAINT IF EXISTS "UQ_ec2aa73632932d485a1d5192ce1";
ALTER TABLE IF EXISTS ONLY public."user" DROP CONSTRAINT IF EXISTS "UQ_e12875dfb3b1d92d7d7c5377e2";
ALTER TABLE IF EXISTS ONLY public.user_favorites DROP CONSTRAINT IF EXISTS "UQ_cf6ae658ead9ffc124723413c65";
ALTER TABLE IF EXISTS ONLY public.role_mapping_rule DROP CONSTRAINT IF EXISTS "UQ_b33ac896ad3099fc8de36fdc1c4";
ALTER TABLE IF EXISTS ONLY public.data_table DROP CONSTRAINT IF EXISTS "UQ_b23096ef747281ac944d28e8b0d";
ALTER TABLE IF EXISTS ONLY public.data_table_column DROP CONSTRAINT IF EXISTS "UQ_8082ec4890f892f0bc77473a123";
ALTER TABLE IF EXISTS ONLY public.evaluation_config DROP CONSTRAINT IF EXISTS "UQ_3c3c99a712e971835c52292e44c";
ALTER TABLE IF EXISTS ONLY public.oauth_user_consents DROP CONSTRAINT IF EXISTS "UQ_083721d99ce8db4033e2958ebb4";
ALTER TABLE IF EXISTS ONLY public.role_scope DROP CONSTRAINT IF EXISTS "PK_role_scope";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observation_locks DROP CONSTRAINT IF EXISTS "PK_fc491dd378b9448655c3c683f85";
ALTER TABLE IF EXISTS ONLY public.binary_data DROP CONSTRAINT IF EXISTS "PK_fc3691585b39408bb0551122af6";
ALTER TABLE IF EXISTS ONLY public.oauth_authorization_codes DROP CONSTRAINT IF EXISTS "PK_fb91ab932cfbd694061501cc20f";
ALTER TABLE IF EXISTS ONLY public.agents_resources DROP CONSTRAINT IF EXISTS "PK_fa6b20b2d31a9991529dbf8ef7d";
ALTER TABLE IF EXISTS ONLY public.agent_task_run_lock DROP CONSTRAINT IF EXISTS "PK_f593adaf7230e964d3c25deda64";
ALTER TABLE IF EXISTS ONLY public.insights_metadata DROP CONSTRAINT IF EXISTS "PK_f448a94c35218b6208ce20cf5a1";
ALTER TABLE IF EXISTS ONLY public.chat_hub_agents DROP CONSTRAINT IF EXISTS "PK_f39a3b36bbdf0e2979ddb21cf78";
ALTER TABLE IF EXISTS ONLY public.workflow_review_activity DROP CONSTRAINT IF EXISTS "PK_f1e66ba0b645dec566057ad21e6";
ALTER TABLE IF EXISTS ONLY public.poller_state DROP CONSTRAINT IF EXISTS "PK_eda59336a5dd1e6a12f4d4b7287";
ALTER TABLE IF EXISTS ONLY public.insights_raw DROP CONSTRAINT IF EXISTS "PK_ec15125755151e3a7e00e00014f";
ALTER TABLE IF EXISTS ONLY public.agents_observation_cursors DROP CONSTRAINT IF EXISTS "PK_eb777ac57ab872d38f8ebd19317";
ALTER TABLE IF EXISTS ONLY public."user" DROP CONSTRAINT IF EXISTS "PK_ea8f538c94b6e352418254ed6474a81f";
ALTER TABLE IF EXISTS ONLY public.ai_preference DROP CONSTRAINT IF EXISTS "PK_e7dbbeec9da3e06f6a20669e6e7";
ALTER TABLE IF EXISTS ONLY public.evaluation_collection DROP CONSTRAINT IF EXISTS "PK_e720b6efc1e45b878ebb0b2ca30";
ALTER TABLE IF EXISTS ONLY public.workflow_builder_session DROP CONSTRAINT IF EXISTS "PK_e69ef0d385986e273423b0e8695";
ALTER TABLE IF EXISTS ONLY public.instance_ai_mcp_registry_connections DROP CONSTRAINT IF EXISTS "PK_e34e4d15d78eabbe8217e33ef03";
ALTER TABLE IF EXISTS ONLY public.data_table DROP CONSTRAINT IF EXISTS "PK_e226d0001b9e6097cbfe70617cb";
ALTER TABLE IF EXISTS ONLY public.oauth_access_tokens DROP CONSTRAINT IF EXISTS "PK_dcd71f96a5d5f4bf79e67d322bf";
ALTER TABLE IF EXISTS ONLY public.trusted_key DROP CONSTRAINT IF EXISTS "PK_dc7d93798f3dbb6959f974c97e1";
ALTER TABLE IF EXISTS ONLY public.settings DROP CONSTRAINT IF EXISTS "PK_dc0fe14e6d9943f268e7b119f69ab8bd";
ALTER TABLE IF EXISTS ONLY public.token_exchange_jti DROP CONSTRAINT IF EXISTS "PK_d8e8a6f737d530fdd2dd716e89c";
ALTER TABLE IF EXISTS ONLY public.role_mapping_rule DROP CONSTRAINT IF EXISTS "PK_d772c8ec1a89b52d31c882bc560";
ALTER TABLE IF EXISTS ONLY public.scheduled_task DROP CONSTRAINT IF EXISTS "PK_d690af24e57e30594c1948af1e6";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_candidates DROP CONSTRAINT IF EXISTS "PK_d5c36484cafd23222df4c564159";
ALTER TABLE IF EXISTS ONLY public.agent_eval_result DROP CONSTRAINT IF EXISTS "PK_d40a22dc56dc200313c1f0e41ac";
ALTER TABLE IF EXISTS ONLY public.agent_execution_message_links DROP CONSTRAINT IF EXISTS "PK_cf07f3f98aad61dbb08fac1cdb9";
ALTER TABLE IF EXISTS ONLY public.chat_hub_agent_tools DROP CONSTRAINT IF EXISTS "PK_cc8806fdea48297a7d497035d72";
ALTER TABLE IF EXISTS ONLY public.processed_data DROP CONSTRAINT IF EXISTS "PK_ca04b9d8dc72de268fe07a65773";
ALTER TABLE IF EXISTS ONLY public.workflow_publish_history DROP CONSTRAINT IF EXISTS "PK_c788f7caf88e91e365c97d6d04a";
ALTER TABLE IF EXISTS ONLY public.oauth_clients DROP CONSTRAINT IF EXISTS "PK_c4759172d3431bae6f04e678e0d";
ALTER TABLE IF EXISTS ONLY public.activity_event DROP CONSTRAINT IF EXISTS "PK_c2c1e9fdda754a6bf7f664d7e04";
ALTER TABLE IF EXISTS ONLY public.scope DROP CONSTRAINT IF EXISTS "PK_bfc45df0481abd7f355d6187da1";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entries DROP CONSTRAINT IF EXISTS "PK_bfbc45dc88f66fae4e4b4a15fec";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_workflow DROP CONSTRAINT IF EXISTS "PK_be3bf4facb054cf2b2b116b3b9c";
ALTER TABLE IF EXISTS ONLY public.agent_execution DROP CONSTRAINT IF EXISTS "PK_ba438acc8532addc12d1ef17049";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_resolver DROP CONSTRAINT IF EXISTS "PK_b76cfb088dcdaf5275e9980bb64";
ALTER TABLE IF EXISTS ONLY public.workflow_history DROP CONSTRAINT IF EXISTS "PK_b6572dd6173e4cd06fe79937b58";
ALTER TABLE IF EXISTS ONLY public.insights_by_period DROP CONSTRAINT IF EXISTS "PK_b606942249b90cc39b0265f0575";
ALTER TABLE IF EXISTS ONLY public.promotion_config DROP CONSTRAINT IF EXISTS "PK_b4d534111f62d31699e6ceb544f";
ALTER TABLE IF EXISTS ONLY public.workflow_publication_outbox DROP CONSTRAINT IF EXISTS "PK_b3e2eeee36a4bd044d56468d311";
ALTER TABLE IF EXISTS ONLY public.webhook_entity DROP CONSTRAINT IF EXISTS "PK_b21ace2e13596ccd87dc9bf4ea6";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_authors DROP CONSTRAINT IF EXISTS "PK_ae197bb5135d422f6392a879e0c";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request DROP CONSTRAINT IF EXISTS "PK_ae17b90023bcd05e003cd8f64dc";
ALTER TABLE IF EXISTS ONLY public.agent_eval_dataset DROP CONSTRAINT IF EXISTS "PK_ac887efbb3580a577f1442cfa89";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_locks DROP CONSTRAINT IF EXISTS "PK_a8e0f570d04a174292bea104ae6";
ALTER TABLE IF EXISTS ONLY public.agents DROP CONSTRAINT IF EXISTS "PK_9c653f28ae19c5884d5baf6a1d9";
ALTER TABLE IF EXISTS ONLY public.agent_chat_attachments DROP CONSTRAINT IF EXISTS "PK_9c1250f77b41d1a0e71a3f1414a";
ALTER TABLE IF EXISTS ONLY public.agents_observations DROP CONSTRAINT IF EXISTS "PK_9ad319654d12c2649f7caf27135";
ALTER TABLE IF EXISTS ONLY public.trusted_key_source DROP CONSTRAINT IF EXISTS "PK_99e8908ce2c2cdccce487db7fc6";
ALTER TABLE IF EXISTS ONLY public.instance_credential_assignment DROP CONSTRAINT IF EXISTS "PK_984b0a98726485c9a330cde6b2f";
ALTER TABLE IF EXISTS ONLY public.execution_annotation_tags DROP CONSTRAINT IF EXISTS "PK_979ec03d31294cca484be65d11f";
ALTER TABLE IF EXISTS ONLY public.user_api_keys DROP CONSTRAINT IF EXISTS "PK_978fa5caa3468f463dac9d92e69";
ALTER TABLE IF EXISTS ONLY public.type_availability_policy_attachment DROP CONSTRAINT IF EXISTS "PK_96c1ba2b399ed0aabb047d04f07";
ALTER TABLE IF EXISTS ONLY public.deployment_key DROP CONSTRAINT IF EXISTS "PK_94bb7aeb5def5a0284a5fe9f9a0";
ALTER TABLE IF EXISTS ONLY public.instance_ai_workflow_snapshots DROP CONSTRAINT IF EXISTS "PK_93f2696eb321dfe1d7defe7073f";
ALTER TABLE IF EXISTS ONLY public.test_case_execution DROP CONSTRAINT IF EXISTS "PK_90c121f77a78a6580e94b794bce";
ALTER TABLE IF EXISTS ONLY public.shared_credentials DROP CONSTRAINT IF EXISTS "PK_8ef3a59796a228913f251779cff";
ALTER TABLE IF EXISTS ONLY public.installed_nodes DROP CONSTRAINT IF EXISTS "PK_8ebd28194e4f792f96b5933423fc439df97d9689";
ALTER TABLE IF EXISTS ONLY public.migrations DROP CONSTRAINT IF EXISTS "PK_8c82d7f526340ab734260ea46be";
ALTER TABLE IF EXISTS ONLY public.scheduled_job DROP CONSTRAINT IF EXISTS "PK_893185383f029ca8d57bb781fa8";
ALTER TABLE IF EXISTS ONLY public.chat_hub_session_tools DROP CONSTRAINT IF EXISTS "PK_87aea76ff4c274c4a5ac838ebe3";
ALTER TABLE IF EXISTS ONLY public.instance_version_history DROP CONSTRAINT IF EXISTS "PK_874f58cb616935bf49d9dbd67e9";
ALTER TABLE IF EXISTS ONLY public.oauth_user_consents DROP CONSTRAINT IF EXISTS "PK_85b9ada746802c8993103470f05";
ALTER TABLE IF EXISTS ONLY public.ai_builder_temporary_workflow DROP CONSTRAINT IF EXISTS "PK_85a87a1ba0f61999fe11dc56325";
ALTER TABLE IF EXISTS ONLY public.agents_messages DROP CONSTRAINT IF EXISTS "PK_81020dc608dfb0af1ede386d907";
ALTER TABLE IF EXISTS ONLY public.credential_dependency DROP CONSTRAINT IF EXISTS "PK_80212729ed0ffa0709417ab28f4";
ALTER TABLE IF EXISTS ONLY public.agents_observation_locks DROP CONSTRAINT IF EXISTS "PK_7e2e315162ac3d80587e15ac2c3";
ALTER TABLE IF EXISTS ONLY public.type_availability_policy DROP CONSTRAINT IF EXISTS "PK_7dc9809c6d53a6b8b8a62cd7798";
ALTER TABLE IF EXISTS ONLY public.workflow_publication_retry_state DROP CONSTRAINT IF EXISTS "PK_7b73bc41b329a0d7ad736f79bb2";
ALTER TABLE IF EXISTS ONLY public.execution_annotations DROP CONSTRAINT IF EXISTS "PK_7afcf93ffa20c4252869a7c6a23";
ALTER TABLE IF EXISTS ONLY public.chat_hub_messages DROP CONSTRAINT IF EXISTS "PK_7704a5add6baed43eef835f0bfb";
ALTER TABLE IF EXISTS ONLY public.agent_chat_subscriptions DROP CONSTRAINT IF EXISTS "PK_76598cf91038bee1f3ac94c94bc";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_user_entry DROP CONSTRAINT IF EXISTS "PK_74f548e633abc66dc27c8f0ca77";
ALTER TABLE IF EXISTS ONLY public.oauth_refresh_tokens DROP CONSTRAINT IF EXISTS "PK_74abaed0b30711b6532598b0392";
ALTER TABLE IF EXISTS ONLY public.agent_message_queue DROP CONSTRAINT IF EXISTS "PK_733d8c959a6057f04f4da5ab721";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observational_memory DROP CONSTRAINT IF EXISTS "PK_7192dd00cddba039bf1d3e6a098";
ALTER TABLE IF EXISTS ONLY public.project_pool_settings DROP CONSTRAINT IF EXISTS "PK_6f5617b5fb0db43f92e39f5b626";
ALTER TABLE IF EXISTS ONLY public.promotion_provider DROP CONSTRAINT IF EXISTS "PK_6e968555ff44699f59ad10be765";
ALTER TABLE IF EXISTS ONLY public.agent_background_job DROP CONSTRAINT IF EXISTS "PK_6e0db58281aa2b4c956dc0d58e9";
ALTER TABLE IF EXISTS ONLY public.user_favorites DROP CONSTRAINT IF EXISTS "PK_6c472a19a7423cfbbf6b7c75939";
ALTER TABLE IF EXISTS ONLY public.annotation_tag_entity DROP CONSTRAINT IF EXISTS "PK_69dfa041592c30bbc0d4b84aa00";
ALTER TABLE IF EXISTS ONLY public.chat_hub_tools DROP CONSTRAINT IF EXISTS "PK_696d26426c704fba79b2c195ef5";
ALTER TABLE IF EXISTS ONLY public.agent_files DROP CONSTRAINT IF EXISTS "PK_692920e59217af7d124cd95106f";
ALTER TABLE IF EXISTS ONLY public.data_table_column DROP CONSTRAINT IF EXISTS "PK_673cb121ee4a8a5e27850c72c51";
ALTER TABLE IF EXISTS ONLY public.migration_finding DROP CONSTRAINT IF EXISTS "PK_6673f5c38158b0d3c0e96f9f57d";
ALTER TABLE IF EXISTS ONLY public.agent_history DROP CONSTRAINT IF EXISTS "PK_65ffcfe7a8e112fb826311fb092";
ALTER TABLE IF EXISTS ONLY public.promotion_connection DROP CONSTRAINT IF EXISTS "PK_65cec79aba16950b45592335204";
ALTER TABLE IF EXISTS ONLY public.folder DROP CONSTRAINT IF EXISTS "PK_6278a41a706740c94c02e288df8";
ALTER TABLE IF EXISTS ONLY public.instance_ai_thread_tabs DROP CONSTRAINT IF EXISTS "PK_61fc902b3494c9b06fbb86a7664";
ALTER TABLE IF EXISTS ONLY public.workflow_published_version DROP CONSTRAINT IF EXISTS "PK_5c76fb7ee939fe2530374d3f75a";
ALTER TABLE IF EXISTS ONLY public.shared_workflow DROP CONSTRAINT IF EXISTS "PK_5ba87620386b847201c9531c58f";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observation_cursors DROP CONSTRAINT IF EXISTS "PK_5b6319b2e9a37c1064a72428f9a";
ALTER TABLE IF EXISTS ONLY public.workflow_review_activity_comment DROP CONSTRAINT IF EXISTS "PK_5a2a7dea8b7e6afa1001129da27";
ALTER TABLE IF EXISTS ONLY public.evaluation_config DROP CONSTRAINT IF EXISTS "PK_59c14dccf8989df94070c2dcfda";
ALTER TABLE IF EXISTS ONLY public.invalid_auth_token DROP CONSTRAINT IF EXISTS "PK_5779069b7235b256d91f7af1a15";
ALTER TABLE IF EXISTS ONLY public.instance_ai_thread_grants DROP CONSTRAINT IF EXISTS "PK_56107d26ebeabf780c5cf311d66";
ALTER TABLE IF EXISTS ONLY public.agent_credential_dependency DROP CONSTRAINT IF EXISTS "PK_546f5d9cfaf5ea78efcc6f5d0a2";
ALTER TABLE IF EXISTS ONLY public.instance_ai_checkpoints DROP CONSTRAINT IF EXISTS "PK_5315a45f0846d1f9d128c18a2ed";
ALTER TABLE IF EXISTS ONLY public.workflow_dependency DROP CONSTRAINT IF EXISTS "PK_52325e34cd7a2f0f67b0f3cad65";
ALTER TABLE IF EXISTS ONLY public.dynamic_credential_entry DROP CONSTRAINT IF EXISTS "PK_5135ffcabecad4727ff6b9b803d";
ALTER TABLE IF EXISTS ONLY public.agent_checkpoints DROP CONSTRAINT IF EXISTS "PK_50a27cbafa6806c9b162304b5fd";
ALTER TABLE IF EXISTS ONLY public.agent_channel_status DROP CONSTRAINT IF EXISTS "PK_4e1ca943734d575679a56f4da90";
ALTER TABLE IF EXISTS ONLY public.instance_ai_observations DROP CONSTRAINT IF EXISTS "PK_4d9b514cdf0f0b577650caf2ac2";
ALTER TABLE IF EXISTS ONLY public.project DROP CONSTRAINT IF EXISTS "PK_4d68b1358bb5b766d3e78f32f57";
ALTER TABLE IF EXISTS ONLY public.agent_workflow_dependency DROP CONSTRAINT IF EXISTS "PK_4b9cb5e8db0dd16bb843b76465a";
ALTER TABLE IF EXISTS ONLY public.instance_monitoring_report DROP CONSTRAINT IF EXISTS "PK_4a5cb8aa51c67e4f5a7eb0f9509";
ALTER TABLE IF EXISTS ONLY public.agents_threads DROP CONSTRAINT IF EXISTS "PK_4a3feb0a13ffe315c009cce64e5";
ALTER TABLE IF EXISTS ONLY public.workflow_review_request_reviewers DROP CONSTRAINT IF EXISTS "PK_4715c6035e0ebc4f3e8716f1e34";
ALTER TABLE IF EXISTS ONLY public.instance_ai_resources DROP CONSTRAINT IF EXISTS "PK_45b5b0b6f715dae4292b86603d8";
ALTER TABLE IF EXISTS ONLY public.secrets_provider_connection DROP CONSTRAINT IF EXISTS "PK_4350ae85e76f9ba7df1370acb5d";
ALTER TABLE IF EXISTS ONLY public.role DROP CONSTRAINT IF EXISTS "PK_35c9b140caaf6da09cfabb0d675";
ALTER TABLE IF EXISTS ONLY public.instance_ai_threads DROP CONSTRAINT IF EXISTS "PK_35575100e45cdedeb89ae0643e9";
ALTER TABLE IF EXISTS ONLY public.migration_finding_sync DROP CONSTRAINT IF EXISTS "PK_2c7b962263dcafdf86a0ba7086d";
ALTER TABLE IF EXISTS ONLY public.agent_eval_run DROP CONSTRAINT IF EXISTS "PK_280832ca3f1b43663cc0e25e77f";
ALTER TABLE IF EXISTS ONLY public.folder_tag DROP CONSTRAINT IF EXISTS "PK_27e4e00852f6b06a925a4d83a3e";
ALTER TABLE IF EXISTS ONLY public.agents_memory_entry_sources DROP CONSTRAINT IF EXISTS "PK_278f05e98e74baaaa93f52b4bab";
ALTER TABLE IF EXISTS ONLY public.type_availability_policy_scope DROP CONSTRAINT IF EXISTS "PK_26178b723c376150b45eabdb8e7";
ALTER TABLE IF EXISTS ONLY public.instance_ai_pending_confirmations DROP CONSTRAINT IF EXISTS "PK_25c38179c8d45095b168adfff80";
ALTER TABLE IF EXISTS ONLY public.agent_execution_threads DROP CONSTRAINT IF EXISTS "PK_22373dbf6ba6929d8ac50093309";
ALTER TABLE IF EXISTS ONLY public.instance_ai_iteration_logs DROP CONSTRAINT IF EXISTS "PK_21c2b214b44bc6c34a6d3551c90";
ALTER TABLE IF EXISTS ONLY public.agent_task_snapshot DROP CONSTRAINT IF EXISTS "PK_2142a8bcda2360c3c5e34f82640";
ALTER TABLE IF EXISTS ONLY public.chat_hub_sessions DROP CONSTRAINT IF EXISTS "PK_1eafef1273c70e4464fec703412";
ALTER TABLE IF EXISTS ONLY public.project_relation DROP CONSTRAINT IF EXISTS "PK_1caaa312a5d7184a003be0f0cb6";
ALTER TABLE IF EXISTS ONLY public.role_mapping_rule_project DROP CONSTRAINT IF EXISTS "PK_198c5b5aea509d139274efcaf9a";
ALTER TABLE IF EXISTS ONLY public.execution_metadata DROP CONSTRAINT IF EXISTS "PK_17a0b6284f8d626aae88e1c16e4";
ALTER TABLE IF EXISTS ONLY public.agent_task_definition DROP CONSTRAINT IF EXISTS "PK_1756c11c637903e97629a7a784a";
ALTER TABLE IF EXISTS ONLY public.instance_ai_messages DROP CONSTRAINT IF EXISTS "PK_156c6f287225e9befe0181bb02b";
ALTER TABLE IF EXISTS ONLY public.workflow_publication_trigger_status DROP CONSTRAINT IF EXISTS "PK_14aa18b83513fb92d7523909e02";
ALTER TABLE IF EXISTS ONLY public.mcp_registry_server DROP CONSTRAINT IF EXISTS "PK_12fd89a1fb8489513b0a91f5d31";
ALTER TABLE IF EXISTS ONLY public.instance_ai_events DROP CONSTRAINT IF EXISTS "PK_12489cd6197feeac2089acc7ef6";
ALTER TABLE IF EXISTS ONLY public.promotion_connection_project DROP CONSTRAINT IF EXISTS "PK_0c63d9094bf8ca78349ba860147";
ALTER TABLE IF EXISTS ONLY public.installed_packages DROP CONSTRAINT IF EXISTS "PK_08cc9197c39b028c1e9beca225940576fd1a5804";
ALTER TABLE IF EXISTS ONLY public.agent_eval_rating DROP CONSTRAINT IF EXISTS "PK_04b7709a435e0c07520ceb37393";
ALTER TABLE IF EXISTS ONLY public.project_secrets_provider_access DROP CONSTRAINT IF EXISTS "PK_0402b7fcec5415246656f102f83";
ALTER TABLE IF EXISTS ONLY public.test_run DROP CONSTRAINT IF EXISTS "PK_011c050f566e9db509a0fadb9b9";
ALTER TABLE IF EXISTS public.workflow_statistics ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.migrations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.instance_version_history ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.execution_metadata ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.execution_entity ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.execution_annotations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.auth_provider_sync_history ALTER COLUMN id DROP DEFAULT;
DROP TABLE IF EXISTS public.workflows_tags;
DROP SEQUENCE IF EXISTS public.workflow_statistics_id_seq;
DROP TABLE IF EXISTS public.workflow_statistics_delta;
DROP TABLE IF EXISTS public.workflow_statistics;
DROP TABLE IF EXISTS public.workflow_review_request_workflow;
DROP TABLE IF EXISTS public.workflow_review_request_reviewers;
DROP TABLE IF EXISTS public.workflow_review_request_authors;
DROP TABLE IF EXISTS public.workflow_review_request;
DROP TABLE IF EXISTS public.workflow_review_activity_comment;
DROP TABLE IF EXISTS public.workflow_review_activity;
DROP TABLE IF EXISTS public.workflow_published_version;
DROP TABLE IF EXISTS public.workflow_publish_history;
DROP TABLE IF EXISTS public.workflow_publication_trigger_status;
DROP TABLE IF EXISTS public.workflow_publication_retry_state;
DROP TABLE IF EXISTS public.workflow_publication_outbox;
DROP TABLE IF EXISTS public.workflow_history;
DROP TABLE IF EXISTS public.workflow_entity;
DROP TABLE IF EXISTS public.workflow_dependency;
DROP TABLE IF EXISTS public.workflow_builder_session;
DROP TABLE IF EXISTS public.webhook_entity;
DROP TABLE IF EXISTS public.variables;
DROP TABLE IF EXISTS public.user_favorites;
DROP TABLE IF EXISTS public.user_api_keys;
DROP TABLE IF EXISTS public."user";
DROP TABLE IF EXISTS public.type_availability_policy_scope;
DROP TABLE IF EXISTS public.type_availability_policy_attachment;
DROP TABLE IF EXISTS public.type_availability_policy;
DROP TABLE IF EXISTS public.trusted_key_source;
DROP TABLE IF EXISTS public.trusted_key;
DROP TABLE IF EXISTS public.token_exchange_jti;
DROP TABLE IF EXISTS public.test_run;
DROP TABLE IF EXISTS public.test_case_execution;
DROP TABLE IF EXISTS public.tag_entity;
DROP TABLE IF EXISTS public.shared_workflow;
DROP TABLE IF EXISTS public.shared_credentials;
DROP TABLE IF EXISTS public.settings;
DROP TABLE IF EXISTS public.secrets_provider_connection;
DROP TABLE IF EXISTS public.scope;
DROP TABLE IF EXISTS public.scheduled_task;
DROP TABLE IF EXISTS public.scheduled_job;
DROP TABLE IF EXISTS public.role_scope;
DROP TABLE IF EXISTS public.role_mapping_rule_project;
DROP TABLE IF EXISTS public.role_mapping_rule;
DROP TABLE IF EXISTS public.role;
DROP TABLE IF EXISTS public.promotion_provider;
DROP TABLE IF EXISTS public.promotion_connection_project;
DROP TABLE IF EXISTS public.promotion_connection;
DROP TABLE IF EXISTS public.promotion_config;
DROP TABLE IF EXISTS public.project_secrets_provider_access;
DROP TABLE IF EXISTS public.project_relation;
DROP TABLE IF EXISTS public.project_pool_settings;
DROP TABLE IF EXISTS public.project;
DROP TABLE IF EXISTS public.processed_data;
DROP TABLE IF EXISTS public.poller_state;
DROP TABLE IF EXISTS public.oauth_user_consents;
DROP TABLE IF EXISTS public.oauth_refresh_tokens;
DROP TABLE IF EXISTS public.oauth_clients;
DROP TABLE IF EXISTS public.oauth_authorization_codes;
DROP TABLE IF EXISTS public.oauth_access_tokens;
DROP SEQUENCE IF EXISTS public.migrations_id_seq;
DROP TABLE IF EXISTS public.migrations;
DROP TABLE IF EXISTS public.migration_finding_sync;
DROP TABLE IF EXISTS public.migration_finding;
DROP TABLE IF EXISTS public.mcp_registry_server;
DROP TABLE IF EXISTS public.invalid_auth_token;
DROP SEQUENCE IF EXISTS public.instance_version_history_id_seq;
DROP TABLE IF EXISTS public.instance_version_history;
DROP TABLE IF EXISTS public.instance_monitoring_report;
DROP TABLE IF EXISTS public.instance_credential_assignment;
DROP TABLE IF EXISTS public.instance_ai_workflow_snapshots;
DROP TABLE IF EXISTS public.instance_ai_threads;
DROP TABLE IF EXISTS public.instance_ai_thread_tabs;
DROP TABLE IF EXISTS public.instance_ai_thread_grants;
DROP TABLE IF EXISTS public.instance_ai_resources;
DROP TABLE IF EXISTS public.instance_ai_pending_confirmations;
DROP TABLE IF EXISTS public.instance_ai_observations;
DROP TABLE IF EXISTS public.instance_ai_observational_memory;
DROP TABLE IF EXISTS public.instance_ai_observation_locks;
DROP TABLE IF EXISTS public.instance_ai_observation_cursors;
DROP TABLE IF EXISTS public.instance_ai_messages;
DROP TABLE IF EXISTS public.instance_ai_mcp_registry_connections;
DROP TABLE IF EXISTS public.instance_ai_iteration_logs;
DROP TABLE IF EXISTS public.instance_ai_events;
DROP TABLE IF EXISTS public.instance_ai_checkpoints;
DROP TABLE IF EXISTS public.installed_packages;
DROP TABLE IF EXISTS public.installed_nodes;
DROP TABLE IF EXISTS public.insights_raw;
DROP TABLE IF EXISTS public.insights_metadata;
DROP TABLE IF EXISTS public.insights_by_period;
DROP TABLE IF EXISTS public.folder_tag;
DROP TABLE IF EXISTS public.folder;
DROP SEQUENCE IF EXISTS public.execution_metadata_temp_id_seq;
DROP TABLE IF EXISTS public.execution_metadata;
DROP SEQUENCE IF EXISTS public.execution_entity_id_seq;
DROP TABLE IF EXISTS public.execution_entity;
DROP TABLE IF EXISTS public.execution_data;
DROP SEQUENCE IF EXISTS public.execution_annotations_id_seq;
DROP TABLE IF EXISTS public.execution_annotations;
DROP TABLE IF EXISTS public.execution_annotation_tags;
DROP TABLE IF EXISTS public.event_destinations;
DROP TABLE IF EXISTS public.evaluation_config;
DROP TABLE IF EXISTS public.evaluation_collection;
DROP TABLE IF EXISTS public.dynamic_credential_user_entry;
DROP TABLE IF EXISTS public.dynamic_credential_resolver;
DROP TABLE IF EXISTS public.dynamic_credential_entry;
DROP TABLE IF EXISTS public.deployment_key;
DROP TABLE IF EXISTS public.data_table_column;
DROP TABLE IF EXISTS public.data_table;
DROP TABLE IF EXISTS public.credentials_entity;
DROP TABLE IF EXISTS public.credential_dependency;
DROP TABLE IF EXISTS public.chat_hub_tools;
DROP TABLE IF EXISTS public.chat_hub_sessions;
DROP TABLE IF EXISTS public.chat_hub_session_tools;
DROP TABLE IF EXISTS public.chat_hub_messages;
DROP TABLE IF EXISTS public.chat_hub_agents;
DROP TABLE IF EXISTS public.chat_hub_agent_tools;
DROP TABLE IF EXISTS public.binary_data;
DROP SEQUENCE IF EXISTS public.auth_provider_sync_history_id_seq;
DROP TABLE IF EXISTS public.auth_provider_sync_history;
DROP TABLE IF EXISTS public.auth_identity;
DROP TABLE IF EXISTS public.annotation_tag_entity;
DROP TABLE IF EXISTS public.ai_preference;
DROP TABLE IF EXISTS public.ai_builder_temporary_workflow;
DROP TABLE IF EXISTS public.agents_threads;
DROP TABLE IF EXISTS public.agents_resources;
DROP TABLE IF EXISTS public.agents_observations;
DROP TABLE IF EXISTS public.agents_observation_locks;
DROP TABLE IF EXISTS public.agents_observation_cursors;
DROP TABLE IF EXISTS public.agents_messages;
DROP TABLE IF EXISTS public.agents_memory_entry_sources;
DROP TABLE IF EXISTS public.agents_memory_entry_locks;
DROP TABLE IF EXISTS public.agents_memory_entry_candidates;
DROP TABLE IF EXISTS public.agents_memory_entries;
DROP TABLE IF EXISTS public.agents;
DROP TABLE IF EXISTS public.agent_workflow_dependency;
DROP TABLE IF EXISTS public.agent_task_snapshot;
DROP TABLE IF EXISTS public.agent_task_run_lock;
DROP TABLE IF EXISTS public.agent_task_definition;
DROP TABLE IF EXISTS public.agent_message_queue;
DROP TABLE IF EXISTS public.agent_history;
DROP TABLE IF EXISTS public.agent_files;
DROP TABLE IF EXISTS public.agent_execution_threads;
DROP TABLE IF EXISTS public.agent_execution_message_links;
DROP TABLE IF EXISTS public.agent_execution;
DROP TABLE IF EXISTS public.agent_eval_run;
DROP TABLE IF EXISTS public.agent_eval_result;
DROP TABLE IF EXISTS public.agent_eval_rating;
DROP TABLE IF EXISTS public.agent_eval_dataset;
DROP TABLE IF EXISTS public.agent_credential_dependency;
DROP TABLE IF EXISTS public.agent_checkpoints;
DROP TABLE IF EXISTS public.agent_chat_subscriptions;
DROP TABLE IF EXISTS public.agent_chat_attachments;
DROP TABLE IF EXISTS public.agent_channel_status;
DROP TABLE IF EXISTS public.agent_background_job;
DROP TABLE IF EXISTS public.activity_event;
DROP FUNCTION IF EXISTS public.prevent_deployment_key_delete();
DROP FUNCTION IF EXISTS public.increment_workflow_version();
DROP EXTENSION IF EXISTS "uuid-ossp";
--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: increment_workflow_version(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.increment_workflow_version() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
			BEGIN
				IF NEW."versionCounter" IS NOT DISTINCT FROM OLD."versionCounter"
					AND (NEW."nodes"::text IS DISTINCT FROM OLD."nodes"::text
						OR NEW."settings"::text IS DISTINCT FROM OLD."settings"::text) THEN
					NEW."versionCounter" = OLD."versionCounter" + 1;
				END IF;
				RETURN NEW;
			END;
			$$;


ALTER FUNCTION public.increment_workflow_version() OWNER TO postgres;

--
-- Name: prevent_deployment_key_delete(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.prevent_deployment_key_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
			BEGIN
				RAISE EXCEPTION 'Deployment keys must not be deleted';
			END;
			$$;


ALTER FUNCTION public.prevent_deployment_key_delete() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: activity_event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.activity_event (
    id integer NOT NULL,
    category character varying(32) NOT NULL,
    action character varying(64) NOT NULL,
    "typeVersion" integer DEFAULT 1 NOT NULL,
    "userId" uuid,
    "projectId" character varying(36) NOT NULL,
    "resourceType" character varying(32),
    "resourceId" character varying(36),
    "resourceName" text,
    data json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.activity_event OWNER TO postgres;

--
-- Name: COLUMN activity_event.category; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event.category IS 'Kind of happening, not kind of resource — see ActivityEventCategory in @n8n/db. The unit a reader caps and collapses by: workflow, credential. Executions are absent on purpose; execution_entity already records and indexes them';


--
-- Name: COLUMN activity_event.action; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event.action IS 'What happened, as a verb: created, saved, published, unpublished, deleted, archived, unarchived, version-updated';


--
-- Name: COLUMN activity_event."typeVersion"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event."typeVersion" IS 'Schema version of `data` for this category/action pair';


--
-- Name: COLUMN activity_event."userId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event."userId" IS 'Who acted. Never NULL on insert — every event carries a user. Goes NULL when that user is deleted';


--
-- Name: COLUMN activity_event."projectId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event."projectId" IS 'The access boundary; every read filters on it, so an entry without a project could never be shown and is not worth writing';


--
-- Name: COLUMN activity_event."resourceType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event."resourceType" IS 'What `resourceId` points at; see ActivityResourceType in @n8n/db. NULL when an entry is about the instance rather than a resource';


--
-- Name: COLUMN activity_event."resourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event."resourceId" IS 'Id of the resource, for fetching the full record. No FK: entries outlive it';


--
-- Name: COLUMN activity_event."resourceName"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event."resourceName" IS 'Name at the time of the entry, denormalised so a row reads without a join and survives the resource being deleted. Truncated on write';


--
-- Name: COLUMN activity_event.data; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.activity_event.data IS 'Minimal detail that makes an entry meaningful unexpanded (a save node delta, and whether the assistant or the user changed it). Size-capped on write; no user ids';


--
-- Name: activity_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.activity_event ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.activity_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: agent_background_job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_background_job (
    id character varying(36) NOT NULL,
    kind character varying(16) NOT NULL,
    status character varying(16) NOT NULL,
    "parentAgentId" character varying(36) NOT NULL,
    "parentThreadId" character varying(128) NOT NULL,
    title character varying(255) NOT NULL,
    "subAgentId" character varying(36),
    "childThreadId" character varying(128),
    "childExecutionId" character varying(36),
    "workflowId" character varying(36),
    "timeoutAt" timestamp(3) with time zone,
    result text,
    error text,
    "settledAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "notifiedAt" timestamp(3) with time zone,
    "parentResourceId" character varying(255) NOT NULL,
    "parentPrincipalHash" character varying(64) NOT NULL,
    CONSTRAINT "CHK_agent_background_job_kind" CHECK (((kind)::text = ANY ((ARRAY['subagent'::character varying, 'workflow'::character varying])::text[]))),
    CONSTRAINT "CHK_agent_background_job_status" CHECK (((status)::text = ANY ((ARRAY['running'::character varying, 'completed'::character varying, 'failed'::character varying, 'cancelled'::character varying])::text[])))
);


ALTER TABLE public.agent_background_job OWNER TO postgres;

--
-- Name: COLUMN agent_background_job.kind; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job.kind IS 'What the job tracks: a detached sub-agent run or a workflow execution';


--
-- Name: COLUMN agent_background_job.title; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job.title IS 'Task name or workflow name, echoed in status-check listings';


--
-- Name: COLUMN agent_background_job."subAgentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."subAgentId" IS 'Sub-agent jobs only';


--
-- Name: COLUMN agent_background_job."childThreadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."childThreadId" IS 'Sub-agent jobs only; minted at dispatch, links to agent_execution_threads';


--
-- Name: COLUMN agent_background_job."childExecutionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."childExecutionId" IS 'Workflow jobs only';


--
-- Name: COLUMN agent_background_job."workflowId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."workflowId" IS 'Workflow jobs only; scopes cancellation';


--
-- Name: COLUMN agent_background_job."timeoutAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."timeoutAt" IS 'When reconciliation fails the job as timed out; NULL means no timeout';


--
-- Name: COLUMN agent_background_job.result; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job.result IS 'Final answer of a settled sub-agent job';


--
-- Name: COLUMN agent_background_job."notifiedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."notifiedAt" IS 'Time when the parent agent consumed this settled job';


--
-- Name: COLUMN agent_background_job."parentResourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."parentResourceId" IS 'Memory resource of the parent agent run';


--
-- Name: COLUMN agent_background_job."parentPrincipalHash"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_background_job."parentPrincipalHash" IS 'Sandbox principal hash of the parent agent run';


--
-- Name: agent_channel_status; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_channel_status (
    "agentId" character varying(36) NOT NULL,
    "integrationType" character varying(64) NOT NULL,
    "credentialId" character varying(36) NOT NULL,
    "hostId" character varying(128) NOT NULL,
    status character varying(16) NOT NULL,
    "errorMessage" text,
    attempts integer DEFAULT 0 NOT NULL,
    "backoffUntil" timestamp(3) with time zone,
    "expiresAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_channel_status_status" CHECK (((status)::text = ANY ((ARRAY['connected'::character varying, 'error'::character varying])::text[])))
);


ALTER TABLE public.agent_channel_status OWNER TO postgres;

--
-- Name: COLUMN agent_channel_status."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."agentId" IS 'Agent that owns this channel';


--
-- Name: COLUMN agent_channel_status."integrationType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."integrationType" IS 'Chat integration platform for this channel';


--
-- Name: COLUMN agent_channel_status."credentialId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."credentialId" IS 'Credential connection that backs this channel; no FK so a failure is still recordable after the credential is deleted';


--
-- Name: COLUMN agent_channel_status."hostId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."hostId" IS 'Process that observed this; the only writer of this row';


--
-- Name: COLUMN agent_channel_status.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status.status IS 'What this process last observed: connected or error';


--
-- Name: COLUMN agent_channel_status."errorMessage"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."errorMessage" IS 'Why this process could not start the channel; null once it succeeds';


--
-- Name: COLUMN agent_channel_status.attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status.attempts IS 'Consecutive failed startup attempts by this process, reset on success';


--
-- Name: COLUMN agent_channel_status."backoffUntil"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."backoffUntil" IS 'Earliest this process should retry; null when there is nothing to retry';


--
-- Name: COLUMN agent_channel_status."expiresAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_channel_status."expiresAt" IS 'When this row stops counting unless its owner refreshes it; null never expires';


--
-- Name: agent_chat_attachments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_chat_attachments (
    id character varying(16) NOT NULL,
    "agentId" character varying(36),
    "projectId" character varying(36) NOT NULL,
    "threadId" character varying(128) NOT NULL,
    "resourceId" character varying(255),
    "binaryDataId" text NOT NULL,
    "fileName" character varying(255) NOT NULL,
    "mimeType" character varying(255) NOT NULL,
    "fileSizeBytes" integer NOT NULL,
    source character varying(32) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agent_chat_attachments OWNER TO postgres;

--
-- Name: COLUMN agent_chat_attachments.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments.id IS 'Application-generated n8n nano ID';


--
-- Name: COLUMN agent_chat_attachments."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments."agentId" IS 'Agent the attachment was sent to, when persisted (null for inline agents)';


--
-- Name: COLUMN agent_chat_attachments."projectId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments."projectId" IS 'Project owning the conversation; authorization scope for downloads';


--
-- Name: COLUMN agent_chat_attachments."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments."threadId" IS 'Conversation thread the file belongs to';


--
-- Name: COLUMN agent_chat_attachments."resourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments."resourceId" IS 'Per-user scope within the thread (platform user), when known';


--
-- Name: COLUMN agent_chat_attachments."binaryDataId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments."binaryDataId" IS 'Opaque BinaryDataService reference (mode-prefixed, e.g. "filesystem-v2:<uuid>"); not an FK to binary_data, which only has rows in DB storage mode';


--
-- Name: COLUMN agent_chat_attachments."fileSizeBytes"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments."fileSizeBytes" IS 'Uploaded file size in bytes';


--
-- Name: COLUMN agent_chat_attachments.source; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_attachments.source IS 'Surface the file arrived from, e.g. "chat", "slack", "telegram"';


--
-- Name: agent_chat_subscriptions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_chat_subscriptions (
    "agentId" character varying(36) NOT NULL,
    "integrationType" character varying(64) NOT NULL,
    "credentialId" character varying(255) NOT NULL,
    "threadId" character varying(255) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_chat_subscriptions_integrationType" CHECK ((("integrationType")::text = ANY ((ARRAY['telegram'::character varying, 'slack'::character varying, 'linear'::character varying, 'discord'::character varying, 'teams'::character varying])::text[])))
);


ALTER TABLE public.agent_chat_subscriptions OWNER TO postgres;

--
-- Name: COLUMN agent_chat_subscriptions."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_subscriptions."agentId" IS 'Agent that owns this subscription';


--
-- Name: COLUMN agent_chat_subscriptions."integrationType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_subscriptions."integrationType" IS 'Chat integration platform for this subscription';


--
-- Name: COLUMN agent_chat_subscriptions."credentialId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_subscriptions."credentialId" IS 'Credential connection that owns this subscription';


--
-- Name: COLUMN agent_chat_subscriptions."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_chat_subscriptions."threadId" IS 'Platform thread ID the agent is subscribed to';


--
-- Name: agent_checkpoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_checkpoints (
    "runId" character varying(255) NOT NULL,
    "agentId" character varying(255),
    state text,
    expired boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "threadId" text
);


ALTER TABLE public.agent_checkpoints OWNER TO postgres;

--
-- Name: COLUMN agent_checkpoints."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_checkpoints."threadId" IS 'SDK thread key from checkpoint state. Execution history is optional.';


--
-- Name: agent_credential_dependency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_credential_dependency (
    "agentId" character varying(36) NOT NULL,
    "credentialId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agent_credential_dependency OWNER TO postgres;

--
-- Name: agent_eval_dataset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_eval_dataset (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    description text,
    "agentId" character varying(36) NOT NULL,
    "datasetSource" character varying(32) NOT NULL,
    "datasetRef" json NOT NULL,
    "columnMapping" json,
    "createdById" uuid,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_eval_dataset_datasetSource" CHECK ((("datasetSource")::text = ANY ((ARRAY['data_table'::character varying, 'google_sheets'::character varying])::text[])))
);


ALTER TABLE public.agent_eval_dataset OWNER TO postgres;

--
-- Name: COLUMN agent_eval_dataset."datasetSource"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_dataset."datasetSource" IS 'Dataset backend the cases are read from';


--
-- Name: COLUMN agent_eval_dataset."datasetRef"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_dataset."datasetRef" IS 'Pointer into the dataset backend (e.g. { dataTableId }); shape varies by datasetSource';


--
-- Name: COLUMN agent_eval_dataset."columnMapping"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_dataset."columnMapping" IS 'Maps dataset columns onto input / expectedOutput / criteria roles';


--
-- Name: agent_eval_rating; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_eval_rating (
    id character varying(36) NOT NULL,
    "resultId" character varying(36) NOT NULL,
    vote character varying(8) NOT NULL,
    comment text,
    correction json,
    "ratedById" uuid,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_eval_rating_vote" CHECK (((vote)::text = ANY ((ARRAY['up'::character varying, 'down'::character varying])::text[])))
);


ALTER TABLE public.agent_eval_rating OWNER TO postgres;

--
-- Name: COLUMN agent_eval_rating.vote; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_rating.vote IS 'Human feedback direction';


--
-- Name: COLUMN agent_eval_rating.correction; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_rating.correction IS 'Optional corrected/edited output supplied by the rater';


--
-- Name: agent_eval_result; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_eval_result (
    id character varying(36) NOT NULL,
    "runId" character varying(36) NOT NULL,
    "sourceRowId" character varying(255),
    "runIndex" integer,
    status character varying NOT NULL,
    input json,
    output json,
    "toolCalls" json,
    metrics json,
    "runAt" timestamp(3) with time zone,
    "completedAt" timestamp(3) with time zone,
    "errorCode" character varying(255),
    "errorDetails" json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_eval_result_status" CHECK (((status)::text = ANY ((ARRAY['new'::character varying, 'running'::character varying, 'success'::character varying, 'error'::character varying, 'cancelled'::character varying])::text[])))
);


ALTER TABLE public.agent_eval_result OWNER TO postgres;

--
-- Name: COLUMN agent_eval_result."sourceRowId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result."sourceRowId" IS 'Origin dataset row id; loose pointer, rows are external and mutable';


--
-- Name: COLUMN agent_eval_result."runIndex"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result."runIndex" IS 'Order of this case within the run';


--
-- Name: COLUMN agent_eval_result.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result.status IS 'Per-case lifecycle';


--
-- Name: COLUMN agent_eval_result.input; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result.input IS 'Snapshot of the case input actually run (row may later change)';


--
-- Name: COLUMN agent_eval_result.output; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result.output IS 'Agent output for this case';


--
-- Name: COLUMN agent_eval_result."toolCalls"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result."toolCalls" IS 'Tool-call timeline captured during the run';


--
-- Name: COLUMN agent_eval_result.metrics; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_result.metrics IS 'Per-case judge scores';


--
-- Name: agent_eval_run; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_eval_run (
    id character varying(36) NOT NULL,
    "datasetId" character varying(36) NOT NULL,
    "agentVersionId" character varying(36),
    status character varying NOT NULL,
    "runAt" timestamp(3) with time zone,
    "completedAt" timestamp(3) with time zone,
    metrics json,
    "errorCode" character varying(255),
    "errorDetails" json,
    "runningInstanceId" character varying(255),
    "cancelRequested" boolean DEFAULT false NOT NULL,
    "createdById" uuid,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_eval_run_status" CHECK (((status)::text = ANY ((ARRAY['new'::character varying, 'running'::character varying, 'completed'::character varying, 'error'::character varying, 'cancelled'::character varying])::text[])))
);


ALTER TABLE public.agent_eval_run OWNER TO postgres;

--
-- Name: COLUMN agent_eval_run."agentVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_run."agentVersionId" IS 'Published agent version under test (agent_history.versionId); loose pointer, no FK so runs survive history pruning. The agent itself comes from the dataset.';


--
-- Name: COLUMN agent_eval_run.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_run.status IS 'Run lifecycle';


--
-- Name: COLUMN agent_eval_run.metrics; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_run.metrics IS 'Aggregated run-level scores';


--
-- Name: COLUMN agent_eval_run."runningInstanceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_run."runningInstanceId" IS 'Main instance executing this run; used to coordinate cancellation';


--
-- Name: COLUMN agent_eval_run."cancelRequested"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_eval_run."cancelRequested" IS 'Fallback cancellation flag polled by the running main';


--
-- Name: agent_execution; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_execution (
    id character varying(36) NOT NULL,
    "threadId" character varying(128) NOT NULL,
    status character varying(16) NOT NULL,
    "startedAt" timestamp(3) with time zone,
    "stoppedAt" timestamp(3) with time zone,
    duration integer DEFAULT 0 NOT NULL,
    "userMessage" text,
    model character varying(255),
    "promptTokens" integer,
    "completionTokens" integer,
    "totalTokens" integer,
    cost double precision,
    timeline json,
    error text,
    "hitlStatus" character varying(16),
    source character varying(32),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "storedAt" character varying(2) DEFAULT 'db'::character varying NOT NULL,
    attachments json,
    "failureSummary" json,
    author json,
    CONSTRAINT "CHK_agent_execution_hitlStatus" CHECK ((("hitlStatus")::text = ANY ((ARRAY['suspended'::character varying, 'resumed'::character varying])::text[]))),
    CONSTRAINT "CHK_agent_execution_status" CHECK (((status)::text = ANY ((ARRAY['running'::character varying, 'success'::character varying, 'error'::character varying, 'cancelled'::character varying, 'interrupted'::character varying])::text[]))),
    CONSTRAINT "CHK_agent_execution_storedAt" CHECK ((("storedAt")::text = ANY ((ARRAY['db'::character varying, 'fs'::character varying, 's3'::character varying, 'az'::character varying])::text[])))
);


ALTER TABLE public.agent_execution OWNER TO postgres;

--
-- Name: COLUMN agent_execution.attachments; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution.attachments IS 'Metadata of files attached to the user turn ({id, fileName, mimeType, sizeBytes}[]); bytes live in BinaryDataService';


--
-- Name: COLUMN agent_execution."failureSummary"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution."failureSummary" IS 'Execution failure projection as {count, latest} for session list queries';


--
-- Name: COLUMN agent_execution.author; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution.author IS 'Chat platform user who wrote the turn as {id, name}; null for runs outside chat integrations';


--
-- Name: agent_execution_message_links; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_execution_message_links (
    "executionId" character varying(36) NOT NULL,
    "messageId" character varying(36) NOT NULL,
    direction character varying(6) NOT NULL,
    "position" integer NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agent_execution_message_links_direction" CHECK (((direction)::text = ANY ((ARRAY['input'::character varying, 'output'::character varying])::text[])))
);


ALTER TABLE public.agent_execution_message_links OWNER TO postgres;

--
-- Name: COLUMN agent_execution_message_links."executionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_message_links."executionId" IS 'Execution that consumed or wrote the message';


--
-- Name: COLUMN agent_execution_message_links."messageId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_message_links."messageId" IS 'Canonical conversation message ID';


--
-- Name: COLUMN agent_execution_message_links.direction; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_message_links.direction IS 'Input consumed by the execution or output written by it';


--
-- Name: COLUMN agent_execution_message_links."position"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_message_links."position" IS 'Input message IDs in consumption order. Steering can add messages to the same execution.';


--
-- Name: agent_execution_threads; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_execution_threads (
    id character varying(128) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    "agentName" character varying(255) NOT NULL,
    "projectId" character varying(255) NOT NULL,
    "sessionNumber" integer DEFAULT 0 NOT NULL,
    "totalPromptTokens" integer DEFAULT 0 NOT NULL,
    "totalCompletionTokens" integer DEFAULT 0 NOT NULL,
    "totalCost" double precision DEFAULT 0 NOT NULL,
    "totalDuration" integer DEFAULT 0 NOT NULL,
    title character varying(255),
    emoji character varying(8),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "taskId" character varying(32),
    "taskVersionId" character varying(36),
    "parentThreadId" character varying(128),
    "parentAgentId" character varying(36),
    "ownerId" uuid,
    "accessScope" character varying(16) DEFAULT 'user'::character varying NOT NULL,
    CONSTRAINT "CHK_agent_execution_threads_accessScope" CHECK ((("accessScope")::text = ANY ((ARRAY['user'::character varying, 'project'::character varying])::text[])))
);


ALTER TABLE public.agent_execution_threads OWNER TO postgres;

--
-- Name: COLUMN agent_execution_threads."taskId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_threads."taskId" IS 'Published task ID that triggered this session; not an FK because published runs can outlive draft task definition rows';


--
-- Name: COLUMN agent_execution_threads."taskVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_threads."taskVersionId" IS 'Published agent_history version that supplied the task snapshot';


--
-- Name: COLUMN agent_execution_threads."parentThreadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_threads."parentThreadId" IS 'Parent session thread id that delegated this subagent run.';


--
-- Name: COLUMN agent_execution_threads."parentAgentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_threads."parentAgentId" IS 'Saved agent id of the parent that delegated this subagent run.';


--
-- Name: COLUMN agent_execution_threads."ownerId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_threads."ownerId" IS 'User who started this private session';


--
-- Name: COLUMN agent_execution_threads."accessScope"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_execution_threads."accessScope" IS 'user: private session; project: shared integration, workflow, or task session';


--
-- Name: agent_files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_files (
    id character varying(16) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    "binaryDataId" text,
    "fileName" character varying(255) NOT NULL,
    "mimeType" character varying(255) NOT NULL,
    "fileSizeBytes" integer NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "storedAt" character varying(2) DEFAULT 'db'::character varying NOT NULL,
    "storageKey" text NOT NULL,
    CONSTRAINT "CHK_agent_files_storedAt" CHECK ((("storedAt")::text = ANY ((ARRAY['db'::character varying, 'fs'::character varying, 's3'::character varying, 'az'::character varying])::text[])))
);


ALTER TABLE public.agent_files OWNER TO postgres;

--
-- Name: COLUMN agent_files.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_files.id IS 'Application-generated n8n nano ID';


--
-- Name: COLUMN agent_files."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_files."agentId" IS 'Agent that owns this uploaded file';


--
-- Name: COLUMN agent_files."binaryDataId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_files."binaryDataId" IS 'Opaque BinaryDataService reference (mode-prefixed, e.g. "filesystem-v2:<uuid>"); not an FK to binary_data, which only has rows in DB storage mode';


--
-- Name: COLUMN agent_files."fileSizeBytes"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_files."fileSizeBytes" IS 'Uploaded file size in bytes';


--
-- Name: COLUMN agent_files."storedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_files."storedAt" IS 'Where the file bytes live: ''db'' (binary_data table), or a blob-storage backend (''fs'', ''s3'', ''az'')';


--
-- Name: COLUMN agent_files."storageKey"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_files."storageKey" IS 'Key addressing the bytes within storedAt: a binary_data.fileId for db, a byte-store key otherwise. Not a foreign key';


--
-- Name: agent_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_history (
    "versionId" character varying(36) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    schema json,
    tools json,
    skills json,
    "publishedById" uuid,
    author character varying(255) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agent_history OWNER TO postgres;

--
-- Name: COLUMN agent_history.schema; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_history.schema IS 'Frozen snapshot of the published AgentJsonConfig';


--
-- Name: COLUMN agent_history.tools; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_history.tools IS 'Frozen map of `toolId → { code, descriptor }` at publish time';


--
-- Name: COLUMN agent_history.skills; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_history.skills IS 'Frozen map of `skillId → AgentSkill` at publish time';


--
-- Name: agent_message_queue; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_message_queue (
    id bigint NOT NULL,
    "threadId" character varying(128) NOT NULL,
    source character varying(32) NOT NULL,
    payload json NOT NULL,
    "executionId" character varying(36),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agent_message_queue OWNER TO postgres;

--
-- Name: COLUMN agent_message_queue.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_message_queue.id IS 'Acceptance order; IDs are not reused';


--
-- Name: COLUMN agent_message_queue.source; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_message_queue.source IS 'Preview or integration source';


--
-- Name: COLUMN agent_message_queue.payload; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_message_queue.payload IS 'Input, attachment references, identity, and reply context';


--
-- Name: COLUMN agent_message_queue."executionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_message_queue."executionId" IS 'Current execution; NULL means pending';


--
-- Name: agent_message_queue_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.agent_message_queue ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.agent_message_queue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: agent_task_definition; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_task_definition (
    id character varying(32) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    objective text NOT NULL,
    "cronExpression" character varying(128) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    timezone character varying(64)
);


ALTER TABLE public.agent_task_definition OWNER TO postgres;

--
-- Name: COLUMN agent_task_definition.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_definition.id IS 'Application-generated task ID referenced from agent JSON config';


--
-- Name: COLUMN agent_task_definition."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_definition."agentId" IS 'Owning agent; task definitions are deleted when the agent is deleted';


--
-- Name: COLUMN agent_task_definition.objective; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_definition.objective IS 'User-authored instruction sent to the agent when this task runs';


--
-- Name: COLUMN agent_task_definition."cronExpression"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_definition."cronExpression" IS 'Cron schedule evaluated using the instance timezone';


--
-- Name: COLUMN agent_task_definition.timezone; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_definition.timezone IS 'IANA timezone the cron is evaluated in; null falls back to the instance timezone';


--
-- Name: agent_task_run_lock; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_task_run_lock (
    "agentId" character varying(36) NOT NULL,
    "taskId" character varying(32) NOT NULL,
    "holderId" uuid NOT NULL,
    "heldUntil" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agent_task_run_lock OWNER TO postgres;

--
-- Name: COLUMN agent_task_run_lock."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_run_lock."agentId" IS 'Published agent whose scheduled task run is locked';


--
-- Name: COLUMN agent_task_run_lock."taskId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_run_lock."taskId" IS 'Published task ID whose scheduled run is locked';


--
-- Name: COLUMN agent_task_run_lock."holderId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_run_lock."holderId" IS 'Ephemeral lock owner token generated by the running main';


--
-- Name: COLUMN agent_task_run_lock."heldUntil"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_run_lock."heldUntil" IS 'Time after which another main can claim this task run lock';


--
-- Name: agent_task_snapshot; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_task_snapshot (
    "versionId" character varying(36) NOT NULL,
    "taskId" character varying(32) NOT NULL,
    enabled boolean NOT NULL,
    name character varying(128) NOT NULL,
    objective text NOT NULL,
    "cronExpression" character varying(128) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    timezone character varying(64)
);


ALTER TABLE public.agent_task_snapshot OWNER TO postgres;

--
-- Name: COLUMN agent_task_snapshot."versionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_snapshot."versionId" IS 'Published agent_history version this task snapshot belongs to';


--
-- Name: COLUMN agent_task_snapshot."taskId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_snapshot."taskId" IS 'Stable task ID referenced from the published agent JSON config';


--
-- Name: COLUMN agent_task_snapshot.enabled; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_snapshot.enabled IS 'Published enabled state for this task at publish time';


--
-- Name: COLUMN agent_task_snapshot.objective; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_snapshot.objective IS 'User-authored instruction sent to the agent when this task runs';


--
-- Name: COLUMN agent_task_snapshot."cronExpression"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_snapshot."cronExpression" IS 'Cron schedule evaluated using the instance timezone';


--
-- Name: COLUMN agent_task_snapshot.timezone; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agent_task_snapshot.timezone IS 'IANA timezone the cron is evaluated in; null falls back to the instance timezone';


--
-- Name: agent_workflow_dependency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agent_workflow_dependency (
    "agentId" character varying(36) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agent_workflow_dependency OWNER TO postgres;

--
-- Name: agents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    "projectId" character varying(255) NOT NULL,
    integrations json DEFAULT '[]'::json NOT NULL,
    schema json,
    tools json DEFAULT '{}'::json NOT NULL,
    skills json DEFAULT '{}'::json NOT NULL,
    "versionId" character varying(36),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "activeVersionId" character varying(36),
    "availableInMCP" boolean DEFAULT false NOT NULL,
    "setupCompletedAt" timestamp(3) with time zone,
    revision integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.agents OWNER TO postgres;

--
-- Name: COLUMN agents."availableInMCP"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents."availableInMCP" IS 'Whether MCP clients granted agent scopes may operate on this agent';


--
-- Name: COLUMN agents."setupCompletedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents."setupCompletedAt" IS 'When this agent first reached a complete, publishable setup';


--
-- Name: agents_memory_entries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_memory_entries (
    id character varying(36) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    content text NOT NULL,
    "contentHash" character varying(64) NOT NULL,
    status character varying(16) NOT NULL,
    "supersededBy" character varying(36),
    "embeddingModel" character varying(128),
    embedding json,
    metadata json,
    "lastSeenAt" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agents_memory_entries_status" CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'superseded'::character varying, 'dropped'::character varying])::text[])))
);


ALTER TABLE public.agents_memory_entries OWNER TO postgres;

--
-- Name: COLUMN agents_memory_entries."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries."agentId" IS 'Agent that owns this episodic memory entry';


--
-- Name: COLUMN agents_memory_entries."resourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries."resourceId" IS 'agents_resources.id partition used for episodic recall scope';


--
-- Name: COLUMN agents_memory_entries."supersededBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries."supersededBy" IS 'Self-reference to replacement memory entry';


--
-- Name: COLUMN agents_memory_entries."embeddingModel"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries."embeddingModel" IS 'Embedding model used to produce embedding';


--
-- Name: COLUMN agents_memory_entries.embedding; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries.embedding IS 'Embedding vector for episodic recall';


--
-- Name: COLUMN agents_memory_entries.metadata; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries.metadata IS 'Optional system metadata for ranking and debugging';


--
-- Name: COLUMN agents_memory_entries."lastSeenAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entries."lastSeenAt" IS 'Last time equivalent content was observed; updatedAt tracks row mutation time';


--
-- Name: agents_memory_entry_candidates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_memory_entry_candidates (
    id character varying(36) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    "threadId" character varying(255) NOT NULL,
    "sourceMessageId" character varying(36),
    "runId" character varying(255) NOT NULL,
    "toolCallId" character varying(255) NOT NULL,
    content text NOT NULL,
    "evidenceText" text NOT NULL,
    kind character varying(32) NOT NULL,
    status character varying(16) DEFAULT 'pending'::character varying NOT NULL,
    "attemptCount" smallint DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agents_memory_entry_candidates_status" CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'completed'::character varying, 'failed'::character varying])::text[])))
);


ALTER TABLE public.agents_memory_entry_candidates OWNER TO postgres;

--
-- Name: COLUMN agents_memory_entry_candidates."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."agentId" IS 'Agent that owns this episodic memory capture candidate';


--
-- Name: COLUMN agents_memory_entry_candidates."resourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."resourceId" IS 'Resource scope for the eventual episodic memory entry';


--
-- Name: COLUMN agents_memory_entry_candidates."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."threadId" IS 'Conversation thread where the agent flagged this candidate';


--
-- Name: COLUMN agents_memory_entry_candidates."sourceMessageId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."sourceMessageId" IS 'Persisted message that contains the exact source evidence';


--
-- Name: COLUMN agents_memory_entry_candidates."runId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."runId" IS 'Agent run that issued the memory capture tool call';


--
-- Name: COLUMN agents_memory_entry_candidates."toolCallId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."toolCallId" IS 'Model tool-call ID used to make enqueue replay-safe';


--
-- Name: COLUMN agents_memory_entry_candidates.content; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates.content IS 'Agent-proposed durable memory content';


--
-- Name: COLUMN agents_memory_entry_candidates."evidenceText"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."evidenceText" IS 'Redacted exact evidence from the source message';


--
-- Name: COLUMN agents_memory_entry_candidates.kind; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates.kind IS 'Reason the agent flagged this candidate; see EpisodicMemoryCaptureKind in @n8n/agents';


--
-- Name: COLUMN agents_memory_entry_candidates.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates.status IS 'Candidate processing state';


--
-- Name: COLUMN agents_memory_entry_candidates."attemptCount"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_candidates."attemptCount" IS 'Number of failed processing attempts';


--
-- Name: agents_memory_entry_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_memory_entry_locks (
    "agentId" character varying(36) NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    "holderId" character varying(64) NOT NULL,
    "heldUntil" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agents_memory_entry_locks OWNER TO postgres;

--
-- Name: COLUMN agents_memory_entry_locks."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_locks."agentId" IS 'Agent that owns this lock';


--
-- Name: COLUMN agents_memory_entry_locks."resourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_locks."resourceId" IS 'agents_resources.id partition locked for episodic indexing';


--
-- Name: COLUMN agents_memory_entry_locks."holderId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_locks."holderId" IS 'Ephemeral background-task lock owner token';


--
-- Name: agents_memory_entry_sources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_memory_entry_sources (
    id character varying(36) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    "memoryEntryId" character varying(36) NOT NULL,
    "observationId" character varying(36),
    "threadId" character varying(255) NOT NULL,
    "evidenceHash" character varying(64) NOT NULL,
    "evidenceText" text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "candidateId" character varying(36),
    CONSTRAINT "CHK_agents_memory_entry_sources_exactly_one_source" CHECK (((("observationId" IS NOT NULL) AND ("candidateId" IS NULL)) OR (("observationId" IS NULL) AND ("candidateId" IS NOT NULL))))
);


ALTER TABLE public.agents_memory_entry_sources OWNER TO postgres;

--
-- Name: COLUMN agents_memory_entry_sources."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."agentId" IS 'Agent that owns the linked episodic memory entry source';


--
-- Name: COLUMN agents_memory_entry_sources."memoryEntryId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."memoryEntryId" IS 'Episodic memory entry linked to this source evidence';


--
-- Name: COLUMN agents_memory_entry_sources."observationId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."observationId" IS 'Observation-log row used as source evidence';


--
-- Name: COLUMN agents_memory_entry_sources."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."threadId" IS 'Source conversation thread for this evidence';


--
-- Name: COLUMN agents_memory_entry_sources."evidenceHash"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."evidenceHash" IS 'Bounded hash used to deduplicate exact evidence links';


--
-- Name: COLUMN agents_memory_entry_sources."evidenceText"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."evidenceText" IS 'Exact source evidence text, not recall scope';


--
-- Name: COLUMN agents_memory_entry_sources."candidateId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_memory_entry_sources."candidateId" IS 'Capture candidate used as source evidence';


--
-- Name: agents_messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_messages (
    id character varying(36) NOT NULL,
    "threadId" character varying(255) NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    role character varying(36) NOT NULL,
    type character varying(36),
    content json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    author json,
    origin json,
    "modelContent" json,
    "modelContextAt" timestamp(3) with time zone
);


ALTER TABLE public.agents_messages OWNER TO postgres;

--
-- Name: COLUMN agents_messages.author; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_messages.author IS 'Original message author supplied by the chat platform';


--
-- Name: COLUMN agents_messages.origin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_messages.origin IS 'Source identifiers and transcript visibility. NULL for legacy or SDK-only messages';


--
-- Name: COLUMN agents_messages."modelContent"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_messages."modelContent" IS 'Enriched model input when it differs from the original content';


--
-- Name: COLUMN agents_messages."modelContextAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_messages."modelContextAt" IS 'Runtime ordering timestamp. NULL inputs are excluded from model context';


--
-- Name: agents_observation_cursors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_observation_cursors (
    "agentId" character varying(36) NOT NULL,
    "observationScopeId" character varying(255) NOT NULL,
    "lastObservedMessageId" character varying(36) NOT NULL,
    "lastObservedAt" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agents_observation_cursors OWNER TO postgres;

--
-- Name: COLUMN agents_observation_cursors."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observation_cursors."agentId" IS 'Agent that owns this cursor';


--
-- Name: COLUMN agents_observation_cursors."observationScopeId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observation_cursors."observationScopeId" IS 'agents_threads.id source stream checkpointed by this cursor';


--
-- Name: agents_observation_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_observation_locks (
    "agentId" character varying(36) NOT NULL,
    "observationScopeId" character varying(255) NOT NULL,
    "taskKind" character varying(20) NOT NULL,
    "holderId" character varying(64) NOT NULL,
    "heldUntil" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agents_observation_locks_taskKind" CHECK ((("taskKind")::text = ANY ((ARRAY['observer'::character varying, 'reflector'::character varying])::text[])))
);


ALTER TABLE public.agents_observation_locks OWNER TO postgres;

--
-- Name: COLUMN agents_observation_locks."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observation_locks."agentId" IS 'Agent that owns this lock';


--
-- Name: COLUMN agents_observation_locks."observationScopeId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observation_locks."observationScopeId" IS 'agents_threads.id source stream locked for observation tasks';


--
-- Name: COLUMN agents_observation_locks."holderId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observation_locks."holderId" IS 'Ephemeral background-task lock owner token, not a user ID';


--
-- Name: agents_observations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_observations (
    id character varying(36) NOT NULL,
    "agentId" character varying(36) NOT NULL,
    "observationScopeId" character varying(255) NOT NULL,
    marker character varying(16) NOT NULL,
    text text NOT NULL,
    "parentId" character varying(36),
    "tokenCount" integer DEFAULT 0 NOT NULL,
    status character varying(16) NOT NULL,
    "supersededBy" character varying(36),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_agents_observations_marker" CHECK (((marker)::text = ANY ((ARRAY['critical'::character varying, 'important'::character varying, 'info'::character varying, 'completion'::character varying])::text[]))),
    CONSTRAINT "CHK_agents_observations_status" CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'superseded'::character varying, 'dropped'::character varying])::text[])))
);


ALTER TABLE public.agents_observations OWNER TO postgres;

--
-- Name: COLUMN agents_observations.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observations.id IS 'Application-generated n8n string ID, not a database UUID';


--
-- Name: COLUMN agents_observations."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observations."agentId" IS 'Agent that owns this observation row';


--
-- Name: COLUMN agents_observations."observationScopeId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.agents_observations."observationScopeId" IS 'agents_threads.id source stream for this observation log';


--
-- Name: agents_resources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_resources (
    id character varying(255) NOT NULL,
    metadata text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agents_resources OWNER TO postgres;

--
-- Name: agents_threads; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.agents_threads (
    id character varying(128) NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    title character varying(255),
    metadata text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.agents_threads OWNER TO postgres;

--
-- Name: ai_builder_temporary_workflow; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_builder_temporary_workflow (
    "workflowId" character varying(36) NOT NULL,
    "threadId" uuid NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.ai_builder_temporary_workflow OWNER TO postgres;

--
-- Name: ai_preference; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_preference (
    id uuid NOT NULL,
    content text NOT NULL,
    "userId" uuid,
    "projectId" character varying(36),
    "createdById" uuid,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    source character varying(16) NOT NULL,
    CONSTRAINT "CHK_ai_preference_single_target" CHECK ((("userId" IS NULL) OR ("projectId" IS NULL))),
    CONSTRAINT "CHK_ai_preference_source" CHECK (((source)::text = ANY ((ARRAY['ui'::character varying, 'aia'::character varying, 'mcp'::character varying])::text[])))
);


ALTER TABLE public.ai_preference OWNER TO postgres;

--
-- Name: COLUMN ai_preference.content; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ai_preference.content IS 'Instruction text injected into AI prompts';


--
-- Name: COLUMN ai_preference."userId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ai_preference."userId" IS 'Set for a personal preference. NULL otherwise';


--
-- Name: COLUMN ai_preference."projectId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ai_preference."projectId" IS 'Set for a project preference. NULL otherwise';


--
-- Name: COLUMN ai_preference."createdById"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ai_preference."createdById" IS 'Author. NULL after the author is deleted';


--
-- Name: COLUMN ai_preference.source; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ai_preference.source IS 'Surface that wrote the row: ui (settings), aia (assistant), mcp (client)';


--
-- Name: annotation_tag_entity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.annotation_tag_entity (
    id character varying(16) NOT NULL,
    name character varying(24) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.annotation_tag_entity OWNER TO postgres;

--
-- Name: auth_identity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_identity (
    "userId" uuid,
    "providerId" character varying(255) NOT NULL,
    "providerType" character varying(32) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.auth_identity OWNER TO postgres;

--
-- Name: auth_provider_sync_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_provider_sync_history (
    id integer NOT NULL,
    "providerType" character varying(32) NOT NULL,
    "runMode" text NOT NULL,
    status text NOT NULL,
    "startedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "endedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    scanned integer NOT NULL,
    created integer NOT NULL,
    updated integer NOT NULL,
    disabled integer NOT NULL,
    error text
);


ALTER TABLE public.auth_provider_sync_history OWNER TO postgres;

--
-- Name: auth_provider_sync_history_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_provider_sync_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_provider_sync_history_id_seq OWNER TO postgres;

--
-- Name: auth_provider_sync_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_provider_sync_history_id_seq OWNED BY public.auth_provider_sync_history.id;


--
-- Name: binary_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.binary_data (
    "fileId" uuid NOT NULL,
    "sourceType" character varying(50) NOT NULL,
    "sourceId" character varying(255) NOT NULL,
    data bytea NOT NULL,
    "mimeType" character varying(255),
    "fileName" character varying(255),
    "fileSize" integer NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_binary_data_sourceType" CHECK ((("sourceType")::text = ANY ((ARRAY['execution'::character varying, 'chat_message_attachment'::character varying, 'agent_file'::character varying, 'agent_chat_attachment'::character varying])::text[])))
);


ALTER TABLE public.binary_data OWNER TO postgres;

--
-- Name: COLUMN binary_data."sourceType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.binary_data."sourceType" IS 'Source the file belongs to, e.g. ''execution''';


--
-- Name: COLUMN binary_data."sourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.binary_data."sourceId" IS 'ID of the source, e.g. execution ID';


--
-- Name: COLUMN binary_data.data; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.binary_data.data IS 'Raw, not base64 encoded';


--
-- Name: COLUMN binary_data."fileSize"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.binary_data."fileSize" IS 'In bytes';


--
-- Name: chat_hub_agent_tools; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_hub_agent_tools (
    "agentId" uuid NOT NULL,
    "toolId" uuid NOT NULL
);


ALTER TABLE public.chat_hub_agent_tools OWNER TO postgres;

--
-- Name: chat_hub_agents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_hub_agents (
    id uuid NOT NULL,
    name character varying(256) NOT NULL,
    description character varying(512),
    "systemPrompt" text NOT NULL,
    "ownerId" uuid NOT NULL,
    "credentialId" character varying(36),
    provider character varying(16) NOT NULL,
    model character varying(64) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    icon json,
    files json DEFAULT '[]'::json NOT NULL,
    "suggestedPrompts" json DEFAULT '[]'::json NOT NULL
);


ALTER TABLE public.chat_hub_agents OWNER TO postgres;

--
-- Name: COLUMN chat_hub_agents.provider; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_agents.provider IS 'ChatHubProvider enum: "openai", "anthropic", "google", "n8n"';


--
-- Name: COLUMN chat_hub_agents.model; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_agents.model IS 'Model name used at the respective Model node, ie. "gpt-4"';


--
-- Name: chat_hub_messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_hub_messages (
    id uuid NOT NULL,
    "sessionId" uuid NOT NULL,
    "previousMessageId" uuid,
    "revisionOfMessageId" uuid,
    "retryOfMessageId" uuid,
    type character varying(16) NOT NULL,
    name character varying(128) NOT NULL,
    content text NOT NULL,
    provider character varying(16),
    model character varying(256),
    "workflowId" character varying(36),
    "executionId" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "agentId" uuid,
    status character varying(16) DEFAULT 'success'::character varying NOT NULL,
    attachments json
);


ALTER TABLE public.chat_hub_messages OWNER TO postgres;

--
-- Name: COLUMN chat_hub_messages.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_messages.type IS 'ChatHubMessageType enum: "human", "ai", "system", "tool", "generic"';


--
-- Name: COLUMN chat_hub_messages.provider; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_messages.provider IS 'ChatHubProvider enum: "openai", "anthropic", "google", "n8n"';


--
-- Name: COLUMN chat_hub_messages.model; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_messages.model IS 'Model name used at the respective Model node, ie. "gpt-4"';


--
-- Name: COLUMN chat_hub_messages."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_messages."agentId" IS 'ID of the custom agent (if provider is "custom-agent")';


--
-- Name: COLUMN chat_hub_messages.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_messages.status IS 'ChatHubMessageStatus enum, eg. "success", "error", "running", "cancelled"';


--
-- Name: COLUMN chat_hub_messages.attachments; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_messages.attachments IS 'File attachments for the message (if any), stored as JSON. Files are stored as base64-encoded data URLs.';


--
-- Name: chat_hub_session_tools; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_hub_session_tools (
    "sessionId" uuid NOT NULL,
    "toolId" uuid NOT NULL
);


ALTER TABLE public.chat_hub_session_tools OWNER TO postgres;

--
-- Name: chat_hub_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_hub_sessions (
    id uuid NOT NULL,
    title character varying(256) NOT NULL,
    "ownerId" uuid NOT NULL,
    "lastMessageAt" timestamp(3) with time zone NOT NULL,
    "credentialId" character varying(36),
    provider character varying(16),
    model character varying(256),
    "workflowId" character varying(36),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "agentId" uuid,
    "agentName" character varying(128),
    type character varying(16) DEFAULT 'production'::character varying NOT NULL,
    CONSTRAINT "CHK_chat_hub_sessions_type" CHECK (((type)::text = ANY ((ARRAY['production'::character varying, 'manual'::character varying])::text[])))
);


ALTER TABLE public.chat_hub_sessions OWNER TO postgres;

--
-- Name: COLUMN chat_hub_sessions.provider; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_sessions.provider IS 'ChatHubProvider enum: "openai", "anthropic", "google", "n8n"';


--
-- Name: COLUMN chat_hub_sessions.model; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_sessions.model IS 'Model name used at the respective Model node, ie. "gpt-4"';


--
-- Name: COLUMN chat_hub_sessions."agentId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_sessions."agentId" IS 'ID of the custom agent (if provider is "custom-agent")';


--
-- Name: COLUMN chat_hub_sessions."agentName"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.chat_hub_sessions."agentName" IS 'Cached name of the custom agent (if provider is "custom-agent")';


--
-- Name: chat_hub_tools; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_hub_tools (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255) NOT NULL,
    "typeVersion" double precision NOT NULL,
    "ownerId" uuid NOT NULL,
    definition json NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.chat_hub_tools OWNER TO postgres;

--
-- Name: credential_dependency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.credential_dependency (
    id integer NOT NULL,
    "credentialId" character varying(36) NOT NULL,
    "dependencyType" character varying(64) NOT NULL,
    "dependencyId" character varying(255) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.credential_dependency OWNER TO postgres;

--
-- Name: credential_dependency_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.credential_dependency ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.credential_dependency_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: credentials_entity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.credentials_entity (
    name character varying(128) NOT NULL,
    data text NOT NULL,
    type character varying(128) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    id character varying(36) NOT NULL,
    "isManaged" boolean DEFAULT false NOT NULL,
    "isGlobal" boolean DEFAULT false NOT NULL,
    "isResolvable" boolean DEFAULT false NOT NULL,
    "resolvableAllowFallback" boolean DEFAULT false NOT NULL,
    "resolverId" character varying(16),
    "usageScope" character varying(16) DEFAULT 'project'::character varying NOT NULL,
    description text,
    "pendingAuthorizationExpiresAt" timestamp(3) with time zone,
    CONSTRAINT "CHK_credentials_entity_usageScope" CHECK ((("usageScope")::text = ANY ((ARRAY['project'::character varying, 'instance'::character varying])::text[])))
);


ALTER TABLE public.credentials_entity OWNER TO postgres;

--
-- Name: COLUMN credentials_entity."usageScope"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.credentials_entity."usageScope" IS 'Where the credential may be consumed: a project-owned feature or an instance-level feature';


--
-- Name: COLUMN credentials_entity.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.credentials_entity.description IS 'User-supplied note on what the credential is for and where it belongs. Set and read through the credentials API';


--
-- Name: COLUMN credentials_entity."pendingAuthorizationExpiresAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.credentials_entity."pendingAuthorizationExpiresAt" IS 'Set on a credential created for an OAuth authorization the user has not completed yet. Cleared when a token is written; rows past this time are deleted by the pending-authorization cleanup task';


--
-- Name: data_table; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.data_table (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    "projectId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.data_table OWNER TO postgres;

--
-- Name: data_table_column; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.data_table_column (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    type character varying(32) NOT NULL,
    index integer NOT NULL,
    "dataTableId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.data_table_column OWNER TO postgres;

--
-- Name: COLUMN data_table_column.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_table_column.type IS 'Expected: string, number, boolean, or date (not enforced as a constraint)';


--
-- Name: COLUMN data_table_column.index; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_table_column.index IS 'Column order, starting from 0 (0 = first column)';


--
-- Name: deployment_key; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deployment_key (
    id character varying(36) NOT NULL,
    type character varying(64) NOT NULL,
    value text NOT NULL,
    algorithm character varying(20),
    status character varying(20) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.deployment_key OWNER TO postgres;

--
-- Name: dynamic_credential_entry; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dynamic_credential_entry (
    credential_id character varying(16) NOT NULL,
    subject_id character varying(2048) NOT NULL,
    resolver_id character varying(16) NOT NULL,
    data text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.dynamic_credential_entry OWNER TO postgres;

--
-- Name: dynamic_credential_resolver; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dynamic_credential_resolver (
    id character varying(16) NOT NULL,
    name character varying(128) NOT NULL,
    type character varying(128) NOT NULL,
    config text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.dynamic_credential_resolver OWNER TO postgres;

--
-- Name: COLUMN dynamic_credential_resolver.config; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dynamic_credential_resolver.config IS 'Encrypted resolver configuration (JSON encrypted as string)';


--
-- Name: dynamic_credential_user_entry; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dynamic_credential_user_entry (
    "credentialId" character varying(16) NOT NULL,
    "userId" uuid NOT NULL,
    "resolverId" character varying(16) NOT NULL,
    data text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.dynamic_credential_user_entry OWNER TO postgres;

--
-- Name: evaluation_collection; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.evaluation_collection (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    description text,
    "workflowId" character varying(36) NOT NULL,
    "evaluationConfigId" character varying(36) NOT NULL,
    "createdById" uuid,
    "insightsCache" json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.evaluation_collection OWNER TO postgres;

--
-- Name: evaluation_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.evaluation_config (
    id character varying(36) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    status character varying(16) DEFAULT 'valid'::character varying NOT NULL,
    "invalidReason" character varying(64),
    "datasetSource" character varying(32) NOT NULL,
    "datasetRef" json NOT NULL,
    "startNodeName" character varying(255) NOT NULL,
    "endNodeName" character varying(255) NOT NULL,
    metrics json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.evaluation_config OWNER TO postgres;

--
-- Name: event_destinations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event_destinations (
    id uuid NOT NULL,
    destination jsonb NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.event_destinations OWNER TO postgres;

--
-- Name: execution_annotation_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.execution_annotation_tags (
    "annotationId" integer NOT NULL,
    "tagId" character varying(24) NOT NULL
);


ALTER TABLE public.execution_annotation_tags OWNER TO postgres;

--
-- Name: execution_annotations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.execution_annotations (
    id integer NOT NULL,
    "executionId" integer NOT NULL,
    vote character varying(6),
    note text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.execution_annotations OWNER TO postgres;

--
-- Name: execution_annotations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.execution_annotations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.execution_annotations_id_seq OWNER TO postgres;

--
-- Name: execution_annotations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.execution_annotations_id_seq OWNED BY public.execution_annotations.id;


--
-- Name: execution_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.execution_data (
    "executionId" integer NOT NULL,
    "workflowData" json NOT NULL,
    data text NOT NULL,
    "workflowVersionId" character varying(36)
);


ALTER TABLE public.execution_data OWNER TO postgres;

--
-- Name: execution_entity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.execution_entity (
    id integer NOT NULL,
    finished boolean NOT NULL,
    mode character varying NOT NULL,
    "retryOf" character varying,
    "retrySuccessId" character varying,
    "startedAt" timestamp(3) with time zone,
    "stoppedAt" timestamp(3) with time zone,
    "waitTill" timestamp(3) with time zone,
    status character varying NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "deletedAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "storedAt" character varying(2) DEFAULT 'db'::character varying NOT NULL,
    "tracingContext" json,
    "deduplicationKey" character varying(255),
    "jsonSizeBytes" bigint DEFAULT 0 NOT NULL,
    "workflowVersionId" character varying(36) DEFAULT NULL::character varying,
    "binaryDataSizeBytes" bigint DEFAULT 0 NOT NULL,
    "usedPrivateCredentials" boolean DEFAULT false NOT NULL,
    CONSTRAINT "CHK_execution_entity_storedAt" CHECK ((("storedAt")::text = ANY ((ARRAY['db'::character varying, 'fs'::character varying, 's3'::character varying, 'az'::character varying])::text[])))
);


ALTER TABLE public.execution_entity OWNER TO postgres;

--
-- Name: COLUMN execution_entity."jsonSizeBytes"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.execution_entity."jsonSizeBytes" IS 'Byte size of the JSON execution data bundle (run data, workflow snapshot, version id); excludes binary data. 0 means unknown.';


--
-- Name: COLUMN execution_entity."workflowVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.execution_entity."workflowVersionId" IS 'Version id of the workflow run by this execution; denormalized from the data bundle.';


--
-- Name: COLUMN execution_entity."binaryDataSizeBytes"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.execution_entity."binaryDataSizeBytes" IS 'Byte size of binary data offloaded to separate storage (db/fs/S3), deduplicated by blob; excludes inline binary counted in jsonSizeBytes. 0 means unknown.';


--
-- Name: COLUMN execution_entity."usedPrivateCredentials"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.execution_entity."usedPrivateCredentials" IS 'Whether this execution ran with at least one dynamically-resolved private credential.';


--
-- Name: execution_entity_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.execution_entity_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.execution_entity_id_seq OWNER TO postgres;

--
-- Name: execution_entity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.execution_entity_id_seq OWNED BY public.execution_entity.id;


--
-- Name: execution_metadata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.execution_metadata (
    id integer NOT NULL,
    "executionId" integer NOT NULL,
    key character varying(255) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.execution_metadata OWNER TO postgres;

--
-- Name: execution_metadata_temp_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.execution_metadata_temp_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.execution_metadata_temp_id_seq OWNER TO postgres;

--
-- Name: execution_metadata_temp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.execution_metadata_temp_id_seq OWNED BY public.execution_metadata.id;


--
-- Name: folder; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.folder (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    "parentFolderId" character varying(36),
    "projectId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.folder OWNER TO postgres;

--
-- Name: folder_tag; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.folder_tag (
    "folderId" character varying(36) NOT NULL,
    "tagId" character varying(36) NOT NULL
);


ALTER TABLE public.folder_tag OWNER TO postgres;

--
-- Name: insights_by_period; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insights_by_period (
    id integer NOT NULL,
    "metaId" integer NOT NULL,
    type integer NOT NULL,
    value bigint NOT NULL,
    "periodUnit" integer NOT NULL,
    "periodStart" timestamp(0) with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.insights_by_period OWNER TO postgres;

--
-- Name: COLUMN insights_by_period.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.insights_by_period.type IS '0: time_saved_minutes, 1: runtime_milliseconds, 2: success, 3: failure';


--
-- Name: COLUMN insights_by_period."periodUnit"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.insights_by_period."periodUnit" IS '0: hour, 1: day, 2: week';


--
-- Name: insights_by_period_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.insights_by_period ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.insights_by_period_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: insights_metadata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insights_metadata (
    "metaId" integer NOT NULL,
    "workflowId" character varying(36),
    "projectId" character varying(36),
    "workflowName" character varying(128) NOT NULL,
    "projectName" character varying(255) NOT NULL
);


ALTER TABLE public.insights_metadata OWNER TO postgres;

--
-- Name: insights_metadata_metaId_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.insights_metadata ALTER COLUMN "metaId" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public."insights_metadata_metaId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: insights_raw; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.insights_raw (
    id integer NOT NULL,
    "metaId" integer NOT NULL,
    type integer NOT NULL,
    value bigint NOT NULL,
    "timestamp" timestamp(0) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.insights_raw OWNER TO postgres;

--
-- Name: COLUMN insights_raw.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.insights_raw.type IS '0: time_saved_minutes, 1: runtime_milliseconds, 2: success, 3: failure';


--
-- Name: insights_raw_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.insights_raw ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.insights_raw_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: installed_nodes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.installed_nodes (
    name character varying(200) NOT NULL,
    type character varying(200) NOT NULL,
    "latestVersion" double precision DEFAULT 1 NOT NULL,
    package character varying(241) NOT NULL
);


ALTER TABLE public.installed_nodes OWNER TO postgres;

--
-- Name: installed_packages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.installed_packages (
    "packageName" character varying(214) NOT NULL,
    "installedVersion" character varying(50) NOT NULL,
    "authorName" character varying(70),
    "authorEmail" character varying(70),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.installed_packages OWNER TO postgres;

--
-- Name: instance_ai_checkpoints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_checkpoints (
    key character varying(255) NOT NULL,
    "runId" character varying(255),
    "threadId" uuid NOT NULL,
    "resourceId" character varying(255),
    state json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "expiredAt" timestamp(3) with time zone,
    "hostRunId" character varying(64),
    CONSTRAINT instance_ai_checkpoints_state_tombstone_check CHECK (((("expiredAt" IS NOT NULL) AND (state IS NULL)) OR ("expiredAt" IS NULL)))
);


ALTER TABLE public.instance_ai_checkpoints OWNER TO postgres;

--
-- Name: COLUMN instance_ai_checkpoints.key; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints.key IS 'Opaque checkpoint key from the agent runtime.';


--
-- Name: COLUMN instance_ai_checkpoints."runId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints."runId" IS 'Run ID parsed from the checkpoint key when available.';


--
-- Name: COLUMN instance_ai_checkpoints."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints."threadId" IS 'Instance AI thread that owns the checkpoint.';


--
-- Name: COLUMN instance_ai_checkpoints."resourceId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints."resourceId" IS 'Resource ID recorded by the agent runtime.';


--
-- Name: COLUMN instance_ai_checkpoints.state; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints.state IS 'Serializable agent state snapshot stored as JSON.';


--
-- Name: COLUMN instance_ai_checkpoints."expiredAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints."expiredAt" IS 'Soft-delete timestamp: null means live; non-null marks the row as a tombstone.';


--
-- Name: COLUMN instance_ai_checkpoints."hostRunId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_checkpoints."hostRunId" IS 'Host (Instance AI) run id; distinct from the agent-SDK runId parsed from the checkpoint key.';


--
-- Name: instance_ai_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_events (
    "threadId" uuid NOT NULL,
    seq integer NOT NULL,
    "runId" character varying(64) NOT NULL,
    type character varying(64) NOT NULL,
    payload text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_events OWNER TO postgres;

--
-- Name: COLUMN instance_ai_events.seq; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_events.seq IS 'Per-thread monotonic sequence — the SSE replay cursor';


--
-- Name: COLUMN instance_ai_events."runId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_events."runId" IS 'Run that emitted the event — opaque ID from the agent runtime';


--
-- Name: COLUMN instance_ai_events.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_events.type IS 'Event type discriminator, duplicated out of the payload';


--
-- Name: COLUMN instance_ai_events.payload; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_events.payload IS 'JSON of the canonical InstanceAiEvent';


--
-- Name: instance_ai_iteration_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_iteration_logs (
    id character varying(36) NOT NULL,
    "threadId" uuid NOT NULL,
    "taskKey" character varying NOT NULL,
    entry text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_iteration_logs OWNER TO postgres;

--
-- Name: instance_ai_mcp_registry_connections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_mcp_registry_connections (
    id uuid NOT NULL,
    "credentialId" character varying(36) NOT NULL,
    "serverSlug" character varying(255) NOT NULL,
    "toolFilter" json,
    "userId" uuid NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_mcp_registry_connections OWNER TO postgres;

--
-- Name: COLUMN instance_ai_mcp_registry_connections."toolFilter"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_mcp_registry_connections."toolFilter" IS 'Optional MCP tool filter per registry connection: { mode: "allow" | "exclude", tools: string[] }';


--
-- Name: instance_ai_messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_messages (
    id character varying(36) NOT NULL,
    "threadId" uuid NOT NULL,
    content text NOT NULL,
    role character varying(16) NOT NULL,
    type character varying(32),
    "resourceId" character varying(255),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_messages OWNER TO postgres;

--
-- Name: instance_ai_observation_cursors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_observation_cursors (
    "observationScopeId" uuid NOT NULL,
    "lastObservedMessageId" character varying(36) NOT NULL,
    "lastObservedAt" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_observation_cursors OWNER TO postgres;

--
-- Name: COLUMN instance_ai_observation_cursors."observationScopeId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_observation_cursors."observationScopeId" IS 'instance_ai_threads.id source stream checkpointed by this cursor';


--
-- Name: instance_ai_observation_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_observation_locks (
    "observationScopeId" uuid NOT NULL,
    "taskKind" character varying(20) NOT NULL,
    "holderId" character varying(64) NOT NULL,
    "heldUntil" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_instance_ai_observation_locks_taskKind" CHECK ((("taskKind")::text = ANY ((ARRAY['observer'::character varying, 'reflector'::character varying])::text[])))
);


ALTER TABLE public.instance_ai_observation_locks OWNER TO postgres;

--
-- Name: COLUMN instance_ai_observation_locks."observationScopeId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_observation_locks."observationScopeId" IS 'instance_ai_threads.id source stream locked for observation tasks';


--
-- Name: COLUMN instance_ai_observation_locks."holderId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_observation_locks."holderId" IS 'Ephemeral background-task lock owner token, not a user ID';


--
-- Name: instance_ai_observational_memory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_observational_memory (
    id character varying(36) NOT NULL,
    "lookupKey" character varying(255) NOT NULL,
    scope character varying(16) NOT NULL,
    "threadId" uuid,
    "resourceId" character varying(255) NOT NULL,
    "activeObservations" text DEFAULT ''::text NOT NULL,
    "originType" character varying(32) NOT NULL,
    config text NOT NULL,
    "generationCount" integer DEFAULT 0 NOT NULL,
    "lastObservedAt" timestamp(3) with time zone,
    "pendingMessageTokens" integer DEFAULT 0 NOT NULL,
    "totalTokensObserved" integer DEFAULT 0 NOT NULL,
    "observationTokenCount" integer DEFAULT 0 NOT NULL,
    "isObserving" boolean DEFAULT false NOT NULL,
    "isReflecting" boolean DEFAULT false NOT NULL,
    "observedMessageIds" json,
    "observedTimezone" character varying,
    "bufferedObservations" text,
    "bufferedObservationTokens" integer,
    "bufferedMessageIds" json,
    "bufferedReflection" text,
    "bufferedReflectionTokens" integer,
    "bufferedReflectionInputTokens" integer,
    "reflectedObservationLineCount" integer,
    "bufferedObservationChunks" json,
    "isBufferingObservation" boolean DEFAULT false NOT NULL,
    "isBufferingReflection" boolean DEFAULT false NOT NULL,
    "lastBufferedAtTokens" integer DEFAULT 0 NOT NULL,
    "lastBufferedAtTime" timestamp(3) with time zone,
    metadata json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_observational_memory OWNER TO postgres;

--
-- Name: instance_ai_observations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_observations (
    id character varying(36) NOT NULL,
    "observationScopeId" uuid NOT NULL,
    marker character varying(16) NOT NULL,
    text text NOT NULL,
    "parentId" character varying(36),
    "tokenCount" integer DEFAULT 0 NOT NULL,
    status character varying(16) NOT NULL,
    "supersededBy" character varying(36),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_instance_ai_observations_marker" CHECK (((marker)::text = ANY ((ARRAY['critical'::character varying, 'important'::character varying, 'info'::character varying, 'completion'::character varying])::text[]))),
    CONSTRAINT "CHK_instance_ai_observations_status" CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'superseded'::character varying, 'dropped'::character varying])::text[])))
);


ALTER TABLE public.instance_ai_observations OWNER TO postgres;

--
-- Name: COLUMN instance_ai_observations.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_observations.id IS 'Application-generated n8n string ID, not a database UUID';


--
-- Name: COLUMN instance_ai_observations."observationScopeId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_observations."observationScopeId" IS 'instance_ai_threads.id source stream for this observation log';


--
-- Name: instance_ai_pending_confirmations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_pending_confirmations (
    "requestId" character varying(36) NOT NULL,
    "threadId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    kind character varying(16) NOT NULL,
    "runId" character varying(36) NOT NULL,
    "toolCallId" character varying(64),
    "messageGroupId" character varying(36),
    "checkpointKey" character varying(255),
    "checkpointTaskId" character varying(36),
    "expiresAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_instance_ai_pending_confirmations_kind" CHECK (((kind)::text = ANY ((ARRAY['suspended'::character varying, 'inline'::character varying])::text[])))
);


ALTER TABLE public.instance_ai_pending_confirmations OWNER TO postgres;

--
-- Name: COLUMN instance_ai_pending_confirmations."requestId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."requestId" IS 'HITL confirmation request identifier.';


--
-- Name: COLUMN instance_ai_pending_confirmations."threadId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."threadId" IS 'Instance AI thread that owns the confirmation.';


--
-- Name: COLUMN instance_ai_pending_confirmations."userId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."userId" IS 'User who is expected to confirm or cancel.';


--
-- Name: COLUMN instance_ai_pending_confirmations.kind; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations.kind IS '''suspended'' (resumable from checkpoint) or ''inline'' (orchestrator-held Promise).';


--
-- Name: COLUMN instance_ai_pending_confirmations."runId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."runId" IS 'External run ID; reused on resume for SSE correlation.';


--
-- Name: COLUMN instance_ai_pending_confirmations."toolCallId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."toolCallId" IS 'Suspended tool call awaiting confirmation.';


--
-- Name: COLUMN instance_ai_pending_confirmations."messageGroupId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."messageGroupId" IS 'SSE event correlation group.';


--
-- Name: COLUMN instance_ai_pending_confirmations."checkpointKey"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."checkpointKey" IS 'FK to instance_ai_checkpoints.key; also the SDK runId used to resume.';


--
-- Name: COLUMN instance_ai_pending_confirmations."checkpointTaskId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."checkpointTaskId" IS 'Set when the suspended run was a planned-task checkpoint follow-up.';


--
-- Name: COLUMN instance_ai_pending_confirmations."expiresAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_pending_confirmations."expiresAt" IS 'TTL for the leader-only sweep; null disables auto-expiry.';


--
-- Name: instance_ai_resources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_resources (
    id character varying(255) NOT NULL,
    "workingMemory" text,
    metadata json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_resources OWNER TO postgres;

--
-- Name: instance_ai_thread_grants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_thread_grants (
    "threadId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    "grantKey" character varying(512) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_thread_grants OWNER TO postgres;

--
-- Name: COLUMN instance_ai_thread_grants."grantKey"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_thread_grants."grantKey" IS 'Namespaced "always allow" grant the user approved for the thread, e.g. "executions:run:<workflowId>". Wide enough to hold a namespace prefix plus a resource identifier.';


--
-- Name: instance_ai_thread_tabs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_thread_tabs (
    "threadId" uuid NOT NULL,
    "userId" uuid NOT NULL,
    state json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_thread_tabs OWNER TO postgres;

--
-- Name: COLUMN instance_ai_thread_tabs.state; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_thread_tabs.state IS 'Tabs the user has open in the thread: { tabs, closedTabs, activeTab, previewOpen }. "tabs" is in display order. "closedTabs" holds closed artifacts so they do not reopen. "previewOpen" tells if the preview panel is open.';


--
-- Name: instance_ai_threads; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_threads (
    id uuid NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    title text DEFAULT ''::text NOT NULL,
    metadata json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "projectId" character varying(36) NOT NULL
);


ALTER TABLE public.instance_ai_threads OWNER TO postgres;

--
-- Name: COLUMN instance_ai_threads."projectId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_ai_threads."projectId" IS 'Project this thread is scoped to';


--
-- Name: instance_ai_workflow_snapshots; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_ai_workflow_snapshots (
    "runId" character varying(36) NOT NULL,
    "workflowName" character varying(255) NOT NULL,
    "resourceId" character varying(255),
    status character varying,
    snapshot text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_ai_workflow_snapshots OWNER TO postgres;

--
-- Name: instance_credential_assignment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_credential_assignment (
    "credentialUseId" character varying(128) NOT NULL,
    "credentialId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_credential_assignment OWNER TO postgres;

--
-- Name: COLUMN instance_credential_assignment."credentialUseId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_credential_assignment."credentialUseId" IS 'Stable credential use registered with the instance credential broker';


--
-- Name: COLUMN instance_credential_assignment."credentialId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_credential_assignment."credentialId" IS 'Credential assigned to the registered use; repositories enforce instance usage scope';


--
-- Name: instance_monitoring_report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_monitoring_report (
    id uuid NOT NULL,
    "dataPoints" json NOT NULL,
    status character varying(64) DEFAULT 'pending'::character varying NOT NULL,
    "deliveredAt" timestamp(3) with time zone,
    attempts integer DEFAULT 0 NOT NULL,
    "lastAttemptAt" timestamp(3) with time zone,
    "lastError" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "reportDate" character varying(10),
    CONSTRAINT "CHK_instance_monitoring_report_status" CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'delivered'::character varying, 'skipped_after_max_retries'::character varying])::text[])))
);


ALTER TABLE public.instance_monitoring_report OWNER TO postgres;

--
-- Name: COLUMN instance_monitoring_report.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report.id IS 'UUID; travels with the payload as its `batchId`.';


--
-- Name: COLUMN instance_monitoring_report."dataPoints"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report."dataPoints" IS 'The data point array exactly as sent to the receiver.';


--
-- Name: COLUMN instance_monitoring_report.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report.status IS 'Skipped means the instance stopped trying that day, not that the numbers were lost: only a delivered report crosses a day off, so a skipped day is covered by the next report.';


--
-- Name: COLUMN instance_monitoring_report."deliveredAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report."deliveredAt" IS 'When the receiver accepted the report; NULL while undelivered.';


--
-- Name: COLUMN instance_monitoring_report.attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report.attempts IS 'Delivery attempts made so far, successful or not. Three ends the report.';


--
-- Name: COLUMN instance_monitoring_report."lastAttemptAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report."lastAttemptAt" IS 'When the last attempt finished; NULL before the first. Paces retries across a restart.';


--
-- Name: COLUMN instance_monitoring_report."lastError"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report."lastError" IS 'Message of the most recent delivery failure.';


--
-- Name: COLUMN instance_monitoring_report."reportDate"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.instance_monitoring_report."reportDate" IS 'UTC day the report was created on, as YYYY-MM-DD. Unique, so one report is created a day. Not the days the report covers. NULL only on a legacy row that shared its day with an earlier one.';


--
-- Name: instance_version_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instance_version_history (
    id integer NOT NULL,
    major integer NOT NULL,
    minor integer NOT NULL,
    patch integer NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.instance_version_history OWNER TO postgres;

--
-- Name: instance_version_history_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.instance_version_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.instance_version_history_id_seq OWNER TO postgres;

--
-- Name: instance_version_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.instance_version_history_id_seq OWNED BY public.instance_version_history.id;


--
-- Name: invalid_auth_token; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.invalid_auth_token (
    token character varying(512) NOT NULL,
    "expiresAt" timestamp(3) with time zone NOT NULL
);


ALTER TABLE public.invalid_auth_token OWNER TO postgres;

--
-- Name: mcp_registry_server; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mcp_registry_server (
    slug character varying(255) NOT NULL,
    status character varying(50) NOT NULL,
    version character varying(50) NOT NULL,
    "registryUpdatedAt" timestamp(3) without time zone NOT NULL,
    data json DEFAULT '{}'::json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_tmp_mcp_registry_server_status" CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'deprecated'::character varying])::text[])))
);


ALTER TABLE public.mcp_registry_server OWNER TO postgres;

--
-- Name: COLUMN mcp_registry_server.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.mcp_registry_server.status IS 'Server status in the MCP registry. Deprecated servers are not surfaced to users.';


--
-- Name: COLUMN mcp_registry_server.data; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.mcp_registry_server.data IS 'JSON object containing server metadata (icons, remotes, tools, etc.)';


--
-- Name: migration_finding; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migration_finding (
    id integer NOT NULL,
    "targetVersion" character varying(16) NOT NULL,
    "ruleId" character varying(128) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    status character varying(32) DEFAULT 'open'::character varying NOT NULL,
    note text,
    "notifiedAt" timestamp(3) with time zone,
    "statusChangedAt" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_migration_finding_status" CHECK (((status)::text = ANY ((ARRAY['open'::character varying, 'notified'::character varying, 'fixed'::character varying, 'fixed_unpublished'::character varying, 'wont_fix'::character varying])::text[]))),
    CONSTRAINT "CHK_migration_finding_targetVersion" CHECK ((("targetVersion")::text = ANY ((ARRAY['v2'::character varying, 'v3'::character varying])::text[])))
);


ALTER TABLE public.migration_finding OWNER TO postgres;

--
-- Name: COLUMN migration_finding."targetVersion"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding."targetVersion" IS 'BreakingChangeVersion enum: the n8n major version the finding applies to.';


--
-- Name: COLUMN migration_finding."ruleId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding."ruleId" IS 'Id of the breaking-change rule that produced the finding.';


--
-- Name: COLUMN migration_finding.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding.status IS 'MigrationFindingStatus enum: "open", "notified", "fixed", "fixed_unpublished", "wont_fix".';


--
-- Name: COLUMN migration_finding.note; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding.note IS 'Free-text triage note set by a user.';


--
-- Name: COLUMN migration_finding."notifiedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding."notifiedAt" IS 'When the workflow owner was last notified. NULL when never notified.';


--
-- Name: COLUMN migration_finding."statusChangedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding."statusChangedAt" IS 'When `status` last changed. Set on insert.';


--
-- Name: migration_finding_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.migration_finding ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.migration_finding_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: migration_finding_sync; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migration_finding_sync (
    "targetVersion" character varying(16) NOT NULL,
    "syncedAt" timestamp(3) with time zone NOT NULL,
    "ruleSetFingerprint" character varying(128) NOT NULL,
    CONSTRAINT "CHK_migration_finding_sync_targetVersion" CHECK ((("targetVersion")::text = ANY ((ARRAY['v2'::character varying, 'v3'::character varying])::text[])))
);


ALTER TABLE public.migration_finding_sync OWNER TO postgres;

--
-- Name: COLUMN migration_finding_sync."targetVersion"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding_sync."targetVersion" IS 'BreakingChangeVersion enum: one sync record per target version.';


--
-- Name: COLUMN migration_finding_sync."syncedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding_sync."syncedAt" IS 'When the last scan for this target version wrote to migration_finding.';


--
-- Name: COLUMN migration_finding_sync."ruleSetFingerprint"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.migration_finding_sync."ruleSetFingerprint" IS 'Hash of the rule ids active during the last scan. A change triggers a full re-scan.';


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    "timestamp" bigint NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: oauth_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.oauth_access_tokens (
    token character varying NOT NULL,
    "clientId" character varying NOT NULL,
    "userId" uuid NOT NULL
);


ALTER TABLE public.oauth_access_tokens OWNER TO postgres;

--
-- Name: oauth_authorization_codes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.oauth_authorization_codes (
    code character varying(255) NOT NULL,
    "clientId" character varying NOT NULL,
    "userId" uuid NOT NULL,
    "redirectUri" character varying NOT NULL,
    "codeChallenge" character varying NOT NULL,
    "codeChallengeMethod" character varying(255) NOT NULL,
    "expiresAt" bigint NOT NULL,
    state character varying,
    used boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    resource character varying,
    scope json DEFAULT '["tool:listWorkflows","tool:getWorkflowDetails"]'::json NOT NULL
);


ALTER TABLE public.oauth_authorization_codes OWNER TO postgres;

--
-- Name: COLUMN oauth_authorization_codes."expiresAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_authorization_codes."expiresAt" IS 'Unix timestamp in milliseconds';


--
-- Name: COLUMN oauth_authorization_codes.resource; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_authorization_codes.resource IS 'RFC 8707 resource indicator URI (e.g. https://n8n.example.com/mcp-server/http). NULL = legacy flow predating resource indicator support; defaults to the instance canonical MCP resource URL.';


--
-- Name: COLUMN oauth_authorization_codes.scope; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_authorization_codes.scope IS 'OAuth scopes granted for this authorization code';


--
-- Name: oauth_clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.oauth_clients (
    id character varying NOT NULL,
    name character varying(255) NOT NULL,
    "redirectUris" json NOT NULL,
    "grantTypes" json NOT NULL,
    "clientSecret" character varying(255),
    "clientSecretExpiresAt" bigint,
    "tokenEndpointAuthMethod" character varying(255) DEFAULT 'none'::character varying NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "isFirstParty" boolean DEFAULT false NOT NULL
);


ALTER TABLE public.oauth_clients OWNER TO postgres;

--
-- Name: COLUMN oauth_clients."tokenEndpointAuthMethod"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_clients."tokenEndpointAuthMethod" IS 'Possible values: none, client_secret_basic or client_secret_post';


--
-- Name: oauth_refresh_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.oauth_refresh_tokens (
    token character varying(255) NOT NULL,
    "clientId" character varying NOT NULL,
    "userId" uuid NOT NULL,
    "expiresAt" bigint NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    scope json DEFAULT '["tool:listWorkflows","tool:getWorkflowDetails"]'::json NOT NULL,
    resource character varying NOT NULL
);


ALTER TABLE public.oauth_refresh_tokens OWNER TO postgres;

--
-- Name: COLUMN oauth_refresh_tokens."expiresAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_refresh_tokens."expiresAt" IS 'Unix timestamp in milliseconds';


--
-- Name: COLUMN oauth_refresh_tokens.scope; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_refresh_tokens.scope IS 'OAuth scopes granted for this refresh token';


--
-- Name: COLUMN oauth_refresh_tokens.resource; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_refresh_tokens.resource IS 'RFC 8707 resource indicator the grant was approved for (e.g. https://n8n.example.com/mcp-server/http); the audience of every access token minted from this refresh token.';


--
-- Name: oauth_user_consents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.oauth_user_consents (
    id integer NOT NULL,
    "userId" uuid NOT NULL,
    "clientId" character varying NOT NULL,
    "grantedAt" bigint NOT NULL,
    scope json NOT NULL
);


ALTER TABLE public.oauth_user_consents OWNER TO postgres;

--
-- Name: COLUMN oauth_user_consents."grantedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_user_consents."grantedAt" IS 'Unix timestamp in milliseconds';


--
-- Name: COLUMN oauth_user_consents.scope; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.oauth_user_consents.scope IS 'OAuth scopes granted on the consent screen';


--
-- Name: oauth_user_consents_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.oauth_user_consents ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.oauth_user_consents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: poller_state; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.poller_state (
    "workflowId" character varying(36) NOT NULL,
    "nodeId" character varying(36) NOT NULL,
    cursor json DEFAULT '{}'::json NOT NULL,
    "consecutiveErrors" integer DEFAULT 0 NOT NULL,
    "backoffUntil" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.poller_state OWNER TO postgres;

--
-- Name: COLUMN poller_state.cursor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.poller_state.cursor IS 'How far the poll node has consumed its source, in whatever shape that node uses.';


--
-- Name: COLUMN poller_state."consecutiveErrors"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.poller_state."consecutiveErrors" IS 'Polls that have failed since the last successful one.';


--
-- Name: COLUMN poller_state."backoffUntil"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.poller_state."backoffUntil" IS 'Time before which no poll is attempted; NULL when not backing off.';


--
-- Name: processed_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.processed_data (
    "workflowId" character varying(36) NOT NULL,
    context character varying(255) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.processed_data OWNER TO postgres;

--
-- Name: project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    icon json,
    description character varying(512),
    "creatorId" uuid,
    "customTelemetryTags" json DEFAULT '[]'::json NOT NULL
);


ALTER TABLE public.project OWNER TO postgres;

--
-- Name: COLUMN project."creatorId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.project."creatorId" IS 'ID of the user who created the project';


--
-- Name: project_pool_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_pool_settings (
    "projectId" character varying(36) NOT NULL,
    "defaultPool" character varying(63),
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.project_pool_settings OWNER TO postgres;

--
-- Name: project_relation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_relation (
    "projectId" character varying(36) NOT NULL,
    "userId" uuid NOT NULL,
    role character varying NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.project_relation OWNER TO postgres;

--
-- Name: project_secrets_provider_access; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_secrets_provider_access (
    "secretsProviderConnectionId" integer NOT NULL,
    "projectId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    role character varying(128) DEFAULT 'secretsProviderConnection:user'::character varying NOT NULL,
    CONSTRAINT "CHK_project_secrets_provider_access_role" CHECK (((role)::text = ANY ((ARRAY['secretsProviderConnection:owner'::character varying, 'secretsProviderConnection:user'::character varying])::text[])))
);


ALTER TABLE public.project_secrets_provider_access OWNER TO postgres;

--
-- Name: promotion_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotion_config (
    id character varying(36) NOT NULL,
    "connectionId" character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    direction character varying(16) NOT NULL,
    settings json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_promotion_config_direction" CHECK (((direction)::text = ANY ((ARRAY['apply'::character varying, 'promote'::character varying])::text[])))
);


ALTER TABLE public.promotion_config OWNER TO postgres;

--
-- Name: COLUMN promotion_config.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_config.id IS 'Also the name of the local checkout directory.';


--
-- Name: COLUMN promotion_config.direction; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_config.direction IS 'PromotionDirection enum: "apply", "promote". Cannot change after creation.';


--
-- Name: COLUMN promotion_config.settings; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_config.settings IS 'Branch settings for this direction, with their own schemaVersion. Validated in code.';


--
-- Name: promotion_connection; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotion_connection (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    "providerId" character varying(36) NOT NULL,
    scope character varying(16) NOT NULL,
    target json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_promotion_connection_scope" CHECK (((scope)::text = ANY ((ARRAY['instance'::character varying, 'projects'::character varying])::text[])))
);


ALTER TABLE public.promotion_connection OWNER TO postgres;

--
-- Name: COLUMN promotion_connection."providerId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_connection."providerId" IS 'The provider whose credentials this connection uses.';


--
-- Name: COLUMN promotion_connection.scope; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_connection.scope IS 'PromotionConnectionScope enum: "instance", "projects". Cannot change after creation.';


--
-- Name: COLUMN promotion_connection.target; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_connection.target IS 'Where to push and pull, with its own schemaVersion. Plain Git stores the full remote URL.';


--
-- Name: promotion_connection_project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotion_connection_project (
    "projectId" character varying(36) NOT NULL,
    "connectionId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.promotion_connection_project OWNER TO postgres;

--
-- Name: promotion_provider; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotion_provider (
    id character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    type character varying(32) NOT NULL,
    "authType" character varying(32) NOT NULL,
    config json NOT NULL,
    auth text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_promotion_provider_authType" CHECK ((("authType")::text = ANY ((ARRAY['ssh-key'::character varying, 'token'::character varying])::text[]))),
    CONSTRAINT "CHK_promotion_provider_type" CHECK (((type)::text = 'git'::text))
);


ALTER TABLE public.promotion_provider OWNER TO postgres;

--
-- Name: COLUMN promotion_provider.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_provider.type IS 'PromotionProviderType enum: "git"';


--
-- Name: COLUMN promotion_provider."authType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_provider."authType" IS 'PromotionProviderAuthType enum: "ssh-key", "token". "token" is an HTTP(S) username and password.';


--
-- Name: COLUMN promotion_provider.config; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_provider.config IS 'Non-secret provider settings, with their own schemaVersion. Validated in code.';


--
-- Name: COLUMN promotion_provider.auth; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.promotion_provider.auth IS 'Encrypted credentials. Never sent to a client.';


--
-- Name: role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role (
    slug character varying(128) NOT NULL,
    "displayName" text,
    description text,
    "roleType" text,
    "systemRole" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.role OWNER TO postgres;

--
-- Name: COLUMN role.slug; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role.slug IS 'Unique identifier of the role for example: "global:owner"';


--
-- Name: COLUMN role."displayName"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role."displayName" IS 'Name used to display in the UI';


--
-- Name: COLUMN role.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role.description IS 'Text describing the scope in more detail of users';


--
-- Name: COLUMN role."roleType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role."roleType" IS 'Type of the role, e.g., global, project, or workflow';


--
-- Name: COLUMN role."systemRole"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role."systemRole" IS 'Indicates if the role is managed by the system and cannot be edited';


--
-- Name: role_mapping_rule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_mapping_rule (
    id character varying(16) NOT NULL,
    expression text NOT NULL,
    role character varying(128) NOT NULL,
    type character varying(64) NOT NULL,
    "order" integer NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.role_mapping_rule OWNER TO postgres;

--
-- Name: COLUMN role_mapping_rule.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role_mapping_rule.type IS 'Expected values: ''instance'' (maps to a global role) or ''project'' (maps to a project role; projects linked via role_mapping_rule_project).';


--
-- Name: role_mapping_rule_project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_mapping_rule_project (
    "roleMappingRuleId" character varying(16) NOT NULL,
    "projectId" character varying(36) NOT NULL
);


ALTER TABLE public.role_mapping_rule_project OWNER TO postgres;

--
-- Name: role_scope; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_scope (
    "roleSlug" character varying(128) NOT NULL,
    "scopeSlug" character varying(128) NOT NULL
);


ALTER TABLE public.role_scope OWNER TO postgres;

--
-- Name: scheduled_job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.scheduled_job (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    "taskType" character varying(128) NOT NULL,
    payload json DEFAULT '{}'::json NOT NULL,
    kind character varying(16) NOT NULL,
    "cronExpression" character varying(255),
    timezone character varying(64),
    "intervalSeconds" integer,
    "fireAt" timestamp(3) with time zone,
    enabled boolean DEFAULT true NOT NULL,
    "nextRunAt" timestamp(3) with time zone,
    "lastFiredAt" timestamp(3) with time zone,
    "maxAttempts" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "recurrenceUnit" character varying(16),
    "recurrenceSize" integer,
    "misfirePolicy" character varying(16) DEFAULT 'coalesce'::character varying NOT NULL,
    "misfireGraceSeconds" integer DEFAULT 60 NOT NULL,
    "ownerType" character varying(32) NOT NULL,
    "ownerId" character varying(255) NOT NULL,
    "ownerMemberId" character varying(36),
    "orphanedAt" timestamp(3) with time zone,
    "concurrencyLimit" integer,
    CONSTRAINT "CHK_scheduled_job_concurrencyLimit" CHECK ((("concurrencyLimit" IS NULL) OR (("concurrencyLimit" >= 1) AND ("concurrencyLimit" <= 2147483647)))),
    CONSTRAINT "CHK_scheduled_job_cron_expression" CHECK ((((kind)::text <> 'cron'::text) OR ("cronExpression" IS NOT NULL))),
    CONSTRAINT "CHK_scheduled_job_fire_at" CHECK ((((kind)::text <> 'one_off'::text) OR ("fireAt" IS NOT NULL))),
    CONSTRAINT "CHK_scheduled_job_interval_seconds" CHECK ((((kind)::text <> 'interval'::text) OR ("intervalSeconds" IS NOT NULL))),
    CONSTRAINT "CHK_scheduled_job_kind" CHECK (((kind)::text = ANY ((ARRAY['cron'::character varying, 'interval'::character varying, 'one_off'::character varying, 'recurring_cron'::character varying])::text[]))),
    CONSTRAINT "CHK_scheduled_job_misfireGraceSeconds" CHECK (("misfireGraceSeconds" > 0)),
    CONSTRAINT "CHK_scheduled_job_misfirePolicy" CHECK ((("misfirePolicy")::text = ANY ((ARRAY['coalesce'::character varying, 'skip'::character varying, 'coalesce_owner'::character varying])::text[]))),
    CONSTRAINT "CHK_scheduled_job_recurrence_size" CHECK (("recurrenceSize" >= 2)),
    CONSTRAINT "CHK_scheduled_job_recurrence_unit" CHECK ((("recurrenceUnit")::text = ANY ((ARRAY['hours'::character varying, 'days'::character varying, 'weeks'::character varying, 'months'::character varying])::text[]))),
    CONSTRAINT "CHK_scheduled_job_recurring_cron" CHECK ((((kind)::text <> 'recurring_cron'::text) OR (("cronExpression" IS NOT NULL) AND ("recurrenceUnit" IS NOT NULL) AND ("recurrenceSize" IS NOT NULL))))
);


ALTER TABLE public.scheduled_job OWNER TO postgres;

--
-- Name: COLUMN scheduled_job.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job.name IS 'Human-readable job name. A well-known scheduler key for system jobs; generated for workflow trigger jobs.';


--
-- Name: COLUMN scheduled_job."taskType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."taskType" IS 'Selects which registered handler runs the task.';


--
-- Name: COLUMN scheduled_job.payload; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job.payload IS 'Input passed to the task handler when an occurrence runs.';


--
-- Name: COLUMN scheduled_job.kind; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job.kind IS 'Recurrence kind; selects which of the schedule columns below apply.';


--
-- Name: COLUMN scheduled_job."cronExpression"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."cronExpression" IS 'Cron expression. For kind ''cron'' it is the schedule; for ''recurring_cron'' it lists the candidate run times that the every-N-periods filter then keeps every Nth of.';


--
-- Name: COLUMN scheduled_job.timezone; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job.timezone IS 'IANA timezone the cron expression is evaluated in; NULL uses the instance default.';


--
-- Name: COLUMN scheduled_job."intervalSeconds"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."intervalSeconds" IS 'Gap between fires in seconds; set only when kind is ''interval''.';


--
-- Name: COLUMN scheduled_job."fireAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."fireAt" IS 'Absolute time the job fires once; set only when kind is ''one_off''.';


--
-- Name: COLUMN scheduled_job.enabled; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job.enabled IS 'Whether the scheduler considers this job for firing.';


--
-- Name: COLUMN scheduled_job."nextRunAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."nextRunAt" IS 'Next time an occurrence is due; the scheduler sweep reads this to find work. NULL once disabled or a one-off has fired.';


--
-- Name: COLUMN scheduled_job."lastFiredAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."lastFiredAt" IS 'Last time an occurrence was materialized; used to recompute nextRunAt.';


--
-- Name: COLUMN scheduled_job."maxAttempts"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."maxAttempts" IS 'Retry ceiling copied onto each occurrence this job materializes.';


--
-- Name: COLUMN scheduled_job."recurrenceUnit"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."recurrenceUnit" IS 'Calendar period counted by a recurring_cron schedule''s every-N-periods filter (hours, days, weeks, months). Set only when kind is ''recurring_cron''.';


--
-- Name: COLUMN scheduled_job."recurrenceSize"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."recurrenceSize" IS 'The N in a recurring_cron schedule''s every-N-periods filter, e.g. 3 for every 3 weeks; at least 2. Set only when kind is ''recurring_cron''.';


--
-- Name: COLUMN scheduled_job."misfirePolicy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."misfirePolicy" IS 'What to do with occurrences that came due while nothing ran them: ''coalesce'' records a single late run per job, ''coalesce_owner'' a single one across every job the same owner scheduled, ''skip'' records none.';


--
-- Name: COLUMN scheduled_job."misfireGraceSeconds"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."misfireGraceSeconds" IS 'How late an occurrence may be before the misfire policy applies to it; an ordinary restart stays inside it.';


--
-- Name: COLUMN scheduled_job."ownerType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."ownerType" IS 'What kind of thing owns this job, e.g. ''workflow'' or ''system-task''. Not an enum: the scheduler only compares it, so a new owner kind needs no schema change.';


--
-- Name: COLUMN scheduled_job."ownerId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."ownerId" IS 'Which owner of that kind: a workflow id, a system task name, an agent id. Deleting the owner does not delete this row; the owning module deprovisions explicitly and the reconciliation sweep is the backstop.';


--
-- Name: COLUMN scheduled_job."ownerMemberId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."ownerMemberId" IS 'Optional sub-identity within the owner, e.g. the trigger node id for a workflow; NULL when the owner has no parts.';


--
-- Name: COLUMN scheduled_job."orphanedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."orphanedAt" IS 'When the reconciliation sweep last confirmed this job''s owner was gone; NULL while it is alive. Quarantine marker: the job''s clock is cleared first and it is deleted only once this is older than the quarantine grace.';


--
-- Name: COLUMN scheduled_job."concurrencyLimit"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_job."concurrencyLimit" IS 'How many occurrences of this job may run at the same time. NULL means no limit.';


--
-- Name: scheduled_job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.scheduled_job ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.scheduled_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: scheduled_task; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.scheduled_task (
    id bigint NOT NULL,
    "jobId" integer NOT NULL,
    "taskType" character varying(128) NOT NULL,
    payload json DEFAULT '{}'::json NOT NULL,
    "scheduledFor" timestamp(3) with time zone NOT NULL,
    "runAt" timestamp(3) with time zone NOT NULL,
    status character varying(16) DEFAULT 'pending'::character varying NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    "maxAttempts" integer DEFAULT 1 NOT NULL,
    "claimedBy" character varying(255),
    "leaseExpiresAt" timestamp(3) with time zone,
    "leaseEpoch" integer DEFAULT 0 NOT NULL,
    "startedAt" timestamp(3) with time zone,
    "finishedAt" timestamp(3) with time zone,
    "errorMessage" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "dispatchedAt" timestamp(3) with time zone,
    "missedAfter" timestamp(3) with time zone,
    CONSTRAINT "CHK_scheduled_task_running_lease" CHECK ((((status)::text <> 'running'::text) OR ("leaseExpiresAt" IS NOT NULL))),
    CONSTRAINT "CHK_scheduled_task_status" CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'running'::character varying, 'succeeded'::character varying, 'failed'::character varying, 'missed'::character varying, 'cancelled'::character varying])::text[])))
);


ALTER TABLE public.scheduled_task OWNER TO postgres;

--
-- Name: COLUMN scheduled_task."jobId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."jobId" IS 'The scheduled_job this occurrence belongs to.';


--
-- Name: COLUMN scheduled_task."taskType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."taskType" IS 'What kind of work to run, copied from the job so a run is self-contained (no join to execute it). Also lets a run exist without a parent job in future.';


--
-- Name: COLUMN scheduled_task.payload; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task.payload IS 'Handler input copied from the job. A snapshot, so editing the job later doesn''t change runs already queued.';


--
-- Name: COLUMN scheduled_task."scheduledFor"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."scheduledFor" IS 'The logical fire time this occurrence represents; unique per job, so the same instant cannot be queued twice.';


--
-- Name: COLUMN scheduled_task."runAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."runAt" IS 'Earliest time the executor may pick this up; starts at scheduledFor and is pushed out by retry backoff.';


--
-- Name: COLUMN scheduled_task.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task.status IS 'Lifecycle state; drives which occurrences the claim and reaper scans consider.';


--
-- Name: COLUMN scheduled_task.attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task.attempts IS 'Execution attempts started so far; compared against maxAttempts.';


--
-- Name: COLUMN scheduled_task."maxAttempts"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."maxAttempts" IS 'Attempt ceiling; once attempts reaches it, a failure is final rather than retried.';


--
-- Name: COLUMN scheduled_task."claimedBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."claimedBy" IS 'Id of the instance currently holding the lease; NULL when unclaimed.';


--
-- Name: COLUMN scheduled_task."leaseExpiresAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."leaseExpiresAt" IS 'When the current lease expires; the reaper reclaims running occurrences past this.';


--
-- Name: COLUMN scheduled_task."leaseEpoch"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."leaseEpoch" IS 'Fencing token bumped on each claim; lets a reaped worker detect it lost ownership and not overwrite the new owner''s results.';


--
-- Name: COLUMN scheduled_task."startedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."startedAt" IS 'When the current attempt started running.';


--
-- Name: COLUMN scheduled_task."finishedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."finishedAt" IS 'When the occurrence reached a terminal state; drives retention pruning.';


--
-- Name: COLUMN scheduled_task."errorMessage"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."errorMessage" IS 'Failure detail from the last attempt.';


--
-- Name: COLUMN scheduled_task."dispatchedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."dispatchedAt" IS 'When the current attempt handed off its effect; NULL until then. Splits dispatch-attempted (startedAt) from effect-happened, so the reaper completes a dispatched occurrence rather than redelivering it.';


--
-- Name: COLUMN scheduled_task."missedAfter"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scheduled_task."missedAfter" IS 'When this occurrence stops being worth running (runAt plus the job''s misfire grace). NULL means no deadline.';


--
-- Name: scheduled_task_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.scheduled_task ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.scheduled_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: scope; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.scope (
    slug character varying(128) NOT NULL,
    "displayName" text,
    description text
);


ALTER TABLE public.scope OWNER TO postgres;

--
-- Name: COLUMN scope.slug; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scope.slug IS 'Unique identifier of the scope for example: "project:create"';


--
-- Name: COLUMN scope."displayName"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scope."displayName" IS 'Name used to display in the UI';


--
-- Name: COLUMN scope.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.scope.description IS 'Text describing the scope in more detail of users';


--
-- Name: secrets_provider_connection; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.secrets_provider_connection (
    id integer NOT NULL,
    "providerKey" character varying(128) NOT NULL,
    type character varying(36) NOT NULL,
    "encryptedSettings" text NOT NULL,
    "isEnabled" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.secrets_provider_connection OWNER TO postgres;

--
-- Name: COLUMN secrets_provider_connection.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.secrets_provider_connection.type IS 'Type of secrets provider. Possible values: awsSecretsManager, gcpSecretsManager, vault, azureKeyVault, infisical';


--
-- Name: secrets_provider_connection_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.secrets_provider_connection ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.secrets_provider_connection_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.settings (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    "loadOnStartup" boolean DEFAULT false NOT NULL
);


ALTER TABLE public.settings OWNER TO postgres;

--
-- Name: shared_credentials; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shared_credentials (
    "credentialsId" character varying(36) NOT NULL,
    "projectId" character varying(36) NOT NULL,
    role text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.shared_credentials OWNER TO postgres;

--
-- Name: shared_workflow; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shared_workflow (
    "workflowId" character varying(36) NOT NULL,
    "projectId" character varying(36) NOT NULL,
    role text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.shared_workflow OWNER TO postgres;

--
-- Name: tag_entity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tag_entity (
    name character varying(24) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    id character varying(36) NOT NULL
);


ALTER TABLE public.tag_entity OWNER TO postgres;

--
-- Name: test_case_execution; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test_case_execution (
    id character varying(36) NOT NULL,
    "testRunId" character varying(36) NOT NULL,
    "executionId" integer,
    status character varying NOT NULL,
    "runAt" timestamp(3) with time zone,
    "completedAt" timestamp(3) with time zone,
    "errorCode" character varying,
    "errorDetails" json,
    metrics json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    inputs json,
    outputs json,
    "runIndex" integer
);


ALTER TABLE public.test_case_execution OWNER TO postgres;

--
-- Name: test_run; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test_run (
    id character varying(36) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    status character varying NOT NULL,
    "errorCode" character varying,
    "errorDetails" json,
    "runAt" timestamp(3) with time zone,
    "completedAt" timestamp(3) with time zone,
    metrics json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "runningInstanceId" character varying(255),
    "cancelRequested" boolean DEFAULT false NOT NULL,
    "workflowVersionId" character varying(36),
    "evaluationConfigId" character varying(36),
    "evaluationConfigSnapshot" jsonb,
    "collectionId" character varying(36)
);


ALTER TABLE public.test_run OWNER TO postgres;

--
-- Name: token_exchange_jti; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.token_exchange_jti (
    jti character varying(255) NOT NULL,
    "expiresAt" timestamp(3) with time zone NOT NULL,
    "createdAt" timestamp(3) with time zone NOT NULL
);


ALTER TABLE public.token_exchange_jti OWNER TO postgres;

--
-- Name: trusted_key; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trusted_key (
    "sourceId" character varying(36) NOT NULL,
    kid character varying(255) NOT NULL,
    data text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.trusted_key OWNER TO postgres;

--
-- Name: trusted_key_source; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trusted_key_source (
    id character varying(36) NOT NULL,
    type character varying(32) NOT NULL,
    config text NOT NULL,
    status character varying(32) DEFAULT 'pending'::character varying NOT NULL,
    "lastError" text,
    "lastRefreshedAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.trusted_key_source OWNER TO postgres;

--
-- Name: type_availability_policy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.type_availability_policy (
    id character varying(36) NOT NULL,
    kind character varying(64) NOT NULL,
    rules json NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    "updatedBy" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.type_availability_policy OWNER TO postgres;

--
-- Name: type_availability_policy_attachment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.type_availability_policy_attachment (
    "scopeId" character varying(36) NOT NULL,
    "policyId" character varying(36) NOT NULL,
    priority integer NOT NULL,
    "isFloor" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.type_availability_policy_attachment OWNER TO postgres;

--
-- Name: type_availability_policy_scope; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.type_availability_policy_scope (
    id character varying(36) NOT NULL,
    kind character varying(64) NOT NULL,
    "projectId" character varying(36),
    "defaultAction" character varying(16) NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    "updatedBy" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_type_availability_policy_scope_defaultAction" CHECK ((("defaultAction")::text = ANY ((ARRAY['allow'::character varying, 'deny'::character varying, 'delegate'::character varying])::text[])))
);


ALTER TABLE public.type_availability_policy_scope OWNER TO postgres;

--
-- Name: user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."user" (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email character varying(255),
    "firstName" character varying(32),
    "lastName" character varying(32),
    password character varying(255),
    "personalizationAnswers" json,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    settings json,
    disabled boolean DEFAULT false NOT NULL,
    "mfaEnabled" boolean DEFAULT false NOT NULL,
    "mfaSecret" text,
    "mfaRecoveryCodes" text,
    "lastActiveAt" date,
    "roleSlug" character varying(128) DEFAULT 'global:member'::character varying NOT NULL
);


ALTER TABLE public."user" OWNER TO postgres;

--
-- Name: user_api_keys; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_api_keys (
    id character varying(36) NOT NULL,
    "userId" uuid NOT NULL,
    label character varying(100) NOT NULL,
    "apiKey" character varying NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    scopes json,
    audience character varying DEFAULT 'public-api'::character varying NOT NULL,
    "lastUsedAt" timestamp(3) with time zone
);


ALTER TABLE public.user_api_keys OWNER TO postgres;

--
-- Name: user_favorites; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_favorites (
    id integer NOT NULL,
    "userId" uuid NOT NULL,
    "resourceId" character varying(255) NOT NULL,
    "resourceType" character varying(64) NOT NULL
);


ALTER TABLE public.user_favorites OWNER TO postgres;

--
-- Name: user_favorites_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.user_favorites ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_favorites_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: variables; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.variables (
    key character varying(50) NOT NULL,
    type character varying(50) DEFAULT 'string'::character varying NOT NULL,
    value text,
    id character varying(36) NOT NULL,
    "projectId" character varying(36),
    CONSTRAINT variables_value_max_len CHECK (((value IS NULL) OR (char_length(value) <= 1000)))
);


ALTER TABLE public.variables OWNER TO postgres;

--
-- Name: webhook_entity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.webhook_entity (
    "webhookPath" character varying NOT NULL,
    method character varying NOT NULL,
    node character varying NOT NULL,
    "webhookId" character varying,
    "pathLength" integer,
    "workflowId" character varying(36) NOT NULL
);


ALTER TABLE public.webhook_entity OWNER TO postgres;

--
-- Name: workflow_builder_session; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_builder_session (
    id uuid NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "userId" uuid NOT NULL,
    messages json DEFAULT '[]'::json NOT NULL,
    "previousSummary" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "activeVersionCardId" character varying(255),
    "resumeAfterRestoreMessageId" character varying(255)
);


ALTER TABLE public.workflow_builder_session OWNER TO postgres;

--
-- Name: COLUMN workflow_builder_session."previousSummary"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_builder_session."previousSummary" IS 'Summary of prior conversation from compaction (/compact or auto-compact)';


--
-- Name: workflow_dependency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_dependency (
    id integer NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "workflowVersionId" integer NOT NULL,
    "dependencyType" character varying(32) NOT NULL,
    "dependencyKey" character varying(255) NOT NULL,
    "dependencyInfo" json,
    "indexVersionId" smallint DEFAULT 1 NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "publishedVersionId" character varying(36)
);


ALTER TABLE public.workflow_dependency OWNER TO postgres;

--
-- Name: COLUMN workflow_dependency."workflowVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_dependency."workflowVersionId" IS 'Version of the workflow';


--
-- Name: COLUMN workflow_dependency."dependencyType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_dependency."dependencyType" IS 'Type of dependency: "credential", "nodeType", "webhookPath", or "workflowCall"';


--
-- Name: COLUMN workflow_dependency."dependencyKey"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_dependency."dependencyKey" IS 'ID or name of the dependency';


--
-- Name: COLUMN workflow_dependency."dependencyInfo"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_dependency."dependencyInfo" IS 'Additional info about the dependency, interpreted based on type';


--
-- Name: COLUMN workflow_dependency."indexVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_dependency."indexVersionId" IS 'Version of the index structure';


--
-- Name: workflow_dependency_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.workflow_dependency ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workflow_dependency_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workflow_entity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_entity (
    name character varying(128) NOT NULL,
    active boolean NOT NULL,
    nodes json NOT NULL,
    connections json NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    settings json,
    "staticData" json,
    "pinData" json,
    "versionId" character(36) NOT NULL,
    "triggerCount" integer DEFAULT 0 NOT NULL,
    id character varying(36) NOT NULL,
    meta json,
    "parentFolderId" character varying(36) DEFAULT NULL::character varying,
    "isArchived" boolean DEFAULT false NOT NULL,
    "versionCounter" integer DEFAULT 1 NOT NULL,
    description text,
    "activeVersionId" character varying(36),
    "nodeGroups" json DEFAULT '[]'::json NOT NULL,
    "sourceWorkflowId" character varying
);


ALTER TABLE public.workflow_entity OWNER TO postgres;

--
-- Name: workflow_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_history (
    "versionId" character varying(36) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    authors character varying(255) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    nodes json NOT NULL,
    connections json NOT NULL,
    name character varying(128),
    autosaved boolean DEFAULT false NOT NULL,
    description text,
    "nodeGroups" json DEFAULT '[]'::json NOT NULL
);


ALTER TABLE public.workflow_history OWNER TO postgres;

--
-- Name: workflow_publication_outbox; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_publication_outbox (
    id integer NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "publishedVersionId" character varying(36) NOT NULL,
    status character varying(20) NOT NULL,
    "errorMessage" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    reason character varying(20) DEFAULT 'publish'::character varying NOT NULL,
    CONSTRAINT "CHK_workflow_publication_outbox_reason" CHECK (((reason)::text = ANY ((ARRAY['publish'::character varying, 'startup'::character varying, 'leadership-takeover'::character varying, 'reconcile'::character varying])::text[]))),
    CONSTRAINT "CHK_workflow_publication_outbox_status" CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'in_progress'::character varying, 'completed'::character varying, 'partial_success'::character varying, 'failed'::character varying])::text[])))
);


ALTER TABLE public.workflow_publication_outbox OWNER TO postgres;

--
-- Name: COLUMN workflow_publication_outbox."workflowId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publication_outbox."workflowId" IS 'References workflow_entity.id.';


--
-- Name: COLUMN workflow_publication_outbox."publishedVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publication_outbox."publishedVersionId" IS 'References workflow_history.versionId.';


--
-- Name: COLUMN workflow_publication_outbox."errorMessage"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publication_outbox."errorMessage" IS 'Error details for surfacing failed publications to the user.';


--
-- Name: COLUMN workflow_publication_outbox.reason; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publication_outbox.reason IS 'Why this publication was enqueued: user publish/unpublish, leader startup pass, leadership takeover, or reconciler drift-heal';


--
-- Name: workflow_publication_outbox_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.workflow_publication_outbox ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workflow_publication_outbox_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workflow_publication_retry_state; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_publication_retry_state (
    "workflowId" character varying(36) NOT NULL,
    "targetVersionId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.workflow_publication_retry_state OWNER TO postgres;

--
-- Name: workflow_publication_trigger_status; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_publication_trigger_status (
    "workflowId" character varying(36) NOT NULL,
    "nodeId" character varying(36) NOT NULL,
    "versionId" character varying(36) NOT NULL,
    status character varying(20) NOT NULL,
    "errorMessage" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "triggerKind" character varying(20) NOT NULL,
    CONSTRAINT "CHK_workflow_publication_trigger_status_status" CHECK (((status)::text = ANY ((ARRAY['activated'::character varying, 'failed'::character varying])::text[]))),
    CONSTRAINT "CHK_workflow_publication_trigger_status_triggerKind" CHECK ((("triggerKind")::text = ANY ((ARRAY['in-memory'::character varying, 'persisted'::character varying])::text[])))
);


ALTER TABLE public.workflow_publication_trigger_status OWNER TO postgres;

--
-- Name: COLUMN workflow_publication_trigger_status."versionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publication_trigger_status."versionId" IS 'References workflow_history.versionId: the published version these statuses were recorded for';


--
-- Name: COLUMN workflow_publication_trigger_status."triggerKind"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publication_trigger_status."triggerKind" IS 'Where the trigger lives once activated: in-memory (registered on the owning instance) vs persisted (webhook row in webhook_entity)';


--
-- Name: workflow_publish_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_publish_history (
    id integer NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "versionId" character varying(36),
    event character varying(36) NOT NULL,
    "userId" uuid,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_workflow_publish_history_event" CHECK (((event)::text = ANY ((ARRAY['activated'::character varying, 'deactivated'::character varying])::text[])))
);


ALTER TABLE public.workflow_publish_history OWNER TO postgres;

--
-- Name: COLUMN workflow_publish_history.event; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_publish_history.event IS 'Type of history record: activated (workflow is now active), deactivated (workflow is now inactive)';


--
-- Name: workflow_publish_history_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.workflow_publish_history ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workflow_publish_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workflow_published_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_published_version (
    "workflowId" character varying(36) NOT NULL,
    "publishedVersionId" character varying(36) NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.workflow_published_version OWNER TO postgres;

--
-- Name: workflow_review_activity; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_review_activity (
    id integer NOT NULL,
    "workflowReviewRequestId" character varying(36) NOT NULL,
    type character varying(64) NOT NULL,
    "typeVersion" integer DEFAULT 1 NOT NULL,
    data json,
    "createdById" uuid,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.workflow_review_activity OWNER TO postgres;

--
-- Name: COLUMN workflow_review_activity.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity.type IS 'Feed entry kind; see WorkflowReviewActivityType in @n8n/api-types';


--
-- Name: COLUMN workflow_review_activity."typeVersion"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity."typeVersion" IS 'Schema version of the `data` payload for this `type`';


--
-- Name: COLUMN workflow_review_activity.data; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity.data IS 'Detail per activity type';


--
-- Name: workflow_review_activity_comment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_review_activity_comment (
    id integer NOT NULL,
    "activityId" integer NOT NULL,
    "createdById" uuid,
    body text,
    history json,
    "updatedAt" timestamp(3) with time zone,
    "deletedAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL
);


ALTER TABLE public.workflow_review_activity_comment OWNER TO postgres;

--
-- Name: COLUMN workflow_review_activity_comment."activityId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity_comment."activityId" IS 'Thread this message belongs to; the activity row is its header';


--
-- Name: COLUMN workflow_review_activity_comment.body; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity_comment.body IS 'Only user-editable text in the feed; nulled on delete';


--
-- Name: COLUMN workflow_review_activity_comment.history; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity_comment.history IS 'Comment revision history.';


--
-- Name: COLUMN workflow_review_activity_comment."updatedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity_comment."updatedAt" IS 'Set when the body is edited';


--
-- Name: COLUMN workflow_review_activity_comment."deletedAt"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_activity_comment."deletedAt" IS 'Set when the comment is deleted';


--
-- Name: workflow_review_activity_comment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.workflow_review_activity_comment ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workflow_review_activity_comment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workflow_review_activity_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.workflow_review_activity ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workflow_review_activity_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workflow_review_request; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_review_request (
    id character varying(36) NOT NULL,
    "projectId" character varying(36) NOT NULL,
    state character varying(16) DEFAULT 'open'::character varying NOT NULL,
    decision character varying(50) DEFAULT 'pending'::character varying NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    "createdById" uuid,
    "updatedById" uuid,
    "closedById" uuid,
    "approvedAt" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    "updatedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP(3) NOT NULL,
    CONSTRAINT "CHK_workflow_review_request_decision" CHECK (((decision)::text = ANY ((ARRAY['pending'::character varying, 'changes_requested'::character varying, 'approved'::character varying])::text[]))),
    CONSTRAINT "CHK_workflow_review_request_state" CHECK (((state)::text = ANY ((ARRAY['open'::character varying, 'closed'::character varying])::text[])))
);


ALTER TABLE public.workflow_review_request OWNER TO postgres;

--
-- Name: COLUMN workflow_review_request.state; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_request.state IS 'Review lifecycle: open reviews accept actions; closed reviews are done';


--
-- Name: COLUMN workflow_review_request.decision; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_request.decision IS 'Latest review outcome while the request is open';


--
-- Name: workflow_review_request_authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_review_request_authors (
    "workflowReviewRequestId" character varying(36) NOT NULL,
    "userId" uuid NOT NULL
);


ALTER TABLE public.workflow_review_request_authors OWNER TO postgres;

--
-- Name: workflow_review_request_reviewers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_review_request_reviewers (
    "workflowReviewRequestId" character varying(36) NOT NULL,
    "userId" uuid NOT NULL
);


ALTER TABLE public.workflow_review_request_reviewers OWNER TO postgres;

--
-- Name: workflow_review_request_workflow; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_review_request_workflow (
    id character varying(36) NOT NULL,
    "workflowReviewRequestId" character varying(36) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "workflowVersionId" character varying(36),
    "baselineVersionId" character varying(36)
);


ALTER TABLE public.workflow_review_request_workflow OWNER TO postgres;

--
-- Name: COLUMN workflow_review_request_workflow."workflowVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_request_workflow."workflowVersionId" IS 'Pinned workflow_history version for this review item';


--
-- Name: COLUMN workflow_review_request_workflow."baselineVersionId"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.workflow_review_request_workflow."baselineVersionId" IS 'Published workflow_history version captured when the review was approved';


--
-- Name: workflow_statistics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_statistics (
    count bigint DEFAULT 0,
    "latestEvent" timestamp(3) with time zone,
    name character varying(128) NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    "rootCount" bigint DEFAULT 0,
    id integer NOT NULL,
    "workflowName" character varying(128)
);


ALTER TABLE public.workflow_statistics OWNER TO postgres;

--
-- Name: workflow_statistics_delta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflow_statistics_delta (
    id bigint NOT NULL,
    "workflowId" character varying(36) NOT NULL,
    name character varying(128) NOT NULL,
    "rootCountDelta" smallint NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "workflowName" character varying(128)
)
WITH (autovacuum_vacuum_scale_factor='0.0', autovacuum_vacuum_threshold='1000', autovacuum_vacuum_cost_delay='0');


ALTER TABLE public.workflow_statistics_delta OWNER TO postgres;

--
-- Name: workflow_statistics_delta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.workflow_statistics_delta ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.workflow_statistics_delta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workflow_statistics_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.workflow_statistics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.workflow_statistics_id_seq OWNER TO postgres;

--
-- Name: workflow_statistics_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.workflow_statistics_id_seq OWNED BY public.workflow_statistics.id;


--
-- Name: workflows_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workflows_tags (
    "workflowId" character varying(36) NOT NULL,
    "tagId" character varying(36) NOT NULL
);


ALTER TABLE public.workflows_tags OWNER TO postgres;

--
-- Name: auth_provider_sync_history id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_provider_sync_history ALTER COLUMN id SET DEFAULT nextval('public.auth_provider_sync_history_id_seq'::regclass);


--
-- Name: execution_annotations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_annotations ALTER COLUMN id SET DEFAULT nextval('public.execution_annotations_id_seq'::regclass);


--
-- Name: execution_entity id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_entity ALTER COLUMN id SET DEFAULT nextval('public.execution_entity_id_seq'::regclass);


--
-- Name: execution_metadata id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_metadata ALTER COLUMN id SET DEFAULT nextval('public.execution_metadata_temp_id_seq'::regclass);


--
-- Name: instance_version_history id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_version_history ALTER COLUMN id SET DEFAULT nextval('public.instance_version_history_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: workflow_statistics id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_statistics ALTER COLUMN id SET DEFAULT nextval('public.workflow_statistics_id_seq'::regclass);


--
-- Data for Name: activity_event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.activity_event (id, category, action, "typeVersion", "userId", "projectId", "resourceType", "resourceId", "resourceName", data, "createdAt") FROM stdin;
\.


--
-- Data for Name: agent_background_job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_background_job (id, kind, status, "parentAgentId", "parentThreadId", title, "subAgentId", "childThreadId", "childExecutionId", "workflowId", "timeoutAt", result, error, "settledAt", "createdAt", "updatedAt", "notifiedAt", "parentResourceId", "parentPrincipalHash") FROM stdin;
\.


--
-- Data for Name: agent_channel_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_channel_status ("agentId", "integrationType", "credentialId", "hostId", status, "errorMessage", attempts, "backoffUntil", "expiresAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_chat_attachments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_chat_attachments (id, "agentId", "projectId", "threadId", "resourceId", "binaryDataId", "fileName", "mimeType", "fileSizeBytes", source, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_chat_subscriptions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_chat_subscriptions ("agentId", "integrationType", "credentialId", "threadId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_checkpoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_checkpoints ("runId", "agentId", state, expired, "createdAt", "updatedAt", "threadId") FROM stdin;
\.


--
-- Data for Name: agent_credential_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_credential_dependency ("agentId", "credentialId", "createdAt") FROM stdin;
\.


--
-- Data for Name: agent_eval_dataset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_eval_dataset (id, name, description, "agentId", "datasetSource", "datasetRef", "columnMapping", "createdById", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_eval_rating; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_eval_rating (id, "resultId", vote, comment, correction, "ratedById", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_eval_result; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_eval_result (id, "runId", "sourceRowId", "runIndex", status, input, output, "toolCalls", metrics, "runAt", "completedAt", "errorCode", "errorDetails", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_eval_run; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_eval_run (id, "datasetId", "agentVersionId", status, "runAt", "completedAt", metrics, "errorCode", "errorDetails", "runningInstanceId", "cancelRequested", "createdById", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_execution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_execution (id, "threadId", status, "startedAt", "stoppedAt", duration, "userMessage", model, "promptTokens", "completionTokens", "totalTokens", cost, timeline, error, "hitlStatus", source, "createdAt", "updatedAt", "storedAt", attachments, "failureSummary", author) FROM stdin;
\.


--
-- Data for Name: agent_execution_message_links; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_execution_message_links ("executionId", "messageId", direction, "position", "createdAt") FROM stdin;
\.


--
-- Data for Name: agent_execution_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_execution_threads (id, "agentId", "agentName", "projectId", "sessionNumber", "totalPromptTokens", "totalCompletionTokens", "totalCost", "totalDuration", title, emoji, "createdAt", "updatedAt", "taskId", "taskVersionId", "parentThreadId", "parentAgentId", "ownerId", "accessScope") FROM stdin;
\.


--
-- Data for Name: agent_files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_files (id, "agentId", "binaryDataId", "fileName", "mimeType", "fileSizeBytes", "createdAt", "updatedAt", "storedAt", "storageKey") FROM stdin;
\.


--
-- Data for Name: agent_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_history ("versionId", "agentId", schema, tools, skills, "publishedById", author, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_message_queue; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_message_queue (id, "threadId", source, payload, "executionId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_task_definition; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_task_definition (id, "agentId", name, objective, "cronExpression", "createdAt", "updatedAt", timezone) FROM stdin;
\.


--
-- Data for Name: agent_task_run_lock; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_task_run_lock ("agentId", "taskId", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agent_task_snapshot; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_task_snapshot ("versionId", "taskId", enabled, name, objective, "cronExpression", "createdAt", "updatedAt", timezone) FROM stdin;
\.


--
-- Data for Name: agent_workflow_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agent_workflow_dependency ("agentId", "workflowId", "createdAt") FROM stdin;
\.


--
-- Data for Name: agents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents (id, name, "projectId", integrations, schema, tools, skills, "versionId", "createdAt", "updatedAt", "activeVersionId", "availableInMCP", "setupCompletedAt", revision) FROM stdin;
\.


--
-- Data for Name: agents_memory_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_memory_entries (id, "agentId", "resourceId", content, "contentHash", status, "supersededBy", "embeddingModel", embedding, metadata, "lastSeenAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entry_candidates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_memory_entry_candidates (id, "agentId", "resourceId", "threadId", "sourceMessageId", "runId", "toolCallId", content, "evidenceText", kind, status, "attemptCount", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entry_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_memory_entry_locks ("agentId", "resourceId", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_memory_entry_sources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_memory_entry_sources (id, "agentId", "memoryEntryId", "observationId", "threadId", "evidenceHash", "evidenceText", "createdAt", "updatedAt", "candidateId") FROM stdin;
\.


--
-- Data for Name: agents_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_messages (id, "threadId", "resourceId", role, type, content, "createdAt", "updatedAt", author, origin, "modelContent", "modelContextAt") FROM stdin;
\.


--
-- Data for Name: agents_observation_cursors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_observation_cursors ("agentId", "observationScopeId", "lastObservedMessageId", "lastObservedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_observation_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_observation_locks ("agentId", "observationScopeId", "taskKind", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_observations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_observations (id, "agentId", "observationScopeId", marker, text, "parentId", "tokenCount", status, "supersededBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_resources (id, metadata, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: agents_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.agents_threads (id, "resourceId", title, metadata, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: ai_builder_temporary_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_builder_temporary_workflow ("workflowId", "threadId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: ai_preference; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_preference (id, content, "userId", "projectId", "createdById", "createdAt", "updatedAt", source) FROM stdin;
\.


--
-- Data for Name: annotation_tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.annotation_tag_entity (id, name, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: auth_identity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_identity ("userId", "providerId", "providerType", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: auth_provider_sync_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_provider_sync_history (id, "providerType", "runMode", status, "startedAt", "endedAt", scanned, created, updated, disabled, error) FROM stdin;
\.


--
-- Data for Name: binary_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.binary_data ("fileId", "sourceType", "sourceId", data, "mimeType", "fileName", "fileSize", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: chat_hub_agent_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_hub_agent_tools ("agentId", "toolId") FROM stdin;
\.


--
-- Data for Name: chat_hub_agents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_hub_agents (id, name, description, "systemPrompt", "ownerId", "credentialId", provider, model, "createdAt", "updatedAt", icon, files, "suggestedPrompts") FROM stdin;
\.


--
-- Data for Name: chat_hub_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_hub_messages (id, "sessionId", "previousMessageId", "revisionOfMessageId", "retryOfMessageId", type, name, content, provider, model, "workflowId", "executionId", "createdAt", "updatedAt", "agentId", status, attachments) FROM stdin;
\.


--
-- Data for Name: chat_hub_session_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_hub_session_tools ("sessionId", "toolId") FROM stdin;
\.


--
-- Data for Name: chat_hub_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_hub_sessions (id, title, "ownerId", "lastMessageAt", "credentialId", provider, model, "workflowId", "createdAt", "updatedAt", "agentId", "agentName", type) FROM stdin;
\.


--
-- Data for Name: chat_hub_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_hub_tools (id, name, type, "typeVersion", "ownerId", definition, enabled, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: credential_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.credential_dependency (id, "credentialId", "dependencyType", "dependencyId", "createdAt") FROM stdin;
\.


--
-- Data for Name: credentials_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.credentials_entity (name, data, type, "createdAt", "updatedAt", id, "isManaged", "isGlobal", "isResolvable", "resolvableAllowFallback", "resolverId", "usageScope", description, "pendingAuthorizationExpiresAt") FROM stdin;
n8n Assistant model	U2FsdGVkX18SZ/eNalmnjRkp6BlP0Fn2Mwl7mpTKEo5aTk/cfgG4KKfsfHWKOcoHh+cxIWX04jQvmaREmVZEfZ1cf4OyNVMYVuh2j8aNSKYkOL3FwHfoWPUoMDI6ONYGiwqksHFyrGhXAc5TWyLcaBqBGGWQUaoBofz6M7lwcyGrvImuUqeG3JbgTk9cBMYg	openAiApi	2026-09-24 05:07:59.852+00	2026-09-25 05:34:34.608+00	3XohDTCuzET7Kc9b	f	f	f	f	\N	instance	\N	\N
n8n Assistant sandbox	U2FsdGVkX1/HefcElnHBk8PatFDBab/XmwrbY8WKS7r4lSMcAh7d/XRyRNJvuVykbYfoFtK1nEg2daNnTvF5w2dCZP1QLJ1gMqsRp0xJsKg=	httpHeaderAuth	2026-09-24 10:20:09.237+00	2026-09-24 10:20:09.224+00	SgQnUaG01ivC05xN	f	f	f	f	\N	instance	\N	\N
n8n Assistant web search	U2FsdGVkX1/aYxB2WUEukV0pT+VLm6xR6w1mFqf9NVPslheUPv5zG0t3UQdfUbjsMhPqPudnsSHp9TqR6LUF/g==	searXngApi	2026-09-24 10:43:09.489+00	2026-09-24 10:43:09.486+00	B5BAqoxoVOtifIh7	f	f	f	f	\N	instance	\N	\N
Postgres account	U2FsdGVkX19DvjVHR102AdaVYLOWRghTxW1G1m4PvZGrl90i27KQaHFw5vaAmi0CaXWCNGyTm1S8sqsvPD6qxTd1uN4vfOXiJyAQBlq+yBvYBnQ+n0QUZNmgUTEdWTQHZth9JOf14P2MlbZuQ81pQDFJKQq34BU0j2ixzKbwu/iUM02DGB6e/3/HsBFkG23X6ped+fFj3It8/GcpXAxnGoI+veGunW9hNmIe+LVMqkpdOFDtU3s7w46rdDTirMBN3qfT7j4f/mjgdCI9V6OJcg==	postgres	2026-10-07 10:18:06.598+00	2026-10-09 10:56:55.956+00	ppHdQYPLGXKAxrFp	f	f	f	f	\N	project	\N	\N
Discord account	U2FsdGVkX19kelpMm4kg3/etwpk6+XhwFw4Uqm1BGHQmfjyQVCeJX9TWv2Fnp8tZPm47rCvDqZC4DwVXv9670d68RzHPqjlVKOrVIJMXTrKsgasHvz4USWTuvy5JhcrnoJ+t9iJdzzNrKFHc22r2V7WQ57npJYF6io8TAdxMtbSVL1NuXkkYaIfXVnIw4KqxAF8tgiUCf6H3d9/cJlzkCt4diMuXA+W89TqPxlqG42Fzw9UYZ28O+9ucExq7LFAL27DMln6+LxJx0MKOAUbIhV5y3y98l4Zydeq4A4VlfWNdRFJ9law8pvZ+wupzp0HOM1Ev8Wuczd9P1bPl7IsbmarL2INfffUOUCEtWEuFXazbJBCeEHGkQekUwMl2RF2Onvnp/wvbGpnyWH6mVoax/wJoerQKIyq+I1rQYg8rg4jTu37qatG/kEpOVXH9DDUZf0ndLsJdNdgPcRpxMHlUWAVoZcNkp6C/eUBHsEw0BBQS7O3ezmeDDaEon5CroF4H6OHkuxlONOJ7dLrEeHrQKa5Xgu6pP5esqzE1wVrUIk3oeERImhl3Aap/HA4z8eKLlBv0Qodd9R8fXc/DKYL6lS6cAeO2kfnaVsDo3gtspiKL7UtibVRCV2PhOPa5Q90SFhlhtBs5D6jGA3DpRpZyKxalzoOGuceoWrL71AcpvEKnWAQmZwwFtCMohnSrDWTEYMEVMeKXmrlEKTdBAposJec5CTXHQ5X6dieVlTCnJp1QeDmmq4aTEILLwiAfNHZTSebWu0KQUcoHMjmWawpzMJyxmf4GrjvEhFbst7G3w8PVOgZb9HRz1l7joIZaXAOZFv1w8j75YVmhdf27ooKf5TH/bEHmNLqwXbOHrA/+QaagsFyzUcuasgtSmhBcpgvaFfFPZQofBMn0K2/s94jTLv1aFSt9XA0jtuRrVrbr1p32XptN16SkUTKTsW5x4yg8Ij6ynVIcf3P5RgQ6LqVLhzOzt/TMRUNssieX9fGbs87XhhUwWg+DMKUSLITJXulSajWnrAoo4TTmvCJrM10hQKvTHsTTmZ42mc2tA78ugkDIMnV9V1vCzr+0CbWiY1Icx+UiJbd3jC4Njo/DC6G9++v5w5WSy6tGZwuidhDs6LDnj/eyN8D+HpNTR9h1tmHzJG7rsWEBf0ZECul7SgF7EIF8dFHznaylflLhpGZkozVDJdJ9HyJpgHOWY0J4IGm6w0D8lkxqFjCvLNfZYDAjq/ZIto/seZgs7465y21XzshDksjpkv4J2sD036810opo+823o7g9vqEQmWGCVIslqlEEo18+IMpXR2YLwWgXlt1nSGp9lIXGh3re+Y74VL23/hQHQJe6eriHG+7NXchC7SbPzjY43tiQB/J5a7EnkLUr3aaUJiP1DX4vRbGvBGU1lfkCO3q5cRhJcrXGaxQuWVzTP2sRVKv3vPVjUzlFzHOorS5olGaE8Y1sAbmI2upbG0wP6IEHa4mvQPiQvaMarOTo0eQfp4TPLppUsm2uCUl3SZLZYPxDjJ+SZ0XB6VpQvUSi938Vvxyw0y5AxuqyYHpvE3jTr6jwH0u9oqAtEYPiB1lP+8v0DZSq/nlkp3n3jguKaoB1QsQaOqSZsQQX0UrbCyk41XbyFCv3eh9HaCrTNFt+7gsQBibZ9/mCuaOqvoHYrRe/XrBUNcGI3lBK2EQqnozh12B6fqPnyronDBNzmSxLKoiutHqr3fUFHaBZhnXV77ulmuQu1H1bECwIzWTv8QmGvJtea8Pw1wAvEVgHFhgj8vk8+XidvN+K/wRCsv7b3cvdNvfSDCqDw0+jyZDIOasoXgS7VTkeQBbOWIvSjcbteMR2SHwcf/WgsEiqWWnuygHHZ9zntQzNMoxgWpkaoVdW/cvgT5BwFO2TV1/JObKIcQuyAHp6mml82yBr1SJ1C60zd+RkgkW1ua0SncmDEJYJhTqDNajduwd5TC/5zCzXGCo2w7wFtZP9qGalnzZ9Sr5KsFPmZ0ysL9XyqsxgaLNdK6P0W08N7lJnCUrP5k6FIEBXlz+pALUgwckfl2HSVTSEsO+SnWav8P3XMhTKP3eMdOwfjFOQx6mYi5XkjbMr1lJLk96W1yyJZCilB+MG7sWy++8tO5IZsj1EpAocKK3iFqRPT7jMZ5fseuLuB3XGrQQXfPWY/0UzvYAH5zApJWmHYApyo8/5hhLd3z8mwgCF8O4K6o6xJjx/5p6FquvXWrLgGrsXfQK14//LGFpTHBY/hhDE6rpyBm1bhTPTkhHqFrC9D7GE3vQ986dnYDctkbKKDJvGYF3qfnR61kc4m66pXGQuNMxL+YPN1UsftisTC69geynlL8txonLdDdtvzpp4gpl6rDTytF2wVBtsj1mnzz3R9odBXWd52zZFRXE04WMF9HlmYmN5ExkZ6oScWYPHjEWF7K9IX08VvuxFUN8rL9c9xE8ENnhZkBUAev9/p86VJTZw4nmeSW7DDTLhR9tRsYV+mjNgp2OotFo1AKmcMlgVGQLDnZHhBhFqPYK8Fwt2AtRiTONNjYLHVBACqVpVwPO7hdraYuKUkrT16DKa/kniGee1y/gu+ODLh8oDM3daWNmyzPp1xnR16rRtuimccuC5vQSSFZgLSrhVS7+ZjMPTMP1Y+gxSeKG4l1QZzPPe1xtN0CeqQsj4rQIeFR833IDG2senAYiVzVdIcYGuSxtXNnHPQ9TGFDbC2jmDUxy2kWntgjZJ2R9K1s1JZCorqtpwCvbSqKvAMAXcNn21yo4ZoX2BlxMIqYzW9gb26xhHC9PzeJZNT5UGi5RWYFiUFY/RxtqBsMRFuzQojoyIJ+w3yC9ffbmFtKkX7RDV1R5vmn8dlbH678hnlMOc3oU52YwLk4zOwtn3BYwLsybhQkZV2tgXsKPj7MVJVa15V8JU867jORdIbPeOQcPIWJzyPSY6otZQgodUJP566LaTL8HBoe/klqVHdvJ3vaUWa3rqJydhJwEmbRn62m5GBGqV3QIPrOGOyPetvRuiF4k0naW2whb/dYCFDWLfvB+owZTOHlOzCEauE83W1vJz3EP8QOIG0Jze7f5pHMD/FkAKoEggsTsrwfydkbFqt8jMsiMZXShsWo/vpvws+nchkpuP+rDTQC/cDB0PaCD6xvnGiVJ2YD2EesroePoJ2W49s3y3QrODPxGDLDBJ3g8crIq5wb0wsNdx7Qj9JidfCaC9Xme1Iboyc0e8Q3t9+KP9PSvRJz6K85l1nD8=	discordOAuth2Api	2026-10-09 09:23:05.044+00	2026-10-09 11:01:14.091+00	yp5BXBvmmvBxZfxN	f	f	f	f	\N	project	\N	\N
Google Gemini(PaLM) Api account	U2FsdGVkX1/eILas07zdlEhjrKk9uwir5GeVUUZAdmd0KymN02tZF/Hkmma2T4K0TfO7mjYzJTgBOpBXpMRzKJl11i1ak2XE7T2UnEtVuRHSQtLGnD82eiN9SDpUMYGE	googlePalmApi	2026-10-12 04:51:49.698+00	2026-10-12 04:51:49.022+00	ooGCZ0CKuMFNRmHQ	f	f	f	f	\N	project	\N	\N
\.


--
-- Data for Name: data_table; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.data_table (id, name, "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: data_table_column; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.data_table_column (id, name, type, index, "dataTableId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: deployment_key; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deployment_key (id, type, value, algorithm, status, "createdAt", "updatedAt") FROM stdin;
Dczdxc8FdDagaykm	instance.id	6f36d1b2b7feb222314ad940be6435e2fafa9f216deae81be3daea4fb15a07ee	\N	active	2026-11-30 09:41:23.843+00	2026-11-30 09:41:23.843+00
uEiFTwTNpVBEFvXI	signing.hmac	Af4ZDaJb6ryJL0Oe75hFV+tJKu6Mp0X/KHjyqPYq1NBn//DjSj7dCTdih4aLFsmHhbsmtDdeD145sCAgjPOHsGqkAe2zIvrPlWB6R3Sa0nj32oy1hoaO4Ex9CYknPF3gaktZelT/qr4A/1iiEC8rKdE=	aes-256-gcm	active	2026-11-30 09:41:23.858+00	2026-11-30 09:41:23.858+00
4ovpGLegzJaHREG6	data_encryption	ARv7OfH0Q8qYQEECHQ2Tdwhos9oduQxpVmGtXtYRNRZxbqrvA1e1EQKzpBFWqbnGypP7C09VBYvVFpHGJmoNFPqMG2oE3E1UfYcB1dlvG/CY	aes-256-cbc	inactive	2026-11-30 09:41:23.871+00	2026-11-30 09:41:23.871+00
XJn6fezelYILPboF	data_encryption	Ac7mzcZAGgFcF/lwj2s0wFTEG6UXm/IrfvTvybGWjVLdZHaRIC9Qv+HPTH6/0E7rXcGUcQ5uJut/rrMVUtdRnZ9smJ3iHSORkZmLOUkPn3w5XGeZKZwYL18ktNeKXNaASoK6YBDSI5R80jFo1CJFVCw=	aes-256-gcm	active	2026-11-30 09:41:23.885+00	2026-11-30 09:41:23.885+00
WeCAipo0TjnJzOEC	signing.jwt	AWcfXOsfrn6lz/JoipJH44D1j6N4bo2LqMFXVNQm+W2AvIeY5YcqKiBSiMLCGsvAS+/56kNUPTa8ho6TGFEFZCPoW4DJv38Onxl5u6hJKAl3J263FFKfGiDkidBaKZOLirMCUF9R4By6HbFHdoFS9nw=	aes-256-gcm	active	2026-11-30 09:41:24.21+00	2026-11-30 09:41:24.21+00
53RtSOMxgPv1nUzK	signing.binary_data	AfjUVIdM451+diis7nKsYYIl+LisO0cOA10I8VBkbO6hH+e6wJsL9/7GSZ6fDVTfuIaOqO2IMXKhzmo6w68oc3sBQkMGX6Ep47A241sjos1RcrQxWXOk+3hP/Bzo	aes-256-gcm	active	2026-11-30 09:41:24.221+00	2026-11-30 09:41:24.221+00
\.


--
-- Data for Name: dynamic_credential_entry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dynamic_credential_entry (credential_id, subject_id, resolver_id, data, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_resolver; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dynamic_credential_resolver (id, name, type, config, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_user_entry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dynamic_credential_user_entry ("credentialId", "userId", "resolverId", data, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: evaluation_collection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.evaluation_collection (id, name, description, "workflowId", "evaluationConfigId", "createdById", "insightsCache", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: evaluation_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.evaluation_config (id, "workflowId", name, status, "invalidReason", "datasetSource", "datasetRef", "startNodeName", "endNodeName", metrics, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: event_destinations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event_destinations (id, destination, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_annotation_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.execution_annotation_tags ("annotationId", "tagId") FROM stdin;
\.


--
-- Data for Name: execution_annotations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.execution_annotations (id, "executionId", vote, note, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.execution_data ("executionId", "workflowData", data, "workflowVersionId") FROM stdin;
\.


--
-- Data for Name: execution_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.execution_entity (id, finished, mode, "retryOf", "retrySuccessId", "startedAt", "stoppedAt", "waitTill", status, "workflowId", "deletedAt", "createdAt", "storedAt", "tracingContext", "deduplicationKey", "jsonSizeBytes", "workflowVersionId", "binaryDataSizeBytes", "usedPrivateCredentials") FROM stdin;
\.


--
-- Data for Name: execution_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.execution_metadata (id, "executionId", key, value) FROM stdin;
\.


--
-- Data for Name: folder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.folder (id, name, "parentFolderId", "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: folder_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.folder_tag ("folderId", "tagId") FROM stdin;
\.


--
-- Data for Name: insights_by_period; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insights_by_period (id, "metaId", type, value, "periodUnit", "periodStart") FROM stdin;
\.


--
-- Data for Name: insights_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insights_metadata ("metaId", "workflowId", "projectId", "workflowName", "projectName") FROM stdin;
\.


--
-- Data for Name: insights_raw; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insights_raw (id, "metaId", type, value, "timestamp") FROM stdin;
\.


--
-- Data for Name: installed_nodes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.installed_nodes (name, type, "latestVersion", package) FROM stdin;
\.


--
-- Data for Name: installed_packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.installed_packages ("packageName", "installedVersion", "authorName", "authorEmail", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_checkpoints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_checkpoints (key, "runId", "threadId", "resourceId", state, "createdAt", "updatedAt", "expiredAt", "hostRunId") FROM stdin;
\.


--
-- Data for Name: instance_ai_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_events ("threadId", seq, "runId", type, payload, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_iteration_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_iteration_logs (id, "threadId", "taskKey", entry, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_mcp_registry_connections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_mcp_registry_connections (id, "credentialId", "serverSlug", "toolFilter", "userId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_messages (id, "threadId", content, role, type, "resourceId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observation_cursors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_observation_cursors ("observationScopeId", "lastObservedMessageId", "lastObservedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observation_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_observation_locks ("observationScopeId", "taskKind", "holderId", "heldUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observational_memory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_observational_memory (id, "lookupKey", scope, "threadId", "resourceId", "activeObservations", "originType", config, "generationCount", "lastObservedAt", "pendingMessageTokens", "totalTokensObserved", "observationTokenCount", "isObserving", "isReflecting", "observedMessageIds", "observedTimezone", "bufferedObservations", "bufferedObservationTokens", "bufferedMessageIds", "bufferedReflection", "bufferedReflectionTokens", "bufferedReflectionInputTokens", "reflectedObservationLineCount", "bufferedObservationChunks", "isBufferingObservation", "isBufferingReflection", "lastBufferedAtTokens", "lastBufferedAtTime", metadata, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_observations (id, "observationScopeId", marker, text, "parentId", "tokenCount", status, "supersededBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_pending_confirmations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_pending_confirmations ("requestId", "threadId", "userId", kind, "runId", "toolCallId", "messageGroupId", "checkpointKey", "checkpointTaskId", "expiresAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_resources (id, "workingMemory", metadata, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_thread_grants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_thread_grants ("threadId", "userId", "grantKey", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_thread_tabs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_thread_tabs ("threadId", "userId", state, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_threads (id, "resourceId", title, metadata, "createdAt", "updatedAt", "projectId") FROM stdin;
\.


--
-- Data for Name: instance_ai_workflow_snapshots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_ai_workflow_snapshots ("runId", "workflowName", "resourceId", status, snapshot, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_credential_assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_credential_assignment ("credentialUseId", "credentialId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_monitoring_report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_monitoring_report (id, "dataPoints", status, "deliveredAt", attempts, "lastAttemptAt", "lastError", "createdAt", "updatedAt", "reportDate") FROM stdin;
\.


--
-- Data for Name: instance_version_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instance_version_history (id, major, minor, patch, "createdAt") FROM stdin;
1	2	42	6	2026-11-30 09:41:26.222+00
\.


--
-- Data for Name: invalid_auth_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.invalid_auth_token (token, "expiresAt") FROM stdin;
\.


--
-- Data for Name: mcp_registry_server; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mcp_registry_server (slug, status, version, "registryUpdatedAt", data, "createdAt", "updatedAt") FROM stdin;
airtable	active	0.1.0	2026-07-31 15:55:31.929	{"name":"com.airtable/mcp","title":"Airtable","description":"Official Airtable MCP server — database and operations layer for agents.","tagline":"Connect to the Airtable MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_RW_Qzz_VRI_a8b8b106af.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/iddyj0wl13_cb19e5e7fa.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.airtable.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
alchemy	active	0.5.2	2026-07-27 13:26:35.615	{"name":"com.alchemy/mcp","title":"Alchemy","description":"Blockchain data across 100+ chains: token prices, NFTs, transfers, simulation, traces, Solana DAS","tagline":"Connect to the Alchemy MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/apple_touch_icon_824c201a3f.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://mcp.alchemy.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
altmetric	active	1.1.0	2026-07-27 13:33:32.848	{"name":"com.altmetric.mcp/altmetric-mcp","title":"Altmetric","description":"MCP server for Altmetric APIs - track research attention across news, policy, social media, and more","tagline":"Connect to the Altmetric MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/icon_50fcccdb0a.svg","mimeType":"image/svg+xml"}],"remotes":[{"type":"streamable-http","url":"https://mcp.altmetric.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
amplitude	active	1.0.0	2026-06-11 19:28:25.27	{"name":"com.amplitude/mcp-server","title":"Amplitude","description":"Search, access, and get insights on your Amplitude data","tagline":"Connect to the Amplitude MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_G_Fjvl8_Pa_bd331a64fc.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_G_Fjvl8_Pa_a15896d97c.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.amplitude.com/mcp"},{"type":"streamable-http","url":"https://mcp.eu.amplitude.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
apify	active	0.10.6	2026-10-14 19:22:04.998	{"name":"com.apify/apify-mcp-server","title":"Apify","description":"Extract data from any website with thousands of scrapers, crawlers, and automations on Apify Store ⚡","tagline":"Connect to the Apify MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/apify_light_2ec6ae0d0c.svg","mimeType":"image/svg+xml"}],"remotes":[{"type":"streamable-http","url":"https://mcp.apify.com/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
atlassian	active	1.1.1	2026-06-11 19:28:42.32	{"name":"com.atlassian/atlassian-mcp-server","title":"Atlassian","description":"Atlassian Rovo MCP Server","tagline":"Connect to the Atlassian MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_KV_Ejn_Mrk_716d407499.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_KV_Ejn_Mrk_1f404ecbfd.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.atlassian.com/v1/mcp"},{"type":"sse","url":"https://mcp.atlassian.com/v1/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
avo	active	1.0.0	2026-07-27 13:26:59.555	{"name":"io.github.avohq/avo","title":"Avo","description":"Define, ship & query your analytics tracking from one source of truth, trusted by humans and agents.","tagline":"Connect to the Avo MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idr574_A_Kk_X_6db6ee0e4c.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.avo.app/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
axiom	active	1.0.0	2026-06-11 19:28:11.99	{"name":"co.axiom/mcp","title":"Axiom","description":"List datasets, schemas, run APL queries, and use prompts for exploration, anomalies, and monitoring.","tagline":"Connect to the Axiom MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Xjr_Dncs4_d8a390ab33.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"sse","url":"https://mcp.axiom.co/sse"},{"type":"streamable-http","url":"https://mcp.axiom.co/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
bitrix-24	active	1.0.0	2026-07-27 13:27:23.396	{"name":"io.github.bitrix24/bitrix24","title":"Bitrix24","description":"MCP server enabling AI agents to manage Bitrix24 features via standardized protocol","tagline":"Connect to the Bitrix24 MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Fs_Tz_WJ_4_X_2dd0bbcd84.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.bitrix24.com/mcp/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
brandfetch	active	1.0.1	2026-07-31 15:55:50.736	{"name":"io.brandfetch/brandfetch","title":"Brandfetch","description":"Search brands and retrieve design assets, company data, other brand context from Brandfetch's API","tagline":"Connect to the Brandfetch MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_X_Gq6_S_Iu2_39f64c1e3e.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idd_CQ_52_AR_5_a0d0556d83.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.brandfetch.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
c-data-connect-ai	active	1.0.0	2026-07-27 13:27:35.15	{"name":"com.cdata/cdata-connect-ai","title":"CData Connect AI","description":"Cloud-hosted MCP server for secure AI access to enterprise data sources via CData Connect AI.","tagline":"Connect to the CData Connect AI MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_XN_Pnsge_I_18a9c34852.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.cloud.cdata.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
cello	active	1.0.1	2026-07-27 13:33:55.459	{"name":"so.cello/mcp","title":"Cello","description":"Cello MCP server to launch and manage your Referral and Partner program","tagline":"Connect to the Cello MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/icon_48x48_f037a7c241.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://mcp.cello.so/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
click-up	active	1.0.0	2026-08-25 18:14:51.696	{"name":"custom/ClickUp","title":"ClickUp","description":"Manage your ClickUp workspace","tagline":"Connect to the ClickUp MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Zbl8x_PRY_9b8addcc7e.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_M_Cb9c0ts_1f691742fc.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.clickup.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
close	active	1.0.1	2026-06-11 19:28:50.223	{"name":"com.close/close-mcp","title":"Close","description":"Close CRM to manage your sales pipeline. Learn more at https://close.com or https://mcp.close.com","tagline":"Connect to the Close MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idpghi9sa_C_14d2cba8bf.png","mimeType":"image/png","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.close.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
composio	active	1.0.5	2026-07-27 13:34:06.747	{"name":"io.github.ComposioHQ/composio","title":"Composio","description":"Connect AI agents to 1000+ apps with managed authentication and tool-calling.","tagline":"Connect to the Composio MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/Logomark_Black_fe5c6c91c6.svg","mimeType":"image/svg+xml","theme":"light"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/Logomark_White_b349b06097.svg","mimeType":"image/svg+xml","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://connect.composio.dev/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
crypto-quant	active	0.1.1	2026-07-27 13:27:46.962	{"name":"com.cryptoquant/mcp-server","title":"CryptoQuant","description":"Query cryptocurrency on-chain data, OHLCV prices, market data, and Research & QuickTake insights.","tagline":"Connect to the CryptoQuant MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_V_Lc_E486p_f1a6e16cf8.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.cryptoquant.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
cypress-cloud	active	1.0.0	2026-07-27 13:27:58.817	{"name":"io.cypress.mcp/cypress-cloud","title":"Cypress Cloud","description":"Direct access to Cypress tests results and accessibility reports in your AI workflow.","tagline":"Connect to the Cypress Cloud MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idv3zwm_Si_Y_97b8f8b3d4.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.cypress.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
databricks-genie	active	1.0.1	2026-10-30 19:52:06.24	{"name":"com.databricks/genie-mcp","title":"Databricks Genie One","description":"Databricks Genie MCP server, resolved per-customer from the workspace host.","tagline":"Connect to Databricks Genie One - powered by Genie","attribution":"Powered by Databricks Genie","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/databricks_90fcb569a3.svg","mimeType":"image/svg+xml"}],"remotes":[{"type":"streamable-http-templated","url":"={{$self[\\"host\\"].replace(/\\\\/$/, \\"\\")}}/ai-gateway/mcp-services/system.ai.genie_one_mcp","headers":{"User-Agent":"n8n_DatabricksNode"}}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"extendsCredential","extendsCredential":{"extends":"databricksOAuth2Api","authUrl":null,"accessTokenUrl":null,"scope":"ai-gateway offline_access","authQueryParameters":null,"grantType":"authorizationCode","authentication":null,"useDynamicClientRegistration":null,"serverUrl":null}}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
egnyte-remote	active	1.0.0	2026-07-27 13:26:12.344	{"name":"com.egnyte/mcp-server","title":"Egnyte Remote","description":"Egnyte's remote MCP server for secure AI access, search, upload and file management in your account.","tagline":"Connect to the Egnyte Remote MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_y3xa_T_9_348146b508.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp-server.egnyte.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
eleven-labs	active	1.0.0	2026-09-18 17:09:54.927	{"name":"custom/ElevenLabs","title":"ElevenLabs","description":"MCP server for accessing ElevenLabs voice generation and audio capabilities.","tagline":"Connect to the ElevenLabs MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/elevenlabs_symbol_a6117797c3.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://api.elevenlabs.io/v1/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","requiredCapabilities":["n8n-cloud"],"tags":[],"authType":"extendsCredential","extendsCredential":{"extends":"oAuth2Api","authUrl":"https://elevenlabs.io/app/oauth/authorize","accessTokenUrl":"https://api.us.elevenlabs.io/v1/oauth/token","scope":"convai_read convai_write text_to_speech speech_history_read flows image_video_generation voice_generation","authQueryParameters":" ","grantType":"pkce","authentication":"header","useDynamicClientRegistration":false,"serverUrl":null}}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
exa	active	3.1.3	2026-07-27 13:28:10.635	{"name":"ai.exa/exa","title":"Exa","description":"Fast, intelligent web search and web crawling.\\n\\nNew mcp tool: Exa-code is a context tool for coding ","tagline":"Connect to the Exa MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idek_S6b5_Vc_846a9be831.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.exa.ai/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
fibery	active	1.0.0	2026-07-27 13:28:22.675	{"name":"io.github.Fibery-inc/mcp","title":"Fibery","description":"Connect AI Assistant to Fibery — operating system for orgs run by nerds.","tagline":"Connect to the Fibery MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idc_Az9_Jna3_3655f33477.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.fibery.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
fingerprint	active	0.1.35	2026-07-27 13:33:21.382	{"name":"io.github.fingerprintjs/fingerprint-mcp-server","title":"Fingerprint","description":"Device intelligence for AI agents: Fingerprint events, smart signals, and API key management.","tagline":"Connect to the Fingerprint MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id7_Fxo_YI_61_3ef3687cce.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.fpjs.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
flux	active	1.0.0	2026-07-27 13:27:11.348	{"name":"io.github.black-forest-labs/flux-mcp","title":"FLUX","description":"Official FLUX MCP server. Generate, edit, vary, and browse images from Black Forest Labs.","tagline":"Connect to the FLUX MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Lu4p_X9l_F_2d4acf82df.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.bfl.ai"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
git-hub	active	1.0.0	2026-09-14 18:54:17.192	{"name":"custom/GitHub","title":"GitHub","description":"MCP server for accessing GitHub Copilot and GitHub development workflows.","tagline":"Connect to the GitHub MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_V_Xs_Zfh_Lv_635f3e5509.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Nob_Sa_S_Oi_0446ab1022.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://api.githubcopilot.com/mcp/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"usesCredentials","usesCredentials":[{"credentialType":"githubOAuth2Api","name":"OAuth2","value":"oAuth2"}]}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
git-lab	active	0.0.1	2026-06-11 19:28:56.391	{"name":"com.gitlab/mcp","title":"GitLab","description":"Official GitLab MCP Server","tagline":"Connect to the GitLab MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idkt3_Cw41b_9f7043ad83.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_O_Daz_Q_Zbt_f76933a2e6.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://gitlab.com/api/v4/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
grafana	active	v0.17.2	2026-07-31 15:56:04.253	{"name":"io.github.grafana/mcp-grafana","title":"Grafana","description":"An MCP server giving access to Grafana dashboards, data and more.","tagline":"Connect to the Grafana MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Voh_Wbum_D_22ee5e3d3d.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_KI_2_Ge8_Tx_8fa7637298.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.grafana.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
gtmetrix	active	1.1.0	2026-07-27 13:34:18.943	{"name":"com.gtmetrix/gtmetrix","title":"Gtmetrix","description":"Analyze web performance and get optimization insights from GTmetrix, directly in your AI workflow.","tagline":"Connect to the Gtmetrix MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_S5_Ofsvh_D_030852542c.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://gtmetrix.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
guru-remote	active	1.0.2	2026-07-27 13:26:47.365	{"name":"com.getguru/mcp-server","title":"Guru Remote","description":"Guru MCP Server - Connect AI tools to your Guru knowledge base","tagline":"Connect to the Guru Remote MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_KOIM_9_MG_a2d2a74e04.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.api.getguru.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
hackle	active	1.0.0	2026-07-27 13:28:46.707	{"name":"io.github.hackle-io/hackle-mcp","title":"Hackle","description":"Remote MCP server for the Hackle Admin API: experiments, feature flags, remote config, messaging.","tagline":"Connect to the Hackle MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idb_Cgt3_EZ_5_6022811256.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.hackle.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
himalayas-remote-jobs	active	1.0.2	2026-07-27 13:28:57.931	{"name":"app.himalayas/mcp","title":"Himalayas Remote Jobs","description":"Search and post remote jobs, browse companies, check salaries, and find talent on Himalayas.app","tagline":"Connect to the Himalayas Remote Jobs MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/icon_80aa4c0cf9.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://mcp.himalayas.app/mcp"},{"type":"sse","url":"https://mcp.himalayas.app/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
honeycomb	active	1.0.0	2026-07-31 15:56:17.715	{"name":"io.honeycomb/mcp","title":"Honeycomb","description":"Query Honeycomb observability data: traces, events, metrics, SLOs, triggers, and boards.","tagline":"Connect to the Honeycomb MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idc_Eu_Mai3_Y_51bd126c09.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Zffh_QN_Fl_bfda41d0f1.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.honeycomb.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
hugging-face	active	0.2.33	2026-06-11 19:28:18.177	{"name":"co.huggingface/hf-mcp-server","title":"Hugging Face","description":"Connect to Hugging Face Hub and thousands of Gradio AI Applications","tagline":"Connect to the Hugging Face MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_S6h_Od6z2_c35cc34669.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://huggingface.co/mcp?login"},{"type":"streamable-http","url":"https://huggingface.co/mcp"},{"type":"streamable-http","url":"https://huggingface.co/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
ivisa	active	0.0.3	2026-07-27 13:32:58.532	{"name":"com.ivisa.www/mcp","title":"Ivisa","description":"Check visa requirements and travel documents for international travel destinations.","tagline":"Connect to the Ivisa MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Go_Qi_Xix_P_239207701b.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://www.ivisa.com/mcp"},{"type":"sse","url":"https://www.ivisa.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
jotform	active	1.0.0	2026-07-31 15:56:30.157	{"name":"com.jotform/mcp","title":"Jotform","description":"Jotform MCP","tagline":"Connect to the Jotform MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idcaz_TK_Ep1_099d00aa95.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Rg_Fx_ND_Ty_d7d836bfa5.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.jotform.com/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
jumpcloud	active	0.0.38	2026-07-27 13:29:34.445	{"name":"com.jumpcloud/jumpcloud-genai","title":"Jumpcloud","description":"An MCP server that provides an API to LLMs to manage their JumpCloud resources.","tagline":"Connect to the Jumpcloud MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Q_Wjip_S_Dg_57592c9ce8.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.jumpcloud.com/v1"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
kajabi	active	1.0.0	2026-07-27 13:29:46.253	{"name":"com.kajabi/kajabi","title":"Kajabi","description":"Manage Kajabi from any MCP client — products, pages, contacts, offers, emails, analytics.","tagline":"Connect to the Kajabi MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_BPULB_Tw_A_b4460963bc.svg","mimeType":"image/svg+xml","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.kajabi.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
linear	active	1.0.0	2026-06-11 19:28:04.979	{"name":"app.linear/linear","title":"Linear","description":"MCP server for Linear project management and issue tracking","tagline":"Connect to the Linear MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_P3_K9_Q_jj_6b6c66c6c7.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_P3_K9_Q_jj_7d409a8856.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"sse","url":"https://mcp.linear.app/sse"},{"type":"streamable-http","url":"https://mcp.linear.app/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
lucid	active	1.0.0	2026-07-27 13:29:57.456	{"name":"app.lucid.mcp/lucid","title":"Lucid","description":"Lucid’s connector creates diagrams, searches, edits, shares, and retrieves docs to summarize.","tagline":"Connect to the Lucid MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/cab2c5c2_21ed_4272_8606_4ce6e117da17_b893d525b7.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://mcp.lucid.app/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
lusha	active	1.0.0	2026-07-31 15:56:43.789	{"name":"com.lusha.mcp/mcp","title":"Lusha","description":"Lusha MCP server for authorized business profile, usage, and buying-signal insights.","tagline":"Connect to the Lusha MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Oqhne_W4l_160b2c6387.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Hn_Bv_Pm_MF_b3cab3545f.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.lusha.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
mapbox	active	0.12.7	2026-07-27 13:30:09.602	{"name":"io.github.mapbox/mcp-server","title":"Mapbox","description":"Geospatial intelligence with Mapbox APIs like geocoding, POI search, directions, isochrones, etc.","tagline":"Connect to the Mapbox MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Ks_p_3_Ey_088e4b1f1c.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.mapbox.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
miro	active	1.0.2	2026-08-10 15:21:30.846	{"name":"io.github.miroapp/mcp-server","title":"Miro","description":"Official Miro MCP server - Supports context to code and creating diagrams, docs, and data tables.","tagline":"Connect to the Miro MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idk_O_5_Zj_Q7_b2bf73f9a8.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idkd_QM_0c_Wu_51bef08ff0.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.miro.com/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
monday-com	active	0.0.1	2026-06-11 19:29:02.947	{"name":"com.monday/monday.com","title":"monday.com","description":"MCP server for monday.com integration.","tagline":"Connect to the monday.com MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idz_Vgm_C8_SV_4533eff3c2.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.monday.com/mcp"},{"type":"sse","url":"https://mcp.monday.com/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
mux	active	12.8.0	2026-07-27 13:30:21.396	{"name":"com.mux/mcp","title":"Mux","description":"The official MCP Server for the Mux API","tagline":"Connect to the Mux MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idd_VMK_Dr_E_9ee0d1c0fd.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.mux.com"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
new-relic	active	0.1.0	2026-07-27 13:30:33.181	{"name":"com.newrelic/mcp-server","title":"New Relic","description":"Access New Relic observability data through MCP - query metrics, logs, traces, entities, and more","tagline":"Connect to the New Relic MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idj_OU_5_Ls_Vn_b153d861d2.svg","mimeType":"image/svg+xml","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.newrelic.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
rackspace-spot	active	0.3.2	2026-07-27 13:34:54.483	{"name":"io.github.rackspace-spot/spot-mcp","title":"Rackspace Spot","description":"Manage Rackspace Spot Kubernetes Cloudspaces, node pools, and VMs from your AI assistant.","tagline":"Connect to the Rackspace Spot MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_R_Am_XHO_Xj_c7492988ea.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.spot.rackspace.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
notion	active	1.2.0	2026-09-29 21:57:02.183	{"name":"com.notion/mcp","title":"Notion","description":"Notion's official MCP server lets you use your Notion workspace as a system of record for knowledge work and software development. Search questions about the codebase and business, fetch links to pages such as tech specs and PRDs, and track tasks with your team.","tagline":"Connect to the Notion MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idjb_Qg_E_jj_26d71d08b5.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idjb_Qg_E_jj_5fcfcab5f8.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.notion.com/mcp"},{"type":"sse","url":"https://mcp.notion.com/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
onlyoffice	active	3.2.0	2026-07-27 13:30:45.489	{"name":"io.github.ONLYOFFICE/docspace","title":"Onlyoffice","description":"A room-based collaborative platform","tagline":"Connect to the Onlyoffice MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idc_J_Gf_Mm1x_3abc6daf5a.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"sse","url":"https://mcp.onlyoffice.com/sse"},{"type":"streamable-http","url":"https://mcp.onlyoffice.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
open-agenda	active	1.3.2	2026-07-27 13:31:08.655	{"name":"com.openagenda/mcp","title":"OpenAgenda","description":"Search, analyze and manage events on OpenAgenda.","tagline":"Connect to the OpenAgenda MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/openagenda_icon_512_white_abac3fef40.png","mimeType":"image/png"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/openagenda_icon_white_463b7b7aad.svg","mimeType":"image/svg+xml"}],"remotes":[{"type":"streamable-http","url":"https://mcp.openagenda.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
open-video	active	1.1.0	2026-07-27 13:30:57.197	{"name":"video.open/open-video","title":"Open Video","description":"AI-powered video publishing, channel management, and monetization via open.video","tagline":"Connect to the Open Video MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_C4_Z_Er2jl_efcb489bf4.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.open.video/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
opus-clip	active	0.1.2	2026-07-27 13:34:42.641	{"name":"io.github.opus-pro/opusclip","title":"OpusClip","description":"Turn long videos into AI-curated short clips: caption, reframe, thumbnail, schedule, and publish.","tagline":"Connect to the OpusClip MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id16btw_Mn_34285031cd.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.opus.pro/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
pay-pal	active	1.0.0	2026-06-11 19:29:23.307	{"name":"com.paypal.mcp/mcp","title":"PayPal","description":"PayPal MCP server provides access to PayPal services and operations for AI assistants","tagline":"Connect to the PayPal MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_R_Wy_Aj_C_Dz_324a3b0a2e.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.paypal.com/mcp"},{"type":"sse","url":"https://mcp.paypal.com/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
pipedrive	active	1.0.0	2026-08-25 18:15:03.311	{"name":"custom/Pipedrive","title":"Pipedrive","description":"MCP server for Pipedrive CRM","tagline":"Connect to the Pipedrive MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_C_Tun_TDY_2_2bd0a3f04e.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.pipedrive.ai/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
post-hog	active	0.2.5	2026-06-11 19:29:53.047	{"name":"io.github.PostHog/mcp","title":"PostHog","description":"Official PostHog MCP Server for product analytics, feature flags, experiments, and more.","tagline":"Connect to the PostHog MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Yz0_Wt_S_Oc_8e4d0f0070.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.posthog.com/mcp"},{"type":"sse","url":"https://mcp.posthog.com/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
postman	active	2.8.9	2026-06-11 19:29:28.445	{"name":"com.postman/postman-mcp-server","title":"Postman","description":"A basic MCP server to operate on the Postman API.","tagline":"Connect to the Postman MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idr_UU_WRCO_c111cb0dea.png","mimeType":"image/png","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.postman.com/mcp"},{"type":"streamable-http","url":"https://mcp.postman.com/minimal"},{"type":"streamable-http","url":"https://mcp.eu.postman.com/mcp"},{"type":"streamable-http","url":"https://mcp.eu.postman.com/minimal"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
prisma	active	1.0.0	2026-06-11 19:30:05.827	{"name":"io.prisma/mcp","title":"Prisma","description":"MCP server for managing Prisma Postgres.","tagline":"Connect to the Prisma MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idz_L_5t_H6_B_e6163aea2d.jpg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"sse","url":"https://mcp.prisma.io/sse"},{"type":"streamable-http","url":"https://mcp.prisma.io/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
quicknode	active	1.0.0	2026-07-31 15:56:55.454	{"name":"io.github.quicknode/mcp","title":"Quicknode","description":"Manage your blockchain infrastructure across 80+ chains with your agents.","tagline":"Connect to the Quicknode MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Gkd_Tc_T_Q_6cd067aa96.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Eo_Rfmv8_I_b2228a7aa7.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.quicknode.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
railway	active	1.0.0	2026-07-31 15:57:13.759	{"name":"com.railway/mcp","title":"Railway","description":"Develop, manage, and debug Railway projects, services, and deployments from within agents.","tagline":"Connect to the Railway MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_N_Pa1_W_g_1b0b09d3c0.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Nf_YM_Ddf_P_d0762ab2e7.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.railway.com/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
roboflow-official	active	1.0.3	2026-07-27 13:31:46.505	{"name":"com.roboflow/roboflow-mcp","title":"Roboflow (Official)","description":"Roboflow computer vision for AI agents: datasets, annotation, versioning, workflows, inference.","tagline":"Connect to the Roboflow (Official) MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/icon_5a61ee5b18.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://mcp.roboflow.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
sanity	active	2.19.0	2026-06-11 19:30:10.774	{"name":"io.sanity.www/mcp","title":"Sanity","description":"Direct access to your Sanity projects (content, datasets, releases, schemas) and agent rules","tagline":"Connect to the Sanity MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Qr019q7c_e4c0ec82b7.png","mimeType":"image/png","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.sanity.io"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
send-pulse	active	1.0.0	2026-07-27 13:35:06.234	{"name":"com.sendpulse.mcp/mcp-server","title":"SendPulse","description":"Empower AI agents with SendPulse email, CRM, chatbot, SMTP, and course automation","tagline":"Connect to the SendPulse MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idv4t5t_Kt_Q_bad208ede1.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.sendpulse.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
serpstat	active	1.1.5	2026-07-27 13:31:58.494	{"name":"com.serpstat/mcp","title":"Serpstat","description":"Automate your daily SEO tasks and get results in a few seconds with Serpstat SEO Tools MCP","tagline":"Connect to the Serpstat MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/favicon_32x32_9deb9e3426.png","mimeType":"image/png"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/favicon_16x16_978f8c1d24.png","mimeType":"image/png"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/apple_touch_icon_60x60_0e141e6ab3.png","mimeType":"image/png"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/apple_touch_icon_120x120_989cf97cef.png","mimeType":"image/png"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/mstile_144x144_86f983426c.png","mimeType":"image/png"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/apple_touch_icon_180x180_d5650b553b.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://mcp.serpstat.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
smart-bear	active	0.32.0	2026-07-27 13:26:00.585	{"name":"com.smartbear/smartbear-mcp","title":"SmartBear","description":"MCP server for AI access to SmartBear tools, including BugSnag, Reflect, Swagger, PactFlow, QTM4J.","tagline":"Connect to the SmartBear MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idi_Kc_F1m_Nh_08a3260e96.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://bugsnag.mcp.smartbear.com/mcp"},{"type":"streamable-http","url":"https://zephyr.mcp.smartbear.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
snitcher	active	1.1.0	2026-07-27 13:35:18.252	{"name":"com.snitcher/snitcher","title":"Snitcher","description":"Identify companies visiting your website: organisations, contacts, segments, tags, CRM sync.","tagline":"Connect to the Snitcher MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idgwm_NEV_1_f421fc6c44.svg","mimeType":"image/svg+xml","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://app.snitcher.com/mcp/snitcher"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
stackone	active	1.0.1	2026-11-20 15:53:16.638	{"name":"com.stackone/mcp","title":"StackOne","description":"Official StackOne MCP server","tagline":"Connect to the StackOne MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/Logo_Icon_59b598b184.png","mimeType":"image/png","theme":"light"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/Logo_Icon_White_23d7111bc5.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.stackone.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
stripe	active	0.2.4	2026-06-11 19:29:33.086	{"name":"com.stripe/mcp","title":"Stripe","description":"MCP server integrating with Stripe - tools for customers, products, payments, and more.","tagline":"Connect to the Stripe MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Bn9_1_Njr_e4279db01b.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.stripe.com"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
tavily	active	1.0.0	2026-08-25 18:15:14.725	{"name":"custom/Tavily","title":"Tavily","description":"Use the Tavily API in your MCP clients","tagline":"Connect to the Tavily MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_LQQL_49_Rh_4333709158.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.tavily.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
tenderly	active	1.0.1	2026-07-31 15:57:28.375	{"name":"co.tenderly/tenderly-mcp","title":"Tenderly","description":"Tenderly MCP server for blockchain dev — simulate, debug, and test on 100+ networks.","tagline":"Connect to the Tenderly MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Np_P91btg_2999d326fa.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idg5pc_CT_Me_199bebd567.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.tenderly.co/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
tolstoy-library	active	1.0.0	2026-07-31 15:57:40.033	{"name":"io.github.GoTolstoy/library","title":"Tolstoy Library","description":"Browse, search, rename, and favorite your Tolstoy media library from any AI client.","tagline":"Connect to the Tolstoy Library MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id1bfg_NL_0_W_a737f0b436.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idswp_Hz_VRG_41aaa8f2a7.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://apilb.gotolstoy.com/mcp/v1/library/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
trello	active	1.0.0	2026-08-25 18:12:24.202	{"name":"custom/Trello","title":"Trello","description":"MCP server for connecting to Trello boards, lists, cards, and related workspace data.","tagline":"Connect to the Trello MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idwi_T_Vp_M5f_1d8db2236b.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Yuk3_X_Wkt_4848ff1058.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.trello.com/v1"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
unstoppable-domains	active	1.0.0	2026-07-27 13:25:24.004	{"name":"com.unstoppabledomains/mcp-server","title":"Unstoppable Domains","description":"Domain search, registration, DNS, marketplace, and checkout with your AI agent.","tagline":"Connect to the Unstoppable Domains MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Go_L_Bex_7_98cca38628.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://api.unstoppabledomains.com/mcp/v1/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
user-guiding	active	1.0.0	2026-07-27 13:32:22.58	{"name":"io.github.userguiding/mcp","title":"UserGuiding","description":"Manage users, track events, companies, and knowledge base articles in UserGuiding.","tagline":"Connect to the UserGuiding MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Gqzc_El_EH_ac5ec7c6bf.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.userguiding.com/mcp/"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
veed-ai-video-generator	active	1.0.0	2026-07-27 13:33:09.725	{"name":"io.veed/fabric-mcp","title":"VEED AI Video Generator","description":"Generate AI talking-head videos with custom characters and voices.","tagline":"Connect to the VEED AI Video Generator MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/favicon_prod_d15545bdfc.svg","mimeType":"image/svg+xml"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/favicon_32x32_f264fbd0f8.png","mimeType":"image/png"}],"remotes":[{"type":"streamable-http","url":"https://www.veed.io/api/v1/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
webflow	active	2.0.0	2026-06-11 19:29:37.869	{"name":"com.webflow/mcp","title":"Webflow","description":"AI-powered design and management for Webflow Sites","tagline":"Connect to the Webflow MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idx_GYKE_Fj1_b568d3380a.svg","mimeType":"image/svg+xml","theme":"dark"},{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Zp72_NUI_5_080d2c331c.svg","mimeType":"image/svg+xml","theme":"light"}],"remotes":[{"type":"streamable-http","url":"https://mcp.webflow.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
wix	active	1.0.2	2026-06-11 19:29:47.22	{"name":"com.wix/mcp","title":"Wix","description":"A Model Context Protocol server for Wix AI tools","tagline":"Connect to the Wix MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Qa_F_Jx_Orc_31d963143f.jpeg","mimeType":"image/jpeg","theme":"light"}],"remotes":[{"type":"sse","url":"https://mcp.wix.com/sse"},{"type":"streamable-http","url":"https://mcp.wix.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
wordlift	active	1.0.7	2026-07-27 13:32:34.408	{"name":"io.wordlift/mcp-server","title":"Wordlift","description":"Knowledge Graph, GraphQL, GS1 Digital Link and SEO tools for semantic content optimization.","tagline":"Connect to the Wordlift MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_Y8_Nf90og_3c8f9dbd0a.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"sse","url":"https://mcp.wordlift.io/sse"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
you-com-web-access-ai	active	3.5.0	2026-07-27 13:25:36.296	{"name":"io.github.youdotcom-oss/mcp","title":"You.com Web Access & AI","description":"Web search, AI agent, and content extraction via You.com APIs","tagline":"Connect to the You.com Web Access & AI MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idale_Bp_Jx_J_b69ac7e4b6.png","mimeType":"image/png","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://api.you.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
zigpoll	active	2.0.0	2026-07-27 13:32:46.428	{"name":"com.zigpoll/zigpoll-mcp","title":"Zigpoll","description":"Analyze Zigpoll survey responses, track trends, and get AI-powered insights.","tagline":"Connect to the Zigpoll MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/id_b4l_E3_VQ_6438fbc3e9.jpeg","mimeType":"image/jpeg","theme":"dark"}],"remotes":[{"type":"streamable-http","url":"https://mcp.zigpoll.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
zoom-info	active	1.0.1	2026-10-03 02:33:33.366	{"name":"io.github.Zoominfo/zoominfo-mcp","title":"ZoomInfo","description":"Official ZoomInfo MCP server. Search and enrich companies, contacts, and buyer intent signals.","tagline":"Connect to the ZoomInfo MCP Server","icons":[{"src":"https://n8niostorageaccount.blob.core.windows.net/n8nio-strapi-blobs-prod/assets/idl_A_Ay_Fw_p_4b62d3d2c5.svg","mimeType":"image/svg+xml"}],"remotes":[{"type":"streamable-http","url":"https://mcp.zoominfo.com/mcp"}],"tools":[],"isOfficial":true,"origin":"registry","requiredCapabilities":["n8n-cloud"],"tags":[],"authType":"oauth2"}	2026-11-30 09:41:29.487+00	2026-11-30 09:41:28.448+00
\.


--
-- Data for Name: migration_finding; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migration_finding (id, "targetVersion", "ruleId", "workflowId", status, note, "notifiedAt", "statusChangedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: migration_finding_sync; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migration_finding_sync ("targetVersion", "syncedAt", "ruleSetFingerprint") FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, "timestamp", name) FROM stdin;
1	1587669153312	InitialMigration1587669153312
2	1589476000887	WebhookModel1589476000887
3	1594828256133	CreateIndexStoppedAt1594828256133
4	1607431743768	MakeStoppedAtNullable1607431743768
5	1611144599516	AddWebhookId1611144599516
6	1617270242566	CreateTagEntity1617270242566
7	1620824779533	UniqueWorkflowNames1620824779533
8	1626176912946	AddwaitTill1626176912946
9	1630419189837	UpdateWorkflowCredentials1630419189837
10	1644422880309	AddExecutionEntityIndexes1644422880309
11	1646834195327	IncreaseTypeVarcharLimit1646834195327
12	1646992772331	CreateUserManagement1646992772331
13	1648740597343	LowerCaseUserEmail1648740597343
14	1652254514002	CommunityNodes1652254514002
15	1652367743993	AddUserSettings1652367743993
16	1652905585850	AddAPIKeyColumn1652905585850
17	1654090467022	IntroducePinData1654090467022
18	1658932090381	AddNodeIds1658932090381
19	1659902242948	AddJsonKeyPinData1659902242948
20	1660062385367	CreateCredentialsUserRole1660062385367
21	1663755770893	CreateWorkflowsEditorRole1663755770893
22	1664196174001	WorkflowStatistics1664196174001
23	1665484192212	CreateCredentialUsageTable1665484192212
24	1665754637025	RemoveCredentialUsageTable1665754637025
25	1669739707126	AddWorkflowVersionIdColumn1669739707126
26	1669823906995	AddTriggerCountColumn1669823906995
27	1671535397530	MessageEventBusDestinations1671535397530
28	1671726148421	RemoveWorkflowDataLoadedFlag1671726148421
29	1673268682475	DeleteExecutionsWithWorkflows1673268682475
30	1674138566000	AddStatusToExecutions1674138566000
31	1674509946020	CreateLdapEntities1674509946020
32	1675940580449	PurgeInvalidWorkflowConnections1675940580449
33	1676996103000	MigrateExecutionStatus1676996103000
34	1677236854063	UpdateRunningExecutionStatus1677236854063
35	1677501636754	CreateVariables1677501636754
36	1679416281778	CreateExecutionMetadataTable1679416281778
37	1681134145996	AddUserActivatedProperty1681134145996
38	1681134145997	RemoveSkipOwnerSetup1681134145997
39	1690000000000	MigrateIntegerKeysToString1690000000000
40	1690000000020	SeparateExecutionData1690000000020
41	1690000000030	RemoveResetPasswordColumns1690000000030
42	1690000000030	AddMfaColumns1690000000030
43	1690787606731	AddMissingPrimaryKeyOnExecutionData1690787606731
44	1691088862123	CreateWorkflowNameIndex1691088862123
45	1692967111175	CreateWorkflowHistoryTable1692967111175
46	1693491613982	ExecutionSoftDelete1693491613982
47	1693554410387	DisallowOrphanExecutions1693554410387
48	1694091729095	MigrateToTimestampTz1694091729095
49	1695128658538	AddWorkflowMetadata1695128658538
50	1695829275184	ModifyWorkflowHistoryNodesAndConnections1695829275184
51	1700571993961	AddGlobalAdminRole1700571993961
52	1705429061930	DropRoleMapping1705429061930
53	1711018413374	RemoveFailedExecutionStatus1711018413374
54	1711390882123	MoveSshKeysToDatabase1711390882123
55	1712044305787	RemoveNodesAccess1712044305787
56	1714133768519	CreateProject1714133768519
57	1714133768521	MakeExecutionStatusNonNullable1714133768521
58	1717498465931	AddActivatedAtUserSetting1717498465931
59	1720101653148	AddConstraintToExecutionMetadata1720101653148
60	1721377157740	FixExecutionMetadataSequence1721377157740
61	1723627610222	CreateInvalidAuthTokenTable1723627610222
62	1723796243146	RefactorExecutionIndices1723796243146
63	1724753530828	CreateAnnotationTables1724753530828
64	1724951148974	AddApiKeysTable1724951148974
65	1726606152711	CreateProcessedDataTable1726606152711
66	1727427440136	SeparateExecutionCreationFromStart1727427440136
67	1728659839644	AddMissingPrimaryKeyOnAnnotationTagMapping1728659839644
68	1729607673464	UpdateProcessedDataValueColumnToText1729607673464
69	1729607673469	AddProjectIcons1729607673469
70	1730386903556	CreateTestDefinitionTable1730386903556
71	1731404028106	AddDescriptionToTestDefinition1731404028106
72	1731582748663	MigrateTestDefinitionKeyToString1731582748663
73	1732271325258	CreateTestMetricTable1732271325258
74	1732549866705	CreateTestRun1732549866705
75	1733133775640	AddMockedNodesColumnToTestDefinition1733133775640
76	1734479635324	AddManagedColumnToCredentialsTable1734479635324
77	1736172058779	AddStatsColumnsToTestRun1736172058779
78	1736947513045	CreateTestCaseExecutionTable1736947513045
79	1737715421462	AddErrorColumnsToTestRuns1737715421462
80	1738709609940	CreateFolderTable1738709609940
81	1739549398681	CreateAnalyticsTables1739549398681
82	1740445074052	UpdateParentFolderIdColumn1740445074052
83	1741167584277	RenameAnalyticsToInsights1741167584277
84	1742918400000	AddScopesColumnToApiKeys1742918400000
85	1745322634000	ClearEvaluation1745322634000
86	1745587087521	AddWorkflowStatisticsRootCount1745587087521
87	1745934666076	AddWorkflowArchivedColumn1745934666076
88	1745934666077	DropRoleTable1745934666077
89	1747824239000	AddProjectDescriptionColumn1747824239000
90	1750252139166	AddLastActiveAtColumnToUser1750252139166
91	1750252139166	AddScopeTables1750252139166
92	1750252139167	AddRolesTables1750252139167
93	1750252139168	LinkRoleToUserTable1750252139168
94	1750252139170	RemoveOldRoleColumn1750252139170
95	1752669793000	AddInputsOutputsToTestCaseExecution1752669793000
96	1753953244168	LinkRoleToProjectRelationTable1753953244168
97	1754475614601	CreateDataStoreTables1754475614601
98	1754475614602	ReplaceDataStoreTablesWithDataTables1754475614602
99	1756906557570	AddTimestampsToRoleAndRoleIndexes1756906557570
100	1758731786132	AddAudienceColumnToApiKeys1758731786132
101	1758794506893	AddProjectIdToVariableTable1758794506893
102	1759399811000	ChangeValueTypesForInsights1759399811000
103	1760019379982	CreateChatHubTables1760019379982
104	1760020000000	CreateChatHubAgentTable1760020000000
105	1760020838000	UniqueRoleNames1760020838000
106	1760116750277	CreateOAuthEntities1760116750277
107	1760314000000	CreateWorkflowDependencyTable1760314000000
108	1760965142113	DropUnusedChatHubColumns1760965142113
109	1761047826451	AddWorkflowVersionColumn1761047826451
110	1761655473000	ChangeDependencyInfoToJson1761655473000
111	1761773155024	AddAttachmentsToChatHubMessages1761773155024
112	1761830340990	AddToolsColumnToChatHubTables1761830340990
113	1762177736257	AddWorkflowDescriptionColumn1762177736257
114	1762763704614	BackfillMissingWorkflowHistoryRecords1762763704614
115	1762771264000	ChangeDefaultForIdInUserTable1762771264000
116	1762771954619	AddIsGlobalColumnToCredentialsTable1762771954619
117	1762847206508	AddWorkflowHistoryAutoSaveFields1762847206508
118	1763047800000	AddActiveVersionIdColumn1763047800000
119	1763048000000	ActivateExecuteWorkflowTriggerWorkflows1763048000000
120	1763572724000	ChangeOAuthStateColumnToUnboundedVarchar1763572724000
121	1763716655000	CreateBinaryDataTable1763716655000
122	1764167920585	CreateWorkflowPublishHistoryTable1764167920585
123	1764276827837	AddCreatorIdToProjectTable1764276827837
124	1764682447000	CreateDynamicCredentialResolverTable1764682447000
125	1764689388394	AddDynamicCredentialEntryTable1764689388394
126	1765448186933	BackfillMissingWorkflowHistoryRecords1765448186933
127	1765459448000	AddResolvableFieldsToCredentials1765459448000
128	1765788427674	AddIconToAgentTable1765788427674
129	1765804780000	ConvertAgentIdToUuid1765804780000
130	1765886667897	AddAgentIdForeignKeys1765886667897
131	1765892199653	AddWorkflowVersionIdToExecutionData1765892199653
132	1766064542000	AddWorkflowPublishScopeToProjectRoles1766064542000
133	1766068346315	AddChatMessageIndices1766068346315
134	1766500000000	ExpandInsightsWorkflowIdLength1766500000000
135	1767018516000	ChangeWorkflowStatisticsFKToNoAction1767018516000
136	1768402473068	ExpandModelColumnLength1768402473068
137	1768557000000	AddStoredAtToExecutionEntity1768557000000
138	1768901721000	AddDynamicCredentialUserEntryTable1768901721000
139	1769000000000	AddPublishedVersionIdToWorkflowDependency1769000000000
140	1769433700000	CreateSecretsProviderConnectionTables1769433700000
141	1769698710000	CreateWorkflowPublishedVersionTable1769698710000
142	1769784356000	ExpandSubjectIDColumnLength1769784356000
143	1769900001000	AddWorkflowUnpublishScopeToCustomRoles1769900001000
144	1770000000000	CreateChatHubToolsTable1770000000000
145	1770000000000	ExpandProviderIdColumnLength1770000000000
146	1770220686000	CreateWorkflowBuilderSessionTable1770220686000
147	1771417407753	AddScalingFieldsToTestRun1771417407753
148	1771500000000	MigrateExternalSecretsToEntityStorage1771500000000
149	1771500000001	AddUnshareScopeToCustomRoles1771500000001
150	1771500000002	AddFilesColumnToChatHubAgents1771500000002
151	1772000000000	AddSuggestedPromptsToAgentTable1772000000000
152	1772619247761	AddRoleColumnToProjectSecretsProviderAccess1772619247761
153	1772619247762	ChangeWorkflowPublishedVersionFKsToRestrict1772619247762
154	1772700000000	AddTypeToChatHubSessions1772700000000
155	1772800000000	CreateRoleMappingRuleTable1772800000000
156	1773000000000	CreateCredentialDependencyTable1773000000000
157	1774280963551	AddRestoreFieldsToWorkflowBuilderSession1774280963551
158	1774854660000	CreateInstanceVersionHistoryTable1774854660000
159	1775000000000	CreateInstanceAiTables1775000000000
160	1775116241000	CreateTokenExchangeJtiTable1775116241000
161	1775740765000	ChangeWorkflowPublishHistoryVersionIdToSetNull1775740765000
162	1776000000000	CreateTrustedKeyTables1776000000000
163	1776150756000	CreateFavoritesTable1776150756000
164	1777000000000	CreateDeploymentKeyTable1777000000000
165	1777023444000	AddJweKeyIndexesToDeploymentKey1777023444000
166	1777045000000	AddTracingContextToExecution1777045000000
167	1777100000000	AddLangsmithIdsToInstanceAiRunSnapshots1777100000000
168	1777281990043	CreateAiBuilderTemporaryWorkflowTable1777281990043
169	1777420800000	ExpandVariablesValueColumnToText1777420800000
170	1777996709110	AddRunIndexToTestCaseExecution1777996709110
171	1778000000000	AddExecutionDeduplicationKey1778000000000
172	1778100000000	CreateEvaluationConfig1778100000000
173	1778100001000	AddWorkflowVersionToTestRun1778100001000
174	1778100002000	AddEvaluationConfigColumnsToTestRun1778100002000
175	1778496086558	CreateEvaluationCollection1778496086558
176	1783000000000	CreateAgentTables1783000000000
177	1783000000001	CreateAgentExecutionTables1783000000001
178	1784000000000	CreateAgentObservationTables1784000000000
179	1784000000001	ReplaceAgentObservationTables1784000000001
180	1784000000002	DropAgentExecutionWorkingMemory1784000000002
181	1784000000003	LimitWorkflowVersionTriggerToContent1784000000003
182	1784000000004	AddInsightsRawTimestampIdIndex1784000000004
183	1784000000005	CreateMcpRegistryServerTable1784000000005
184	1784000000006	AddNodeGroupsColumnToWorkflowAndHistory1784000000006
185	1784000000007	CreateInstanceAiCheckpointTable1784000000007
186	1784000000008	ResetInstanceAiNativePersistence1784000000008
187	1784000000009	CreateAgentMemoryEntryTables1784000000009
188	1784000000010	RefactorAgentObservationScope1784000000010
189	1784000000011	CreateAgentHistoryTable1784000000011
190	1784000000012	CreateInstanceAiObservationTables1784000000012
191	1784000000013	SplitRedactionScopeInCustomRoles1784000000013
192	1784000000014	PersistInstanceAiPendingConfirmations1784000000014
193	1784000000015	AddSourceWorkflowIdToWorkflow1784000000015
194	1784000000016	UseSlugAsPrimaryKeyInMcpRegistryServer1784000000016
195	1784000000017	AddLastUsedAtToApiKey1784000000017
196	1784000000018	CreateAgentFilesTable1784000000018
197	1784000000019	AddCustomTelemetryTagsToProject1784000000019
198	1784000000021	CreateAgentTaskDefinitionTable1784000000021
199	1784000000022	AddSubAgentLinkageToAgentExecutionThreads1784000000022
200	1784000000023	CreateInstanceAiMcpRegistryConnectionTable1784000000023
201	1784000000024	AddResourceToOAuthAuthorizationCodes1784000000024
202	1784000000025	MigrateRedactionEnforcementToFloor1784000000025
203	1784000000026	AddScopeColumnToOAuthTables1784000000026
204	1784000000027	CreateWorkflowPublicationOutboxTable1784000000027
205	1784000000028	AddProjectIdToInstanceAiThread1784000000028
206	1784000000029	AddJsonSizeBytesAndWorkflowVersionIdToExecutionEntity1784000000029
207	1784000000030	CreateAgentChatSubscriptions1784000000030
208	1784000000031	AddExecutionEntityWorkflowStatusIndex1784000000031
209	1784000000033	AddBinaryDataSizeBytesToExecutionEntity1784000000033
210	1784000000034	AllowAzureStoredAt1784000000034
211	1784000000035	AddUniqueAgentFileNames1784000000035
212	1784000000036	CreateInstanceAiThreadGrantTable1784000000036
213	1784000000037	DropAgentDescriptionFromAgents1784000000037
214	1784000000038	SetChatHubEnabledFromUsage1784000000038
215	1784000000039	DropAgentExecutionFallbackColumns1784000000039
216	1784000000040	CreateWorkflowPublicationTriggerStatusTable1784000000040
217	1784000000041	AddUsedPrivateCredentialsToExecutionEntity1784000000041
218	1784000000042	CreateSchedulerTables1784000000042
219	1784000000043	CreateWorkflowStatisticsDeltaTable1784000000043
220	1784000000044	AddPartialIndexForGlobalCredentials1784000000044
221	1784000000045	AddRecurringCronScheduleKind1784000000045
222	1784000000046	CreateInstanceAiEventsTable1784000000046
223	1784000000047	BackfillPreScopingOAuthGrantScopes1784000000047
224	1784000000048	AddTriggerKindToWorkflowPublicationTriggerStatus1784000000048
225	1784000000049	AddScheduledTaskDispatchedAt1784000000049
226	1784000000050	AddHostRunIdToInstanceAiCheckpoints1784000000050
227	1784000000051	BackfillInstanceAiEventLog1784000000051
228	1784000000052	CreateWorkflowReviewRequestTables1784000000052
229	1784815940110	AddStoredAtToAgentExecution1784815940110
230	1784815940111	AddInstanceCredentials1784815940111
231	1784815940112	CreateAgentEvalTables1784815940112
232	1784897791636	AddAvailableInMcpToAgents1784897791636
233	1785162364000	ChangeInstalledNodeVersionType1785162364000
234	1785162364001	AddIsFirstPartyToOAuthClients1785162364001
235	1785186578138	AddAgentFileStorageColumns1785186578138
236	1785247194306	CrashStaleEnqueuedExecutions1785247194306
237	1785247194307	AddMisfirePolicyToScheduler1785247194307
238	1785255306000	CreateAgentChatAttachmentsTable1785255306000
239	1785500832626	AddSetupCompletedAtToAgents1785500832626
240	1785828155091	AddAgentExecutionRuntimeState1785828155091
241	1785828155092	CreateAgentCredentialDependencyTable1785828155092
242	1785840970000	AllowDiscordAgentChatSubscriptions1785840970000
243	1785843640527	CreateWorkflowReviewActivityTablesAndBaseline1785843640527
244	1785926660580	CreatePollerStateTable1785926660580
245	1786519946974	AddReasonToWorkflowPublicationOutbox1786519946974
246	1786666615643	AddCoalesceOwnerMisfirePolicy1786666615643
247	1786666615644	AddAgentRevisionColumn1786666615644
248	1787040021605	AddAgentExecutionFailureSummary1787040021605
249	1787056876306	CreateGitConnectionTable1787056876306
250	1787057050000	AddTimezoneToAgentTasks1787057050000
251	1787089039726	CreateGitConnectionProjectTable1787089039726
252	1787089039727	DropWorkflowReviewActivityTypeCheckAndWorkflowIdColumn1787089039727
253	1787140858009	AddProjectManageMembersScopeToCustomRoles1787140858009
254	1787213245846	CreateAgentChannelStatusTable1787213245846
255	1787739515257	AddResourceToOAuthRefreshTokens1787739515257
256	1787841960965	CreateTypeAvailabilityPolicyTables1787841960965
257	1788191436461	CreateAgentBackgroundJobTable1788191436461
258	1788336311704	DropInstanceAiRunSnapshotsTable1788336311704
259	1788359043381	GeneralizeScheduledJobOwner1788359043381
260	1788425788714	CreateActivityEventTable1788425788714
261	1788445119183	CreateProjectPoolSettings1788445119183
262	1788445119184	CreateInstanceMonitoringReportTable1788445119184
263	1788522448804	CreateAgentWorkflowDependencyTable1788522448804
264	1788527465971	AddWakeColumnsToAgentBackgroundJob1788527465971
265	1788759351166	CreatePromotionsTables1788759351166
266	1788780616817	DropGitConnectionTables1788780616817
267	1788882375989	CreateAiPreferenceTable1788882375989
268	1789029973536	CreateAgentMemoryEntryCandidates1789029973536
269	1789121244489	AddAgentExecutionAuthorAndMessagesResourceThreadIndex1789121244489
270	1789131391410	AddInstanceAiThreadHistoryIndex1789131391410
271	1789137988234	AddKindCreatedAtIndexToTypeAvailabilityPolicy1789137988234
272	1789479099132	AddSourceToAiPreference1789479099132
273	1789558029357	AddDescriptionToCredentials1789558029357
274	1789717191125	AddThreadIdToAgentCheckpoints1789717191125
275	1789995003141	AddExecutionScopesToCustomRoles1789995003141
276	1790014447117	AddAgentThreadOwnership1790014447117
277	1790054384570	PreventDeploymentKeyDeletion1790054384570
278	1790073725529	AddConcurrencyLimitToScheduledJob1790073725529
279	1790162967151	CreateWorkflowPublicationRetryStateTable1790162967151
280	1790231058977	AllowTeamsAgentChatSubscriptions1790231058977
281	1790241069212	CreateAgentMessageQueue1790241069212
282	1790319787160	AddPendingAuthorizationToCredentials1790319787160
283	1790342771626	CreateInstanceAiThreadTabsTable1790342771626
284	1790583238183	AddReportDateToInstanceMonitoringReport1790583238183
285	1790590278292	AddAgentExecutionMessages1790590278292
286	1790598807675	CreateMigrationFindingTables1790598807675
\.


--
-- Data for Name: oauth_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.oauth_access_tokens (token, "clientId", "userId") FROM stdin;
\.


--
-- Data for Name: oauth_authorization_codes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.oauth_authorization_codes (code, "clientId", "userId", "redirectUri", "codeChallenge", "codeChallengeMethod", "expiresAt", state, used, "createdAt", "updatedAt", resource, scope) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.oauth_clients (id, name, "redirectUris", "grantTypes", "clientSecret", "clientSecretExpiresAt", "tokenEndpointAuthMethod", "createdAt", "updatedAt", "isFirstParty") FROM stdin;
\.


--
-- Data for Name: oauth_refresh_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.oauth_refresh_tokens (token, "clientId", "userId", "expiresAt", "createdAt", "updatedAt", scope, resource) FROM stdin;
\.


--
-- Data for Name: oauth_user_consents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.oauth_user_consents (id, "userId", "clientId", "grantedAt", scope) FROM stdin;
\.


--
-- Data for Name: poller_state; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.poller_state ("workflowId", "nodeId", cursor, "consecutiveErrors", "backoffUntil", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: processed_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.processed_data ("workflowId", context, "createdAt", "updatedAt", value) FROM stdin;
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project (id, name, type, "createdAt", "updatedAt", icon, description, "creatorId", "customTelemetryTags") FROM stdin;
vhCi1zNvWwdwwUxk	Unnamed Project	personal	2026-11-30 09:41:09.455+00	2026-11-30 09:41:09.455+00	\N	\N	5ebad3d5-359e-48f1-9023-985529745611	[]
fTmrDZq0AVhIHWUd	syaco web <syaco.web@gmail.com>	personal	2026-09-23 10:33:17.108+00	2026-09-23 10:39:16.713+00	\N	\N	350c50ca-4ea5-4b96-92ab-36837ac80e70	[]
\.


--
-- Data for Name: project_pool_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_pool_settings ("projectId", "defaultPool", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: project_relation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_relation ("projectId", "userId", role, "createdAt", "updatedAt") FROM stdin;
vhCi1zNvWwdwwUxk	5ebad3d5-359e-48f1-9023-985529745611	project:personalOwner	2026-11-30 09:41:09.455+00	2026-11-30 09:41:09.455+00
fTmrDZq0AVhIHWUd	350c50ca-4ea5-4b96-92ab-36837ac80e70	project:personalOwner	2026-09-23 10:33:17.108+00	2026-09-23 10:33:17.108+00
\.


--
-- Data for Name: project_secrets_provider_access; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_secrets_provider_access ("secretsProviderConnectionId", "projectId", "createdAt", "updatedAt", role) FROM stdin;
\.


--
-- Data for Name: promotion_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotion_config (id, "connectionId", name, direction, settings, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: promotion_connection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotion_connection (id, name, "providerId", scope, target, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: promotion_connection_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotion_connection_project ("projectId", "connectionId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: promotion_provider; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotion_provider (id, name, type, "authType", config, auth, "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role (slug, "displayName", description, "roleType", "systemRole", "createdAt", "updatedAt") FROM stdin;
global:chatUser	Chat User	Can only use workflows through the chat interface, not build them	global	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
global:owner	Owner	Owner	global	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.343+00
global:admin	Admin	Full control of the instance, including all workflows and credentials	global	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.343+00
global:member	Member	Can create and use their own workflows and credentials	global	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.343+00
project:admin	Project Admin	Full control of settings, members, workflows, credentials and executions	project	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.41+00
project:personalOwner	Project Owner	Project Owner	project	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.41+00
project:editor	Project Editor	Create, edit, and delete workflows, credentials, and executions	project	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.41+00
project:viewer	Project Viewer	Read-only access to workflows, credentials, and executions	project	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.41+00
project:chatUser	Project Chat User	Chat-only access to chatting with workflows that have n8n Chat enabled	project	t	2026-11-30 09:41:09.455+00	2026-11-30 09:41:24.41+00
credential:owner	Credential Owner	Credential Owner	credential	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
credential:user	Credential User	Credential User	credential	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
workflow:owner	Workflow Owner	Workflow Owner	workflow	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
workflow:editor	Workflow Editor	Workflow Editor	workflow	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
secretsProviderConnection:owner	Secrets Provider Connection Owner	Full control of secrets provider connection settings and secrets	secretsProviderConnection	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
secretsProviderConnection:user	Secrets Provider Connection User	Read-only access to use secrets from the connection	secretsProviderConnection	t	2026-11-30 09:41:24.27+00	2026-11-30 09:41:24.27+00
\.


--
-- Data for Name: role_mapping_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_mapping_rule (id, expression, role, type, "order", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: role_mapping_rule_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_mapping_rule_project ("roleMappingRuleId", "projectId") FROM stdin;
\.


--
-- Data for Name: role_scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_scope ("roleSlug", "scopeSlug") FROM stdin;
global:owner	workflow:unpublish
global:owner	workflow:unshare
global:owner	credential:unshare
global:owner	project:manageMembers
global:owner	execution:read
global:owner	execution:list
global:owner	execution:delete
global:owner	agent:create
global:owner	agent:read
global:owner	agent:update
global:owner	agent:delete
global:owner	agent:list
global:owner	agent:execute
global:owner	agent:publish
global:owner	agent:unpublish
global:owner	agent:manage
global:owner	aiAssistant:manage
global:owner	aiPreference:create
global:owner	aiPreference:read
global:owner	aiPreference:update
global:owner	aiPreference:delete
global:owner	aiPreference:list
global:owner	projectAiPreference:create
global:owner	projectAiPreference:read
global:owner	projectAiPreference:update
global:owner	projectAiPreference:delete
global:owner	projectAiPreference:list
global:owner	annotationTag:create
global:owner	annotationTag:read
global:owner	annotationTag:update
global:owner	annotationTag:delete
global:owner	annotationTag:list
global:owner	auditLogs:manage
global:owner	banner:dismiss
global:owner	community:register
global:owner	communityPackage:install
global:owner	communityPackage:uninstall
global:owner	communityPackage:update
global:owner	communityPackage:list
global:owner	credential:share
global:owner	credential:shareGlobally
global:owner	credential:move
global:owner	credential:connect
global:owner	credential:createEndUser
global:owner	credential:manageInstance
global:owner	credential:use
global:owner	credential:create
global:owner	credential:read
global:owner	credential:update
global:owner	credential:delete
global:owner	credential:list
global:owner	credentialTypePolicy:manage
global:owner	externalSecretsProvider:sync
global:owner	externalSecretsProvider:create
global:owner	externalSecretsProvider:read
global:owner	externalSecretsProvider:update
global:owner	externalSecretsProvider:delete
global:owner	externalSecretsProvider:list
global:owner	externalSecret:list
global:owner	eventBusDestination:test
global:owner	eventBusDestination:create
global:owner	eventBusDestination:read
global:owner	eventBusDestination:update
global:owner	eventBusDestination:delete
global:owner	eventBusDestination:list
global:owner	ldap:sync
global:owner	ldap:manage
global:owner	license:manage
global:owner	logStreaming:manage
global:owner	nodeTypePolicy:manage
global:owner	orchestration:read
global:owner	orchestration:manage
global:owner	project:create
global:owner	project:read
global:owner	project:update
global:owner	project:delete
global:owner	project:list
global:owner	project:export
global:owner	saml:manage
global:owner	securityAudit:generate
global:owner	securitySettings:manage
global:owner	sourceControl:pull
global:owner	sourceControl:push
global:owner	sourceControl:manage
global:owner	sourceControl:read
global:owner	gitConnection:create
global:owner	gitConnection:read
global:owner	gitConnection:update
global:owner	gitConnection:delete
global:owner	gitConnection:list
global:owner	gitConnection:clone
global:owner	gitConnection:push
global:owner	gitConnection:manageProjects
global:owner	gitConnection:pull
global:owner	tag:create
global:owner	tag:read
global:owner	tag:update
global:owner	tag:delete
global:owner	tag:list
global:owner	user:resetPassword
global:owner	user:changeRole
global:owner	user:enforceMfa
global:owner	user:generateInviteLink
global:owner	user:create
global:owner	user:read
global:owner	user:update
global:owner	user:delete
global:owner	user:list
global:owner	variable:create
global:owner	variable:read
global:owner	variable:update
global:owner	variable:delete
global:owner	variable:list
global:owner	projectVariable:create
global:owner	projectVariable:read
global:owner	projectVariable:update
global:owner	projectVariable:delete
global:owner	projectVariable:list
global:owner	workersView:manage
global:owner	workflow:share
global:owner	workflow:execute
global:owner	workflow:execute-chat
global:owner	workflow:export
global:owner	workflow:import
global:owner	workflow:move
global:owner	workflow:create
global:owner	workflow:read
global:owner	workflow:update
global:owner	workflow:delete
global:owner	workflow:list
global:owner	folder:create
global:owner	folder:read
global:owner	folder:update
global:owner	folder:delete
global:owner	folder:list
global:owner	folder:move
global:owner	insights:list
global:owner	insights:read
global:owner	oidc:manage
global:owner	provisioning:manage
global:owner	dataTable:create
global:owner	dataTable:read
global:owner	dataTable:update
global:owner	dataTable:delete
global:owner	dataTable:list
global:owner	dataTable:readRow
global:owner	dataTable:writeRow
global:owner	dataTable:readColumn
global:owner	dataTable:writeColumn
global:owner	dataTable:listProject
global:owner	execution:reveal
global:owner	role:manage
global:owner	role:read
global:owner	role:list
global:owner	mcp:manage
global:owner	mcp:oauth
global:owner	mcpApiKey:create
global:owner	mcpApiKey:rotate
global:owner	chatHub:manage
global:owner	chatHub:message
global:owner	chatHubAgent:create
global:owner	chatHubAgent:read
global:owner	chatHubAgent:update
global:owner	chatHubAgent:delete
global:owner	chatHubAgent:list
global:owner	breakingChanges:list
global:owner	breakingChanges:migrate
global:owner	apiKey:manage
global:owner	apiKey:create
global:owner	apiKey:update
global:owner	encryptionKey:manage
global:owner	credentialResolver:create
global:owner	credentialResolver:read
global:owner	credentialResolver:update
global:owner	credentialResolver:delete
global:owner	credentialResolver:list
global:owner	instanceAi:message
global:owner	instanceAi:manage
global:owner	instanceAi:gateway
global:owner	instanceAi:eval
global:owner	roleMappingRule:create
global:owner	roleMappingRule:read
global:owner	roleMappingRule:update
global:owner	roleMappingRule:delete
global:owner	roleMappingRule:list
global:owner	otel:manage
global:owner	workflow:publish
global:owner	workflow:enableRedaction
global:owner	workflow:disableRedaction
global:admin	workflow:unpublish
global:admin	workflow:unshare
global:admin	credential:unshare
global:admin	project:manageMembers
global:admin	execution:read
global:admin	execution:list
global:admin	execution:delete
global:admin	agent:create
global:admin	agent:read
global:admin	agent:update
global:admin	agent:delete
global:admin	agent:list
global:admin	agent:execute
global:admin	agent:publish
global:admin	agent:unpublish
global:admin	agent:manage
global:admin	aiAssistant:manage
global:admin	aiPreference:create
global:admin	aiPreference:read
global:admin	aiPreference:update
global:admin	aiPreference:delete
global:admin	aiPreference:list
global:admin	projectAiPreference:create
global:admin	projectAiPreference:read
global:admin	projectAiPreference:update
global:admin	projectAiPreference:delete
global:admin	projectAiPreference:list
global:admin	annotationTag:create
global:admin	annotationTag:read
global:admin	annotationTag:update
global:admin	annotationTag:delete
global:admin	annotationTag:list
global:admin	auditLogs:manage
global:admin	banner:dismiss
global:admin	community:register
global:admin	communityPackage:install
global:admin	communityPackage:uninstall
global:admin	communityPackage:update
global:admin	communityPackage:list
global:admin	credential:share
global:admin	credential:shareGlobally
global:admin	credential:move
global:admin	credential:connect
global:admin	credential:createEndUser
global:admin	credential:manageInstance
global:admin	credential:use
global:admin	credential:create
global:admin	credential:read
global:admin	credential:update
global:admin	credential:delete
global:admin	credential:list
global:admin	credentialTypePolicy:manage
global:admin	externalSecretsProvider:sync
global:admin	externalSecretsProvider:create
global:admin	externalSecretsProvider:read
global:admin	externalSecretsProvider:update
global:admin	externalSecretsProvider:delete
global:admin	externalSecretsProvider:list
global:admin	externalSecret:list
global:admin	eventBusDestination:test
global:admin	eventBusDestination:create
global:admin	eventBusDestination:read
global:admin	eventBusDestination:update
global:admin	eventBusDestination:delete
global:admin	eventBusDestination:list
global:admin	ldap:sync
global:admin	ldap:manage
global:admin	license:manage
global:admin	logStreaming:manage
global:admin	nodeTypePolicy:manage
global:admin	orchestration:read
global:admin	orchestration:manage
global:admin	project:create
global:admin	project:read
global:admin	project:update
global:admin	project:delete
global:admin	project:list
global:admin	project:export
global:admin	saml:manage
global:admin	securityAudit:generate
global:admin	securitySettings:manage
global:admin	sourceControl:pull
global:admin	sourceControl:push
global:admin	sourceControl:manage
global:admin	sourceControl:read
global:admin	gitConnection:create
global:admin	gitConnection:read
global:admin	gitConnection:update
global:admin	gitConnection:delete
global:admin	gitConnection:list
global:admin	gitConnection:clone
global:admin	gitConnection:push
global:admin	gitConnection:manageProjects
global:admin	gitConnection:pull
global:admin	tag:create
global:admin	tag:read
global:admin	tag:update
global:admin	tag:delete
global:admin	tag:list
global:admin	user:resetPassword
global:admin	user:changeRole
global:admin	user:enforceMfa
global:admin	user:generateInviteLink
global:admin	user:create
global:admin	user:read
global:admin	user:update
global:admin	user:delete
global:admin	user:list
global:admin	variable:create
global:admin	variable:read
global:admin	variable:update
global:admin	variable:delete
global:admin	variable:list
global:admin	projectVariable:create
global:admin	projectVariable:read
global:admin	projectVariable:update
global:admin	projectVariable:delete
global:admin	projectVariable:list
global:admin	workersView:manage
global:admin	workflow:share
global:admin	workflow:execute
global:admin	workflow:execute-chat
global:admin	workflow:export
global:admin	workflow:import
global:admin	workflow:move
global:admin	workflow:create
global:admin	workflow:read
global:admin	workflow:update
global:admin	workflow:delete
global:admin	workflow:list
global:admin	folder:create
global:admin	folder:read
global:admin	folder:update
global:admin	folder:delete
global:admin	folder:list
global:admin	folder:move
global:admin	insights:list
global:admin	insights:read
global:admin	oidc:manage
global:admin	provisioning:manage
global:admin	dataTable:create
global:admin	dataTable:read
global:admin	dataTable:update
global:admin	dataTable:delete
global:admin	dataTable:list
global:admin	dataTable:readRow
global:admin	dataTable:writeRow
global:admin	dataTable:readColumn
global:admin	dataTable:writeColumn
global:admin	dataTable:listProject
global:admin	execution:reveal
global:admin	role:manage
global:admin	role:read
global:admin	role:list
global:admin	mcp:manage
global:admin	mcp:oauth
global:admin	mcpApiKey:create
global:admin	mcpApiKey:rotate
global:admin	chatHub:manage
global:admin	chatHub:message
global:admin	chatHubAgent:create
global:admin	chatHubAgent:read
global:admin	chatHubAgent:update
global:admin	chatHubAgent:delete
global:admin	chatHubAgent:list
global:admin	breakingChanges:list
global:admin	breakingChanges:migrate
global:admin	apiKey:manage
global:admin	apiKey:create
global:admin	apiKey:update
global:admin	encryptionKey:manage
global:admin	credentialResolver:create
global:admin	credentialResolver:read
global:admin	credentialResolver:update
global:admin	credentialResolver:delete
global:admin	credentialResolver:list
global:admin	instanceAi:message
global:admin	instanceAi:manage
global:admin	instanceAi:gateway
global:admin	instanceAi:eval
global:admin	roleMappingRule:create
global:admin	roleMappingRule:read
global:admin	roleMappingRule:update
global:admin	roleMappingRule:delete
global:admin	roleMappingRule:list
global:admin	otel:manage
global:admin	workflow:publish
global:admin	workflow:enableRedaction
global:admin	workflow:disableRedaction
global:member	annotationTag:create
global:member	annotationTag:read
global:member	annotationTag:update
global:member	annotationTag:delete
global:member	annotationTag:list
global:member	eventBusDestination:test
global:member	eventBusDestination:list
global:member	tag:create
global:member	tag:read
global:member	tag:update
global:member	tag:list
global:member	user:list
global:member	variable:read
global:member	variable:list
global:member	dataTable:list
global:member	mcp:oauth
global:member	mcpApiKey:create
global:member	mcpApiKey:rotate
global:member	chatHub:message
global:member	chatHubAgent:create
global:member	chatHubAgent:read
global:member	chatHubAgent:update
global:member	chatHubAgent:delete
global:member	chatHubAgent:list
global:member	apiKey:create
global:member	apiKey:update
global:member	credentialResolver:list
global:member	instanceAi:message
global:member	instanceAi:gateway
global:chatUser	chatHub:message
global:chatUser	chatHubAgent:create
global:chatUser	chatHubAgent:read
global:chatUser	chatHubAgent:update
global:chatUser	chatHubAgent:delete
global:chatUser	chatHubAgent:list
project:admin	workflow:unpublish
project:admin	credential:unshare
project:admin	project:manageMembers
project:admin	execution:read
project:admin	execution:list
project:admin	execution:delete
project:admin	agent:create
project:admin	agent:read
project:admin	agent:update
project:admin	agent:delete
project:admin	agent:list
project:admin	agent:execute
project:admin	agent:publish
project:admin	agent:unpublish
project:admin	projectAiPreference:create
project:admin	projectAiPreference:read
project:admin	projectAiPreference:update
project:admin	projectAiPreference:delete
project:admin	projectAiPreference:list
project:admin	credential:share
project:admin	credential:move
project:admin	credential:connect
project:admin	credential:createEndUser
project:admin	credential:create
project:admin	credential:read
project:admin	credential:update
project:admin	credential:delete
project:admin	credential:list
project:admin	credentialTypePolicy:manage
project:admin	nodeTypePolicy:manage
project:admin	project:read
project:admin	project:update
project:admin	project:delete
project:admin	project:list
project:admin	project:export
project:admin	sourceControl:push
project:admin	projectVariable:create
project:admin	projectVariable:read
project:admin	projectVariable:update
project:admin	projectVariable:delete
project:admin	projectVariable:list
project:admin	workflow:execute
project:admin	workflow:execute-chat
project:admin	workflow:export
project:admin	workflow:import
project:admin	workflow:move
project:admin	workflow:create
project:admin	workflow:read
project:admin	workflow:update
project:admin	workflow:delete
project:admin	workflow:list
project:admin	folder:create
project:admin	folder:read
project:admin	folder:update
project:admin	folder:delete
project:admin	folder:list
project:admin	folder:move
project:admin	dataTable:create
project:admin	dataTable:read
project:admin	dataTable:update
project:admin	dataTable:delete
project:admin	dataTable:readRow
project:admin	dataTable:writeRow
project:admin	dataTable:readColumn
project:admin	dataTable:writeColumn
project:admin	dataTable:listProject
project:admin	execution:reveal
project:admin	workflow:publish
project:admin	workflow:enableRedaction
project:admin	workflow:disableRedaction
project:personalOwner	workflow:unpublish
project:personalOwner	workflow:unshare
project:personalOwner	credential:unshare
project:personalOwner	execution:read
project:personalOwner	execution:list
project:personalOwner	execution:delete
project:personalOwner	agent:create
project:personalOwner	agent:read
project:personalOwner	agent:update
project:personalOwner	agent:delete
project:personalOwner	agent:list
project:personalOwner	agent:execute
project:personalOwner	agent:publish
project:personalOwner	agent:unpublish
project:personalOwner	projectAiPreference:create
project:personalOwner	projectAiPreference:read
project:personalOwner	projectAiPreference:update
project:personalOwner	projectAiPreference:delete
project:personalOwner	projectAiPreference:list
project:personalOwner	credential:share
project:personalOwner	credential:move
project:personalOwner	credential:connect
project:personalOwner	credential:createEndUser
project:personalOwner	credential:create
project:personalOwner	credential:read
project:personalOwner	credential:update
project:personalOwner	credential:delete
project:personalOwner	credential:list
project:personalOwner	project:read
project:personalOwner	project:list
project:personalOwner	project:export
project:personalOwner	workflow:share
project:personalOwner	workflow:execute
project:personalOwner	workflow:execute-chat
project:personalOwner	workflow:export
project:personalOwner	workflow:import
project:personalOwner	workflow:move
project:personalOwner	workflow:create
project:personalOwner	workflow:read
project:personalOwner	workflow:update
project:personalOwner	workflow:delete
project:personalOwner	workflow:list
project:personalOwner	folder:create
project:personalOwner	folder:read
project:personalOwner	folder:update
project:personalOwner	folder:delete
project:personalOwner	folder:list
project:personalOwner	folder:move
project:personalOwner	dataTable:create
project:personalOwner	dataTable:read
project:personalOwner	dataTable:update
project:personalOwner	dataTable:delete
project:personalOwner	dataTable:readRow
project:personalOwner	dataTable:writeRow
project:personalOwner	dataTable:readColumn
project:personalOwner	dataTable:writeColumn
project:personalOwner	dataTable:listProject
project:personalOwner	execution:reveal
project:personalOwner	workflow:publish
project:personalOwner	workflow:enableRedaction
project:personalOwner	workflow:disableRedaction
project:editor	workflow:unpublish
project:editor	execution:read
project:editor	execution:list
project:editor	execution:delete
project:editor	agent:create
project:editor	agent:read
project:editor	agent:update
project:editor	agent:delete
project:editor	agent:list
project:editor	agent:execute
project:editor	agent:publish
project:editor	agent:unpublish
project:editor	projectAiPreference:create
project:editor	projectAiPreference:read
project:editor	projectAiPreference:update
project:editor	projectAiPreference:delete
project:editor	projectAiPreference:list
project:editor	credential:connect
project:editor	credential:create
project:editor	credential:read
project:editor	credential:update
project:editor	credential:delete
project:editor	credential:list
project:editor	project:read
project:editor	project:list
project:editor	project:export
project:editor	projectVariable:create
project:editor	projectVariable:read
project:editor	projectVariable:update
project:editor	projectVariable:delete
project:editor	projectVariable:list
project:editor	workflow:execute
project:editor	workflow:execute-chat
project:editor	workflow:export
project:editor	workflow:import
project:editor	workflow:create
project:editor	workflow:read
project:editor	workflow:update
project:editor	workflow:delete
project:editor	workflow:list
project:editor	folder:create
project:editor	folder:read
project:editor	folder:update
project:editor	folder:delete
project:editor	folder:list
project:editor	dataTable:create
project:editor	dataTable:read
project:editor	dataTable:update
project:editor	dataTable:delete
project:editor	dataTable:readRow
project:editor	dataTable:writeRow
project:editor	dataTable:readColumn
project:editor	dataTable:writeColumn
project:editor	dataTable:listProject
project:editor	workflow:publish
project:viewer	execution:read
project:viewer	execution:list
project:viewer	agent:read
project:viewer	agent:list
project:viewer	agent:execute
project:viewer	projectAiPreference:read
project:viewer	projectAiPreference:list
project:viewer	credential:read
project:viewer	credential:list
project:viewer	project:read
project:viewer	project:list
project:viewer	project:export
project:viewer	projectVariable:read
project:viewer	projectVariable:list
project:viewer	workflow:execute-chat
project:viewer	workflow:export
project:viewer	workflow:read
project:viewer	workflow:list
project:viewer	folder:read
project:viewer	folder:list
project:viewer	dataTable:read
project:viewer	dataTable:readRow
project:viewer	dataTable:readColumn
project:viewer	dataTable:listProject
project:chatUser	agent:execute
project:chatUser	workflow:execute-chat
credential:owner	credential:unshare
credential:owner	credential:share
credential:owner	credential:move
credential:owner	credential:connect
credential:owner	credential:createEndUser
credential:owner	credential:read
credential:owner	credential:update
credential:owner	credential:delete
credential:user	credential:connect
credential:user	credential:read
workflow:owner	workflow:unpublish
workflow:owner	workflow:unshare
workflow:owner	execution:read
workflow:owner	execution:list
workflow:owner	execution:delete
workflow:owner	workflow:share
workflow:owner	workflow:execute
workflow:owner	workflow:execute-chat
workflow:owner	workflow:export
workflow:owner	workflow:move
workflow:owner	workflow:read
workflow:owner	workflow:update
workflow:owner	workflow:delete
workflow:owner	execution:reveal
workflow:owner	workflow:publish
workflow:owner	workflow:enableRedaction
workflow:owner	workflow:disableRedaction
workflow:editor	workflow:unpublish
workflow:editor	execution:read
workflow:editor	execution:list
workflow:editor	execution:delete
workflow:editor	workflow:execute
workflow:editor	workflow:execute-chat
workflow:editor	workflow:export
workflow:editor	workflow:read
workflow:editor	workflow:update
workflow:editor	workflow:publish
secretsProviderConnection:owner	externalSecretsProvider:sync
secretsProviderConnection:owner	externalSecretsProvider:read
secretsProviderConnection:owner	externalSecretsProvider:update
secretsProviderConnection:owner	externalSecretsProvider:delete
secretsProviderConnection:owner	externalSecretsProvider:list
secretsProviderConnection:owner	externalSecret:list
secretsProviderConnection:user	externalSecretsProvider:read
secretsProviderConnection:user	externalSecretsProvider:list
secretsProviderConnection:user	externalSecret:list
\.


--
-- Data for Name: scheduled_job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.scheduled_job (id, name, "taskType", payload, kind, "cronExpression", timezone, "intervalSeconds", "fireAt", enabled, "nextRunAt", "lastFiredAt", "maxAttempts", "createdAt", "updatedAt", "recurrenceUnit", "recurrenceSize", "misfirePolicy", "misfireGraceSeconds", "ownerType", "ownerId", "ownerMemberId", "orphanedAt", "concurrencyLimit") FROM stdin;
\.


--
-- Data for Name: scheduled_task; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.scheduled_task (id, "jobId", "taskType", payload, "scheduledFor", "runAt", status, attempts, "maxAttempts", "claimedBy", "leaseExpiresAt", "leaseEpoch", "startedAt", "finishedAt", "errorMessage", "createdAt", "dispatchedAt", "missedAfter") FROM stdin;
\.


--
-- Data for Name: scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.scope (slug, "displayName", description) FROM stdin;
workflow:unpublish	Unpublish Workflow	Allows unpublishing workflows.
workflow:unshare	Unshare Workflow	Allows removing workflow shares.
credential:unshare	Unshare Credential	Allows removing credential shares.
project:manageMembers	Manage Project Members	Allows adding members to a project, changing a member's project role, and removing members.
execution:read	View Execution	Allows viewing executions of workflows the role can view.
execution:list	List Executions	Allows listing executions of workflows the role can view.
execution:delete	Delete Execution	Allows deleting executions of workflows in the project.
agent:create	Create Agent	Allows creating new agents in a project.
agent:read	Read Agent	Allows reading agent configuration and history.
agent:update	Update Agent	Allows updating, building, publishing, and managing integrations of agents.
agent:delete	Delete Agent	Allows deleting agents.
agent:list	List Agents	Allows listing agents in a project.
agent:execute	Execute Agent	Allows running agents in chat.
agent:publish	Publish Agent	Allows publishing agents.
agent:unpublish	Unpublish Agent	Allows unpublishing agents.
agent:manage	agent:manage	\N
aiAssistant:manage	Manage AI Usage	Allows managing AI Usage settings.
aiPreference:create	aiPreference:create	\N
aiPreference:read	Read AI Preferences	Allows reading the AI preferences saved for the instance, the user, and their projects.
aiPreference:update	aiPreference:update	\N
aiPreference:delete	aiPreference:delete	\N
aiPreference:list	aiPreference:list	\N
projectAiPreference:create	projectAiPreference:create	\N
projectAiPreference:read	projectAiPreference:read	\N
projectAiPreference:update	projectAiPreference:update	\N
projectAiPreference:delete	projectAiPreference:delete	\N
projectAiPreference:list	projectAiPreference:list	\N
annotationTag:create	Create Annotation Tag	Allows creating new annotation tags.
annotationTag:read	annotationTag:read	\N
annotationTag:update	annotationTag:update	\N
annotationTag:delete	annotationTag:delete	\N
annotationTag:list	annotationTag:list	\N
auditLogs:manage	auditLogs:manage	\N
banner:dismiss	banner:dismiss	\N
community:register	community:register	\N
communityPackage:install	communityPackage:install	\N
communityPackage:uninstall	communityPackage:uninstall	\N
communityPackage:update	communityPackage:update	\N
communityPackage:list	communityPackage:list	\N
communityPackage:manage	communityPackage:manage	\N
credential:share	credential:share	\N
credential:shareGlobally	credential:shareGlobally	\N
credential:move	credential:move	\N
credential:connect	Connect End-User Credential	Allows connecting an own account to an end-user credential.
credential:createEndUser	Manage End-User Credential	Allows creating, deleting, and changing the type of end-user credentials, which resolve to each user's own connection.
credential:manageInstance	Manage provider connections	Allows creating, updating, and deleting provider connections used by instance-level features. These connections are not available in workflows.
credential:use	Use Credential	Allows using any credential on the instance in a workflow, without being a member of its project. Without it, a role that can read credentials sees them but cannot select, test, or run them.
credential:create	credential:create	\N
credential:read	credential:read	\N
credential:update	credential:update	\N
credential:delete	credential:delete	\N
credential:list	credential:list	\N
credentialTypePolicy:manage	Manage Credential Type Policies	Allows managing which credential types are available, on the instance or in a project.
externalSecretsProvider:sync	externalSecretsProvider:sync	\N
externalSecretsProvider:create	externalSecretsProvider:create	\N
externalSecretsProvider:read	externalSecretsProvider:read	\N
externalSecretsProvider:update	externalSecretsProvider:update	\N
externalSecretsProvider:delete	externalSecretsProvider:delete	\N
externalSecretsProvider:list	externalSecretsProvider:list	\N
externalSecret:list	externalSecret:list	\N
eventBusDestination:test	eventBusDestination:test	\N
eventBusDestination:create	eventBusDestination:create	\N
eventBusDestination:read	eventBusDestination:read	\N
eventBusDestination:update	eventBusDestination:update	\N
eventBusDestination:delete	eventBusDestination:delete	\N
eventBusDestination:list	eventBusDestination:list	\N
ldap:sync	ldap:sync	\N
ldap:manage	ldap:manage	\N
license:manage	license:manage	\N
logStreaming:manage	logStreaming:manage	\N
nodeTypePolicy:manage	Manage Node Type Policies	Allows managing which node types are available, on the instance or in a project.
orchestration:read	orchestration:read	\N
orchestration:list	orchestration:list	\N
orchestration:manage	orchestration:manage	\N
project:create	project:create	\N
project:read	project:read	\N
project:update	project:update	\N
project:delete	project:delete	\N
project:list	project:list	\N
project:export	Export Project	Allows including projects in a portable package export.
saml:manage	saml:manage	\N
securityAudit:generate	securityAudit:generate	\N
securitySettings:manage	securitySettings:manage	\N
sourceControl:pull	sourceControl:pull	\N
sourceControl:push	sourceControl:push	\N
sourceControl:manage	sourceControl:manage	\N
sourceControl:read	sourceControl:read	\N
gitConnection:create	Create Git Connection	Allows creating Git connections and their authentication material.
gitConnection:read	Read Git Connection	Allows reading Git connection configuration. Secrets are never returned.
gitConnection:update	Update Git Connection	Allows updating Git connections, including their authentication material.
gitConnection:delete	Delete Git Connection	Allows deleting Git connections and their local files.
gitConnection:list	List Git Connections	Allows listing Git connections.
gitConnection:clone	Clone Git Connection	Allows cloning and removing the local working copy of a Git connection.
gitConnection:push	Push Git Connection	Allows pushing all projects linked to a Git connection to its remote repository.
gitConnection:manageProjects	Manage Git Connection Projects	Allows adding projects to and removing projects from a Git connection.
gitConnection:pull	Pull Git Connection	Allows importing all projects from a Git connection working copy into the instance.
tag:create	tag:create	\N
tag:read	tag:read	\N
tag:update	tag:update	\N
tag:delete	tag:delete	\N
tag:list	tag:list	\N
user:resetPassword	user:resetPassword	\N
user:changeRole	user:changeRole	\N
user:enforceMfa	user:enforceMfa	\N
user:generateInviteLink	user:generateInviteLink	\N
user:create	user:create	\N
user:read	user:read	\N
user:update	user:update	\N
user:delete	user:delete	\N
user:list	user:list	\N
variable:create	variable:create	\N
variable:read	variable:read	\N
variable:update	variable:update	\N
variable:delete	variable:delete	\N
variable:list	variable:list	\N
projectVariable:create	projectVariable:create	\N
projectVariable:read	projectVariable:read	\N
projectVariable:update	projectVariable:update	\N
projectVariable:delete	projectVariable:delete	\N
projectVariable:list	projectVariable:list	\N
workersView:manage	workersView:manage	\N
workflow:share	workflow:share	\N
workflow:execute	workflow:execute	\N
workflow:execute-chat	Execute Workflow in Chat	Allows executing workflows in chat.
workflow:export	Export Workflow	Allows including workflows in a portable package export.
workflow:import	Import Workflow	Allows importing workflows from a portable package into the project.
workflow:move	workflow:move	\N
workflow:activate	workflow:activate	\N
workflow:deactivate	workflow:deactivate	\N
workflow:create	workflow:create	\N
workflow:read	workflow:read	\N
workflow:update	workflow:update	\N
workflow:delete	workflow:delete	\N
workflow:list	workflow:list	\N
folder:create	folder:create	\N
folder:read	folder:read	\N
folder:update	folder:update	\N
folder:delete	folder:delete	\N
folder:list	folder:list	\N
folder:move	folder:move	\N
insights:list	insights:list	\N
insights:read	Read Insights	Allows reading insights data.
oidc:manage	oidc:manage	\N
provisioning:manage	provisioning:manage	\N
dataTable:create	dataTable:create	\N
dataTable:read	dataTable:read	\N
dataTable:update	dataTable:update	\N
dataTable:delete	dataTable:delete	\N
dataTable:list	dataTable:list	\N
dataTable:readRow	dataTable:readRow	\N
dataTable:writeRow	dataTable:writeRow	\N
dataTable:readColumn	dataTable:readColumn	\N
dataTable:writeColumn	dataTable:writeColumn	\N
dataTable:listProject	dataTable:listProject	\N
execution:retry	execution:retry	\N
execution:get	execution:get	\N
execution:reveal	execution:reveal	\N
testRun:read	Read Test Run	Allows reading evaluation test runs and their per-case results.
testRun:list	List Test Runs	Allows listing evaluation test runs for a workflow.
workflowTags:update	workflowTags:update	\N
workflowTags:list	workflowTags:list	\N
role:manage	role:manage	\N
role:read	role:read	\N
role:manageProject	Manage project roles	Allows creating, editing, and deleting project role definitions.
role:list	role:list	\N
mcp:manage	mcp:manage	\N
mcp:oauth	mcp:oauth	\N
mcpApiKey:create	mcpApiKey:create	\N
mcpApiKey:rotate	mcpApiKey:rotate	\N
chatHub:manage	chatHub:manage	\N
chatHub:message	chatHub:message	\N
chatHubAgent:create	chatHubAgent:create	\N
chatHubAgent:read	chatHubAgent:read	\N
chatHubAgent:update	chatHubAgent:update	\N
chatHubAgent:delete	chatHubAgent:delete	\N
chatHubAgent:list	chatHubAgent:list	\N
breakingChanges:list	breakingChanges:list	\N
breakingChanges:migrate	breakingChanges:migrate	\N
apiKey:manage	apiKey:manage	\N
apiKey:create	apiKey:create	\N
apiKey:update	apiKey:update	\N
encryptionKey:manage	Manage Encryption Keys	Allows listing and rotating instance encryption keys.
credentialResolver:create	credentialResolver:create	\N
credentialResolver:read	credentialResolver:read	\N
credentialResolver:update	credentialResolver:update	\N
credentialResolver:delete	credentialResolver:delete	\N
credentialResolver:list	credentialResolver:list	\N
instanceAi:message	instanceAi:message	\N
instanceAi:manage	instanceAi:manage	\N
instanceAi:gateway	instanceAi:gateway	\N
instanceAi:eval	instanceAi:eval	\N
roleMappingRule:create	roleMappingRule:create	\N
roleMappingRule:read	roleMappingRule:read	\N
roleMappingRule:update	roleMappingRule:update	\N
roleMappingRule:delete	roleMappingRule:delete	\N
roleMappingRule:list	roleMappingRule:list	\N
otel:manage	otel:manage	\N
workflow:publish	Publish Workflow	Allows publishing workflows.
workflow:enableRedaction	workflow:enableRedaction	\N
workflow:disableRedaction	workflow:disableRedaction	\N
\.


--
-- Data for Name: secrets_provider_connection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.secrets_provider_connection (id, "providerKey", type, "encryptedSettings", "isEnabled", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.settings (key, value, "loadOnStartup") FROM stdin;
userManagement.isInstanceOwnerSetUp	false	t
ui.banners.dismissed	["V1"]	t
features.ldap	{"loginEnabled":false,"loginLabel":"","connectionUrl":"","allowUnauthorizedCerts":false,"connectionSecurity":"none","connectionPort":389,"baseDn":"","bindingAdminDn":"","bindingAdminPassword":"","firstNameAttribute":"","lastNameAttribute":"","emailAttribute":"","loginIdAttribute":"","ldapIdAttribute":"","userFilter":"","synchronizationEnabled":false,"synchronizationInterval":60,"searchPageSize":0,"searchTimeout":60,"enforceEmailUniqueness":true}	t
chat.access.enabled	false	t
instanceAi.settings	{"enabled":true,"permissions":{"createWorkflow":"require_approval","updateWorkflow":"require_approval","runWorkflow":"require_approval","publishWorkflow":"require_approval","deleteWorkflow":"require_approval","createCredential":"require_approval","deleteCredential":"require_approval","createFolder":"require_approval","deleteFolder":"require_approval","moveWorkflowToFolder":"require_approval","tagWorkflow":"require_approval","createDataTable":"require_approval","deleteDataTable":"require_approval","mutateDataTableSchema":"require_approval","mutateDataTableRows":"require_approval","cleanupTestExecutions":"require_approval","readFilesystem":"require_approval","fetchUrl":"require_approval","webSearch":"require_approval","restoreWorkflowVersion":"require_approval","executeMcpTool":"require_approval"},"mcpServers":"","mcpAccessEnabled":true,"sandboxEnabled":true,"sandboxImage":"daytonaio/sandbox:0.5.0","sandboxTimeout":300000,"modelName":"openai/gpt-4o-mini","searchDisabled":false,"n8nSandboxServiceUrl":"http://127.0.0.1:8080","localGatewayDisabled":false,"browserUseEnabled":true,"sandboxProvider":"n8n-sandbox"}	t
instanceAi.setupCompletedAt	2026-09-24T10:43:09.514Z	f
mcp.access.enabled	true	t
mcp.autoExposeNewWorkflows	true	t
\.


--
-- Data for Name: shared_credentials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shared_credentials ("credentialsId", "projectId", role, "createdAt", "updatedAt") FROM stdin;
ppHdQYPLGXKAxrFp	fTmrDZq0AVhIHWUd	credential:owner	2026-10-07 10:18:06.604+00	2026-10-07 10:18:06.604+00
yp5BXBvmmvBxZfxN	fTmrDZq0AVhIHWUd	credential:owner	2026-10-09 09:23:05.053+00	2026-10-09 09:23:05.053+00
ooGCZ0CKuMFNRmHQ	fTmrDZq0AVhIHWUd	credential:owner	2026-10-12 04:51:49.702+00	2026-10-12 04:51:49.702+00
\.


--
-- Data for Name: shared_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shared_workflow ("workflowId", "projectId", role, "createdAt", "updatedAt") FROM stdin;
475dbc08-2252-45	fTmrDZq0AVhIHWUd	workflow:owner	2026-11-30 16:57:56.502+00	2026-11-30 16:57:56.502+00
c693e161-63c9-4a	fTmrDZq0AVhIHWUd	workflow:owner	2026-11-30 16:57:56.502+00	2026-11-30 16:57:56.502+00
Sg2alI4qwUwcESfL	fTmrDZq0AVhIHWUd	workflow:owner	2026-11-30 16:57:56.502+00	2026-11-30 16:57:56.502+00
\.


--
-- Data for Name: tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tag_entity (name, "createdAt", "updatedAt", id) FROM stdin;
Content Creation	2026-09-25 08:14:03.802+00	2026-09-25 08:14:03.802+00	DPKuVVS748RADloe
Discord	2026-10-12 04:37:53.498+00	2026-10-12 04:37:53.498+00	yrZA3MHOuzuPlyfm
\.


--
-- Data for Name: test_case_execution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_case_execution (id, "testRunId", "executionId", status, "runAt", "completedAt", "errorCode", "errorDetails", metrics, "createdAt", "updatedAt", inputs, outputs, "runIndex") FROM stdin;
\.


--
-- Data for Name: test_run; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_run (id, "workflowId", status, "errorCode", "errorDetails", "runAt", "completedAt", metrics, "createdAt", "updatedAt", "runningInstanceId", "cancelRequested", "workflowVersionId", "evaluationConfigId", "evaluationConfigSnapshot", "collectionId") FROM stdin;
\.


--
-- Data for Name: token_exchange_jti; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.token_exchange_jti (jti, "expiresAt", "createdAt") FROM stdin;
\.


--
-- Data for Name: trusted_key; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.trusted_key ("sourceId", kid, data, "createdAt") FROM stdin;
\.


--
-- Data for Name: trusted_key_source; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.trusted_key_source (id, type, config, status, "lastError", "lastRefreshedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: type_availability_policy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.type_availability_policy (id, kind, rules, version, "updatedBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: type_availability_policy_attachment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.type_availability_policy_attachment ("scopeId", "policyId", priority, "isFloor", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: type_availability_policy_scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.type_availability_policy_scope (id, kind, "projectId", "defaultAction", version, "updatedBy", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."user" (id, email, "firstName", "lastName", password, "personalizationAnswers", "createdAt", "updatedAt", settings, disabled, "mfaEnabled", "mfaSecret", "mfaRecoveryCodes", "lastActiveAt", "roleSlug") FROM stdin;
5ebad3d5-359e-48f1-9023-985529745611	\N	\N	\N	\N	\N	2026-11-30 09:41:09.455+00	2026-11-30 09:41:09.455+00	{"userActivated": false}	f	f	\N	\N	\N	global:owner
350c50ca-4ea5-4b96-92ab-36837ac80e70	syaco.web@gmail.com	syaco	web	$2a$10$LY81cPrVlrfglQLkUfNYHOT5JGLThmT0JySQWJtfPXp0dVZLoRWrC	{"version":"v4","personalization_survey_submitted_at":"2026-09-23T10:40:22.728Z","personalization_survey_n8n_version":"2.40.5","automationGoalDevops":["monitoring-alerting","incident-response"],"companySize":"<20","companyType":"saas","role":"devops","reportedSource":"google"}	2026-09-23 10:33:16.706+00	2026-11-27 08:08:03+00	{"userActivated":false,"easyAIWorkflowOnboarded":true,"mcpJsonNudge":{"impressions":1}}	f	f	\N	\N	2026-11-27	global:owner
\.


--
-- Data for Name: user_api_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_api_keys (id, "userId", label, "apiKey", "createdAt", "updatedAt", scopes, audience, "lastUsedAt") FROM stdin;
\.


--
-- Data for Name: user_favorites; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_favorites (id, "userId", "resourceId", "resourceType") FROM stdin;
\.


--
-- Data for Name: variables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.variables (key, type, value, id, "projectId") FROM stdin;
\.


--
-- Data for Name: webhook_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.webhook_entity ("webhookPath", method, node, "webhookId", "pathLength", "workflowId") FROM stdin;
\.


--
-- Data for Name: workflow_builder_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_builder_session (id, "workflowId", "userId", messages, "previousSummary", "createdAt", "updatedAt", "activeVersionCardId", "resumeAfterRestoreMessageId") FROM stdin;
\.


--
-- Data for Name: workflow_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_dependency (id, "workflowId", "workflowVersionId", "dependencyType", "dependencyKey", "dependencyInfo", "indexVersionId", "createdAt", "publishedVersionId") FROM stdin;
1	475dbc08-2252-45	1	nodeType	n8n-nodes-base.scheduleTrigger	{"nodeId":"f1-node-schedule","nodeVersion":1.2}	2	2026-11-30 10:06:48.952+00	\N
2	475dbc08-2252-45	1	nodeType	n8n-nodes-base.webhook	{"nodeId":"f1-node-webhook-idea","nodeVersion":2}	2	2026-11-30 10:06:48.952+00	\N
3	475dbc08-2252-45	1	webhookPath	flow1-request-idea	{"nodeId":"f1-node-webhook-idea","nodeVersion":2}	2	2026-11-30 10:06:48.952+00	\N
4	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-get-solutions","nodeVersion":4.2}	2	2026-11-30 10:06:48.952+00	\N
5	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-feed-techtalkthai","nodeVersion":4.2}	2	2026-11-30 10:06:48.952+00	\N
6	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-feed-blognone","nodeVersion":4.2}	2	2026-11-30 10:06:48.952+00	\N
7	475dbc08-2252-45	1	nodeType	n8n-nodes-base.merge	{"nodeId":"f1-node-merge-feeds","nodeVersion":3.2}	2	2026-11-30 10:06:48.952+00	\N
8	475dbc08-2252-45	1	nodeType	n8n-nodes-base.code	{"nodeId":"f1-node-build-prompt","nodeVersion":2}	2	2026-11-30 10:06:48.952+00	\N
9	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-gemini-ai","nodeVersion":4.2}	2	2026-11-30 10:06:48.952+00	\N
10	475dbc08-2252-45	1	nodeType	n8n-nodes-base.code	{"nodeId":"f1-node-parse-suggestions","nodeVersion":2}	2	2026-11-30 10:06:48.952+00	\N
11	475dbc08-2252-45	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f1-node-save-postgres","nodeVersion":2.5}	2	2026-11-30 10:06:48.952+00	\N
12	475dbc08-2252-45	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f1-node-save-postgres","nodeVersion":2.5}	2	2026-11-30 10:06:48.952+00	\N
13	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-notify-discord","nodeVersion":4.2}	2	2026-11-30 10:06:48.952+00	\N
14	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.scheduleTrigger	{"nodeId":"f2-node-schedule","nodeVersion":1.2}	2	2026-11-30 10:06:49.086+00	\N
15	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.webhook	{"nodeId":"f2-node-webhook-run","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
16	c693e161-63c9-4a	1	webhookPath	flow2-run-publisher	{"nodeId":"f2-node-webhook-run","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
17	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-get-solutions","nodeVersion":4.2}	2	2026-11-30 10:06:49.086+00	\N
18	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f2-node-load-processed","nodeVersion":2.5}	2	2026-11-30 10:06:49.086+00	\N
19	c693e161-63c9-4a	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f2-node-load-processed","nodeVersion":2.5}	2	2026-11-30 10:06:49.086+00	\N
20	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.merge	{"nodeId":"f2-node-merge-sources","nodeVersion":3.2}	2	2026-11-30 10:06:49.086+00	\N
21	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.code	{"nodeId":"f2-node-filter-new","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
22	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.if	{"nodeId":"f2-node-if-has-new","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
23	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.splitInBatches	{"nodeId":"f2-node-split-batches","nodeVersion":3}	2	2026-11-30 10:06:49.086+00	\N
24	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.if	{"nodeId":"f2-node-if-needs-ai","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
25	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f2-node-lock-processing","nodeVersion":2.5}	2	2026-11-30 10:06:49.086+00	\N
26	c693e161-63c9-4a	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f2-node-lock-processing","nodeVersion":2.5}	2	2026-11-30 10:06:49.086+00	\N
27	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.code	{"nodeId":"f2-node-build-prompts","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
28	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-gemini-a","nodeVersion":4.2}	2	2026-11-30 10:06:49.086+00	\N
29	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-gemini-b","nodeVersion":4.2}	2	2026-11-30 10:06:49.086+00	\N
30	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.code	{"nodeId":"f2-node-normalize-drafts","nodeVersion":2}	2	2026-11-30 10:06:49.086+00	\N
31	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f2-node-save-cte","nodeVersion":2.5}	2	2026-11-30 10:06:49.086+00	\N
32	c693e161-63c9-4a	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f2-node-save-cte","nodeVersion":2.5}	2	2026-11-30 10:06:49.086+00	\N
33	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-notify-discord","nodeVersion":4.2}	2	2026-11-30 10:06:49.086+00	\N
34	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.webhook	{"nodeId":"f3-node-webhook-answer","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
35	Sg2alI4qwUwcESfL	1	webhookPath	answer-question	{"nodeId":"f3-node-webhook-answer","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
36	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.code	{"nodeId":"f3-node-normalize-url","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
37	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f3-node-check-quota-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.118+00	\N
38	Sg2alI4qwUwcESfL	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f3-node-check-quota-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.118+00	\N
39	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.if	{"nodeId":"f3-node-if-exists","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
40	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.respondToWebhook	{"nodeId":"f3-node-respond-exists","nodeVersion":1.1}	2	2026-11-30 10:06:49.118+00	\N
41	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.if	{"nodeId":"f3-node-if-quota","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
42	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.respondToWebhook	{"nodeId":"f3-node-respond-quota","nodeVersion":1.1}	2	2026-11-30 10:06:49.118+00	\N
43	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-notify-quota","nodeVersion":4.2}	2	2026-11-30 10:06:49.118+00	\N
44	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.respondToWebhook	{"nodeId":"f3-node-respond-accepted","nodeVersion":1.1}	2	2026-11-30 10:06:49.118+00	\N
45	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-get-published-solutions","nodeVersion":4.2}	2	2026-11-30 10:06:49.118+00	\N
46	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.code	{"nodeId":"f3-node-build-prompt","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
47	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-gemini-lead","nodeVersion":4.2}	2	2026-11-30 10:06:49.118+00	\N
48	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.code	{"nodeId":"f3-node-filter-decision","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
49	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f3-node-save-candidate-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.118+00	\N
50	Sg2alI4qwUwcESfL	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f3-node-save-candidate-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.118+00	\N
51	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.if	{"nodeId":"f3-node-if-pending","nodeVersion":2}	2	2026-11-30 10:06:49.118+00	\N
52	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-notify-discord","nodeVersion":4.2}	2	2026-11-30 10:06:49.118+00	\N
53	475dbc08-2252-45	1	nodeType	n8n-nodes-base.scheduleTrigger	{"nodeId":"f1-node-schedule","nodeVersion":1.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
54	475dbc08-2252-45	1	nodeType	n8n-nodes-base.webhook	{"nodeId":"f1-node-webhook-idea","nodeVersion":2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
55	475dbc08-2252-45	1	webhookPath	flow1-request-idea	{"nodeId":"f1-node-webhook-idea","nodeVersion":2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
56	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-get-solutions","nodeVersion":4.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
57	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-feed-techtalkthai","nodeVersion":4.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
58	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-feed-blognone","nodeVersion":4.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
59	475dbc08-2252-45	1	nodeType	n8n-nodes-base.merge	{"nodeId":"f1-node-merge-feeds","nodeVersion":3.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
60	475dbc08-2252-45	1	nodeType	n8n-nodes-base.code	{"nodeId":"f1-node-build-prompt","nodeVersion":2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
61	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-gemini-ai","nodeVersion":4.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
62	475dbc08-2252-45	1	nodeType	n8n-nodes-base.code	{"nodeId":"f1-node-parse-suggestions","nodeVersion":2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
63	475dbc08-2252-45	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f1-node-save-postgres","nodeVersion":2.5}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
64	475dbc08-2252-45	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f1-node-save-postgres","nodeVersion":2.5}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
65	475dbc08-2252-45	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f1-node-notify-discord","nodeVersion":4.2}	2	2026-11-30 10:06:49.151+00	27e1df95-141d-44a4-8596-192ef833d124
66	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.scheduleTrigger	{"nodeId":"f2-node-schedule","nodeVersion":1.2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
67	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.webhook	{"nodeId":"f2-node-webhook-run","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
68	c693e161-63c9-4a	1	webhookPath	flow2-run-publisher	{"nodeId":"f2-node-webhook-run","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
69	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-get-solutions","nodeVersion":4.2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
70	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f2-node-load-processed","nodeVersion":2.5}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
71	c693e161-63c9-4a	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f2-node-load-processed","nodeVersion":2.5}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
72	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.merge	{"nodeId":"f2-node-merge-sources","nodeVersion":3.2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
73	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.code	{"nodeId":"f2-node-filter-new","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
74	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.if	{"nodeId":"f2-node-if-has-new","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
75	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.splitInBatches	{"nodeId":"f2-node-split-batches","nodeVersion":3}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
76	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.if	{"nodeId":"f2-node-if-needs-ai","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
77	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f2-node-lock-processing","nodeVersion":2.5}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
78	c693e161-63c9-4a	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f2-node-lock-processing","nodeVersion":2.5}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
79	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.code	{"nodeId":"f2-node-build-prompts","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
80	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-gemini-a","nodeVersion":4.2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
81	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-gemini-b","nodeVersion":4.2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
82	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.code	{"nodeId":"f2-node-normalize-drafts","nodeVersion":2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
83	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f2-node-save-cte","nodeVersion":2.5}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
84	c693e161-63c9-4a	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f2-node-save-cte","nodeVersion":2.5}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
85	c693e161-63c9-4a	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f2-node-notify-discord","nodeVersion":4.2}	2	2026-11-30 10:06:49.159+00	9dfd1f83-39c1-4b05-bd24-281f7e7034cc
86	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.webhook	{"nodeId":"f3-node-webhook-answer","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
87	Sg2alI4qwUwcESfL	1	webhookPath	answer-question	{"nodeId":"f3-node-webhook-answer","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
88	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.code	{"nodeId":"f3-node-normalize-url","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
89	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f3-node-check-quota-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
90	Sg2alI4qwUwcESfL	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f3-node-check-quota-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
91	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.if	{"nodeId":"f3-node-if-exists","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
92	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.respondToWebhook	{"nodeId":"f3-node-respond-exists","nodeVersion":1.1}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
93	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.if	{"nodeId":"f3-node-if-quota","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
94	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.respondToWebhook	{"nodeId":"f3-node-respond-quota","nodeVersion":1.1}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
95	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-notify-quota","nodeVersion":4.2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
96	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.respondToWebhook	{"nodeId":"f3-node-respond-accepted","nodeVersion":1.1}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
97	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-get-published-solutions","nodeVersion":4.2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
98	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.code	{"nodeId":"f3-node-build-prompt","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
99	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-gemini-lead","nodeVersion":4.2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
100	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.code	{"nodeId":"f3-node-filter-decision","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
101	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.postgres	{"nodeId":"f3-node-save-candidate-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
102	Sg2alI4qwUwcESfL	1	credentialId	ppHdQYPLGXKAxrFp	{"nodeId":"f3-node-save-candidate-db","nodeVersion":2.5}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
103	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.if	{"nodeId":"f3-node-if-pending","nodeVersion":2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
104	Sg2alI4qwUwcESfL	1	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"f3-node-notify-discord","nodeVersion":4.2}	2	2026-11-30 10:06:49.183+00	d4eef4c8-33ff-4c85-9e6e-7514962e9130
\.


--
-- Data for Name: workflow_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_entity (name, active, nodes, connections, "createdAt", "updatedAt", settings, "staticData", "pinData", "versionId", "triggerCount", id, meta, "parentFolderId", "isArchived", "versionCounter", description, "activeVersionId", "nodeGroups", "sourceWorkflowId") FROM stdin;
SyaCo Flow 1 - Solution Discovery	t	[{"parameters": {"rule": {"interval": [{"field": "days", "triggerAtHour": 10, "triggerAtMinute": 30}]}}, "id": "f1-node-schedule", "name": "Daily Trigger (10:30 AM)", "type": "n8n-nodes-base.scheduleTrigger", "typeVersion": 1.2, "position": [200, 360], "disabled": true}, {"parameters": {"httpMethod": "POST", "path": "flow1-request-idea", "responseMode": "onReceived", "options": {}}, "id": "f1-node-webhook-idea", "name": "Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 600], "webhookId": "flow1-request-idea"}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f1-node-get-solutions", "name": "Get Current Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [440, 480], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"url": "https://www.techtalkthai.com/feed/", "sendHeaders": true, "headerParameters": {"parameters": [{"name": "User-Agent", "value": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"}]}, "options": {"response": {"response": {"responseFormat": "text"}}, "timeout": 30000}}, "id": "f1-node-feed-techtalkthai", "name": "Fetch TechTalkThai Feed", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [660, 360], "onError": "continueRegularOutput", "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"url": "https://www.blognone.com/node/feed", "sendHeaders": true, "headerParameters": {"parameters": [{"name": "User-Agent", "value": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"}]}, "options": {"response": {"response": {"responseFormat": "text"}}, "timeout": 30000}}, "id": "f1-node-feed-blognone", "name": "Fetch Blognone Feed", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [660, 600], "onError": "continueRegularOutput", "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"mode": "chooseBranch", "chooseBranchMode": "waitForAll", "output": "specifiedInput", "useDataOfInput": "1", "numberInputs": 2}, "id": "f1-node-merge-feeds", "name": "Merge Feeds", "type": "n8n-nodes-base.merge", "typeVersion": 3.2, "position": [880, 480]}, {"parameters": {"jsCode": "// 1. Format existing SyaCo solutions\\nconst solItems = $('Get Current Solutions').all();\\nconst rawSolutions = solItems.flatMap(item => {\\n  const data = item.json;\\n  if (Array.isArray(data)) return data;\\n  if (Array.isArray(data?.data)) return data.data;\\n  return data ? [data] : [];\\n});\\nconst currentSolutions = rawSolutions.map(s => ({\\n  id: String(s.id),\\n  titleEn: s.titleEn || '',\\n  titleTh: s.titleTh || '',\\n  descEn: s.content?.en?.hero?.description || s.descEn || '',\\n  descTh: s.content?.th?.hero?.description || s.descTh || ''\\n})).filter(s => s.id && (s.titleEn || s.titleTh));\\n\\n// 2. Parse RSS Feeds\\nfunction parseRss(xmlText, sourceName) {\\n  if (!xmlText || typeof xmlText !== 'string') return [];\\n  const items = [];\\n  const itemBlocks = xmlText.match(/<item[\\\\s\\\\S]*?<\\\\/item>/gi) || [];\\n  for (const block of itemBlocks) {\\n    const titleMatch = block.match(/<title>(?:<!\\\\[CDATA\\\\[)?([\\\\s\\\\S]*?)(?:\\\\]\\\\]>)?<\\\\/title>/i);\\n    const descMatch = block.match(/<description>(?:<!\\\\[CDATA\\\\[)?([\\\\s\\\\S]*?)(?:\\\\]\\\\]>)?<\\\\/description>/i);\\n    const linkMatch = block.match(/<link>([\\\\s\\\\S]*?)<\\\\/link>/i);\\n    const title = (titleMatch ? titleMatch[1] : '').replace(/<!\\\\[CDATA\\\\[|\\\\]\\\\]>/g, '').trim();\\n    const desc = (descMatch ? descMatch[1] : '').replace(/<!\\\\[CDATA\\\\[|\\\\]\\\\]>/g, '').replace(/<[^>]+>/g, '').trim();\\n    const link = (linkMatch ? linkMatch[1] : '').trim();\\n    if (title) {\\n      items.push({ source: sourceName, title, desc: desc.slice(0, 300), link });\\n    }\\n  }\\n  return items;\\n}\\n\\nconst tttFeedText = $('Fetch TechTalkThai Feed').first()?.json?.data || $('Fetch TechTalkThai Feed').first()?.json || '';\\nconst bnFeedText = $('Fetch Blognone Feed').first()?.json?.data || $('Fetch Blognone Feed').first()?.json || '';\\n\\nconst allArticles = [\\n  ...parseRss(tttFeedText, 'TechTalkThai'),\\n  ...parseRss(bnFeedText, 'Blognone')\\n];\\n\\n// 3. Filter enterprise B2B tech trends\\nconst keywords = ['erp', 'plc', 'data pipeline', 'legacy', 'modbus', 'iot', 'factory', 'automation', 'cloud', 'migration', 'database', 'warehouse', 'logistics', 'tracking', 'api', 'scada', 'sensor', 'sap', 'middleware', 'integration', 'devops'];\\nconst filteredTrends = allArticles.filter(a => {\\n  const text = (a.title + ' ' + a.desc).toLowerCase();\\n  return keywords.some(k => text.includes(k));\\n}).slice(0, 8);\\n\\n// 4. Check for target solution passed via Webhook\\nlet webhookPayload = null;\\ntry {\\n  webhookPayload = $('Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48').first()?.json?.body || $('Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48').first()?.json || null;\\n} catch (e) {\\n  webhookPayload = null;\\n}\\n\\nconst targetSolutionId = webhookPayload?.target_solution_id ? String(webhookPayload.target_solution_id).trim() : null;\\nconst targetSolutionTitle = webhookPayload?.target_solution_title ? String(webhookPayload.target_solution_title).trim() : null;\\n\\nlet targetSolution = null;\\nif (targetSolutionId) {\\n  targetSolution = currentSolutions.find(s => s.id === targetSolutionId);\\n}\\nif (!targetSolution && targetSolutionTitle) {\\n  const lowerTitle = targetSolutionTitle.toLowerCase();\\n  targetSolution = currentSolutions.find(s =>\\n    s.titleEn.toLowerCase().includes(lowerTitle) ||\\n    s.titleTh.toLowerCase().includes(lowerTitle) ||\\n    lowerTitle.includes(s.titleEn.toLowerCase())\\n  );\\n}\\n\\n// 5. Construct Gemini Prompt\\nlet taskDescription = '';\\nif (targetSolution) {\\n  taskDescription = [\\n    `## Task: Propose High-Value Adjacent Solution Extending \\"${targetSolution.titleEn}\\" (ID: \\"${targetSolution.id}\\")`,\\n    `CRITICAL REQUIREMENT: The user has explicitly selected base solution ID \\"${targetSolution.id}\\" (${targetSolution.titleEn}).`,\\n    `You MUST design an adjacent solution that directly extends and complements base solution ID \\"${targetSolution.id}\\".`,\\n    `Analyze the enterprise tech trends and find architectural synergies, IoT/data integrations, or modern automation capabilities that expand this specific base solution.`,\\n    `STRICT RULE: \\"baseSolutionId\\" in your JSON output MUST BE EXACTLY \\"${targetSolution.id}\\". Do NOT use any other ID.`\\n  ].join('\\\\n');\\n} else {\\n  taskDescription = [\\n    '## Task: Propose One High-Value Adjacent Solution',\\n    'Analyze the enterprise tech trends and match them with the most relevant existing solution in the SyaCo catalog.',\\n    'DIVERSITY REQUIREMENT: Previous proposals have heavily over-indexed on solution ID 11 (AI & Automation). Do NOT default to ID 11 unless the trends strictly cannot fit anything else.',\\n    'Actively prioritize and explore under-represented enterprise solution pillars:',\\n    '- ID 9: Smart Inventory & Warehouse (WMS, inventory optimization, RFID/barcode, automated storage)',\\n    '- ID 8: Real-time Tracking & Logistics (fleet telematics, route planning, cold-chain tracking)',\\n    '- ID 7: Data Integration & APIs (enterprise pipelines, ERP/SAP integration, PLC/SCADA data gateway)',\\n    '- ID 10: Analytics & Dashboard (executive BI, manufacturing KPIs, operational analytics)',\\n    '- ID 12: Enterprise Web & Mobile Apps (field operations, offline-first mobile workflows)',\\n    '- ID 13: Alerts & Notification System (critical incident escalations, automated dispatch)',\\n    '- ID 14: Digital Growth & Performance',\\n    'Propose ONE high-value adjacent enterprise solution that builds upon your chosen base solution (1 logical step expansion, not a random pivot).'\\n  ].join('\\\\n');\\n}\\n\\nconst prompt = [\\n  'You are the Principal Enterprise Solution Architect for SyaCo (https://www.syaco.co.th), a premier enterprise software and digital transformation engineering firm in Thailand.',\\n  '',\\n  '## Context: Current SyaCo Solutions Catalog',\\n  JSON.stringify(currentSolutions, null, 2),\\n  '',\\n  '## Context: Latest Enterprise Tech Trends & Discussions',\\n  JSON.stringify(filteredTrends, null, 2),\\n  '',\\n  taskDescription,\\n  '',\\n  '## Strict Requirements:',\\n  '1. Strict Bilingual (Thai and English) for all titles, descriptions, results, problems, and target audience.',\\n  '2. Results section: 2-4 qualitative enterprise value outcomes. DO NOT FABRICATE QUANTITATIVE STATISTICS OR FAKE METRICS (e.g., do not say \\"reduces cost by 45%\\"). Focus on concrete architectural, operational, and business reliability improvements.',\\n  '3. Problems section: 3-5 real-world pain points faced by enterprise managers / CTOs.',\\n  '4. Target audience: 3-4 specific stakeholder roles in mid-to-large organizations in Thailand/Southeast Asia.',\\n  '5. Features: 2-4 core technological features (labelTh, labelEn).',\\n  targetSolution\\n    ? `6. Base Solution: baseSolutionId MUST BE EXACTLY \\"${targetSolution.id}\\".`\\n    : '6. Base Solution: Must set baseSolutionId to the exact string ID of the chosen solution from the catalog (e.g. \\"7\\", \\"8\\", \\"9\\", \\"10\\", \\"11\\", \\"12\\", \\"13\\", \\"14\\").',\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBody = {\\n  contents: [{ parts: [{ text: prompt }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        baseSolutionId: {\\n          type: 'STRING',\\n          description: targetSolution\\n            ? `Must be exact ID: ${targetSolution.id}`\\n            : 'The exact ID of the existing SyaCo solution being extended from the catalog'\\n        },\\n        titleTh: { type: 'STRING' },\\n        titleEn: { type: 'STRING' },\\n        descriptionTh: { type: 'STRING' },\\n        descriptionEn: { type: 'STRING' },\\n        rationale: { type: 'STRING' },\\n        features: {\\n          type: 'ARRAY',\\n          items: {\\n            type: 'OBJECT',\\n            properties: {\\n              labelTh: { type: 'STRING' },\\n              labelEn: { type: 'STRING' }\\n            },\\n            required: ['labelTh', 'labelEn']\\n          }\\n        },\\n        contentAi: {\\n          type: 'OBJECT',\\n          properties: {\\n            th: {\\n              type: 'OBJECT',\\n              properties: {\\n                results: { type: 'ARRAY', items: { type: 'STRING' } },\\n                problems: { type: 'ARRAY', items: { type: 'STRING' } },\\n                targetAudience: { type: 'ARRAY', items: { type: 'STRING' } }\\n              },\\n              required: ['results', 'problems', 'targetAudience']\\n            },\\n            en: {\\n              type: 'OBJECT',\\n              properties: {\\n                results: { type: 'ARRAY', items: { type: 'STRING' } },\\n                problems: { type: 'ARRAY', items: { type: 'STRING' } },\\n                targetAudience: { type: 'ARRAY', items: { type: 'STRING' } }\\n              },\\n              required: ['results', 'problems', 'targetAudience']\\n            }\\n          },\\n          required: ['th', 'en']\\n        }\\n      },\\n      required: ['baseSolutionId', 'titleTh', 'titleEn', 'descriptionTh', 'descriptionEn', 'rationale', 'features', 'contentAi']\\n    }\\n  }\\n};\\n\\nreturn [{ json: { geminiBody } }];"}, "id": "f1-node-build-prompt", "name": "Filter Topics & Build Adjacent Prompt", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1100, 480]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBody }}", "options": {"timeout": 30000}}, "id": "f1-node-gemini-ai", "name": "AI Gap & Solution Analysis", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1320, 480], "retryOnFail": true, "maxTries": 5, "waitBetweenTries": 5000}, {"parameters": {"jsCode": "const candidates = $input.first()?.json?.candidates || [];\\nconst rawText = candidates[0]?.content?.parts?.[0]?.text || '{}';\\nconst cleanedText = rawText\\n  .replace(/^```(?:json)?\\\\s*/i, '')\\n  .replace(/\\\\s*```$/i, '')\\n  .trim();\\n\\nlet data = {};\\ntry {\\n  data = JSON.parse(cleanedText);\\n} catch (e) {\\n  throw new Error('Failed to parse Gemini JSON output: ' + e.message);\\n}\\n\\nreturn [{\\n  json: {\\n    base_solution_id: String(data.baseSolutionId || ''),\\n    title_th: String(data.titleTh || '').trim(),\\n    title_en: String(data.titleEn || '').trim(),\\n    description_th: String(data.descriptionTh || '').trim(),\\n    description_en: String(data.descriptionEn || '').trim(),\\n    rationale: String(data.rationale || '').trim(),\\n    features_json: JSON.stringify(data.features || []),\\n    content_ai_json: JSON.stringify(data.contentAi || { th: {}, en: {} }),\\n    features: data.features || [],\\n    content_ai: data.contentAi || { th: {}, en: {} }\\n  }\\n}];"}, "id": "f1-node-parse-suggestions", "name": "Parse Solution Suggestions", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1540, 480]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO solution_suggestions (base_solution_id, title_th, title_en, description_th, description_en, rationale, features, content_ai, status)\\nVALUES (\\n  $1, $2, $3, $4, $5, $6,\\n  $7::jsonb, $8::jsonb,\\n  'pending_review'\\n)\\nRETURNING *;", "options": {"queryReplacement": "={{ [$json.base_solution_id, $json.title_th, $json.title_en, $json.description_th, $json.description_en, $json.rationale, $json.features_json, $json.content_ai_json] }}"}}, "id": "f1-node-save-postgres", "name": "Save to Postgres", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [1760, 480], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow1_suggestion',\\n  suggestion: {\\n    id: $json.id,\\n    base_solution_id: $json.base_solution_id,\\n    title_th: $json.title_th,\\n    title_en: $json.title_en,\\n    description_th: $json.description_th,\\n    description_en: $json.description_en,\\n    rationale: $json.rationale,\\n    features: $json.features,\\n    content_ai: $json.content_ai\\n  }\\n} }}", "options": {"timeout": 30000}}, "id": "f1-node-notify-discord", "name": "Notify Discord", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1980, 480], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}]	{"Daily Trigger (10:30 AM)": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}]]}, "Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}]]}, "Get Current Solutions": {"main": [[{"node": "Fetch TechTalkThai Feed", "type": "main", "index": 0}, {"node": "Fetch Blognone Feed", "type": "main", "index": 0}]]}, "Fetch TechTalkThai Feed": {"main": [[{"node": "Merge Feeds", "type": "main", "index": 0}]]}, "Fetch Blognone Feed": {"main": [[{"node": "Merge Feeds", "type": "main", "index": 1}]]}, "Merge Feeds": {"main": [[{"node": "Filter Topics & Build Adjacent Prompt", "type": "main", "index": 0}]]}, "Filter Topics & Build Adjacent Prompt": {"main": [[{"node": "AI Gap & Solution Analysis", "type": "main", "index": 0}]]}, "AI Gap & Solution Analysis": {"main": [[{"node": "Parse Solution Suggestions", "type": "main", "index": 0}]]}, "Parse Solution Suggestions": {"main": [[{"node": "Save to Postgres", "type": "main", "index": 0}]]}, "Save to Postgres": {"main": [[{"node": "Notify Discord", "type": "main", "index": 0}]]}}	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.068+00	{"executionOrder": "v1", "saveDataErrorExecution": "all", "saveExecutionProgress": true, "timezone": "Asia/Bangkok"}	\N	{}	27e1df95-141d-44a4-8596-192ef833d124	1	475dbc08-2252-45	{}	\N	f	1	\N	27e1df95-141d-44a4-8596-192ef833d124	[]	\N
SyaCo Flow 2 - Content Creator & Publisher	t	[{"parameters": {"rule": {"interval": [{"field": "days", "triggerAtHour": 11, "triggerAtMinute": 30}]}}, "id": "f2-node-schedule", "name": "Daily Trigger (11:30 AM)", "type": "n8n-nodes-base.scheduleTrigger", "typeVersion": 1.2, "position": [200, 280], "disabled": true}, {"parameters": {"httpMethod": "POST", "path": "flow2-run-publisher", "responseMode": "onReceived", "options": {}}, "id": "f2-node-webhook-run", "name": "Webhook \\u0e23\\u0e31\\u0e19 Flow 2 \\u0e17\\u0e31\\u0e19\\u0e17\\u0e35", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 480], "webhookId": "flow2-run-publisher"}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f2-node-get-solutions", "name": "Get Current Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [440, 280]}, {"parameters": {"operation": "executeQuery", "query": "SELECT solution_id, \\n       EXISTS (\\n         SELECT 1 FROM content_drafts \\n         WHERE content_drafts.solution_id = processed_solutions.solution_id \\n           AND content_drafts.status = 'pending_review'\\n       ) AS has_pending\\nFROM processed_solutions \\nWHERE status = 'completed'\\nUNION ALL\\nSELECT '__INIT__', false\\nWHERE NOT EXISTS (SELECT 1 FROM processed_solutions WHERE status = 'completed');", "options": {}}, "alwaysOutputData": true, "id": "f2-node-load-processed", "name": "Load Processed IDs", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [440, 480], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}, "executeOnce": true}, {"parameters": {"mode": "chooseBranch", "chooseBranchMode": "waitForAll", "output": "specifiedInput", "useDataOfInput": "1", "numberInputs": 2}, "id": "f2-node-merge-sources", "name": "Merge Sources", "type": "n8n-nodes-base.merge", "typeVersion": 3.2, "position": [680, 380]}, {"parameters": {"jsCode": "// 1. Get processed solution rows (map of solution_id -> has_pending)\\nconst processedMap = new Map();\\nfor (const item of $('Load Processed IDs').all()) {\\n  const id = String(item.json.solution_id || '');\\n  if (id && id !== '__INIT__') {\\n    const hasPending = item.json.has_pending === true || item.json.has_pending === 'true' || item.json.has_pending === 1;\\n    processedMap.set(id, hasPending);\\n  }\\n}\\n\\n// 2. Collect all current solutions from API using .all()\\nconst allSolutionItems = $('Get Current Solutions').all();\\nconst allSolutions = [];\\n\\nfor (const item of allSolutionItems) {\\n  const data = item.json;\\n  if (Array.isArray(data)) {\\n    allSolutions.push(...data);\\n  } else if (Array.isArray(data?.data)) {\\n    allSolutions.push(...data.data);\\n  } else if (data && data.id) {\\n    allSolutions.push(data);\\n  }\\n}\\n\\n// 3. Classify solutions:\\n// - Not in DB: new solution, run AI (isReminder: false)\\n// - In DB with has_pending === true: pending drafts reminder, bypass AI (isReminder: true)\\n// - In DB with has_pending === false: completed, exclude\\nconst candidateSolutions = [];\\nfor (const s of allSolutions) {\\n  if (!s || !s.id) continue;\\n  const solId = String(s.id);\\n  if (!processedMap.has(solId)) {\\n    candidateSolutions.push({ ...s, isReminder: false });\\n  } else if (processedMap.get(solId) === true) {\\n    candidateSolutions.push({ ...s, isReminder: true });\\n  }\\n}\\n\\n// 4. Prioritize new solutions up to MAX_NEW_PER_RUN and include reminders (0 AI cost)\\nconst MAX_NEW_PER_RUN = 3;\\nconst MAX_REMINDERS_PER_RUN = 5;\\nconst newSolutions = candidateSolutions.filter(s => !s.isReminder);\\nconst reminders = candidateSolutions.filter(s => s.isReminder);\\nconst limitedSolutions = [...newSolutions.slice(0, MAX_NEW_PER_RUN), ...reminders.slice(0, MAX_REMINDERS_PER_RUN)];\\n\\nreturn limitedSolutions.map(s => ({\\n  json: {\\n    id: String(s.id),\\n    solution_id: String(s.id),\\n    solution_title: s.titleEn || s.titleTh || '',\\n    titleEn: s.titleEn || '',\\n    titleTh: s.titleTh || '',\\n    descEn: s.content?.en?.hero?.description || s.descEn || '',\\n    descTh: s.content?.th?.hero?.description || s.descTh || '',\\n    link: s.link || `/solutions/${s.id}`,\\n    url: `https://www.syaco.co.th${s.link || `/solutions/${s.id}`}`,\\n    isReminder: s.isReminder === true\\n  }\\n}));"}, "id": "f2-node-filter-new", "name": "Filter New Solutions", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [900, 380]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f2-cond-has-new", "leftValue": "={{ $input.all().length }}", "rightValue": 0, "operator": {"type": "number", "operation": "gt"}}], "combinator": "and"}, "options": {}}, "id": "f2-node-if-has-new", "name": "If Has New Solutions", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1120, 380]}, {"parameters": {"batchSize": 1, "options": {}}, "id": "f2-node-split-batches", "name": "Split In Batches", "type": "n8n-nodes-base.splitInBatches", "typeVersion": 3, "position": [1340, 380]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f2-cond-needs-ai", "leftValue": "={{ $json.isReminder }}", "rightValue": false, "operator": {"type": "boolean", "operation": "equals"}}], "combinator": "and"}, "options": {}}, "id": "f2-node-if-needs-ai", "name": "If Needs AI Generation", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1560, 380]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO processed_solutions (solution_id, solution_title, status, first_seen_at, updated_at)\\nVALUES ($1, $2, 'processing', NOW(), NOW())\\nON CONFLICT (solution_id) DO UPDATE \\n  SET status = 'processing', updated_at = NOW()\\nWHERE processed_solutions.status <> 'completed'\\nRETURNING *;", "options": {"queryReplacement": "={{ [$json.id, $json.titleEn || $json.titleTh] }}"}}, "id": "f2-node-lock-processing", "name": "Lock Solution Status", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [1780, 380], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"jsCode": "const sol = $('Split In Batches').first().json;\\n\\n// 1. Shared Anti-Spam, Humanizer & Zero AI Footprint Rules\\nconst sharedRules = [\\n  '## Core Writing, Humanizer & Anti-Spam Rules (Zero AI Footprint):',\\n  '- ZERO AI FOOTPRINT: Never start with AI clich\\u00e9s (e.g. \\"Certainly!\\", \\"Great question!\\", \\"In today\\\\'s rapidly evolving digital era...\\", \\"It is worth noting that...\\", \\"\\u0e2a\\u0e27\\u0e31\\u0e2a\\u0e14\\u0e35\\u0e04\\u0e23\\u0e31\\u0e1a\\u0e0a\\u0e32\\u0e27...\\", \\"\\u0e22\\u0e34\\u0e19\\u0e14\\u0e35\\u0e17\\u0e35\\u0e48\\u0e44\\u0e14\\u0e49\\u0e15\\u0e2d\\u0e1a\\u0e04\\u0e33\\u0e16\\u0e32\\u0e21\\", \\"\\u0e43\\u0e19\\u0e22\\u0e38\\u0e04\\u0e14\\u0e34\\u0e08\\u0e34\\u0e17\\u0e31\\u0e25\\u0e1b\\u0e31\\u0e08\\u0e08\\u0e38\\u0e1a\\u0e31\\u0e19...\\").',\\n  '- DO NOT REPEAT / ECHO CONTEXT: Do not summarize or repeat the prompt or OP question back. Start sentence #1 immediately with the technical answer, core architecture concept, or practical hook.',\\n  '- REMOVE ROBOTIC BUZZWORDS & HYPE: Strictly ban marketing fluff and robotic transitions (\\"furthermore\\", \\"moreover\\", \\"by leveraging the power of\\", \\"in conclusion\\", \\"comprehensive and robust\\", \\"revolutionary\\", \\"game-changer\\", \\"seamless\\", \\"ultimate\\", \\"guaranteed\\"). Use direct, concrete engineering terms.',\\n  '- WRITE LIKE A REAL ENGINEER: Sound like an experienced senior engineer / technical practitioner sharing real-world insights. Use natural, conversational phrasing. Avoid overly rigid bulleted lists where every item has identical bold headings.',\\n  '- PRESERVE TECHNICAL ACCURACY & NO FABRICATION: Keep protocol names (PLC, Modbus, MQTT, OPC UA, REST, gRPC), API terminology, and architecture patterns accurate. Never fabricate quantitative metrics, fake statistics, imaginary client names, or fake customer testimonials.',\\n  '- VALUE-FIRST: The response/article must provide 100% standalone technical value and actionable insight even if all links are stripped.',\\n  '- STRICT LENGTH CONSTRAINT (MAX 1,800 CHARACTERS): The response or article body MUST NEVER exceed 1,800 characters under any circumstance (ideal: 800 - 1,500 characters). Keep explanations focused, high-impact, and concise so the entire content fits within 1,800 characters in a single message.',\\n  '- STRICT BACKLINK & DISCLOSURE RULES:',\\n  '  * Value-First: Introduce the solution organically where it directly solves the engineering challenge.',\\n  '  * Maximum 1 link.',\\n  '  * Mandatory Disclosure: State affiliation or authorship transparently and naturally without sounding promotional.'\\n].join('\\\\n');\\n\\n// 2. Platform Voice Guidelines for Flow 2\\nconst voiceBluesky = 'Tone: Quick tech commentary / hook in Thai. Punchy, concise, strictly under 300 characters. Focus on one main idea with engaging hook for enterprise IT managers and developers.';\\nconst voiceDevto = 'Tone: High-quality technical guide / architectural overview in Markdown for developers. Practical problem-solving, clean code/tech depth, no marketing fluff. 3 to 4 tags strictly alphanumeric [a-z0-9].';\\nconst voiceManual = 'Tone: Professional enterprise long-form article in Thai for tech blogs and corporate knowledge bases. Clear business problem, technical solution, architectural benefits, engineering trade-offs, and next steps. STRICT LENGTH: Must be between 1,000 and 1,500 characters (NEVER exceed 1,800 characters). 3 to 5 tags.';\\n\\n// Prompt A: Bluesky (Micro <= 300 chars TH) + Dev.to (Technical Markdown for developers)\\nconst promptA = [\\n  'You are a senior tech writer and engineer for SyaCo (enterprise software engineering firm).',\\n  'Create 2 content formats for the new enterprise solution described below.',\\n  '',\\n  'Solution Context:',\\n  `Title: ${sol.titleTh} (${sol.titleEn})`,\\n  `Description: ${sol.descTh}`,\\n  `URL: ${sol.url}`,\\n  '',\\n  'Format 1: Bluesky Post (blueskyPost)',\\n  `- Voice & Guidelines: ${voiceBluesky}`,\\n  `- MUST include the exact URL: ${sol.url}`,\\n  '',\\n  'Format 2: Dev.to Article (devtoArticle)',\\n  `- Voice & Guidelines: ${voiceDevto}`,\\n  '- Title in Thai or bilingual.',\\n  `- Include practical problem solving and introduce the SyaCo solution with natural backlink: ${sol.url}`,\\n  '- Tags: 3 to 4 tags strictly alphanumeric [a-z0-9] (e.g. devops, automation, architecture, webdev).',\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBodyA = {\\n  contents: [{ parts: [{ text: promptA }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        blueskyPost: { type: 'STRING' },\\n        devtoArticle: {\\n          type: 'OBJECT',\\n          properties: {\\n            title: { type: 'STRING' },\\n            bodyMarkdown: { type: 'STRING' },\\n            tags: { type: 'ARRAY', items: { type: 'STRING' } }\\n          },\\n          required: ['title', 'bodyMarkdown', 'tags']\\n        }\\n      },\\n      required: ['blueskyPost', 'devtoArticle']\\n    }\\n  }\\n};\\n\\n// Prompt B: Manual Enterprise Long-form Article\\nconst promptB = [\\n  'You are a senior tech evangelist and enterprise architect for SyaCo.',\\n  'Create a comprehensive long-form technical and business article in Thai for this new enterprise solution:',\\n  '',\\n  'Solution Context:',\\n  `Title: ${sol.titleTh} (${sol.titleEn})`,\\n  `Description: ${sol.descTh}`,\\n  `URL: ${sol.url}`,\\n  '',\\n  'Format: Manual Long-form Article (manualArticle)',\\n  `- Voice & Guidelines: ${voiceManual}`,\\n  `- Includes link: ${sol.url}`,\\n  '- STRICT LENGTH LIMIT: Exactly 1,000 - 1,500 characters (NEVER exceed 1,800 characters). Focus on high-value architecture concepts, practical trade-offs, and concise actionable steps.',\\n  '- Tags: 3 to 5 tags in Thai or English.',\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBodyB = {\\n  contents: [{ parts: [{ text: promptB }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        manualArticle: {\\n          type: 'OBJECT',\\n          properties: {\\n            title: { type: 'STRING' },\\n            bodyMarkdown: { type: 'STRING' },\\n            tags: { type: 'ARRAY', items: { type: 'STRING' } }\\n          },\\n          required: ['title', 'bodyMarkdown', 'tags']\\n        }\\n      },\\n      required: ['manualArticle']\\n    }\\n  }\\n};\\n\\nreturn [{\\n  json: {\\n    solution: sol,\\n    geminiBodyA,\\n    geminiBodyB\\n  }\\n}];"}, "id": "f2-node-build-prompts", "name": "Build AI Prompts for Call A & B", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2000, 380]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBodyA }}", "options": {"timeout": 30000}}, "id": "f2-node-gemini-a", "name": "Call Gemini AI (Micro & Dev.to)", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2220, 380], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $('Build AI Prompts for Call A & B').first().json.geminiBodyB }}", "options": {"timeout": 30000}}, "id": "f2-node-gemini-b", "name": "Call Gemini AI (Manual Article)", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2440, 380], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const sol = $('Build AI Prompts for Call A & B').first().json.solution;\\n\\n// 1. Parse Call A\\nconst cA = $('Call Gemini AI (Micro & Dev.to)').first()?.json?.candidates || [];\\nconst textA = cA[0]?.content?.parts?.[0]?.text || '{}';\\nlet dataA = {};\\ntry { dataA = JSON.parse(textA); } catch(e) {}\\n\\n// 2. Parse Call B\\nconst cB = $('Call Gemini AI (Manual Article)').first()?.json?.candidates || [];\\nconst textB = cB[0]?.content?.parts?.[0]?.text || '{}';\\nlet dataB = {};\\ntry { dataB = JSON.parse(textB); } catch(e) {}\\n\\n// 3. Dev.to Tag Sanitizer\\nfunction sanitizeDevtoTags(rawTags) {\\n  return (rawTags || [])\\n    .map(t => String(t || '').toLowerCase().replace(/[^a-z0-9]/g, ''))\\n    .filter(t => t.length >= 2)\\n    .slice(0, 4);\\n}\\n\\nconst devtoTags = sanitizeDevtoTags(dataA.devtoArticle?.tags || ['tech', 'architecture']);\\nconst manualTags = (dataB.manualArticle?.tags || ['tech', 'enterprise']).slice(0, 5);\\nconst blueskyTags = ['syaco', 'tech'];\\n\\n// 5. Manual Content Safeguard (Cap at 1,800 chars)\\nlet manualContent = String(dataB.manualArticle?.bodyMarkdown || sol.descTh).trim();\\nif (manualContent.length > 1800) {\\n  manualContent = manualContent.slice(0, 1797) + '...';\\n}\\n\\n// 4. Bluesky Text & Facet\\nlet blueskyText = String(dataA.blueskyPost || '').trim();\\nif (!blueskyText.includes(sol.url)) {\\n  blueskyText += ` ${sol.url}`;\\n}\\nif (blueskyText.length > 295) {\\n  const maxTxt = 295 - sol.url.length - 1;\\n  blueskyText = blueskyText.slice(0, maxTxt) + ' ' + sol.url;\\n}\\n\\nreturn [{\\n  json: {\\n    solution_id: String(sol.id),\\n    solution_title: sol.titleEn || sol.titleTh,\\n    bluesky_title: (sol.titleTh || sol.titleEn).slice(0, 100),\\n    bluesky_content: blueskyText,\\n    bluesky_tags: blueskyTags,\\n    devto_title: String(dataA.devtoArticle?.title || sol.titleTh).trim(),\\n    devto_content: String(dataA.devtoArticle?.bodyMarkdown || sol.descTh).trim(),\\n    devto_tags: devtoTags,\\n    manual_title: String(dataB.manualArticle?.title || sol.titleTh).trim(),\\n    manual_content: manualContent,\\n    manual_tags: manualTags\\n  }\\n}];"}, "id": "f2-node-normalize-drafts", "name": "Parse, Sanitize & Normalize Drafts", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2660, 380]}, {"parameters": {"operation": "executeQuery", "query": "WITH ins AS (\\n  INSERT INTO content_drafts (solution_id, solution_title, platform, title_th, content_markdown, tags, status)\\n  VALUES \\n    ($1, $2, 'bluesky', $3, $4, $5, 'pending_review'),\\n    ($1, $2, 'devto', $6, $7, $8, 'pending_review'),\\n    ($1, $2, 'manual_article', $9, $10, $11, 'pending_review')\\n  ON CONFLICT (solution_id, platform) DO NOTHING\\n  RETURNING id, platform\\n)\\nUPDATE processed_solutions SET status = 'completed', updated_at = NOW() WHERE solution_id = $1\\nRETURNING *;", "options": {"queryReplacement": "={{ [\\n  $json.solution_id,\\n  $json.solution_title,\\n  $json.bluesky_title,\\n  $json.bluesky_content,\\n  $json.bluesky_tags,\\n  $json.devto_title,\\n  $json.devto_content,\\n  $json.devto_tags,\\n  $json.manual_title,\\n  $json.manual_content,\\n  $json.manual_tags\\n] }}"}}, "id": "f2-node-save-cte", "name": "Save Drafts & Complete Status (CTE)", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [2880, 380], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow2_drafts',\\n  solution_id: $json.id || $json.solution_id,\\n  solution_title: $json.titleEn || $json.titleTh || $json.solution_title\\n} }}", "options": {"timeout": 30000}}, "id": "f2-node-notify-discord", "name": "Notify Discord Review Cards", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [3100, 380]}]	{"Daily Trigger (11:30 AM)": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}, {"node": "Load Processed IDs", "type": "main", "index": 0}]]}, "Webhook \\u0e23\\u0e31\\u0e19 Flow 2 \\u0e17\\u0e31\\u0e19\\u0e17\\u0e35": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}, {"node": "Load Processed IDs", "type": "main", "index": 0}]]}, "Get Current Solutions": {"main": [[{"node": "Merge Sources", "type": "main", "index": 0}]]}, "Load Processed IDs": {"main": [[{"node": "Merge Sources", "type": "main", "index": 1}]]}, "Merge Sources": {"main": [[{"node": "Filter New Solutions", "type": "main", "index": 0}]]}, "Filter New Solutions": {"main": [[{"node": "If Has New Solutions", "type": "main", "index": 0}]]}, "If Has New Solutions": {"main": [[{"node": "Split In Batches", "type": "main", "index": 0}]]}, "Split In Batches": {"main": [[], [{"node": "If Needs AI Generation", "type": "main", "index": 0}]]}, "If Needs AI Generation": {"main": [[{"node": "Lock Solution Status", "type": "main", "index": 0}], [{"node": "Notify Discord Review Cards", "type": "main", "index": 0}]]}, "Lock Solution Status": {"main": [[{"node": "Build AI Prompts for Call A & B", "type": "main", "index": 0}]]}, "Build AI Prompts for Call A & B": {"main": [[{"node": "Call Gemini AI (Micro & Dev.to)", "type": "main", "index": 0}]]}, "Call Gemini AI (Micro & Dev.to)": {"main": [[{"node": "Call Gemini AI (Manual Article)", "type": "main", "index": 0}]]}, "Call Gemini AI (Manual Article)": {"main": [[{"node": "Parse, Sanitize & Normalize Drafts", "type": "main", "index": 0}]]}, "Parse, Sanitize & Normalize Drafts": {"main": [[{"node": "Save Drafts & Complete Status (CTE)", "type": "main", "index": 0}]]}, "Save Drafts & Complete Status (CTE)": {"main": [[{"node": "Notify Discord Review Cards", "type": "main", "index": 0}]]}, "Notify Discord Review Cards": {"main": [[{"node": "Split In Batches", "type": "main", "index": 0}]]}}	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.072+00	{"executionOrder": "v1", "saveDataErrorExecution": "all", "saveDataSuccessExecution": "all", "saveExecutionProgress": true, "timezone": "Asia/Bangkok"}	\N	{}	9dfd1f83-39c1-4b05-bd24-281f7e7034cc	1	c693e161-63c9-4a	{}	\N	f	1	\N	9dfd1f83-39c1-4b05-bd24-281f7e7034cc	[]	\N
SyaCo Flow 3 - Community Lead Assistant	t	[{"parameters": {"httpMethod": "POST", "path": "answer-question", "responseMode": "responseNode", "options": {}}, "id": "f3-node-webhook-answer", "name": "Webhook: /webhook/answer-question", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 300], "webhookId": "answer-question"}, {"parameters": {"jsCode": "function normalizeUrl(rawUrl, platform) {\\n  if (!rawUrl || typeof rawUrl !== 'string') return '';\\n  const trimmed = rawUrl.trim();\\n  try {\\n    if (typeof URL !== 'undefined') {\\n      const u = new URL(trimmed);\\n      if (platform === 'pantip' || u.hostname.includes('pantip.com')) {\\n        const m = u.pathname.match(/\\\\/topic\\\\/(\\\\d+)/);\\n        return m ? 'https://pantip.com/topic/' + m[1] : u.origin + u.pathname;\\n      }\\n      if (platform === 'facebook' || platform === 'facebook_group' || u.hostname.includes('facebook.com')) {\\n        const keepParams = ['story_fbid', 'id', 'post_id'];\\n        const newParams = new URLSearchParams();\\n        keepParams.forEach(p => { if (u.searchParams.has(p)) newParams.set(p, u.searchParams.get(p)); });\\n        const qs = newParams.toString();\\n        return u.origin + u.pathname + (qs ? '?' + qs : '');\\n      }\\n      if (platform === 'linkedin' || u.hostname.includes('linkedin.com')) {\\n        return u.origin + u.pathname;\\n      }\\n      return u.origin + u.pathname;\\n    }\\n  } catch (_) {}\\n\\n  if (platform === 'pantip' || trimmed.includes('pantip.com')) {\\n    const m = trimmed.match(/pantip\\\\.com\\\\/topic\\\\/(\\\\d+)/i);\\n    return m ? 'https://pantip.com/topic/' + m[1] : trimmed.split('?')[0];\\n  }\\n  if (platform === 'linkedin' || trimmed.includes('linkedin.com')) {\\n    return trimmed.split('?')[0].split('#')[0];\\n  }\\n  if (platform === 'facebook' || platform === 'facebook_group' || trimmed.includes('facebook.com')) {\\n    const base = trimmed.split('?')[0];\\n    const qs = trimmed.includes('?') ? trimmed.split('?')[1].split('#')[0] : '';\\n    const keep = ['story_fbid', 'id', 'post_id'];\\n    const kept = qs.split('&').filter(pair => keep.some(k => pair.startsWith(k + '=')));\\n    return base + (kept.length ? '?' + kept.join('&') : '');\\n  }\\n  return trimmed.split('?')[0].split('#')[0];\\n}\\n\\nconst body = $json.body || $json;\\nconst rawUrl = body.post_url || '';\\nconst platform = body.platform || 'pantip';\\nconst normalized = normalizeUrl(rawUrl, platform);\\n\\nreturn [{\\n  json: {\\n    post_url: normalized,\\n    original_url: rawUrl,\\n    question_text: String(body.question_text || '').trim(),\\n    platform: platform,\\n    requested_by: body.requested_by || 'Discord User'\\n  }\\n}];"}, "id": "f3-node-normalize-url", "name": "Platform-Aware Normalize Post URL", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [440, 300]}, {"parameters": {"operation": "executeQuery", "query": "WITH quota AS (\\n  SELECT COUNT(*) AS weekly_count \\n  FROM backlink_candidates \\n  WHERE platform IN ('pantip', 'linkedin', 'facebook', 'facebook_group')\\n    AND status IN ('pending_review', 'approved', 'manual', 'posted')\\n    AND created_at >= NOW() - INTERVAL '7 days'\\n),\\nexisting AS (\\n  SELECT id, status, match_score \\n  FROM backlink_candidates \\n  WHERE post_url = $1\\n)\\nSELECT \\n  (SELECT weekly_count FROM quota) AS weekly_count,\\n  (SELECT id FROM existing) AS existing_id,\\n  (SELECT status FROM existing) AS existing_status;", "options": {"queryReplacement": "={{ [$json.post_url] }}"}}, "id": "f3-node-check-quota-db", "name": "Check Weekly Quota & Existing URL", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [680, 300], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f3-cond-exists", "leftValue": "={{ String($json.existing_id || \\"\\") }}", "rightValue": "", "operator": {"type": "string", "operation": "notEmpty"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-exists", "name": "If Already Exists", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [920, 300]}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'already_exists', id: $json.existing_id, existing_status: $json.existing_status } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-exists", "name": "Respond Already Exists", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1160, 180]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f3-cond-quota", "leftValue": "={{ parseInt($json.weekly_count || 0) }}", "rightValue": "={{ $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999 }}", "operator": {"type": "number", "operation": "gte"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-quota", "name": "If Quota Exceeded", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1160, 380]}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'quota_exceeded', count: $json.weekly_count, limit: $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999 } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-quota", "name": "Respond Quota Exceeded", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1400, 260]}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow3_quota_exceeded',\\n  count: $json.weekly_count,\\n  limit: $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999,\\n  post_url: $('Platform-Aware Normalize Post URL').first()?.json?.post_url || '',\\n  platform: $('Platform-Aware Normalize Post URL').first()?.json?.platform || '',\\n  requested_by: $('Platform-Aware Normalize Post URL').first()?.json?.requested_by || 'Discord User'\\n} }}", "options": {"timeout": 30000}}, "id": "f3-node-notify-quota", "name": "Notify Discord Quota Alert", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1640, 260], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'processing', message: 'Thread received and accepted for AI qualification' } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-accepted", "name": "Respond Accepted", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1400, 460]}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f3-node-get-published-solutions", "name": "Get Published Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1640, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const req = $('Platform-Aware Normalize Post URL').first().json;\\n\\n// 1. Fetch all published solutions from SyaCo catalog\\nconst solItems = $('Get Published Solutions').all();\\nconst rawSolutions = solItems.flatMap(item => {\\n  const data = item.json;\\n  if (Array.isArray(data)) return data;\\n  if (Array.isArray(data?.data)) return data.data;\\n  return data ? [data] : [];\\n});\\n\\nconst solutions = rawSolutions.map(s => ({\\n  id: String(s.id),\\n  titleEn: s.titleEn || '',\\n  titleTh: s.titleTh || '',\\n  descEn: s.content?.en?.hero?.description || s.descEn || '',\\n  descTh: s.content?.th?.hero?.description || s.descTh || '',\\n  url: s.url || `https://www.syaco.co.th${s.link || `/solutions/${s.id}`}`\\n})).filter(s => s.id && (s.titleEn || s.titleTh));\\n\\n// 2. Shared Platform Voice Guidelines\\nconst voiceGuidelines = {\\n  pantip: 'Tone: Polite, friendly Thai senior engineer peer. Start directly with a practical solution or architecture concept. No sales pitch. 2-3 short conversational paragraphs.',\\n  linkedin: 'Tone: Professional, B2B thought-leadership, insightful enterprise engineering perspective. Clear problem-solving, addressing business value, scalability, and technical reliability.',\\n  facebook: 'Tone: Direct troubleshooting, practical advice, conversational and helpful peer-to-peer.',\\n  facebook_group: 'Tone: Direct troubleshooting, practical advice, conversational and helpful peer-to-peer.'\\n};\\n\\n// 3. Shared Anti-Spam, Humanizer & Zero AI Footprint Rules\\nconst sharedRules = [\\n  '## Core Writing, Humanizer & Anti-Spam Rules (Zero AI Footprint):',\\n  '- ZERO AI FOOTPRINT: Never start with AI clich\\u00e9s (e.g. \\"Certainly!\\", \\"Great question!\\", \\"In today\\\\'s rapidly evolving digital era...\\", \\"It is worth noting that...\\", \\"\\u0e2a\\u0e27\\u0e31\\u0e2a\\u0e14\\u0e35\\u0e04\\u0e23\\u0e31\\u0e1a\\u0e0a\\u0e32\\u0e27...\\", \\"\\u0e22\\u0e34\\u0e19\\u0e14\\u0e35\\u0e17\\u0e35\\u0e48\\u0e44\\u0e14\\u0e49\\u0e15\\u0e2d\\u0e1a\\u0e04\\u0e33\\u0e16\\u0e32\\u0e21\\", \\"\\u0e43\\u0e19\\u0e22\\u0e38\\u0e04\\u0e14\\u0e34\\u0e08\\u0e34\\u0e17\\u0e31\\u0e25\\u0e1b\\u0e31\\u0e08\\u0e08\\u0e38\\u0e1a\\u0e31\\u0e19...\\").',\\n  '- DO NOT REPEAT / ECHO CONTEXT: Do not summarize or repeat the prompt or OP question back. Start sentence #1 immediately with the technical answer, core architecture concept, or practical hook.',\\n  '- REMOVE ROBOTIC BUZZWORDS & HYPE: Strictly ban marketing fluff and robotic transitions (\\"furthermore\\", \\"moreover\\", \\"by leveraging the power of\\", \\"in conclusion\\", \\"comprehensive and robust\\", \\"revolutionary\\", \\"game-changer\\", \\"seamless\\", \\"ultimate\\", \\"guaranteed\\"). Use direct, concrete engineering terms.',\\n  '- WRITE LIKE A REAL ENGINEER: Sound like an experienced senior engineer / technical practitioner sharing real-world insights. Use natural, conversational phrasing. Avoid overly rigid bulleted lists where every item has identical bold headings.',\\n  '- PRESERVE TECHNICAL ACCURACY & NO FABRICATION: Keep protocol names (PLC, Modbus, MQTT, OPC UA, REST, gRPC), API terminology, and architecture patterns accurate. Never fabricate quantitative metrics, fake statistics, imaginary client names, or fake customer testimonials.',\\n  '- VALUE-FIRST: The response/article must provide 100% standalone technical value and actionable insight even if all links are stripped.',\\n  '- STRICT LENGTH CONSTRAINT (MAX 1,800 CHARACTERS): The response or article body MUST NEVER exceed 1,800 characters under any circumstance (ideal: 800 - 1,500 characters). Keep explanations focused, high-impact, and concise so the entire content fits within 1,800 characters in a single message.',\\n  '- STRICT BACKLINK & DISCLOSURE RULES:',\\n  '  * Include a SyaCo solution URL ONLY if leadFit is HIGH/MEDIUM and the solution directly helps solve their problem. Otherwise set linkIncluded = false and suggestedAnchor = \\"\\".',\\n  '  * Maximum 1 link.',\\n  '  * Mandatory Disclosure: If a link is included, include a transparent, polite disclosure in Thai (e.g. \\"Disclosure: \\u0e1c\\u0e21\\u0e21\\u0e32\\u0e08\\u0e32\\u0e01\\u0e17\\u0e35\\u0e21 SyaCo \\u0e1c\\u0e39\\u0e49\\u0e1e\\u0e31\\u0e12\\u0e19\\u0e32\\u0e23\\u0e30\\u0e1a\\u0e1a\\u0e19\\u0e35\\u0e49\\u0e42\\u0e14\\u0e22\\u0e15\\u0e23\\u0e07\\u0e04\\u0e23\\u0e31\\u0e1a\\").'\\n].join('\\\\n');\\n\\n// 4. Prompt Construction\\nconst prompt = [\\n  'You are an Enterprise Lead Qualification and Technical Advisory AI for SyaCo (https://www.syaco.co.th).',\\n  '',\\n  '## Task:',\\n  '1. Evaluate whether the user question represents a genuine Enterprise/B2B need (leadFit: HIGH / MEDIUM / LOW).',\\n  '   - HIGH: Enterprise/B2B/Factory/Industrial systems (e.g. PLC, SAP, ERP, SCADA, Cloud Migration, API Gateway, Data Pipeline).',\\n  '   - MEDIUM: SMB or General Technical Problem.',\\n  '   - LOW: Student homework, gaming, hobbyist, or non-commercial inquiry.',\\n  '2. Determine whether SyaCo has relevant expertise to answer this question concretely (canAnswer: boolean).',\\n  '3. Identify the best matching SyaCo solution from the catalog (matchedSolutionId), if one genuinely fits.',\\n  '4. Draft a high-value, practical technical response tailored to the platform in natural Thai (STRICT LENGTH LIMIT: 600 - 1,400 characters, NEVER exceed 1,800 characters under any circumstance).',\\n  '',\\n  `## Platform: ${req.platform}`,\\n  `Voice Guidelines: ${voiceGuidelines[req.platform] || voiceGuidelines.pantip}`,\\n  '',\\n  '## Target Thread Content:',\\n  `URL: ${req.post_url}`,\\n  `Question: ${req.question_text}`,\\n  '',\\n  '## SyaCo Published Solutions Catalog:',\\n  JSON.stringify(solutions, null, 2),\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBody = {\\n  contents: [{ parts: [{ text: prompt }] }],\\n  generationConfig: {\\n    temperature: 0.6,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        leadFit: { type: 'STRING', enum: ['HIGH', 'MEDIUM', 'LOW'] },\\n        canAnswer: { type: 'BOOLEAN' },\\n        matchedSolutionId: { type: 'STRING' },\\n        matchScore: { type: 'NUMBER' },\\n        relevanceReason: { type: 'STRING' },\\n        matchedProblem: { type: 'STRING' },\\n        answer: { type: 'STRING' },\\n        linkIncluded: { type: 'BOOLEAN' },\\n        linkReason: { type: 'STRING' },\\n        suggestedAnchor: { type: 'STRING' }\\n      },\\n      required: ['leadFit', 'canAnswer', 'matchScore', 'relevanceReason', 'matchedProblem', 'answer', 'linkIncluded', 'suggestedAnchor']\\n    }\\n  }\\n};\\n\\nreturn [{\\n  json: {\\n    req,\\n    solutions,\\n    geminiBody\\n  }\\n}];"}, "id": "f3-node-build-prompt", "name": "Build Lead Qualification & Draft Prompt", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1880, 460]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBody }}", "options": {"timeout": 30000}}, "id": "f3-node-gemini-lead", "name": "AI Lead Fit & Draft Generation", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2120, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const parent = $('Build Lead Qualification & Draft Prompt').first().json;\\nconst req = parent.req;\\nconst solutions = parent.solutions || [];\\n\\nconst candidates = $input.first()?.json?.candidates || [];\\nconst rawText = candidates[0]?.content?.parts?.[0]?.text || '{}';\\nconst cleanedText = rawText\\n  .replace(/^```(?:json)?\\\\s*/i, '')\\n  .replace(/\\\\s*```$/i, '')\\n  .trim();\\n\\nlet data = {};\\ntry {\\n  data = JSON.parse(cleanedText);\\n} catch (e) {\\n  throw new Error('Failed to parse Gemini evaluation output: ' + e.message);\\n}\\n\\nlet score = Number(data.matchScore || 0);\\nif (score > 1) {\\n  score = score / 100;\\n}\\nif (score > 0.999) score = 0.999;\\nif (score < 0) score = 0;\\nscore = Math.round(score * 1000) / 1000;\\n\\nconst matchedSol = solutions.find(s => s.id === String(data.matchedSolutionId)) || null;\\n// Threshold aligned with plan: score >= 0.75\\nconst isQualified = data.leadFit !== 'LOW' && data.canAnswer === true && (score >= 0.75);\\nconst status = isQualified ? 'pending_review' : 'skipped';\\n\\nlet solUrl = null;\\nif (data.linkIncluded && matchedSol && matchedSol.url) {\\n  const utm = `utm_source=${encodeURIComponent(req.platform)}&utm_medium=community_answer&utm_campaign=lead_gen`;\\n  solUrl = matchedSol.url + (matchedSol.url.includes('?') ? '&' : '?') + utm;\\n}\\n\\n// Answer length safeguard (Cap at 1,800 chars)\\nlet answerText = String(data.answer || '').trim();\\nif (answerText.length > 1800) {\\n  answerText = answerText.slice(0, 1797) + '...';\\n}\\n\\nconst postTitle = `[${req.platform.toUpperCase()}] ${req.question_text.slice(0, 100)}`;\\n\\nreturn [{\\n  json: {\\n    post_url: req.post_url,\\n    post_title: postTitle,\\n    platform: req.platform,\\n    solution_id: matchedSol ? matchedSol.id : null,\\n    solution_title: matchedSol ? (matchedSol.titleTh || matchedSol.titleEn) : null,\\n    solution_url: solUrl,\\n    matched_problem: String(data.matchedProblem || req.question_text).slice(0, 500),\\n    match_score: score,\\n    relevance_reason: String(data.relevanceReason || `Lead fit: ${data.leadFit}`).slice(0, 500),\\n    answer: answerText,\\n    link_included: Boolean(data.linkIncluded && solUrl),\\n    link_reason: String(data.linkReason || ''),\\n    suggested_anchor: String(data.suggestedAnchor || ''),\\n    status: status,\\n    is_qualified: isQualified\\n  }\\n}];"}, "id": "f3-node-filter-decision", "name": "Decision Filter & Format Answer", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2360, 460]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO backlink_candidates (\\n  post_url, post_title, platform, solution_id, solution_title, solution_url,\\n  matched_problem, match_score, relevance_reason, answer, link_included,\\n  link_reason, suggested_anchor, status, created_at\\n)\\nVALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, NOW())\\nON CONFLICT (post_url) DO UPDATE \\n  SET answer = EXCLUDED.answer, match_score = EXCLUDED.match_score, status = EXCLUDED.status\\nRETURNING *;", "options": {"queryReplacement": "={{ [\\n  $json.post_url,\\n  $json.post_title,\\n  $json.platform,\\n  $json.solution_id,\\n  $json.solution_title,\\n  $json.solution_url,\\n  $json.matched_problem,\\n  $json.match_score,\\n  $json.relevance_reason,\\n  $json.answer,\\n  $json.link_included,\\n  $json.link_reason,\\n  $json.suggested_anchor,\\n  $json.status\\n] }}"}}, "id": "f3-node-save-candidate-db", "name": "Insert into backlink_candidates", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [2600, 460], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "strict"}, "conditions": [{"id": "f3-cond-pending", "leftValue": "={{ $json.status }}", "rightValue": "pending_review", "operator": {"type": "string", "operation": "equals"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-pending", "name": "If Pending Review", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [2840, 460]}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json }}", "options": {"timeout": 30000}}, "id": "f3-node-notify-discord", "name": "Notify Discord Review Card", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [3080, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}]	{"Webhook: /webhook/answer-question": {"main": [[{"node": "Platform-Aware Normalize Post URL", "type": "main", "index": 0}]]}, "Platform-Aware Normalize Post URL": {"main": [[{"node": "Check Weekly Quota & Existing URL", "type": "main", "index": 0}]]}, "Check Weekly Quota & Existing URL": {"main": [[{"node": "If Already Exists", "type": "main", "index": 0}]]}, "If Already Exists": {"main": [[{"node": "Respond Already Exists", "type": "main", "index": 0}], [{"node": "If Quota Exceeded", "type": "main", "index": 0}]]}, "If Quota Exceeded": {"main": [[{"node": "Respond Quota Exceeded", "type": "main", "index": 0}], [{"node": "Respond Accepted", "type": "main", "index": 0}]]}, "Respond Quota Exceeded": {"main": [[{"node": "Notify Discord Quota Alert", "type": "main", "index": 0}]]}, "Respond Accepted": {"main": [[{"node": "Get Published Solutions", "type": "main", "index": 0}]]}, "Get Published Solutions": {"main": [[{"node": "Build Lead Qualification & Draft Prompt", "type": "main", "index": 0}]]}, "Build Lead Qualification & Draft Prompt": {"main": [[{"node": "AI Lead Fit & Draft Generation", "type": "main", "index": 0}]]}, "AI Lead Fit & Draft Generation": {"main": [[{"node": "Decision Filter & Format Answer", "type": "main", "index": 0}]]}, "Decision Filter & Format Answer": {"main": [[{"node": "Insert into backlink_candidates", "type": "main", "index": 0}]]}, "Insert into backlink_candidates": {"main": [[{"node": "If Pending Review", "type": "main", "index": 0}]]}, "If Pending Review": {"main": [[{"node": "Notify Discord Review Card", "type": "main", "index": 0}]]}}	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.074+00	{"executionOrder": "v1"}	\N	{}	d4eef4c8-33ff-4c85-9e6e-7514962e9130	4	Sg2alI4qwUwcESfL	{}	\N	f	1	\N	d4eef4c8-33ff-4c85-9e6e-7514962e9130	[]	\N
\.


--
-- Data for Name: workflow_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_history ("versionId", "workflowId", authors, "createdAt", "updatedAt", nodes, connections, name, autosaved, description, "nodeGroups") FROM stdin;
65922845-d85c-4b2e-a5c8-05209132c381	475dbc08-2252-45	Antigravity Agent	2026-11-30 16:57:56.502+00	2026-11-30 16:57:56.502+00	[{"parameters": {"rule": {"interval": [{"field": "days", "triggerAtHour": 10, "triggerAtMinute": 30}]}}, "id": "f1-node-schedule", "name": "Daily Trigger (10:30 AM)", "type": "n8n-nodes-base.scheduleTrigger", "typeVersion": 1.2, "position": [200, 360], "disabled": true}, {"parameters": {"httpMethod": "POST", "path": "flow1-request-idea", "responseMode": "onReceived", "options": {}}, "id": "f1-node-webhook-idea", "name": "Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 600], "webhookId": "flow1-request-idea"}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f1-node-get-solutions", "name": "Get Current Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [440, 480], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"url": "https://www.techtalkthai.com/feed/", "sendHeaders": true, "headerParameters": {"parameters": [{"name": "User-Agent", "value": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"}]}, "options": {"response": {"response": {"responseFormat": "text"}}, "timeout": 30000}}, "id": "f1-node-feed-techtalkthai", "name": "Fetch TechTalkThai Feed", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [660, 360], "onError": "continueRegularOutput", "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"url": "https://www.blognone.com/node/feed", "sendHeaders": true, "headerParameters": {"parameters": [{"name": "User-Agent", "value": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"}]}, "options": {"response": {"response": {"responseFormat": "text"}}, "timeout": 30000}}, "id": "f1-node-feed-blognone", "name": "Fetch Blognone Feed", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [660, 600], "onError": "continueRegularOutput", "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"mode": "chooseBranch", "chooseBranchMode": "waitForAll", "output": "specifiedInput", "useDataOfInput": "1", "numberInputs": 2}, "id": "f1-node-merge-feeds", "name": "Merge Feeds", "type": "n8n-nodes-base.merge", "typeVersion": 3.2, "position": [880, 480]}, {"parameters": {"jsCode": "// 1. Format existing SyaCo solutions\\nconst solItems = $('Get Current Solutions').all();\\nconst rawSolutions = solItems.flatMap(item => {\\n  const data = item.json;\\n  if (Array.isArray(data)) return data;\\n  if (Array.isArray(data?.data)) return data.data;\\n  return data ? [data] : [];\\n});\\nconst currentSolutions = rawSolutions.map(s => ({\\n  id: String(s.id),\\n  titleEn: s.titleEn || '',\\n  titleTh: s.titleTh || '',\\n  descEn: s.content?.en?.hero?.description || s.descEn || '',\\n  descTh: s.content?.th?.hero?.description || s.descTh || ''\\n})).filter(s => s.id && (s.titleEn || s.titleTh));\\n\\n// 2. Parse RSS Feeds\\nfunction parseRss(xmlText, sourceName) {\\n  if (!xmlText || typeof xmlText !== 'string') return [];\\n  const items = [];\\n  const itemBlocks = xmlText.match(/<item[\\\\s\\\\S]*?<\\\\/item>/gi) || [];\\n  for (const block of itemBlocks) {\\n    const titleMatch = block.match(/<title>(?:<!\\\\[CDATA\\\\[)?([\\\\s\\\\S]*?)(?:\\\\]\\\\]>)?<\\\\/title>/i);\\n    const descMatch = block.match(/<description>(?:<!\\\\[CDATA\\\\[)?([\\\\s\\\\S]*?)(?:\\\\]\\\\]>)?<\\\\/description>/i);\\n    const linkMatch = block.match(/<link>([\\\\s\\\\S]*?)<\\\\/link>/i);\\n    const title = (titleMatch ? titleMatch[1] : '').replace(/<!\\\\[CDATA\\\\[|\\\\]\\\\]>/g, '').trim();\\n    const desc = (descMatch ? descMatch[1] : '').replace(/<!\\\\[CDATA\\\\[|\\\\]\\\\]>/g, '').replace(/<[^>]+>/g, '').trim();\\n    const link = (linkMatch ? linkMatch[1] : '').trim();\\n    if (title) {\\n      items.push({ source: sourceName, title, desc: desc.slice(0, 300), link });\\n    }\\n  }\\n  return items;\\n}\\n\\nconst tttFeedText = $('Fetch TechTalkThai Feed').first()?.json?.data || $('Fetch TechTalkThai Feed').first()?.json || '';\\nconst bnFeedText = $('Fetch Blognone Feed').first()?.json?.data || $('Fetch Blognone Feed').first()?.json || '';\\n\\nconst allArticles = [\\n  ...parseRss(tttFeedText, 'TechTalkThai'),\\n  ...parseRss(bnFeedText, 'Blognone')\\n];\\n\\n// 3. Filter enterprise B2B tech trends\\nconst keywords = ['erp', 'plc', 'data pipeline', 'legacy', 'modbus', 'iot', 'factory', 'automation', 'cloud', 'migration', 'database', 'warehouse', 'logistics', 'tracking', 'api', 'scada', 'sensor', 'sap', 'middleware', 'integration', 'devops'];\\nconst filteredTrends = allArticles.filter(a => {\\n  const text = (a.title + ' ' + a.desc).toLowerCase();\\n  return keywords.some(k => text.includes(k));\\n}).slice(0, 8);\\n\\n// 4. Check for target solution passed via Webhook\\nlet webhookPayload = null;\\ntry {\\n  webhookPayload = $('Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48').first()?.json?.body || $('Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48').first()?.json || null;\\n} catch (e) {\\n  webhookPayload = null;\\n}\\n\\nconst targetSolutionId = webhookPayload?.target_solution_id ? String(webhookPayload.target_solution_id).trim() : null;\\nconst targetSolutionTitle = webhookPayload?.target_solution_title ? String(webhookPayload.target_solution_title).trim() : null;\\n\\nlet targetSolution = null;\\nif (targetSolutionId) {\\n  targetSolution = currentSolutions.find(s => s.id === targetSolutionId);\\n}\\nif (!targetSolution && targetSolutionTitle) {\\n  const lowerTitle = targetSolutionTitle.toLowerCase();\\n  targetSolution = currentSolutions.find(s =>\\n    s.titleEn.toLowerCase().includes(lowerTitle) ||\\n    s.titleTh.toLowerCase().includes(lowerTitle) ||\\n    lowerTitle.includes(s.titleEn.toLowerCase())\\n  );\\n}\\n\\n// 5. Construct Gemini Prompt\\nlet taskDescription = '';\\nif (targetSolution) {\\n  taskDescription = [\\n    `## Task: Propose High-Value Adjacent Solution Extending \\"${targetSolution.titleEn}\\" (ID: \\"${targetSolution.id}\\")`,\\n    `CRITICAL REQUIREMENT: The user has explicitly selected base solution ID \\"${targetSolution.id}\\" (${targetSolution.titleEn}).`,\\n    `You MUST design an adjacent solution that directly extends and complements base solution ID \\"${targetSolution.id}\\".`,\\n    `Analyze the enterprise tech trends and find architectural synergies, IoT/data integrations, or modern automation capabilities that expand this specific base solution.`,\\n    `STRICT RULE: \\"baseSolutionId\\" in your JSON output MUST BE EXACTLY \\"${targetSolution.id}\\". Do NOT use any other ID.`\\n  ].join('\\\\n');\\n} else {\\n  taskDescription = [\\n    '## Task: Propose One High-Value Adjacent Solution',\\n    'Analyze the enterprise tech trends and match them with the most relevant existing solution in the SyaCo catalog.',\\n    'DIVERSITY REQUIREMENT: Previous proposals have heavily over-indexed on solution ID 11 (AI & Automation). Do NOT default to ID 11 unless the trends strictly cannot fit anything else.',\\n    'Actively prioritize and explore under-represented enterprise solution pillars:',\\n    '- ID 9: Smart Inventory & Warehouse (WMS, inventory optimization, RFID/barcode, automated storage)',\\n    '- ID 8: Real-time Tracking & Logistics (fleet telematics, route planning, cold-chain tracking)',\\n    '- ID 7: Data Integration & APIs (enterprise pipelines, ERP/SAP integration, PLC/SCADA data gateway)',\\n    '- ID 10: Analytics & Dashboard (executive BI, manufacturing KPIs, operational analytics)',\\n    '- ID 12: Enterprise Web & Mobile Apps (field operations, offline-first mobile workflows)',\\n    '- ID 13: Alerts & Notification System (critical incident escalations, automated dispatch)',\\n    '- ID 14: Digital Growth & Performance',\\n    'Propose ONE high-value adjacent enterprise solution that builds upon your chosen base solution (1 logical step expansion, not a random pivot).'\\n  ].join('\\\\n');\\n}\\n\\nconst prompt = [\\n  'You are the Principal Enterprise Solution Architect for SyaCo (https://www.syaco.co.th), a premier enterprise software and digital transformation engineering firm in Thailand.',\\n  '',\\n  '## Context: Current SyaCo Solutions Catalog',\\n  JSON.stringify(currentSolutions, null, 2),\\n  '',\\n  '## Context: Latest Enterprise Tech Trends & Discussions',\\n  JSON.stringify(filteredTrends, null, 2),\\n  '',\\n  taskDescription,\\n  '',\\n  '## Strict Requirements:',\\n  '1. Strict Bilingual (Thai and English) for all titles, descriptions, results, problems, and target audience.',\\n  '2. Results section: 2-4 qualitative enterprise value outcomes. DO NOT FABRICATE QUANTITATIVE STATISTICS OR FAKE METRICS (e.g., do not say \\"reduces cost by 45%\\"). Focus on concrete architectural, operational, and business reliability improvements.',\\n  '3. Problems section: 3-5 real-world pain points faced by enterprise managers / CTOs.',\\n  '4. Target audience: 3-4 specific stakeholder roles in mid-to-large organizations in Thailand/Southeast Asia.',\\n  '5. Features: 2-4 core technological features (labelTh, labelEn).',\\n  targetSolution\\n    ? `6. Base Solution: baseSolutionId MUST BE EXACTLY \\"${targetSolution.id}\\".`\\n    : '6. Base Solution: Must set baseSolutionId to the exact string ID of the chosen solution from the catalog (e.g. \\"7\\", \\"8\\", \\"9\\", \\"10\\", \\"11\\", \\"12\\", \\"13\\", \\"14\\").',\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBody = {\\n  contents: [{ parts: [{ text: prompt }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        baseSolutionId: {\\n          type: 'STRING',\\n          description: targetSolution\\n            ? `Must be exact ID: ${targetSolution.id}`\\n            : 'The exact ID of the existing SyaCo solution being extended from the catalog'\\n        },\\n        titleTh: { type: 'STRING' },\\n        titleEn: { type: 'STRING' },\\n        descriptionTh: { type: 'STRING' },\\n        descriptionEn: { type: 'STRING' },\\n        rationale: { type: 'STRING' },\\n        features: {\\n          type: 'ARRAY',\\n          items: {\\n            type: 'OBJECT',\\n            properties: {\\n              labelTh: { type: 'STRING' },\\n              labelEn: { type: 'STRING' }\\n            },\\n            required: ['labelTh', 'labelEn']\\n          }\\n        },\\n        contentAi: {\\n          type: 'OBJECT',\\n          properties: {\\n            th: {\\n              type: 'OBJECT',\\n              properties: {\\n                results: { type: 'ARRAY', items: { type: 'STRING' } },\\n                problems: { type: 'ARRAY', items: { type: 'STRING' } },\\n                targetAudience: { type: 'ARRAY', items: { type: 'STRING' } }\\n              },\\n              required: ['results', 'problems', 'targetAudience']\\n            },\\n            en: {\\n              type: 'OBJECT',\\n              properties: {\\n                results: { type: 'ARRAY', items: { type: 'STRING' } },\\n                problems: { type: 'ARRAY', items: { type: 'STRING' } },\\n                targetAudience: { type: 'ARRAY', items: { type: 'STRING' } }\\n              },\\n              required: ['results', 'problems', 'targetAudience']\\n            }\\n          },\\n          required: ['th', 'en']\\n        }\\n      },\\n      required: ['baseSolutionId', 'titleTh', 'titleEn', 'descriptionTh', 'descriptionEn', 'rationale', 'features', 'contentAi']\\n    }\\n  }\\n};\\n\\nreturn [{ json: { geminiBody } }];"}, "id": "f1-node-build-prompt", "name": "Filter Topics & Build Adjacent Prompt", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1100, 480]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBody }}", "options": {"timeout": 30000}}, "id": "f1-node-gemini-ai", "name": "AI Gap & Solution Analysis", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1320, 480], "retryOnFail": true, "maxTries": 5, "waitBetweenTries": 5000}, {"parameters": {"jsCode": "const candidates = $input.first()?.json?.candidates || [];\\nconst rawText = candidates[0]?.content?.parts?.[0]?.text || '{}';\\nconst cleanedText = rawText\\n  .replace(/^```(?:json)?\\\\s*/i, '')\\n  .replace(/\\\\s*```$/i, '')\\n  .trim();\\n\\nlet data = {};\\ntry {\\n  data = JSON.parse(cleanedText);\\n} catch (e) {\\n  throw new Error('Failed to parse Gemini JSON output: ' + e.message);\\n}\\n\\nreturn [{\\n  json: {\\n    base_solution_id: String(data.baseSolutionId || ''),\\n    title_th: String(data.titleTh || '').trim(),\\n    title_en: String(data.titleEn || '').trim(),\\n    description_th: String(data.descriptionTh || '').trim(),\\n    description_en: String(data.descriptionEn || '').trim(),\\n    rationale: String(data.rationale || '').trim(),\\n    features_json: JSON.stringify(data.features || []),\\n    content_ai_json: JSON.stringify(data.contentAi || { th: {}, en: {} }),\\n    features: data.features || [],\\n    content_ai: data.contentAi || { th: {}, en: {} }\\n  }\\n}];"}, "id": "f1-node-parse-suggestions", "name": "Parse Solution Suggestions", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1540, 480]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO solution_suggestions (base_solution_id, title_th, title_en, description_th, description_en, rationale, features, content_ai, status)\\nVALUES (\\n  $1, $2, $3, $4, $5, $6,\\n  $7::jsonb, $8::jsonb,\\n  'pending_review'\\n)\\nRETURNING *;", "options": {"queryReplacement": "={{ [$json.base_solution_id, $json.title_th, $json.title_en, $json.description_th, $json.description_en, $json.rationale, $json.features_json, $json.content_ai_json] }}"}}, "id": "f1-node-save-postgres", "name": "Save to Postgres", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [1760, 480], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow1_suggestion',\\n  suggestion: {\\n    id: $json.id,\\n    base_solution_id: $json.base_solution_id,\\n    title_th: $json.title_th,\\n    title_en: $json.title_en,\\n    description_th: $json.description_th,\\n    description_en: $json.description_en,\\n    rationale: $json.rationale,\\n    features: $json.features,\\n    content_ai: $json.content_ai\\n  }\\n} }}", "options": {"timeout": 30000}}, "id": "f1-node-notify-discord", "name": "Notify Discord", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1980, 480], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}]	{"Daily Trigger (10:30 AM)": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}]]}, "Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}]]}, "Get Current Solutions": {"main": [[{"node": "Fetch TechTalkThai Feed", "type": "main", "index": 0}, {"node": "Fetch Blognone Feed", "type": "main", "index": 0}]]}, "Fetch TechTalkThai Feed": {"main": [[{"node": "Merge Feeds", "type": "main", "index": 0}]]}, "Fetch Blognone Feed": {"main": [[{"node": "Merge Feeds", "type": "main", "index": 1}]]}, "Merge Feeds": {"main": [[{"node": "Filter Topics & Build Adjacent Prompt", "type": "main", "index": 0}]]}, "Filter Topics & Build Adjacent Prompt": {"main": [[{"node": "AI Gap & Solution Analysis", "type": "main", "index": 0}]]}, "AI Gap & Solution Analysis": {"main": [[{"node": "Parse Solution Suggestions", "type": "main", "index": 0}]]}, "Parse Solution Suggestions": {"main": [[{"node": "Save to Postgres", "type": "main", "index": 0}]]}, "Save to Postgres": {"main": [[{"node": "Notify Discord", "type": "main", "index": 0}]]}}	SyaCo Flow 1 - Solution Discovery	f	\N	[]
679320fb-94a0-482f-a0fd-5a17048c7fa3	c693e161-63c9-4a	Antigravity Agent	2026-11-30 16:57:56.502+00	2026-11-30 16:57:56.502+00	[{"parameters": {"rule": {"interval": [{"field": "days", "triggerAtHour": 11, "triggerAtMinute": 30}]}}, "id": "f2-node-schedule", "name": "Daily Trigger (11:30 AM)", "type": "n8n-nodes-base.scheduleTrigger", "typeVersion": 1.2, "position": [200, 280], "disabled": true}, {"parameters": {"httpMethod": "POST", "path": "flow2-run-publisher", "responseMode": "onReceived", "options": {}}, "id": "f2-node-webhook-run", "name": "Webhook \\u0e23\\u0e31\\u0e19 Flow 2 \\u0e17\\u0e31\\u0e19\\u0e17\\u0e35", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 480], "webhookId": "flow2-run-publisher"}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f2-node-get-solutions", "name": "Get Current Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [440, 280]}, {"parameters": {"operation": "executeQuery", "query": "SELECT solution_id, \\n       EXISTS (\\n         SELECT 1 FROM content_drafts \\n         WHERE content_drafts.solution_id = processed_solutions.solution_id \\n           AND content_drafts.status = 'pending_review'\\n       ) AS has_pending\\nFROM processed_solutions \\nWHERE status = 'completed'\\nUNION ALL\\nSELECT '__INIT__', false\\nWHERE NOT EXISTS (SELECT 1 FROM processed_solutions WHERE status = 'completed');", "options": {}}, "alwaysOutputData": true, "id": "f2-node-load-processed", "name": "Load Processed IDs", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [440, 480], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}, "executeOnce": true}, {"parameters": {"mode": "chooseBranch", "chooseBranchMode": "waitForAll", "output": "specifiedInput", "useDataOfInput": "1", "numberInputs": 2}, "id": "f2-node-merge-sources", "name": "Merge Sources", "type": "n8n-nodes-base.merge", "typeVersion": 3.2, "position": [680, 380]}, {"parameters": {"jsCode": "// 1. Get processed solution rows (map of solution_id -> has_pending)\\nconst processedMap = new Map();\\nfor (const item of $('Load Processed IDs').all()) {\\n  const id = String(item.json.solution_id || '');\\n  if (id && id !== '__INIT__') {\\n    const hasPending = item.json.has_pending === true || item.json.has_pending === 'true' || item.json.has_pending === 1;\\n    processedMap.set(id, hasPending);\\n  }\\n}\\n\\n// 2. Collect all current solutions from API using .all()\\nconst allSolutionItems = $('Get Current Solutions').all();\\nconst allSolutions = [];\\n\\nfor (const item of allSolutionItems) {\\n  const data = item.json;\\n  if (Array.isArray(data)) {\\n    allSolutions.push(...data);\\n  } else if (Array.isArray(data?.data)) {\\n    allSolutions.push(...data.data);\\n  } else if (data && data.id) {\\n    allSolutions.push(data);\\n  }\\n}\\n\\n// 3. Classify solutions:\\n// - Not in DB: new solution, run AI (isReminder: false)\\n// - In DB with has_pending === true: pending drafts reminder, bypass AI (isReminder: true)\\n// - In DB with has_pending === false: completed, exclude\\nconst candidateSolutions = [];\\nfor (const s of allSolutions) {\\n  if (!s || !s.id) continue;\\n  const solId = String(s.id);\\n  if (!processedMap.has(solId)) {\\n    candidateSolutions.push({ ...s, isReminder: false });\\n  } else if (processedMap.get(solId) === true) {\\n    candidateSolutions.push({ ...s, isReminder: true });\\n  }\\n}\\n\\n// 4. Prioritize new solutions up to MAX_NEW_PER_RUN and include reminders (0 AI cost)\\nconst MAX_NEW_PER_RUN = 3;\\nconst MAX_REMINDERS_PER_RUN = 5;\\nconst newSolutions = candidateSolutions.filter(s => !s.isReminder);\\nconst reminders = candidateSolutions.filter(s => s.isReminder);\\nconst limitedSolutions = [...newSolutions.slice(0, MAX_NEW_PER_RUN), ...reminders.slice(0, MAX_REMINDERS_PER_RUN)];\\n\\nreturn limitedSolutions.map(s => ({\\n  json: {\\n    id: String(s.id),\\n    solution_id: String(s.id),\\n    solution_title: s.titleEn || s.titleTh || '',\\n    titleEn: s.titleEn || '',\\n    titleTh: s.titleTh || '',\\n    descEn: s.content?.en?.hero?.description || s.descEn || '',\\n    descTh: s.content?.th?.hero?.description || s.descTh || '',\\n    link: s.link || `/solutions/${s.id}`,\\n    url: `https://www.syaco.co.th${s.link || `/solutions/${s.id}`}`,\\n    isReminder: s.isReminder === true\\n  }\\n}));"}, "id": "f2-node-filter-new", "name": "Filter New Solutions", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [900, 380]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f2-cond-has-new", "leftValue": "={{ $input.all().length }}", "rightValue": 0, "operator": {"type": "number", "operation": "gt"}}], "combinator": "and"}, "options": {}}, "id": "f2-node-if-has-new", "name": "If Has New Solutions", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1120, 380]}, {"parameters": {"batchSize": 1, "options": {}}, "id": "f2-node-split-batches", "name": "Split In Batches", "type": "n8n-nodes-base.splitInBatches", "typeVersion": 3, "position": [1340, 380]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f2-cond-needs-ai", "leftValue": "={{ $json.isReminder }}", "rightValue": false, "operator": {"type": "boolean", "operation": "equals"}}], "combinator": "and"}, "options": {}}, "id": "f2-node-if-needs-ai", "name": "If Needs AI Generation", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1560, 380]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO processed_solutions (solution_id, solution_title, status, first_seen_at, updated_at)\\nVALUES ($1, $2, 'processing', NOW(), NOW())\\nON CONFLICT (solution_id) DO UPDATE \\n  SET status = 'processing', updated_at = NOW()\\nWHERE processed_solutions.status <> 'completed'\\nRETURNING *;", "options": {"queryReplacement": "={{ [$json.id, $json.titleEn || $json.titleTh] }}"}}, "id": "f2-node-lock-processing", "name": "Lock Solution Status", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [1780, 380], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"jsCode": "const sol = $('Split In Batches').first().json;\\n\\n// 1. Shared Anti-Spam, Humanizer & Zero AI Footprint Rules\\nconst sharedRules = [\\n  '## Core Writing, Humanizer & Anti-Spam Rules (Zero AI Footprint):',\\n  '- ZERO AI FOOTPRINT: Never start with AI clich\\u00e9s (e.g. \\"Certainly!\\", \\"Great question!\\", \\"In today\\\\'s rapidly evolving digital era...\\", \\"It is worth noting that...\\", \\"\\u0e2a\\u0e27\\u0e31\\u0e2a\\u0e14\\u0e35\\u0e04\\u0e23\\u0e31\\u0e1a\\u0e0a\\u0e32\\u0e27...\\", \\"\\u0e22\\u0e34\\u0e19\\u0e14\\u0e35\\u0e17\\u0e35\\u0e48\\u0e44\\u0e14\\u0e49\\u0e15\\u0e2d\\u0e1a\\u0e04\\u0e33\\u0e16\\u0e32\\u0e21\\", \\"\\u0e43\\u0e19\\u0e22\\u0e38\\u0e04\\u0e14\\u0e34\\u0e08\\u0e34\\u0e17\\u0e31\\u0e25\\u0e1b\\u0e31\\u0e08\\u0e08\\u0e38\\u0e1a\\u0e31\\u0e19...\\").',\\n  '- DO NOT REPEAT / ECHO CONTEXT: Do not summarize or repeat the prompt or OP question back. Start sentence #1 immediately with the technical answer, core architecture concept, or practical hook.',\\n  '- REMOVE ROBOTIC BUZZWORDS & HYPE: Strictly ban marketing fluff and robotic transitions (\\"furthermore\\", \\"moreover\\", \\"by leveraging the power of\\", \\"in conclusion\\", \\"comprehensive and robust\\", \\"revolutionary\\", \\"game-changer\\", \\"seamless\\", \\"ultimate\\", \\"guaranteed\\"). Use direct, concrete engineering terms.',\\n  '- WRITE LIKE A REAL ENGINEER: Sound like an experienced senior engineer / technical practitioner sharing real-world insights. Use natural, conversational phrasing. Avoid overly rigid bulleted lists where every item has identical bold headings.',\\n  '- PRESERVE TECHNICAL ACCURACY & NO FABRICATION: Keep protocol names (PLC, Modbus, MQTT, OPC UA, REST, gRPC), API terminology, and architecture patterns accurate. Never fabricate quantitative metrics, fake statistics, imaginary client names, or fake customer testimonials.',\\n  '- VALUE-FIRST: The response/article must provide 100% standalone technical value and actionable insight even if all links are stripped.',\\n  '- STRICT LENGTH CONSTRAINT (MAX 1,800 CHARACTERS): The response or article body MUST NEVER exceed 1,800 characters under any circumstance (ideal: 800 - 1,500 characters). Keep explanations focused, high-impact, and concise so the entire content fits within 1,800 characters in a single message.',\\n  '- STRICT BACKLINK & DISCLOSURE RULES:',\\n  '  * Value-First: Introduce the solution organically where it directly solves the engineering challenge.',\\n  '  * Maximum 1 link.',\\n  '  * Mandatory Disclosure: State affiliation or authorship transparently and naturally without sounding promotional.'\\n].join('\\\\n');\\n\\n// 2. Platform Voice Guidelines for Flow 2\\nconst voiceBluesky = 'Tone: Quick tech commentary / hook in Thai. Punchy, concise, strictly under 300 characters. Focus on one main idea with engaging hook for enterprise IT managers and developers.';\\nconst voiceDevto = 'Tone: High-quality technical guide / architectural overview in Markdown for developers. Practical problem-solving, clean code/tech depth, no marketing fluff. 3 to 4 tags strictly alphanumeric [a-z0-9].';\\nconst voiceManual = 'Tone: Professional enterprise long-form article in Thai for tech blogs and corporate knowledge bases. Clear business problem, technical solution, architectural benefits, engineering trade-offs, and next steps. STRICT LENGTH: Must be between 1,000 and 1,500 characters (NEVER exceed 1,800 characters). 3 to 5 tags.';\\n\\n// Prompt A: Bluesky (Micro <= 300 chars TH) + Dev.to (Technical Markdown for developers)\\nconst promptA = [\\n  'You are a senior tech writer and engineer for SyaCo (enterprise software engineering firm).',\\n  'Create 2 content formats for the new enterprise solution described below.',\\n  '',\\n  'Solution Context:',\\n  `Title: ${sol.titleTh} (${sol.titleEn})`,\\n  `Description: ${sol.descTh}`,\\n  `URL: ${sol.url}`,\\n  '',\\n  'Format 1: Bluesky Post (blueskyPost)',\\n  `- Voice & Guidelines: ${voiceBluesky}`,\\n  `- MUST include the exact URL: ${sol.url}`,\\n  '',\\n  'Format 2: Dev.to Article (devtoArticle)',\\n  `- Voice & Guidelines: ${voiceDevto}`,\\n  '- Title in Thai or bilingual.',\\n  `- Include practical problem solving and introduce the SyaCo solution with natural backlink: ${sol.url}`,\\n  '- Tags: 3 to 4 tags strictly alphanumeric [a-z0-9] (e.g. devops, automation, architecture, webdev).',\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBodyA = {\\n  contents: [{ parts: [{ text: promptA }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        blueskyPost: { type: 'STRING' },\\n        devtoArticle: {\\n          type: 'OBJECT',\\n          properties: {\\n            title: { type: 'STRING' },\\n            bodyMarkdown: { type: 'STRING' },\\n            tags: { type: 'ARRAY', items: { type: 'STRING' } }\\n          },\\n          required: ['title', 'bodyMarkdown', 'tags']\\n        }\\n      },\\n      required: ['blueskyPost', 'devtoArticle']\\n    }\\n  }\\n};\\n\\n// Prompt B: Manual Enterprise Long-form Article\\nconst promptB = [\\n  'You are a senior tech evangelist and enterprise architect for SyaCo.',\\n  'Create a comprehensive long-form technical and business article in Thai for this new enterprise solution:',\\n  '',\\n  'Solution Context:',\\n  `Title: ${sol.titleTh} (${sol.titleEn})`,\\n  `Description: ${sol.descTh}`,\\n  `URL: ${sol.url}`,\\n  '',\\n  'Format: Manual Long-form Article (manualArticle)',\\n  `- Voice & Guidelines: ${voiceManual}`,\\n  `- Includes link: ${sol.url}`,\\n  '- STRICT LENGTH LIMIT: Exactly 1,000 - 1,500 characters (NEVER exceed 1,800 characters). Focus on high-value architecture concepts, practical trade-offs, and concise actionable steps.',\\n  '- Tags: 3 to 5 tags in Thai or English.',\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBodyB = {\\n  contents: [{ parts: [{ text: promptB }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        manualArticle: {\\n          type: 'OBJECT',\\n          properties: {\\n            title: { type: 'STRING' },\\n            bodyMarkdown: { type: 'STRING' },\\n            tags: { type: 'ARRAY', items: { type: 'STRING' } }\\n          },\\n          required: ['title', 'bodyMarkdown', 'tags']\\n        }\\n      },\\n      required: ['manualArticle']\\n    }\\n  }\\n};\\n\\nreturn [{\\n  json: {\\n    solution: sol,\\n    geminiBodyA,\\n    geminiBodyB\\n  }\\n}];"}, "id": "f2-node-build-prompts", "name": "Build AI Prompts for Call A & B", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2000, 380]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBodyA }}", "options": {"timeout": 30000}}, "id": "f2-node-gemini-a", "name": "Call Gemini AI (Micro & Dev.to)", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2220, 380], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $('Build AI Prompts for Call A & B').first().json.geminiBodyB }}", "options": {"timeout": 30000}}, "id": "f2-node-gemini-b", "name": "Call Gemini AI (Manual Article)", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2440, 380], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const sol = $('Build AI Prompts for Call A & B').first().json.solution;\\n\\n// 1. Parse Call A\\nconst cA = $('Call Gemini AI (Micro & Dev.to)').first()?.json?.candidates || [];\\nconst textA = cA[0]?.content?.parts?.[0]?.text || '{}';\\nlet dataA = {};\\ntry { dataA = JSON.parse(textA); } catch(e) {}\\n\\n// 2. Parse Call B\\nconst cB = $('Call Gemini AI (Manual Article)').first()?.json?.candidates || [];\\nconst textB = cB[0]?.content?.parts?.[0]?.text || '{}';\\nlet dataB = {};\\ntry { dataB = JSON.parse(textB); } catch(e) {}\\n\\n// 3. Dev.to Tag Sanitizer\\nfunction sanitizeDevtoTags(rawTags) {\\n  return (rawTags || [])\\n    .map(t => String(t || '').toLowerCase().replace(/[^a-z0-9]/g, ''))\\n    .filter(t => t.length >= 2)\\n    .slice(0, 4);\\n}\\n\\nconst devtoTags = sanitizeDevtoTags(dataA.devtoArticle?.tags || ['tech', 'architecture']);\\nconst manualTags = (dataB.manualArticle?.tags || ['tech', 'enterprise']).slice(0, 5);\\nconst blueskyTags = ['syaco', 'tech'];\\n\\n// 5. Manual Content Safeguard (Cap at 1,800 chars)\\nlet manualContent = String(dataB.manualArticle?.bodyMarkdown || sol.descTh).trim();\\nif (manualContent.length > 1800) {\\n  manualContent = manualContent.slice(0, 1797) + '...';\\n}\\n\\n// 4. Bluesky Text & Facet\\nlet blueskyText = String(dataA.blueskyPost || '').trim();\\nif (!blueskyText.includes(sol.url)) {\\n  blueskyText += ` ${sol.url}`;\\n}\\nif (blueskyText.length > 295) {\\n  const maxTxt = 295 - sol.url.length - 1;\\n  blueskyText = blueskyText.slice(0, maxTxt) + ' ' + sol.url;\\n}\\n\\nreturn [{\\n  json: {\\n    solution_id: String(sol.id),\\n    solution_title: sol.titleEn || sol.titleTh,\\n    bluesky_title: (sol.titleTh || sol.titleEn).slice(0, 100),\\n    bluesky_content: blueskyText,\\n    bluesky_tags: blueskyTags,\\n    devto_title: String(dataA.devtoArticle?.title || sol.titleTh).trim(),\\n    devto_content: String(dataA.devtoArticle?.bodyMarkdown || sol.descTh).trim(),\\n    devto_tags: devtoTags,\\n    manual_title: String(dataB.manualArticle?.title || sol.titleTh).trim(),\\n    manual_content: manualContent,\\n    manual_tags: manualTags\\n  }\\n}];"}, "id": "f2-node-normalize-drafts", "name": "Parse, Sanitize & Normalize Drafts", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2660, 380]}, {"parameters": {"operation": "executeQuery", "query": "WITH ins AS (\\n  INSERT INTO content_drafts (solution_id, solution_title, platform, title_th, content_markdown, tags, status)\\n  VALUES \\n    ($1, $2, 'bluesky', $3, $4, $5, 'pending_review'),\\n    ($1, $2, 'devto', $6, $7, $8, 'pending_review'),\\n    ($1, $2, 'manual_article', $9, $10, $11, 'pending_review')\\n  ON CONFLICT (solution_id, platform) DO NOTHING\\n  RETURNING id, platform\\n)\\nUPDATE processed_solutions SET status = 'completed', updated_at = NOW() WHERE solution_id = $1\\nRETURNING *;", "options": {"queryReplacement": "={{ [\\n  $json.solution_id,\\n  $json.solution_title,\\n  $json.bluesky_title,\\n  $json.bluesky_content,\\n  $json.bluesky_tags,\\n  $json.devto_title,\\n  $json.devto_content,\\n  $json.devto_tags,\\n  $json.manual_title,\\n  $json.manual_content,\\n  $json.manual_tags\\n] }}"}}, "id": "f2-node-save-cte", "name": "Save Drafts & Complete Status (CTE)", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [2880, 380], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow2_drafts',\\n  solution_id: $json.id || $json.solution_id,\\n  solution_title: $json.titleEn || $json.titleTh || $json.solution_title\\n} }}", "options": {"timeout": 30000}}, "id": "f2-node-notify-discord", "name": "Notify Discord Review Cards", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [3100, 380]}]	{"Daily Trigger (11:30 AM)": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}, {"node": "Load Processed IDs", "type": "main", "index": 0}]]}, "Webhook \\u0e23\\u0e31\\u0e19 Flow 2 \\u0e17\\u0e31\\u0e19\\u0e17\\u0e35": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}, {"node": "Load Processed IDs", "type": "main", "index": 0}]]}, "Get Current Solutions": {"main": [[{"node": "Merge Sources", "type": "main", "index": 0}]]}, "Load Processed IDs": {"main": [[{"node": "Merge Sources", "type": "main", "index": 1}]]}, "Merge Sources": {"main": [[{"node": "Filter New Solutions", "type": "main", "index": 0}]]}, "Filter New Solutions": {"main": [[{"node": "If Has New Solutions", "type": "main", "index": 0}]]}, "If Has New Solutions": {"main": [[{"node": "Split In Batches", "type": "main", "index": 0}]]}, "Split In Batches": {"main": [[], [{"node": "If Needs AI Generation", "type": "main", "index": 0}]]}, "If Needs AI Generation": {"main": [[{"node": "Lock Solution Status", "type": "main", "index": 0}], [{"node": "Notify Discord Review Cards", "type": "main", "index": 0}]]}, "Lock Solution Status": {"main": [[{"node": "Build AI Prompts for Call A & B", "type": "main", "index": 0}]]}, "Build AI Prompts for Call A & B": {"main": [[{"node": "Call Gemini AI (Micro & Dev.to)", "type": "main", "index": 0}]]}, "Call Gemini AI (Micro & Dev.to)": {"main": [[{"node": "Call Gemini AI (Manual Article)", "type": "main", "index": 0}]]}, "Call Gemini AI (Manual Article)": {"main": [[{"node": "Parse, Sanitize & Normalize Drafts", "type": "main", "index": 0}]]}, "Parse, Sanitize & Normalize Drafts": {"main": [[{"node": "Save Drafts & Complete Status (CTE)", "type": "main", "index": 0}]]}, "Save Drafts & Complete Status (CTE)": {"main": [[{"node": "Notify Discord Review Cards", "type": "main", "index": 0}]]}, "Notify Discord Review Cards": {"main": [[{"node": "Split In Batches", "type": "main", "index": 0}]]}}	SyaCo Flow 2 - Content Creator & Publisher	f	\N	[]
149bed32-7c46-4817-870f-5fea6b552c6b	Sg2alI4qwUwcESfL	Antigravity Agent	2026-11-30 16:57:56.502+00	2026-11-30 16:57:56.502+00	[{"parameters": {"httpMethod": "POST", "path": "answer-question", "responseMode": "responseNode", "options": {}}, "id": "f3-node-webhook-answer", "name": "Webhook: /webhook/answer-question", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 300], "webhookId": "answer-question"}, {"parameters": {"jsCode": "function normalizeUrl(rawUrl, platform) {\\n  if (!rawUrl || typeof rawUrl !== 'string') return '';\\n  const trimmed = rawUrl.trim();\\n  try {\\n    if (typeof URL !== 'undefined') {\\n      const u = new URL(trimmed);\\n      if (platform === 'pantip' || u.hostname.includes('pantip.com')) {\\n        const m = u.pathname.match(/\\\\/topic\\\\/(\\\\d+)/);\\n        return m ? 'https://pantip.com/topic/' + m[1] : u.origin + u.pathname;\\n      }\\n      if (platform === 'facebook' || platform === 'facebook_group' || u.hostname.includes('facebook.com')) {\\n        const keepParams = ['story_fbid', 'id', 'post_id'];\\n        const newParams = new URLSearchParams();\\n        keepParams.forEach(p => { if (u.searchParams.has(p)) newParams.set(p, u.searchParams.get(p)); });\\n        const qs = newParams.toString();\\n        return u.origin + u.pathname + (qs ? '?' + qs : '');\\n      }\\n      if (platform === 'linkedin' || u.hostname.includes('linkedin.com')) {\\n        return u.origin + u.pathname;\\n      }\\n      return u.origin + u.pathname;\\n    }\\n  } catch (_) {}\\n\\n  if (platform === 'pantip' || trimmed.includes('pantip.com')) {\\n    const m = trimmed.match(/pantip\\\\.com\\\\/topic\\\\/(\\\\d+)/i);\\n    return m ? 'https://pantip.com/topic/' + m[1] : trimmed.split('?')[0];\\n  }\\n  if (platform === 'linkedin' || trimmed.includes('linkedin.com')) {\\n    return trimmed.split('?')[0].split('#')[0];\\n  }\\n  if (platform === 'facebook' || platform === 'facebook_group' || trimmed.includes('facebook.com')) {\\n    const base = trimmed.split('?')[0];\\n    const qs = trimmed.includes('?') ? trimmed.split('?')[1].split('#')[0] : '';\\n    const keep = ['story_fbid', 'id', 'post_id'];\\n    const kept = qs.split('&').filter(pair => keep.some(k => pair.startsWith(k + '=')));\\n    return base + (kept.length ? '?' + kept.join('&') : '');\\n  }\\n  return trimmed.split('?')[0].split('#')[0];\\n}\\n\\nconst body = $json.body || $json;\\nconst rawUrl = body.post_url || '';\\nconst platform = body.platform || 'pantip';\\nconst normalized = normalizeUrl(rawUrl, platform);\\n\\nreturn [{\\n  json: {\\n    post_url: normalized,\\n    original_url: rawUrl,\\n    question_text: String(body.question_text || '').trim(),\\n    platform: platform,\\n    requested_by: body.requested_by || 'Discord User'\\n  }\\n}];"}, "id": "f3-node-normalize-url", "name": "Platform-Aware Normalize Post URL", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [440, 300]}, {"parameters": {"operation": "executeQuery", "query": "WITH quota AS (\\n  SELECT COUNT(*) AS weekly_count \\n  FROM backlink_candidates \\n  WHERE platform IN ('pantip', 'linkedin', 'facebook', 'facebook_group')\\n    AND status IN ('pending_review', 'approved', 'manual', 'posted')\\n    AND created_at >= NOW() - INTERVAL '7 days'\\n),\\nexisting AS (\\n  SELECT id, status, match_score \\n  FROM backlink_candidates \\n  WHERE post_url = $1\\n)\\nSELECT \\n  (SELECT weekly_count FROM quota) AS weekly_count,\\n  (SELECT id FROM existing) AS existing_id,\\n  (SELECT status FROM existing) AS existing_status;", "options": {"queryReplacement": "={{ [$json.post_url] }}"}}, "id": "f3-node-check-quota-db", "name": "Check Weekly Quota & Existing URL", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [680, 300], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f3-cond-exists", "leftValue": "={{ String($json.existing_id || \\"\\") }}", "rightValue": "", "operator": {"type": "string", "operation": "notEmpty"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-exists", "name": "If Already Exists", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [920, 300]}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'already_exists', id: $json.existing_id, existing_status: $json.existing_status } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-exists", "name": "Respond Already Exists", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1160, 180]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f3-cond-quota", "leftValue": "={{ parseInt($json.weekly_count || 0) }}", "rightValue": "={{ $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999 }}", "operator": {"type": "number", "operation": "gte"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-quota", "name": "If Quota Exceeded", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1160, 380]}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'quota_exceeded', count: $json.weekly_count, limit: $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999 } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-quota", "name": "Respond Quota Exceeded", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1400, 260]}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow3_quota_exceeded',\\n  count: $json.weekly_count,\\n  limit: $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999,\\n  post_url: $('Platform-Aware Normalize Post URL').first()?.json?.post_url || '',\\n  platform: $('Platform-Aware Normalize Post URL').first()?.json?.platform || '',\\n  requested_by: $('Platform-Aware Normalize Post URL').first()?.json?.requested_by || 'Discord User'\\n} }}", "options": {"timeout": 30000}}, "id": "f3-node-notify-quota", "name": "Notify Discord Quota Alert", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1640, 260], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'processing', message: 'Thread received and accepted for AI qualification' } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-accepted", "name": "Respond Accepted", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1400, 460]}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f3-node-get-published-solutions", "name": "Get Published Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1640, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const req = $('Platform-Aware Normalize Post URL').first().json;\\n\\n// 1. Fetch all published solutions from SyaCo catalog\\nconst solItems = $('Get Published Solutions').all();\\nconst rawSolutions = solItems.flatMap(item => {\\n  const data = item.json;\\n  if (Array.isArray(data)) return data;\\n  if (Array.isArray(data?.data)) return data.data;\\n  return data ? [data] : [];\\n});\\n\\nconst solutions = rawSolutions.map(s => ({\\n  id: String(s.id),\\n  titleEn: s.titleEn || '',\\n  titleTh: s.titleTh || '',\\n  descEn: s.content?.en?.hero?.description || s.descEn || '',\\n  descTh: s.content?.th?.hero?.description || s.descTh || '',\\n  url: s.url || `https://www.syaco.co.th${s.link || `/solutions/${s.id}`}`\\n})).filter(s => s.id && (s.titleEn || s.titleTh));\\n\\n// 2. Shared Platform Voice Guidelines\\nconst voiceGuidelines = {\\n  pantip: 'Tone: Polite, friendly Thai senior engineer peer. Start directly with a practical solution or architecture concept. No sales pitch. 2-3 short conversational paragraphs.',\\n  linkedin: 'Tone: Professional, B2B thought-leadership, insightful enterprise engineering perspective. Clear problem-solving, addressing business value, scalability, and technical reliability.',\\n  facebook: 'Tone: Direct troubleshooting, practical advice, conversational and helpful peer-to-peer.',\\n  facebook_group: 'Tone: Direct troubleshooting, practical advice, conversational and helpful peer-to-peer.'\\n};\\n\\n// 3. Shared Anti-Spam, Humanizer & Zero AI Footprint Rules\\nconst sharedRules = [\\n  '## Core Writing, Humanizer & Anti-Spam Rules (Zero AI Footprint):',\\n  '- ZERO AI FOOTPRINT: Never start with AI clich\\u00e9s (e.g. \\"Certainly!\\", \\"Great question!\\", \\"In today\\\\'s rapidly evolving digital era...\\", \\"It is worth noting that...\\", \\"\\u0e2a\\u0e27\\u0e31\\u0e2a\\u0e14\\u0e35\\u0e04\\u0e23\\u0e31\\u0e1a\\u0e0a\\u0e32\\u0e27...\\", \\"\\u0e22\\u0e34\\u0e19\\u0e14\\u0e35\\u0e17\\u0e35\\u0e48\\u0e44\\u0e14\\u0e49\\u0e15\\u0e2d\\u0e1a\\u0e04\\u0e33\\u0e16\\u0e32\\u0e21\\", \\"\\u0e43\\u0e19\\u0e22\\u0e38\\u0e04\\u0e14\\u0e34\\u0e08\\u0e34\\u0e17\\u0e31\\u0e25\\u0e1b\\u0e31\\u0e08\\u0e08\\u0e38\\u0e1a\\u0e31\\u0e19...\\").',\\n  '- DO NOT REPEAT / ECHO CONTEXT: Do not summarize or repeat the prompt or OP question back. Start sentence #1 immediately with the technical answer, core architecture concept, or practical hook.',\\n  '- REMOVE ROBOTIC BUZZWORDS & HYPE: Strictly ban marketing fluff and robotic transitions (\\"furthermore\\", \\"moreover\\", \\"by leveraging the power of\\", \\"in conclusion\\", \\"comprehensive and robust\\", \\"revolutionary\\", \\"game-changer\\", \\"seamless\\", \\"ultimate\\", \\"guaranteed\\"). Use direct, concrete engineering terms.',\\n  '- WRITE LIKE A REAL ENGINEER: Sound like an experienced senior engineer / technical practitioner sharing real-world insights. Use natural, conversational phrasing. Avoid overly rigid bulleted lists where every item has identical bold headings.',\\n  '- PRESERVE TECHNICAL ACCURACY & NO FABRICATION: Keep protocol names (PLC, Modbus, MQTT, OPC UA, REST, gRPC), API terminology, and architecture patterns accurate. Never fabricate quantitative metrics, fake statistics, imaginary client names, or fake customer testimonials.',\\n  '- VALUE-FIRST: The response/article must provide 100% standalone technical value and actionable insight even if all links are stripped.',\\n  '- STRICT LENGTH CONSTRAINT (MAX 1,800 CHARACTERS): The response or article body MUST NEVER exceed 1,800 characters under any circumstance (ideal: 800 - 1,500 characters). Keep explanations focused, high-impact, and concise so the entire content fits within 1,800 characters in a single message.',\\n  '- STRICT BACKLINK & DISCLOSURE RULES:',\\n  '  * Include a SyaCo solution URL ONLY if leadFit is HIGH/MEDIUM and the solution directly helps solve their problem. Otherwise set linkIncluded = false and suggestedAnchor = \\"\\".',\\n  '  * Maximum 1 link.',\\n  '  * Mandatory Disclosure: If a link is included, include a transparent, polite disclosure in Thai (e.g. \\"Disclosure: \\u0e1c\\u0e21\\u0e21\\u0e32\\u0e08\\u0e32\\u0e01\\u0e17\\u0e35\\u0e21 SyaCo \\u0e1c\\u0e39\\u0e49\\u0e1e\\u0e31\\u0e12\\u0e19\\u0e32\\u0e23\\u0e30\\u0e1a\\u0e1a\\u0e19\\u0e35\\u0e49\\u0e42\\u0e14\\u0e22\\u0e15\\u0e23\\u0e07\\u0e04\\u0e23\\u0e31\\u0e1a\\").'\\n].join('\\\\n');\\n\\n// 4. Prompt Construction\\nconst prompt = [\\n  'You are an Enterprise Lead Qualification and Technical Advisory AI for SyaCo (https://www.syaco.co.th).',\\n  '',\\n  '## Task:',\\n  '1. Evaluate whether the user question represents a genuine Enterprise/B2B need (leadFit: HIGH / MEDIUM / LOW).',\\n  '   - HIGH: Enterprise/B2B/Factory/Industrial systems (e.g. PLC, SAP, ERP, SCADA, Cloud Migration, API Gateway, Data Pipeline).',\\n  '   - MEDIUM: SMB or General Technical Problem.',\\n  '   - LOW: Student homework, gaming, hobbyist, or non-commercial inquiry.',\\n  '2. Determine whether SyaCo has relevant expertise to answer this question concretely (canAnswer: boolean).',\\n  '3. Identify the best matching SyaCo solution from the catalog (matchedSolutionId), if one genuinely fits.',\\n  '4. Draft a high-value, practical technical response tailored to the platform in natural Thai (STRICT LENGTH LIMIT: 600 - 1,400 characters, NEVER exceed 1,800 characters under any circumstance).',\\n  '',\\n  `## Platform: ${req.platform}`,\\n  `Voice Guidelines: ${voiceGuidelines[req.platform] || voiceGuidelines.pantip}`,\\n  '',\\n  '## Target Thread Content:',\\n  `URL: ${req.post_url}`,\\n  `Question: ${req.question_text}`,\\n  '',\\n  '## SyaCo Published Solutions Catalog:',\\n  JSON.stringify(solutions, null, 2),\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBody = {\\n  contents: [{ parts: [{ text: prompt }] }],\\n  generationConfig: {\\n    temperature: 0.6,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        leadFit: { type: 'STRING', enum: ['HIGH', 'MEDIUM', 'LOW'] },\\n        canAnswer: { type: 'BOOLEAN' },\\n        matchedSolutionId: { type: 'STRING' },\\n        matchScore: { type: 'NUMBER' },\\n        relevanceReason: { type: 'STRING' },\\n        matchedProblem: { type: 'STRING' },\\n        answer: { type: 'STRING' },\\n        linkIncluded: { type: 'BOOLEAN' },\\n        linkReason: { type: 'STRING' },\\n        suggestedAnchor: { type: 'STRING' }\\n      },\\n      required: ['leadFit', 'canAnswer', 'matchScore', 'relevanceReason', 'matchedProblem', 'answer', 'linkIncluded', 'suggestedAnchor']\\n    }\\n  }\\n};\\n\\nreturn [{\\n  json: {\\n    req,\\n    solutions,\\n    geminiBody\\n  }\\n}];"}, "id": "f3-node-build-prompt", "name": "Build Lead Qualification & Draft Prompt", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1880, 460]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBody }}", "options": {"timeout": 30000}}, "id": "f3-node-gemini-lead", "name": "AI Lead Fit & Draft Generation", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2120, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const parent = $('Build Lead Qualification & Draft Prompt').first().json;\\nconst req = parent.req;\\nconst solutions = parent.solutions || [];\\n\\nconst candidates = $input.first()?.json?.candidates || [];\\nconst rawText = candidates[0]?.content?.parts?.[0]?.text || '{}';\\nconst cleanedText = rawText\\n  .replace(/^```(?:json)?\\\\s*/i, '')\\n  .replace(/\\\\s*```$/i, '')\\n  .trim();\\n\\nlet data = {};\\ntry {\\n  data = JSON.parse(cleanedText);\\n} catch (e) {\\n  throw new Error('Failed to parse Gemini evaluation output: ' + e.message);\\n}\\n\\nlet score = Number(data.matchScore || 0);\\nif (score > 1) {\\n  score = score / 100;\\n}\\nif (score > 0.999) score = 0.999;\\nif (score < 0) score = 0;\\nscore = Math.round(score * 1000) / 1000;\\n\\nconst matchedSol = solutions.find(s => s.id === String(data.matchedSolutionId)) || null;\\n// Threshold aligned with plan: score >= 0.75\\nconst isQualified = data.leadFit !== 'LOW' && data.canAnswer === true && (score >= 0.75);\\nconst status = isQualified ? 'pending_review' : 'skipped';\\n\\nlet solUrl = null;\\nif (data.linkIncluded && matchedSol && matchedSol.url) {\\n  const utm = `utm_source=${encodeURIComponent(req.platform)}&utm_medium=community_answer&utm_campaign=lead_gen`;\\n  solUrl = matchedSol.url + (matchedSol.url.includes('?') ? '&' : '?') + utm;\\n}\\n\\n// Answer length safeguard (Cap at 1,800 chars)\\nlet answerText = String(data.answer || '').trim();\\nif (answerText.length > 1800) {\\n  answerText = answerText.slice(0, 1797) + '...';\\n}\\n\\nconst postTitle = `[${req.platform.toUpperCase()}] ${req.question_text.slice(0, 100)}`;\\n\\nreturn [{\\n  json: {\\n    post_url: req.post_url,\\n    post_title: postTitle,\\n    platform: req.platform,\\n    solution_id: matchedSol ? matchedSol.id : null,\\n    solution_title: matchedSol ? (matchedSol.titleTh || matchedSol.titleEn) : null,\\n    solution_url: solUrl,\\n    matched_problem: String(data.matchedProblem || req.question_text).slice(0, 500),\\n    match_score: score,\\n    relevance_reason: String(data.relevanceReason || `Lead fit: ${data.leadFit}`).slice(0, 500),\\n    answer: answerText,\\n    link_included: Boolean(data.linkIncluded && solUrl),\\n    link_reason: String(data.linkReason || ''),\\n    suggested_anchor: String(data.suggestedAnchor || ''),\\n    status: status,\\n    is_qualified: isQualified\\n  }\\n}];"}, "id": "f3-node-filter-decision", "name": "Decision Filter & Format Answer", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2360, 460]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO backlink_candidates (\\n  post_url, post_title, platform, solution_id, solution_title, solution_url,\\n  matched_problem, match_score, relevance_reason, answer, link_included,\\n  link_reason, suggested_anchor, status, created_at\\n)\\nVALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, NOW())\\nON CONFLICT (post_url) DO UPDATE \\n  SET answer = EXCLUDED.answer, match_score = EXCLUDED.match_score, status = EXCLUDED.status\\nRETURNING *;", "options": {"queryReplacement": "={{ [\\n  $json.post_url,\\n  $json.post_title,\\n  $json.platform,\\n  $json.solution_id,\\n  $json.solution_title,\\n  $json.solution_url,\\n  $json.matched_problem,\\n  $json.match_score,\\n  $json.relevance_reason,\\n  $json.answer,\\n  $json.link_included,\\n  $json.link_reason,\\n  $json.suggested_anchor,\\n  $json.status\\n] }}"}}, "id": "f3-node-save-candidate-db", "name": "Insert into backlink_candidates", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [2600, 460], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "strict"}, "conditions": [{"id": "f3-cond-pending", "leftValue": "={{ $json.status }}", "rightValue": "pending_review", "operator": {"type": "string", "operation": "equals"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-pending", "name": "If Pending Review", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [2840, 460]}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json }}", "options": {"timeout": 30000}}, "id": "f3-node-notify-discord", "name": "Notify Discord Review Card", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [3080, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}]	{"Webhook: /webhook/answer-question": {"main": [[{"node": "Platform-Aware Normalize Post URL", "type": "main", "index": 0}]]}, "Platform-Aware Normalize Post URL": {"main": [[{"node": "Check Weekly Quota & Existing URL", "type": "main", "index": 0}]]}, "Check Weekly Quota & Existing URL": {"main": [[{"node": "If Already Exists", "type": "main", "index": 0}]]}, "If Already Exists": {"main": [[{"node": "Respond Already Exists", "type": "main", "index": 0}], [{"node": "If Quota Exceeded", "type": "main", "index": 0}]]}, "If Quota Exceeded": {"main": [[{"node": "Respond Quota Exceeded", "type": "main", "index": 0}], [{"node": "Respond Accepted", "type": "main", "index": 0}]]}, "Respond Quota Exceeded": {"main": [[{"node": "Notify Discord Quota Alert", "type": "main", "index": 0}]]}, "Respond Accepted": {"main": [[{"node": "Get Published Solutions", "type": "main", "index": 0}]]}, "Get Published Solutions": {"main": [[{"node": "Build Lead Qualification & Draft Prompt", "type": "main", "index": 0}]]}, "Build Lead Qualification & Draft Prompt": {"main": [[{"node": "AI Lead Fit & Draft Generation", "type": "main", "index": 0}]]}, "AI Lead Fit & Draft Generation": {"main": [[{"node": "Decision Filter & Format Answer", "type": "main", "index": 0}]]}, "Decision Filter & Format Answer": {"main": [[{"node": "Insert into backlink_candidates", "type": "main", "index": 0}]]}, "Insert into backlink_candidates": {"main": [[{"node": "If Pending Review", "type": "main", "index": 0}]]}, "If Pending Review": {"main": [[{"node": "Notify Discord Review Card", "type": "main", "index": 0}]]}}	SyaCo Flow 3 - Community Lead Assistant	f	\N	[]
27e1df95-141d-44a4-8596-192ef833d124	475dbc08-2252-45	Antigravity Agent	2026-11-30 17:01:01.068+00	2026-11-30 17:01:01.068+00	[{"parameters": {"rule": {"interval": [{"field": "days", "triggerAtHour": 10, "triggerAtMinute": 30}]}}, "id": "f1-node-schedule", "name": "Daily Trigger (10:30 AM)", "type": "n8n-nodes-base.scheduleTrigger", "typeVersion": 1.2, "position": [200, 360], "disabled": true}, {"parameters": {"httpMethod": "POST", "path": "flow1-request-idea", "responseMode": "onReceived", "options": {}}, "id": "f1-node-webhook-idea", "name": "Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 600], "webhookId": "flow1-request-idea"}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f1-node-get-solutions", "name": "Get Current Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [440, 480], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"url": "https://www.techtalkthai.com/feed/", "sendHeaders": true, "headerParameters": {"parameters": [{"name": "User-Agent", "value": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"}]}, "options": {"response": {"response": {"responseFormat": "text"}}, "timeout": 30000}}, "id": "f1-node-feed-techtalkthai", "name": "Fetch TechTalkThai Feed", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [660, 360], "onError": "continueRegularOutput", "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"url": "https://www.blognone.com/node/feed", "sendHeaders": true, "headerParameters": {"parameters": [{"name": "User-Agent", "value": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"}]}, "options": {"response": {"response": {"responseFormat": "text"}}, "timeout": 30000}}, "id": "f1-node-feed-blognone", "name": "Fetch Blognone Feed", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [660, 600], "onError": "continueRegularOutput", "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"mode": "chooseBranch", "chooseBranchMode": "waitForAll", "output": "specifiedInput", "useDataOfInput": "1", "numberInputs": 2}, "id": "f1-node-merge-feeds", "name": "Merge Feeds", "type": "n8n-nodes-base.merge", "typeVersion": 3.2, "position": [880, 480]}, {"parameters": {"jsCode": "// 1. Format existing SyaCo solutions\\nconst solItems = $('Get Current Solutions').all();\\nconst rawSolutions = solItems.flatMap(item => {\\n  const data = item.json;\\n  if (Array.isArray(data)) return data;\\n  if (Array.isArray(data?.data)) return data.data;\\n  return data ? [data] : [];\\n});\\nconst currentSolutions = rawSolutions.map(s => ({\\n  id: String(s.id),\\n  titleEn: s.titleEn || '',\\n  titleTh: s.titleTh || '',\\n  descEn: s.content?.en?.hero?.description || s.descEn || '',\\n  descTh: s.content?.th?.hero?.description || s.descTh || ''\\n})).filter(s => s.id && (s.titleEn || s.titleTh));\\n\\n// 2. Parse RSS Feeds\\nfunction parseRss(xmlText, sourceName) {\\n  if (!xmlText || typeof xmlText !== 'string') return [];\\n  const items = [];\\n  const itemBlocks = xmlText.match(/<item[\\\\s\\\\S]*?<\\\\/item>/gi) || [];\\n  for (const block of itemBlocks) {\\n    const titleMatch = block.match(/<title>(?:<!\\\\[CDATA\\\\[)?([\\\\s\\\\S]*?)(?:\\\\]\\\\]>)?<\\\\/title>/i);\\n    const descMatch = block.match(/<description>(?:<!\\\\[CDATA\\\\[)?([\\\\s\\\\S]*?)(?:\\\\]\\\\]>)?<\\\\/description>/i);\\n    const linkMatch = block.match(/<link>([\\\\s\\\\S]*?)<\\\\/link>/i);\\n    const title = (titleMatch ? titleMatch[1] : '').replace(/<!\\\\[CDATA\\\\[|\\\\]\\\\]>/g, '').trim();\\n    const desc = (descMatch ? descMatch[1] : '').replace(/<!\\\\[CDATA\\\\[|\\\\]\\\\]>/g, '').replace(/<[^>]+>/g, '').trim();\\n    const link = (linkMatch ? linkMatch[1] : '').trim();\\n    if (title) {\\n      items.push({ source: sourceName, title, desc: desc.slice(0, 300), link });\\n    }\\n  }\\n  return items;\\n}\\n\\nconst tttFeedText = $('Fetch TechTalkThai Feed').first()?.json?.data || $('Fetch TechTalkThai Feed').first()?.json || '';\\nconst bnFeedText = $('Fetch Blognone Feed').first()?.json?.data || $('Fetch Blognone Feed').first()?.json || '';\\n\\nconst allArticles = [\\n  ...parseRss(tttFeedText, 'TechTalkThai'),\\n  ...parseRss(bnFeedText, 'Blognone')\\n];\\n\\n// 3. Filter enterprise B2B tech trends\\nconst keywords = ['erp', 'plc', 'data pipeline', 'legacy', 'modbus', 'iot', 'factory', 'automation', 'cloud', 'migration', 'database', 'warehouse', 'logistics', 'tracking', 'api', 'scada', 'sensor', 'sap', 'middleware', 'integration', 'devops'];\\nconst filteredTrends = allArticles.filter(a => {\\n  const text = (a.title + ' ' + a.desc).toLowerCase();\\n  return keywords.some(k => text.includes(k));\\n}).slice(0, 8);\\n\\n// 4. Check for target solution passed via Webhook\\nlet webhookPayload = null;\\ntry {\\n  webhookPayload = $('Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48').first()?.json?.body || $('Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48').first()?.json || null;\\n} catch (e) {\\n  webhookPayload = null;\\n}\\n\\nconst targetSolutionId = webhookPayload?.target_solution_id ? String(webhookPayload.target_solution_id).trim() : null;\\nconst targetSolutionTitle = webhookPayload?.target_solution_title ? String(webhookPayload.target_solution_title).trim() : null;\\n\\nlet targetSolution = null;\\nif (targetSolutionId) {\\n  targetSolution = currentSolutions.find(s => s.id === targetSolutionId);\\n}\\nif (!targetSolution && targetSolutionTitle) {\\n  const lowerTitle = targetSolutionTitle.toLowerCase();\\n  targetSolution = currentSolutions.find(s =>\\n    s.titleEn.toLowerCase().includes(lowerTitle) ||\\n    s.titleTh.toLowerCase().includes(lowerTitle) ||\\n    lowerTitle.includes(s.titleEn.toLowerCase())\\n  );\\n}\\n\\n// 5. Construct Gemini Prompt\\nlet taskDescription = '';\\nif (targetSolution) {\\n  taskDescription = [\\n    `## Task: Propose High-Value Adjacent Solution Extending \\"${targetSolution.titleEn}\\" (ID: \\"${targetSolution.id}\\")`,\\n    `CRITICAL REQUIREMENT: The user has explicitly selected base solution ID \\"${targetSolution.id}\\" (${targetSolution.titleEn}).`,\\n    `You MUST design an adjacent solution that directly extends and complements base solution ID \\"${targetSolution.id}\\".`,\\n    `Analyze the enterprise tech trends and find architectural synergies, IoT/data integrations, or modern automation capabilities that expand this specific base solution.`,\\n    `STRICT RULE: \\"baseSolutionId\\" in your JSON output MUST BE EXACTLY \\"${targetSolution.id}\\". Do NOT use any other ID.`\\n  ].join('\\\\n');\\n} else {\\n  taskDescription = [\\n    '## Task: Propose One High-Value Adjacent Solution',\\n    'Analyze the enterprise tech trends and match them with the most relevant existing solution in the SyaCo catalog.',\\n    'DIVERSITY REQUIREMENT: Previous proposals have heavily over-indexed on solution ID 11 (AI & Automation). Do NOT default to ID 11 unless the trends strictly cannot fit anything else.',\\n    'Actively prioritize and explore under-represented enterprise solution pillars:',\\n    '- ID 9: Smart Inventory & Warehouse (WMS, inventory optimization, RFID/barcode, automated storage)',\\n    '- ID 8: Real-time Tracking & Logistics (fleet telematics, route planning, cold-chain tracking)',\\n    '- ID 7: Data Integration & APIs (enterprise pipelines, ERP/SAP integration, PLC/SCADA data gateway)',\\n    '- ID 10: Analytics & Dashboard (executive BI, manufacturing KPIs, operational analytics)',\\n    '- ID 12: Enterprise Web & Mobile Apps (field operations, offline-first mobile workflows)',\\n    '- ID 13: Alerts & Notification System (critical incident escalations, automated dispatch)',\\n    '- ID 14: Digital Growth & Performance',\\n    'Propose ONE high-value adjacent enterprise solution that builds upon your chosen base solution (1 logical step expansion, not a random pivot).'\\n  ].join('\\\\n');\\n}\\n\\nconst prompt = [\\n  'You are the Principal Enterprise Solution Architect for SyaCo (https://www.syaco.co.th), a premier enterprise software and digital transformation engineering firm in Thailand.',\\n  '',\\n  '## Context: Current SyaCo Solutions Catalog',\\n  JSON.stringify(currentSolutions, null, 2),\\n  '',\\n  '## Context: Latest Enterprise Tech Trends & Discussions',\\n  JSON.stringify(filteredTrends, null, 2),\\n  '',\\n  taskDescription,\\n  '',\\n  '## Strict Requirements:',\\n  '1. Strict Bilingual (Thai and English) for all titles, descriptions, results, problems, and target audience.',\\n  '2. Results section: 2-4 qualitative enterprise value outcomes. DO NOT FABRICATE QUANTITATIVE STATISTICS OR FAKE METRICS (e.g., do not say \\"reduces cost by 45%\\"). Focus on concrete architectural, operational, and business reliability improvements.',\\n  '3. Problems section: 3-5 real-world pain points faced by enterprise managers / CTOs.',\\n  '4. Target audience: 3-4 specific stakeholder roles in mid-to-large organizations in Thailand/Southeast Asia.',\\n  '5. Features: 2-4 core technological features (labelTh, labelEn).',\\n  targetSolution\\n    ? `6. Base Solution: baseSolutionId MUST BE EXACTLY \\"${targetSolution.id}\\".`\\n    : '6. Base Solution: Must set baseSolutionId to the exact string ID of the chosen solution from the catalog (e.g. \\"7\\", \\"8\\", \\"9\\", \\"10\\", \\"11\\", \\"12\\", \\"13\\", \\"14\\").',\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBody = {\\n  contents: [{ parts: [{ text: prompt }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        baseSolutionId: {\\n          type: 'STRING',\\n          description: targetSolution\\n            ? `Must be exact ID: ${targetSolution.id}`\\n            : 'The exact ID of the existing SyaCo solution being extended from the catalog'\\n        },\\n        titleTh: { type: 'STRING' },\\n        titleEn: { type: 'STRING' },\\n        descriptionTh: { type: 'STRING' },\\n        descriptionEn: { type: 'STRING' },\\n        rationale: { type: 'STRING' },\\n        features: {\\n          type: 'ARRAY',\\n          items: {\\n            type: 'OBJECT',\\n            properties: {\\n              labelTh: { type: 'STRING' },\\n              labelEn: { type: 'STRING' }\\n            },\\n            required: ['labelTh', 'labelEn']\\n          }\\n        },\\n        contentAi: {\\n          type: 'OBJECT',\\n          properties: {\\n            th: {\\n              type: 'OBJECT',\\n              properties: {\\n                results: { type: 'ARRAY', items: { type: 'STRING' } },\\n                problems: { type: 'ARRAY', items: { type: 'STRING' } },\\n                targetAudience: { type: 'ARRAY', items: { type: 'STRING' } }\\n              },\\n              required: ['results', 'problems', 'targetAudience']\\n            },\\n            en: {\\n              type: 'OBJECT',\\n              properties: {\\n                results: { type: 'ARRAY', items: { type: 'STRING' } },\\n                problems: { type: 'ARRAY', items: { type: 'STRING' } },\\n                targetAudience: { type: 'ARRAY', items: { type: 'STRING' } }\\n              },\\n              required: ['results', 'problems', 'targetAudience']\\n            }\\n          },\\n          required: ['th', 'en']\\n        }\\n      },\\n      required: ['baseSolutionId', 'titleTh', 'titleEn', 'descriptionTh', 'descriptionEn', 'rationale', 'features', 'contentAi']\\n    }\\n  }\\n};\\n\\nreturn [{ json: { geminiBody } }];"}, "id": "f1-node-build-prompt", "name": "Filter Topics & Build Adjacent Prompt", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1100, 480]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBody }}", "options": {"timeout": 30000}}, "id": "f1-node-gemini-ai", "name": "AI Gap & Solution Analysis", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1320, 480], "retryOnFail": true, "maxTries": 5, "waitBetweenTries": 5000}, {"parameters": {"jsCode": "const candidates = $input.first()?.json?.candidates || [];\\nconst rawText = candidates[0]?.content?.parts?.[0]?.text || '{}';\\nconst cleanedText = rawText\\n  .replace(/^```(?:json)?\\\\s*/i, '')\\n  .replace(/\\\\s*```$/i, '')\\n  .trim();\\n\\nlet data = {};\\ntry {\\n  data = JSON.parse(cleanedText);\\n} catch (e) {\\n  throw new Error('Failed to parse Gemini JSON output: ' + e.message);\\n}\\n\\nreturn [{\\n  json: {\\n    base_solution_id: String(data.baseSolutionId || ''),\\n    title_th: String(data.titleTh || '').trim(),\\n    title_en: String(data.titleEn || '').trim(),\\n    description_th: String(data.descriptionTh || '').trim(),\\n    description_en: String(data.descriptionEn || '').trim(),\\n    rationale: String(data.rationale || '').trim(),\\n    features_json: JSON.stringify(data.features || []),\\n    content_ai_json: JSON.stringify(data.contentAi || { th: {}, en: {} }),\\n    features: data.features || [],\\n    content_ai: data.contentAi || { th: {}, en: {} }\\n  }\\n}];"}, "id": "f1-node-parse-suggestions", "name": "Parse Solution Suggestions", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1540, 480]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO solution_suggestions (base_solution_id, title_th, title_en, description_th, description_en, rationale, features, content_ai, status)\\nVALUES (\\n  $1, $2, $3, $4, $5, $6,\\n  $7::jsonb, $8::jsonb,\\n  'pending_review'\\n)\\nRETURNING *;", "options": {"queryReplacement": "={{ [$json.base_solution_id, $json.title_th, $json.title_en, $json.description_th, $json.description_en, $json.rationale, $json.features_json, $json.content_ai_json] }}"}}, "id": "f1-node-save-postgres", "name": "Save to Postgres", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [1760, 480], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow1_suggestion',\\n  suggestion: {\\n    id: $json.id,\\n    base_solution_id: $json.base_solution_id,\\n    title_th: $json.title_th,\\n    title_en: $json.title_en,\\n    description_th: $json.description_th,\\n    description_en: $json.description_en,\\n    rationale: $json.rationale,\\n    features: $json.features,\\n    content_ai: $json.content_ai\\n  }\\n} }}", "options": {"timeout": 30000}}, "id": "f1-node-notify-discord", "name": "Notify Discord", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1980, 480], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}]	{"Daily Trigger (10:30 AM)": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}]]}, "Webhook \\u0e02\\u0e2d\\u0e44\\u0e2d\\u0e40\\u0e14\\u0e35\\u0e22\\u0e43\\u0e2b\\u0e21\\u0e48": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}]]}, "Get Current Solutions": {"main": [[{"node": "Fetch TechTalkThai Feed", "type": "main", "index": 0}, {"node": "Fetch Blognone Feed", "type": "main", "index": 0}]]}, "Fetch TechTalkThai Feed": {"main": [[{"node": "Merge Feeds", "type": "main", "index": 0}]]}, "Fetch Blognone Feed": {"main": [[{"node": "Merge Feeds", "type": "main", "index": 1}]]}, "Merge Feeds": {"main": [[{"node": "Filter Topics & Build Adjacent Prompt", "type": "main", "index": 0}]]}, "Filter Topics & Build Adjacent Prompt": {"main": [[{"node": "AI Gap & Solution Analysis", "type": "main", "index": 0}]]}, "AI Gap & Solution Analysis": {"main": [[{"node": "Parse Solution Suggestions", "type": "main", "index": 0}]]}, "Parse Solution Suggestions": {"main": [[{"node": "Save to Postgres", "type": "main", "index": 0}]]}, "Save to Postgres": {"main": [[{"node": "Notify Discord", "type": "main", "index": 0}]]}}	SyaCo Flow 1 - Solution Discovery	f	\N	[]
9dfd1f83-39c1-4b05-bd24-281f7e7034cc	c693e161-63c9-4a	Antigravity Agent	2026-11-30 17:01:01.072+00	2026-11-30 17:01:01.072+00	[{"parameters": {"rule": {"interval": [{"field": "days", "triggerAtHour": 11, "triggerAtMinute": 30}]}}, "id": "f2-node-schedule", "name": "Daily Trigger (11:30 AM)", "type": "n8n-nodes-base.scheduleTrigger", "typeVersion": 1.2, "position": [200, 280], "disabled": true}, {"parameters": {"httpMethod": "POST", "path": "flow2-run-publisher", "responseMode": "onReceived", "options": {}}, "id": "f2-node-webhook-run", "name": "Webhook \\u0e23\\u0e31\\u0e19 Flow 2 \\u0e17\\u0e31\\u0e19\\u0e17\\u0e35", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 480], "webhookId": "flow2-run-publisher"}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f2-node-get-solutions", "name": "Get Current Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [440, 280]}, {"parameters": {"operation": "executeQuery", "query": "SELECT solution_id, \\n       EXISTS (\\n         SELECT 1 FROM content_drafts \\n         WHERE content_drafts.solution_id = processed_solutions.solution_id \\n           AND content_drafts.status = 'pending_review'\\n       ) AS has_pending\\nFROM processed_solutions \\nWHERE status = 'completed'\\nUNION ALL\\nSELECT '__INIT__', false\\nWHERE NOT EXISTS (SELECT 1 FROM processed_solutions WHERE status = 'completed');", "options": {}}, "alwaysOutputData": true, "id": "f2-node-load-processed", "name": "Load Processed IDs", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [440, 480], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}, "executeOnce": true}, {"parameters": {"mode": "chooseBranch", "chooseBranchMode": "waitForAll", "output": "specifiedInput", "useDataOfInput": "1", "numberInputs": 2}, "id": "f2-node-merge-sources", "name": "Merge Sources", "type": "n8n-nodes-base.merge", "typeVersion": 3.2, "position": [680, 380]}, {"parameters": {"jsCode": "// 1. Get processed solution rows (map of solution_id -> has_pending)\\nconst processedMap = new Map();\\nfor (const item of $('Load Processed IDs').all()) {\\n  const id = String(item.json.solution_id || '');\\n  if (id && id !== '__INIT__') {\\n    const hasPending = item.json.has_pending === true || item.json.has_pending === 'true' || item.json.has_pending === 1;\\n    processedMap.set(id, hasPending);\\n  }\\n}\\n\\n// 2. Collect all current solutions from API using .all()\\nconst allSolutionItems = $('Get Current Solutions').all();\\nconst allSolutions = [];\\n\\nfor (const item of allSolutionItems) {\\n  const data = item.json;\\n  if (Array.isArray(data)) {\\n    allSolutions.push(...data);\\n  } else if (Array.isArray(data?.data)) {\\n    allSolutions.push(...data.data);\\n  } else if (data && data.id) {\\n    allSolutions.push(data);\\n  }\\n}\\n\\n// 3. Classify solutions:\\n// - Not in DB: new solution, run AI (isReminder: false)\\n// - In DB with has_pending === true: pending drafts reminder, bypass AI (isReminder: true)\\n// - In DB with has_pending === false: completed, exclude\\nconst candidateSolutions = [];\\nfor (const s of allSolutions) {\\n  if (!s || !s.id) continue;\\n  const solId = String(s.id);\\n  if (!processedMap.has(solId)) {\\n    candidateSolutions.push({ ...s, isReminder: false });\\n  } else if (processedMap.get(solId) === true) {\\n    candidateSolutions.push({ ...s, isReminder: true });\\n  }\\n}\\n\\n// 4. Prioritize new solutions up to MAX_NEW_PER_RUN and include reminders (0 AI cost)\\nconst MAX_NEW_PER_RUN = 3;\\nconst MAX_REMINDERS_PER_RUN = 5;\\nconst newSolutions = candidateSolutions.filter(s => !s.isReminder);\\nconst reminders = candidateSolutions.filter(s => s.isReminder);\\nconst limitedSolutions = [...newSolutions.slice(0, MAX_NEW_PER_RUN), ...reminders.slice(0, MAX_REMINDERS_PER_RUN)];\\n\\nreturn limitedSolutions.map(s => ({\\n  json: {\\n    id: String(s.id),\\n    solution_id: String(s.id),\\n    solution_title: s.titleEn || s.titleTh || '',\\n    titleEn: s.titleEn || '',\\n    titleTh: s.titleTh || '',\\n    descEn: s.content?.en?.hero?.description || s.descEn || '',\\n    descTh: s.content?.th?.hero?.description || s.descTh || '',\\n    link: s.link || `/solutions/${s.id}`,\\n    url: `https://www.syaco.co.th${s.link || `/solutions/${s.id}`}`,\\n    isReminder: s.isReminder === true\\n  }\\n}));"}, "id": "f2-node-filter-new", "name": "Filter New Solutions", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [900, 380]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f2-cond-has-new", "leftValue": "={{ $input.all().length }}", "rightValue": 0, "operator": {"type": "number", "operation": "gt"}}], "combinator": "and"}, "options": {}}, "id": "f2-node-if-has-new", "name": "If Has New Solutions", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1120, 380]}, {"parameters": {"batchSize": 1, "options": {}}, "id": "f2-node-split-batches", "name": "Split In Batches", "type": "n8n-nodes-base.splitInBatches", "typeVersion": 3, "position": [1340, 380]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f2-cond-needs-ai", "leftValue": "={{ $json.isReminder }}", "rightValue": false, "operator": {"type": "boolean", "operation": "equals"}}], "combinator": "and"}, "options": {}}, "id": "f2-node-if-needs-ai", "name": "If Needs AI Generation", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1560, 380]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO processed_solutions (solution_id, solution_title, status, first_seen_at, updated_at)\\nVALUES ($1, $2, 'processing', NOW(), NOW())\\nON CONFLICT (solution_id) DO UPDATE \\n  SET status = 'processing', updated_at = NOW()\\nWHERE processed_solutions.status <> 'completed'\\nRETURNING *;", "options": {"queryReplacement": "={{ [$json.id, $json.titleEn || $json.titleTh] }}"}}, "id": "f2-node-lock-processing", "name": "Lock Solution Status", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [1780, 380], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"jsCode": "const sol = $('Split In Batches').first().json;\\n\\n// 1. Shared Anti-Spam, Humanizer & Zero AI Footprint Rules\\nconst sharedRules = [\\n  '## Core Writing, Humanizer & Anti-Spam Rules (Zero AI Footprint):',\\n  '- ZERO AI FOOTPRINT: Never start with AI clich\\u00e9s (e.g. \\"Certainly!\\", \\"Great question!\\", \\"In today\\\\'s rapidly evolving digital era...\\", \\"It is worth noting that...\\", \\"\\u0e2a\\u0e27\\u0e31\\u0e2a\\u0e14\\u0e35\\u0e04\\u0e23\\u0e31\\u0e1a\\u0e0a\\u0e32\\u0e27...\\", \\"\\u0e22\\u0e34\\u0e19\\u0e14\\u0e35\\u0e17\\u0e35\\u0e48\\u0e44\\u0e14\\u0e49\\u0e15\\u0e2d\\u0e1a\\u0e04\\u0e33\\u0e16\\u0e32\\u0e21\\", \\"\\u0e43\\u0e19\\u0e22\\u0e38\\u0e04\\u0e14\\u0e34\\u0e08\\u0e34\\u0e17\\u0e31\\u0e25\\u0e1b\\u0e31\\u0e08\\u0e08\\u0e38\\u0e1a\\u0e31\\u0e19...\\").',\\n  '- DO NOT REPEAT / ECHO CONTEXT: Do not summarize or repeat the prompt or OP question back. Start sentence #1 immediately with the technical answer, core architecture concept, or practical hook.',\\n  '- REMOVE ROBOTIC BUZZWORDS & HYPE: Strictly ban marketing fluff and robotic transitions (\\"furthermore\\", \\"moreover\\", \\"by leveraging the power of\\", \\"in conclusion\\", \\"comprehensive and robust\\", \\"revolutionary\\", \\"game-changer\\", \\"seamless\\", \\"ultimate\\", \\"guaranteed\\"). Use direct, concrete engineering terms.',\\n  '- WRITE LIKE A REAL ENGINEER: Sound like an experienced senior engineer / technical practitioner sharing real-world insights. Use natural, conversational phrasing. Avoid overly rigid bulleted lists where every item has identical bold headings.',\\n  '- PRESERVE TECHNICAL ACCURACY & NO FABRICATION: Keep protocol names (PLC, Modbus, MQTT, OPC UA, REST, gRPC), API terminology, and architecture patterns accurate. Never fabricate quantitative metrics, fake statistics, imaginary client names, or fake customer testimonials.',\\n  '- VALUE-FIRST: The response/article must provide 100% standalone technical value and actionable insight even if all links are stripped.',\\n  '- STRICT LENGTH CONSTRAINT (MAX 1,800 CHARACTERS): The response or article body MUST NEVER exceed 1,800 characters under any circumstance (ideal: 800 - 1,500 characters). Keep explanations focused, high-impact, and concise so the entire content fits within 1,800 characters in a single message.',\\n  '- STRICT BACKLINK & DISCLOSURE RULES:',\\n  '  * Value-First: Introduce the solution organically where it directly solves the engineering challenge.',\\n  '  * Maximum 1 link.',\\n  '  * Mandatory Disclosure: State affiliation or authorship transparently and naturally without sounding promotional.'\\n].join('\\\\n');\\n\\n// 2. Platform Voice Guidelines for Flow 2\\nconst voiceBluesky = 'Tone: Quick tech commentary / hook in Thai. Punchy, concise, strictly under 300 characters. Focus on one main idea with engaging hook for enterprise IT managers and developers.';\\nconst voiceDevto = 'Tone: High-quality technical guide / architectural overview in Markdown for developers. Practical problem-solving, clean code/tech depth, no marketing fluff. 3 to 4 tags strictly alphanumeric [a-z0-9].';\\nconst voiceManual = 'Tone: Professional enterprise long-form article in Thai for tech blogs and corporate knowledge bases. Clear business problem, technical solution, architectural benefits, engineering trade-offs, and next steps. STRICT LENGTH: Must be between 1,000 and 1,500 characters (NEVER exceed 1,800 characters). 3 to 5 tags.';\\n\\n// Prompt A: Bluesky (Micro <= 300 chars TH) + Dev.to (Technical Markdown for developers)\\nconst promptA = [\\n  'You are a senior tech writer and engineer for SyaCo (enterprise software engineering firm).',\\n  'Create 2 content formats for the new enterprise solution described below.',\\n  '',\\n  'Solution Context:',\\n  `Title: ${sol.titleTh} (${sol.titleEn})`,\\n  `Description: ${sol.descTh}`,\\n  `URL: ${sol.url}`,\\n  '',\\n  'Format 1: Bluesky Post (blueskyPost)',\\n  `- Voice & Guidelines: ${voiceBluesky}`,\\n  `- MUST include the exact URL: ${sol.url}`,\\n  '',\\n  'Format 2: Dev.to Article (devtoArticle)',\\n  `- Voice & Guidelines: ${voiceDevto}`,\\n  '- Title in Thai or bilingual.',\\n  `- Include practical problem solving and introduce the SyaCo solution with natural backlink: ${sol.url}`,\\n  '- Tags: 3 to 4 tags strictly alphanumeric [a-z0-9] (e.g. devops, automation, architecture, webdev).',\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBodyA = {\\n  contents: [{ parts: [{ text: promptA }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        blueskyPost: { type: 'STRING' },\\n        devtoArticle: {\\n          type: 'OBJECT',\\n          properties: {\\n            title: { type: 'STRING' },\\n            bodyMarkdown: { type: 'STRING' },\\n            tags: { type: 'ARRAY', items: { type: 'STRING' } }\\n          },\\n          required: ['title', 'bodyMarkdown', 'tags']\\n        }\\n      },\\n      required: ['blueskyPost', 'devtoArticle']\\n    }\\n  }\\n};\\n\\n// Prompt B: Manual Enterprise Long-form Article\\nconst promptB = [\\n  'You are a senior tech evangelist and enterprise architect for SyaCo.',\\n  'Create a comprehensive long-form technical and business article in Thai for this new enterprise solution:',\\n  '',\\n  'Solution Context:',\\n  `Title: ${sol.titleTh} (${sol.titleEn})`,\\n  `Description: ${sol.descTh}`,\\n  `URL: ${sol.url}`,\\n  '',\\n  'Format: Manual Long-form Article (manualArticle)',\\n  `- Voice & Guidelines: ${voiceManual}`,\\n  `- Includes link: ${sol.url}`,\\n  '- STRICT LENGTH LIMIT: Exactly 1,000 - 1,500 characters (NEVER exceed 1,800 characters). Focus on high-value architecture concepts, practical trade-offs, and concise actionable steps.',\\n  '- Tags: 3 to 5 tags in Thai or English.',\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBodyB = {\\n  contents: [{ parts: [{ text: promptB }] }],\\n  generationConfig: {\\n    temperature: 0.7,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        manualArticle: {\\n          type: 'OBJECT',\\n          properties: {\\n            title: { type: 'STRING' },\\n            bodyMarkdown: { type: 'STRING' },\\n            tags: { type: 'ARRAY', items: { type: 'STRING' } }\\n          },\\n          required: ['title', 'bodyMarkdown', 'tags']\\n        }\\n      },\\n      required: ['manualArticle']\\n    }\\n  }\\n};\\n\\nreturn [{\\n  json: {\\n    solution: sol,\\n    geminiBodyA,\\n    geminiBodyB\\n  }\\n}];"}, "id": "f2-node-build-prompts", "name": "Build AI Prompts for Call A & B", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2000, 380]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBodyA }}", "options": {"timeout": 30000}}, "id": "f2-node-gemini-a", "name": "Call Gemini AI (Micro & Dev.to)", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2220, 380], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $('Build AI Prompts for Call A & B').first().json.geminiBodyB }}", "options": {"timeout": 30000}}, "id": "f2-node-gemini-b", "name": "Call Gemini AI (Manual Article)", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2440, 380], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const sol = $('Build AI Prompts for Call A & B').first().json.solution;\\n\\n// 1. Parse Call A\\nconst cA = $('Call Gemini AI (Micro & Dev.to)').first()?.json?.candidates || [];\\nconst textA = cA[0]?.content?.parts?.[0]?.text || '{}';\\nlet dataA = {};\\ntry { dataA = JSON.parse(textA); } catch(e) {}\\n\\n// 2. Parse Call B\\nconst cB = $('Call Gemini AI (Manual Article)').first()?.json?.candidates || [];\\nconst textB = cB[0]?.content?.parts?.[0]?.text || '{}';\\nlet dataB = {};\\ntry { dataB = JSON.parse(textB); } catch(e) {}\\n\\n// 3. Dev.to Tag Sanitizer\\nfunction sanitizeDevtoTags(rawTags) {\\n  return (rawTags || [])\\n    .map(t => String(t || '').toLowerCase().replace(/[^a-z0-9]/g, ''))\\n    .filter(t => t.length >= 2)\\n    .slice(0, 4);\\n}\\n\\nconst devtoTags = sanitizeDevtoTags(dataA.devtoArticle?.tags || ['tech', 'architecture']);\\nconst manualTags = (dataB.manualArticle?.tags || ['tech', 'enterprise']).slice(0, 5);\\nconst blueskyTags = ['syaco', 'tech'];\\n\\n// 5. Manual Content Safeguard (Cap at 1,800 chars)\\nlet manualContent = String(dataB.manualArticle?.bodyMarkdown || sol.descTh).trim();\\nif (manualContent.length > 1800) {\\n  manualContent = manualContent.slice(0, 1797) + '...';\\n}\\n\\n// 4. Bluesky Text & Facet\\nlet blueskyText = String(dataA.blueskyPost || '').trim();\\nif (!blueskyText.includes(sol.url)) {\\n  blueskyText += ` ${sol.url}`;\\n}\\nif (blueskyText.length > 295) {\\n  const maxTxt = 295 - sol.url.length - 1;\\n  blueskyText = blueskyText.slice(0, maxTxt) + ' ' + sol.url;\\n}\\n\\nreturn [{\\n  json: {\\n    solution_id: String(sol.id),\\n    solution_title: sol.titleEn || sol.titleTh,\\n    bluesky_title: (sol.titleTh || sol.titleEn).slice(0, 100),\\n    bluesky_content: blueskyText,\\n    bluesky_tags: blueskyTags,\\n    devto_title: String(dataA.devtoArticle?.title || sol.titleTh).trim(),\\n    devto_content: String(dataA.devtoArticle?.bodyMarkdown || sol.descTh).trim(),\\n    devto_tags: devtoTags,\\n    manual_title: String(dataB.manualArticle?.title || sol.titleTh).trim(),\\n    manual_content: manualContent,\\n    manual_tags: manualTags\\n  }\\n}];"}, "id": "f2-node-normalize-drafts", "name": "Parse, Sanitize & Normalize Drafts", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2660, 380]}, {"parameters": {"operation": "executeQuery", "query": "WITH ins AS (\\n  INSERT INTO content_drafts (solution_id, solution_title, platform, title_th, content_markdown, tags, status)\\n  VALUES \\n    ($1, $2, 'bluesky', $3, $4, $5, 'pending_review'),\\n    ($1, $2, 'devto', $6, $7, $8, 'pending_review'),\\n    ($1, $2, 'manual_article', $9, $10, $11, 'pending_review')\\n  ON CONFLICT (solution_id, platform) DO NOTHING\\n  RETURNING id, platform\\n)\\nUPDATE processed_solutions SET status = 'completed', updated_at = NOW() WHERE solution_id = $1\\nRETURNING *;", "options": {"queryReplacement": "={{ [\\n  $json.solution_id,\\n  $json.solution_title,\\n  $json.bluesky_title,\\n  $json.bluesky_content,\\n  $json.bluesky_tags,\\n  $json.devto_title,\\n  $json.devto_content,\\n  $json.devto_tags,\\n  $json.manual_title,\\n  $json.manual_content,\\n  $json.manual_tags\\n] }}"}}, "id": "f2-node-save-cte", "name": "Save Drafts & Complete Status (CTE)", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [2880, 380], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow2_drafts',\\n  solution_id: $json.id || $json.solution_id,\\n  solution_title: $json.titleEn || $json.titleTh || $json.solution_title\\n} }}", "options": {"timeout": 30000}}, "id": "f2-node-notify-discord", "name": "Notify Discord Review Cards", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [3100, 380]}]	{"Daily Trigger (11:30 AM)": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}, {"node": "Load Processed IDs", "type": "main", "index": 0}]]}, "Webhook \\u0e23\\u0e31\\u0e19 Flow 2 \\u0e17\\u0e31\\u0e19\\u0e17\\u0e35": {"main": [[{"node": "Get Current Solutions", "type": "main", "index": 0}, {"node": "Load Processed IDs", "type": "main", "index": 0}]]}, "Get Current Solutions": {"main": [[{"node": "Merge Sources", "type": "main", "index": 0}]]}, "Load Processed IDs": {"main": [[{"node": "Merge Sources", "type": "main", "index": 1}]]}, "Merge Sources": {"main": [[{"node": "Filter New Solutions", "type": "main", "index": 0}]]}, "Filter New Solutions": {"main": [[{"node": "If Has New Solutions", "type": "main", "index": 0}]]}, "If Has New Solutions": {"main": [[{"node": "Split In Batches", "type": "main", "index": 0}]]}, "Split In Batches": {"main": [[], [{"node": "If Needs AI Generation", "type": "main", "index": 0}]]}, "If Needs AI Generation": {"main": [[{"node": "Lock Solution Status", "type": "main", "index": 0}], [{"node": "Notify Discord Review Cards", "type": "main", "index": 0}]]}, "Lock Solution Status": {"main": [[{"node": "Build AI Prompts for Call A & B", "type": "main", "index": 0}]]}, "Build AI Prompts for Call A & B": {"main": [[{"node": "Call Gemini AI (Micro & Dev.to)", "type": "main", "index": 0}]]}, "Call Gemini AI (Micro & Dev.to)": {"main": [[{"node": "Call Gemini AI (Manual Article)", "type": "main", "index": 0}]]}, "Call Gemini AI (Manual Article)": {"main": [[{"node": "Parse, Sanitize & Normalize Drafts", "type": "main", "index": 0}]]}, "Parse, Sanitize & Normalize Drafts": {"main": [[{"node": "Save Drafts & Complete Status (CTE)", "type": "main", "index": 0}]]}, "Save Drafts & Complete Status (CTE)": {"main": [[{"node": "Notify Discord Review Cards", "type": "main", "index": 0}]]}, "Notify Discord Review Cards": {"main": [[{"node": "Split In Batches", "type": "main", "index": 0}]]}}	SyaCo Flow 2 - Content Creator & Publisher	f	\N	[]
d4eef4c8-33ff-4c85-9e6e-7514962e9130	Sg2alI4qwUwcESfL	Antigravity Agent	2026-11-30 17:01:01.074+00	2026-11-30 17:01:01.074+00	[{"parameters": {"httpMethod": "POST", "path": "answer-question", "responseMode": "responseNode", "options": {}}, "id": "f3-node-webhook-answer", "name": "Webhook: /webhook/answer-question", "type": "n8n-nodes-base.webhook", "typeVersion": 2, "position": [200, 300], "webhookId": "answer-question"}, {"parameters": {"jsCode": "function normalizeUrl(rawUrl, platform) {\\n  if (!rawUrl || typeof rawUrl !== 'string') return '';\\n  const trimmed = rawUrl.trim();\\n  try {\\n    if (typeof URL !== 'undefined') {\\n      const u = new URL(trimmed);\\n      if (platform === 'pantip' || u.hostname.includes('pantip.com')) {\\n        const m = u.pathname.match(/\\\\/topic\\\\/(\\\\d+)/);\\n        return m ? 'https://pantip.com/topic/' + m[1] : u.origin + u.pathname;\\n      }\\n      if (platform === 'facebook' || platform === 'facebook_group' || u.hostname.includes('facebook.com')) {\\n        const keepParams = ['story_fbid', 'id', 'post_id'];\\n        const newParams = new URLSearchParams();\\n        keepParams.forEach(p => { if (u.searchParams.has(p)) newParams.set(p, u.searchParams.get(p)); });\\n        const qs = newParams.toString();\\n        return u.origin + u.pathname + (qs ? '?' + qs : '');\\n      }\\n      if (platform === 'linkedin' || u.hostname.includes('linkedin.com')) {\\n        return u.origin + u.pathname;\\n      }\\n      return u.origin + u.pathname;\\n    }\\n  } catch (_) {}\\n\\n  if (platform === 'pantip' || trimmed.includes('pantip.com')) {\\n    const m = trimmed.match(/pantip\\\\.com\\\\/topic\\\\/(\\\\d+)/i);\\n    return m ? 'https://pantip.com/topic/' + m[1] : trimmed.split('?')[0];\\n  }\\n  if (platform === 'linkedin' || trimmed.includes('linkedin.com')) {\\n    return trimmed.split('?')[0].split('#')[0];\\n  }\\n  if (platform === 'facebook' || platform === 'facebook_group' || trimmed.includes('facebook.com')) {\\n    const base = trimmed.split('?')[0];\\n    const qs = trimmed.includes('?') ? trimmed.split('?')[1].split('#')[0] : '';\\n    const keep = ['story_fbid', 'id', 'post_id'];\\n    const kept = qs.split('&').filter(pair => keep.some(k => pair.startsWith(k + '=')));\\n    return base + (kept.length ? '?' + kept.join('&') : '');\\n  }\\n  return trimmed.split('?')[0].split('#')[0];\\n}\\n\\nconst body = $json.body || $json;\\nconst rawUrl = body.post_url || '';\\nconst platform = body.platform || 'pantip';\\nconst normalized = normalizeUrl(rawUrl, platform);\\n\\nreturn [{\\n  json: {\\n    post_url: normalized,\\n    original_url: rawUrl,\\n    question_text: String(body.question_text || '').trim(),\\n    platform: platform,\\n    requested_by: body.requested_by || 'Discord User'\\n  }\\n}];"}, "id": "f3-node-normalize-url", "name": "Platform-Aware Normalize Post URL", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [440, 300]}, {"parameters": {"operation": "executeQuery", "query": "WITH quota AS (\\n  SELECT COUNT(*) AS weekly_count \\n  FROM backlink_candidates \\n  WHERE platform IN ('pantip', 'linkedin', 'facebook', 'facebook_group')\\n    AND status IN ('pending_review', 'approved', 'manual', 'posted')\\n    AND created_at >= NOW() - INTERVAL '7 days'\\n),\\nexisting AS (\\n  SELECT id, status, match_score \\n  FROM backlink_candidates \\n  WHERE post_url = $1\\n)\\nSELECT \\n  (SELECT weekly_count FROM quota) AS weekly_count,\\n  (SELECT id FROM existing) AS existing_id,\\n  (SELECT status FROM existing) AS existing_status;", "options": {"queryReplacement": "={{ [$json.post_url] }}"}}, "id": "f3-node-check-quota-db", "name": "Check Weekly Quota & Existing URL", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [680, 300], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f3-cond-exists", "leftValue": "={{ String($json.existing_id || \\"\\") }}", "rightValue": "", "operator": {"type": "string", "operation": "notEmpty"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-exists", "name": "If Already Exists", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [920, 300]}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'already_exists', id: $json.existing_id, existing_status: $json.existing_status } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-exists", "name": "Respond Already Exists", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1160, 180]}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "loose"}, "conditions": [{"id": "f3-cond-quota", "leftValue": "={{ parseInt($json.weekly_count || 0) }}", "rightValue": "={{ $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999 }}", "operator": {"type": "number", "operation": "gte"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-quota", "name": "If Quota Exceeded", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [1160, 380]}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'quota_exceeded', count: $json.weekly_count, limit: $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999 } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-quota", "name": "Respond Quota Exceeded", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1400, 260]}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ {\\n  type: 'flow3_quota_exceeded',\\n  count: $json.weekly_count,\\n  limit: $env.FLOW3_WEEKLY_QUOTA ? parseInt($env.FLOW3_WEEKLY_QUOTA) : 999999,\\n  post_url: $('Platform-Aware Normalize Post URL').first()?.json?.post_url || '',\\n  platform: $('Platform-Aware Normalize Post URL').first()?.json?.platform || '',\\n  requested_by: $('Platform-Aware Normalize Post URL').first()?.json?.requested_by || 'Discord User'\\n} }}", "options": {"timeout": 30000}}, "id": "f3-node-notify-quota", "name": "Notify Discord Quota Alert", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1640, 260], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}, {"parameters": {"respondWith": "json", "responseBody": "={{ { status: 'processing', message: 'Thread received and accepted for AI qualification' } }}", "options": {"responseCode": 200}}, "id": "f3-node-respond-accepted", "name": "Respond Accepted", "type": "n8n-nodes-base.respondToWebhook", "typeVersion": 1.1, "position": [1400, 460]}, {"parameters": {"url": "https://www.syaco.co.th/api/solutions", "options": {"timeout": 30000}}, "id": "f3-node-get-published-solutions", "name": "Get Published Solutions", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [1640, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const req = $('Platform-Aware Normalize Post URL').first().json;\\n\\n// 1. Fetch all published solutions from SyaCo catalog\\nconst solItems = $('Get Published Solutions').all();\\nconst rawSolutions = solItems.flatMap(item => {\\n  const data = item.json;\\n  if (Array.isArray(data)) return data;\\n  if (Array.isArray(data?.data)) return data.data;\\n  return data ? [data] : [];\\n});\\n\\nconst solutions = rawSolutions.map(s => ({\\n  id: String(s.id),\\n  titleEn: s.titleEn || '',\\n  titleTh: s.titleTh || '',\\n  descEn: s.content?.en?.hero?.description || s.descEn || '',\\n  descTh: s.content?.th?.hero?.description || s.descTh || '',\\n  url: s.url || `https://www.syaco.co.th${s.link || `/solutions/${s.id}`}`\\n})).filter(s => s.id && (s.titleEn || s.titleTh));\\n\\n// 2. Shared Platform Voice Guidelines\\nconst voiceGuidelines = {\\n  pantip: 'Tone: Polite, friendly Thai senior engineer peer. Start directly with a practical solution or architecture concept. No sales pitch. 2-3 short conversational paragraphs.',\\n  linkedin: 'Tone: Professional, B2B thought-leadership, insightful enterprise engineering perspective. Clear problem-solving, addressing business value, scalability, and technical reliability.',\\n  facebook: 'Tone: Direct troubleshooting, practical advice, conversational and helpful peer-to-peer.',\\n  facebook_group: 'Tone: Direct troubleshooting, practical advice, conversational and helpful peer-to-peer.'\\n};\\n\\n// 3. Shared Anti-Spam, Humanizer & Zero AI Footprint Rules\\nconst sharedRules = [\\n  '## Core Writing, Humanizer & Anti-Spam Rules (Zero AI Footprint):',\\n  '- ZERO AI FOOTPRINT: Never start with AI clich\\u00e9s (e.g. \\"Certainly!\\", \\"Great question!\\", \\"In today\\\\'s rapidly evolving digital era...\\", \\"It is worth noting that...\\", \\"\\u0e2a\\u0e27\\u0e31\\u0e2a\\u0e14\\u0e35\\u0e04\\u0e23\\u0e31\\u0e1a\\u0e0a\\u0e32\\u0e27...\\", \\"\\u0e22\\u0e34\\u0e19\\u0e14\\u0e35\\u0e17\\u0e35\\u0e48\\u0e44\\u0e14\\u0e49\\u0e15\\u0e2d\\u0e1a\\u0e04\\u0e33\\u0e16\\u0e32\\u0e21\\", \\"\\u0e43\\u0e19\\u0e22\\u0e38\\u0e04\\u0e14\\u0e34\\u0e08\\u0e34\\u0e17\\u0e31\\u0e25\\u0e1b\\u0e31\\u0e08\\u0e08\\u0e38\\u0e1a\\u0e31\\u0e19...\\").',\\n  '- DO NOT REPEAT / ECHO CONTEXT: Do not summarize or repeat the prompt or OP question back. Start sentence #1 immediately with the technical answer, core architecture concept, or practical hook.',\\n  '- REMOVE ROBOTIC BUZZWORDS & HYPE: Strictly ban marketing fluff and robotic transitions (\\"furthermore\\", \\"moreover\\", \\"by leveraging the power of\\", \\"in conclusion\\", \\"comprehensive and robust\\", \\"revolutionary\\", \\"game-changer\\", \\"seamless\\", \\"ultimate\\", \\"guaranteed\\"). Use direct, concrete engineering terms.',\\n  '- WRITE LIKE A REAL ENGINEER: Sound like an experienced senior engineer / technical practitioner sharing real-world insights. Use natural, conversational phrasing. Avoid overly rigid bulleted lists where every item has identical bold headings.',\\n  '- PRESERVE TECHNICAL ACCURACY & NO FABRICATION: Keep protocol names (PLC, Modbus, MQTT, OPC UA, REST, gRPC), API terminology, and architecture patterns accurate. Never fabricate quantitative metrics, fake statistics, imaginary client names, or fake customer testimonials.',\\n  '- VALUE-FIRST: The response/article must provide 100% standalone technical value and actionable insight even if all links are stripped.',\\n  '- STRICT LENGTH CONSTRAINT (MAX 1,800 CHARACTERS): The response or article body MUST NEVER exceed 1,800 characters under any circumstance (ideal: 800 - 1,500 characters). Keep explanations focused, high-impact, and concise so the entire content fits within 1,800 characters in a single message.',\\n  '- STRICT BACKLINK & DISCLOSURE RULES:',\\n  '  * Include a SyaCo solution URL ONLY if leadFit is HIGH/MEDIUM and the solution directly helps solve their problem. Otherwise set linkIncluded = false and suggestedAnchor = \\"\\".',\\n  '  * Maximum 1 link.',\\n  '  * Mandatory Disclosure: If a link is included, include a transparent, polite disclosure in Thai (e.g. \\"Disclosure: \\u0e1c\\u0e21\\u0e21\\u0e32\\u0e08\\u0e32\\u0e01\\u0e17\\u0e35\\u0e21 SyaCo \\u0e1c\\u0e39\\u0e49\\u0e1e\\u0e31\\u0e12\\u0e19\\u0e32\\u0e23\\u0e30\\u0e1a\\u0e1a\\u0e19\\u0e35\\u0e49\\u0e42\\u0e14\\u0e22\\u0e15\\u0e23\\u0e07\\u0e04\\u0e23\\u0e31\\u0e1a\\").'\\n].join('\\\\n');\\n\\n// 4. Prompt Construction\\nconst prompt = [\\n  'You are an Enterprise Lead Qualification and Technical Advisory AI for SyaCo (https://www.syaco.co.th).',\\n  '',\\n  '## Task:',\\n  '1. Evaluate whether the user question represents a genuine Enterprise/B2B need (leadFit: HIGH / MEDIUM / LOW).',\\n  '   - HIGH: Enterprise/B2B/Factory/Industrial systems (e.g. PLC, SAP, ERP, SCADA, Cloud Migration, API Gateway, Data Pipeline).',\\n  '   - MEDIUM: SMB or General Technical Problem.',\\n  '   - LOW: Student homework, gaming, hobbyist, or non-commercial inquiry.',\\n  '2. Determine whether SyaCo has relevant expertise to answer this question concretely (canAnswer: boolean).',\\n  '3. Identify the best matching SyaCo solution from the catalog (matchedSolutionId), if one genuinely fits.',\\n  '4. Draft a high-value, practical technical response tailored to the platform in natural Thai (STRICT LENGTH LIMIT: 600 - 1,400 characters, NEVER exceed 1,800 characters under any circumstance).',\\n  '',\\n  `## Platform: ${req.platform}`,\\n  `Voice Guidelines: ${voiceGuidelines[req.platform] || voiceGuidelines.pantip}`,\\n  '',\\n  '## Target Thread Content:',\\n  `URL: ${req.post_url}`,\\n  `Question: ${req.question_text}`,\\n  '',\\n  '## SyaCo Published Solutions Catalog:',\\n  JSON.stringify(solutions, null, 2),\\n  '',\\n  sharedRules,\\n  '',\\n  'Return valid JSON only matching the schema.'\\n].join('\\\\n');\\n\\nconst geminiBody = {\\n  contents: [{ parts: [{ text: prompt }] }],\\n  generationConfig: {\\n    temperature: 0.6,\\n    responseMimeType: 'application/json',\\n    responseSchema: {\\n      type: 'OBJECT',\\n      properties: {\\n        leadFit: { type: 'STRING', enum: ['HIGH', 'MEDIUM', 'LOW'] },\\n        canAnswer: { type: 'BOOLEAN' },\\n        matchedSolutionId: { type: 'STRING' },\\n        matchScore: { type: 'NUMBER' },\\n        relevanceReason: { type: 'STRING' },\\n        matchedProblem: { type: 'STRING' },\\n        answer: { type: 'STRING' },\\n        linkIncluded: { type: 'BOOLEAN' },\\n        linkReason: { type: 'STRING' },\\n        suggestedAnchor: { type: 'STRING' }\\n      },\\n      required: ['leadFit', 'canAnswer', 'matchScore', 'relevanceReason', 'matchedProblem', 'answer', 'linkIncluded', 'suggestedAnchor']\\n    }\\n  }\\n};\\n\\nreturn [{\\n  json: {\\n    req,\\n    solutions,\\n    geminiBody\\n  }\\n}];"}, "id": "f3-node-build-prompt", "name": "Build Lead Qualification & Draft Prompt", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [1880, 460]}, {"parameters": {"method": "POST", "url": "={{ 'https://generativelanguage.googleapis.com/v1beta/models/' + ($env.GEMINI_MODEL || 'gemini-3.5-flash-lite') + ':generateContent' }}", "sendQuery": true, "queryParameters": {"parameters": [{"name": "key", "value": "={{ $env.GEMINI_API_KEY }}"}]}, "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json.geminiBody }}", "options": {"timeout": 30000}}, "id": "f3-node-gemini-lead", "name": "AI Lead Fit & Draft Generation", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [2120, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 3000}, {"parameters": {"jsCode": "const parent = $('Build Lead Qualification & Draft Prompt').first().json;\\nconst req = parent.req;\\nconst solutions = parent.solutions || [];\\n\\nconst candidates = $input.first()?.json?.candidates || [];\\nconst rawText = candidates[0]?.content?.parts?.[0]?.text || '{}';\\nconst cleanedText = rawText\\n  .replace(/^```(?:json)?\\\\s*/i, '')\\n  .replace(/\\\\s*```$/i, '')\\n  .trim();\\n\\nlet data = {};\\ntry {\\n  data = JSON.parse(cleanedText);\\n} catch (e) {\\n  throw new Error('Failed to parse Gemini evaluation output: ' + e.message);\\n}\\n\\nlet score = Number(data.matchScore || 0);\\nif (score > 1) {\\n  score = score / 100;\\n}\\nif (score > 0.999) score = 0.999;\\nif (score < 0) score = 0;\\nscore = Math.round(score * 1000) / 1000;\\n\\nconst matchedSol = solutions.find(s => s.id === String(data.matchedSolutionId)) || null;\\n// Threshold aligned with plan: score >= 0.75\\nconst isQualified = data.leadFit !== 'LOW' && data.canAnswer === true && (score >= 0.75);\\nconst status = isQualified ? 'pending_review' : 'skipped';\\n\\nlet solUrl = null;\\nif (data.linkIncluded && matchedSol && matchedSol.url) {\\n  const utm = `utm_source=${encodeURIComponent(req.platform)}&utm_medium=community_answer&utm_campaign=lead_gen`;\\n  solUrl = matchedSol.url + (matchedSol.url.includes('?') ? '&' : '?') + utm;\\n}\\n\\n// Answer length safeguard (Cap at 1,800 chars)\\nlet answerText = String(data.answer || '').trim();\\nif (answerText.length > 1800) {\\n  answerText = answerText.slice(0, 1797) + '...';\\n}\\n\\nconst postTitle = `[${req.platform.toUpperCase()}] ${req.question_text.slice(0, 100)}`;\\n\\nreturn [{\\n  json: {\\n    post_url: req.post_url,\\n    post_title: postTitle,\\n    platform: req.platform,\\n    solution_id: matchedSol ? matchedSol.id : null,\\n    solution_title: matchedSol ? (matchedSol.titleTh || matchedSol.titleEn) : null,\\n    solution_url: solUrl,\\n    matched_problem: String(data.matchedProblem || req.question_text).slice(0, 500),\\n    match_score: score,\\n    relevance_reason: String(data.relevanceReason || `Lead fit: ${data.leadFit}`).slice(0, 500),\\n    answer: answerText,\\n    link_included: Boolean(data.linkIncluded && solUrl),\\n    link_reason: String(data.linkReason || ''),\\n    suggested_anchor: String(data.suggestedAnchor || ''),\\n    status: status,\\n    is_qualified: isQualified\\n  }\\n}];"}, "id": "f3-node-filter-decision", "name": "Decision Filter & Format Answer", "type": "n8n-nodes-base.code", "typeVersion": 2, "position": [2360, 460]}, {"parameters": {"operation": "executeQuery", "query": "INSERT INTO backlink_candidates (\\n  post_url, post_title, platform, solution_id, solution_title, solution_url,\\n  matched_problem, match_score, relevance_reason, answer, link_included,\\n  link_reason, suggested_anchor, status, created_at\\n)\\nVALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, NOW())\\nON CONFLICT (post_url) DO UPDATE \\n  SET answer = EXCLUDED.answer, match_score = EXCLUDED.match_score, status = EXCLUDED.status\\nRETURNING *;", "options": {"queryReplacement": "={{ [\\n  $json.post_url,\\n  $json.post_title,\\n  $json.platform,\\n  $json.solution_id,\\n  $json.solution_title,\\n  $json.solution_url,\\n  $json.matched_problem,\\n  $json.match_score,\\n  $json.relevance_reason,\\n  $json.answer,\\n  $json.link_included,\\n  $json.link_reason,\\n  $json.suggested_anchor,\\n  $json.status\\n] }}"}}, "id": "f3-node-save-candidate-db", "name": "Insert into backlink_candidates", "type": "n8n-nodes-base.postgres", "typeVersion": 2.5, "position": [2600, 460], "credentials": {"postgres": {"id": "ppHdQYPLGXKAxrFp", "name": "Postgres account"}}}, {"parameters": {"conditions": {"options": {"caseSensitive": true, "leftValue": "", "typeValidation": "strict"}, "conditions": [{"id": "f3-cond-pending", "leftValue": "={{ $json.status }}", "rightValue": "pending_review", "operator": {"type": "string", "operation": "equals"}}], "combinator": "and"}, "options": {}}, "id": "f3-node-if-pending", "name": "If Pending Review", "type": "n8n-nodes-base.if", "typeVersion": 2, "position": [2840, 460]}, {"parameters": {"method": "POST", "url": "http://discord-bot:3000/notify", "sendBody": true, "specifyBody": "json", "jsonBody": "={{ $json }}", "options": {"timeout": 30000}}, "id": "f3-node-notify-discord", "name": "Notify Discord Review Card", "type": "n8n-nodes-base.httpRequest", "typeVersion": 4.2, "position": [3080, 460], "retryOnFail": true, "maxTries": 3, "waitBetweenTries": 2000}]	{"Webhook: /webhook/answer-question": {"main": [[{"node": "Platform-Aware Normalize Post URL", "type": "main", "index": 0}]]}, "Platform-Aware Normalize Post URL": {"main": [[{"node": "Check Weekly Quota & Existing URL", "type": "main", "index": 0}]]}, "Check Weekly Quota & Existing URL": {"main": [[{"node": "If Already Exists", "type": "main", "index": 0}]]}, "If Already Exists": {"main": [[{"node": "Respond Already Exists", "type": "main", "index": 0}], [{"node": "If Quota Exceeded", "type": "main", "index": 0}]]}, "If Quota Exceeded": {"main": [[{"node": "Respond Quota Exceeded", "type": "main", "index": 0}], [{"node": "Respond Accepted", "type": "main", "index": 0}]]}, "Respond Quota Exceeded": {"main": [[{"node": "Notify Discord Quota Alert", "type": "main", "index": 0}]]}, "Respond Accepted": {"main": [[{"node": "Get Published Solutions", "type": "main", "index": 0}]]}, "Get Published Solutions": {"main": [[{"node": "Build Lead Qualification & Draft Prompt", "type": "main", "index": 0}]]}, "Build Lead Qualification & Draft Prompt": {"main": [[{"node": "AI Lead Fit & Draft Generation", "type": "main", "index": 0}]]}, "AI Lead Fit & Draft Generation": {"main": [[{"node": "Decision Filter & Format Answer", "type": "main", "index": 0}]]}, "Decision Filter & Format Answer": {"main": [[{"node": "Insert into backlink_candidates", "type": "main", "index": 0}]]}, "Insert into backlink_candidates": {"main": [[{"node": "If Pending Review", "type": "main", "index": 0}]]}, "If Pending Review": {"main": [[{"node": "Notify Discord Review Card", "type": "main", "index": 0}]]}}	SyaCo Flow 3 - Community Lead Assistant	f	\N	[]
\.


--
-- Data for Name: workflow_publication_outbox; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_publication_outbox (id, "workflowId", "publishedVersionId", status, "errorMessage", "createdAt", "updatedAt", reason) FROM stdin;
\.


--
-- Data for Name: workflow_publication_retry_state; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_publication_retry_state ("workflowId", "targetVersionId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_publication_trigger_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_publication_trigger_status ("workflowId", "nodeId", "versionId", status, "errorMessage", "createdAt", "updatedAt", "triggerKind") FROM stdin;
475dbc08-2252-45	f1-node-webhook-idea	27e1df95-141d-44a4-8596-192ef833d124	activated	\N	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.068+00	persisted
c693e161-63c9-4a	f2-node-webhook-run	9dfd1f83-39c1-4b05-bd24-281f7e7034cc	activated	\N	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.072+00	persisted
Sg2alI4qwUwcESfL	f3-node-webhook-answer	d4eef4c8-33ff-4c85-9e6e-7514962e9130	activated	\N	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.074+00	persisted
Sg2alI4qwUwcESfL	f3-node-respond-exists	d4eef4c8-33ff-4c85-9e6e-7514962e9130	activated	\N	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.074+00	persisted
Sg2alI4qwUwcESfL	f3-node-respond-quota	d4eef4c8-33ff-4c85-9e6e-7514962e9130	activated	\N	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.074+00	persisted
Sg2alI4qwUwcESfL	f3-node-respond-accepted	d4eef4c8-33ff-4c85-9e6e-7514962e9130	activated	\N	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.074+00	persisted
\.


--
-- Data for Name: workflow_publish_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_publish_history (id, "workflowId", "versionId", event, "userId", "createdAt") FROM stdin;
\.


--
-- Data for Name: workflow_published_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_published_version ("workflowId", "publishedVersionId", "createdAt", "updatedAt") FROM stdin;
475dbc08-2252-45	27e1df95-141d-44a4-8596-192ef833d124	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.068+00
c693e161-63c9-4a	9dfd1f83-39c1-4b05-bd24-281f7e7034cc	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.072+00
Sg2alI4qwUwcESfL	d4eef4c8-33ff-4c85-9e6e-7514962e9130	2026-11-30 16:57:56.502+00	2026-11-30 17:01:01.074+00
\.


--
-- Data for Name: workflow_review_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_review_activity (id, "workflowReviewRequestId", type, "typeVersion", data, "createdById", "createdAt") FROM stdin;
\.


--
-- Data for Name: workflow_review_activity_comment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_review_activity_comment (id, "activityId", "createdById", body, history, "updatedAt", "deletedAt", "createdAt") FROM stdin;
\.


--
-- Data for Name: workflow_review_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_review_request (id, "projectId", state, decision, title, description, "createdById", "updatedById", "closedById", "approvedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_review_request_authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_review_request_authors ("workflowReviewRequestId", "userId") FROM stdin;
\.


--
-- Data for Name: workflow_review_request_reviewers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_review_request_reviewers ("workflowReviewRequestId", "userId") FROM stdin;
\.


--
-- Data for Name: workflow_review_request_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_review_request_workflow (id, "workflowReviewRequestId", "workflowId", "workflowVersionId", "baselineVersionId") FROM stdin;
\.


--
-- Data for Name: workflow_statistics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_statistics (count, "latestEvent", name, "workflowId", "rootCount", id, "workflowName") FROM stdin;
\.


--
-- Data for Name: workflow_statistics_delta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflow_statistics_delta (id, "workflowId", name, "rootCountDelta", "createdAt", "workflowName") FROM stdin;
\.


--
-- Data for Name: workflows_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workflows_tags ("workflowId", "tagId") FROM stdin;
\.


--
-- Name: activity_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_event_id_seq', 1, false);


--
-- Name: agent_message_queue_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.agent_message_queue_id_seq', 1, false);


--
-- Name: auth_provider_sync_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_provider_sync_history_id_seq', 1, false);


--
-- Name: credential_dependency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.credential_dependency_id_seq', 1, false);


--
-- Name: execution_annotations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.execution_annotations_id_seq', 1, false);


--
-- Name: execution_entity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.execution_entity_id_seq', 1, false);


--
-- Name: execution_metadata_temp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.execution_metadata_temp_id_seq', 1, false);


--
-- Name: insights_by_period_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insights_by_period_id_seq', 1, false);


--
-- Name: insights_metadata_metaId_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."insights_metadata_metaId_seq"', 1, false);


--
-- Name: insights_raw_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insights_raw_id_seq', 1, false);


--
-- Name: instance_version_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.instance_version_history_id_seq', 1, true);


--
-- Name: migration_finding_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migration_finding_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 286, true);


--
-- Name: oauth_user_consents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.oauth_user_consents_id_seq', 1, false);


--
-- Name: scheduled_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.scheduled_job_id_seq', 1, false);


--
-- Name: scheduled_task_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.scheduled_task_id_seq', 1, false);


--
-- Name: secrets_provider_connection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.secrets_provider_connection_id_seq', 1, false);


--
-- Name: user_favorites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_favorites_id_seq', 1, false);


--
-- Name: workflow_dependency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_dependency_id_seq', 104, true);


--
-- Name: workflow_publication_outbox_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_publication_outbox_id_seq', 1, false);


--
-- Name: workflow_publish_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_publish_history_id_seq', 1, false);


--
-- Name: workflow_review_activity_comment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_review_activity_comment_id_seq', 1, false);


--
-- Name: workflow_review_activity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_review_activity_id_seq', 1, false);


--
-- Name: workflow_statistics_delta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_statistics_delta_id_seq', 1, false);


--
-- Name: workflow_statistics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workflow_statistics_id_seq', 1, false);


--
-- Name: test_run PK_011c050f566e9db509a0fadb9b9; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_run
    ADD CONSTRAINT "PK_011c050f566e9db509a0fadb9b9" PRIMARY KEY (id);


--
-- Name: project_secrets_provider_access PK_0402b7fcec5415246656f102f83; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_secrets_provider_access
    ADD CONSTRAINT "PK_0402b7fcec5415246656f102f83" PRIMARY KEY ("secretsProviderConnectionId", "projectId");


--
-- Name: agent_eval_rating PK_04b7709a435e0c07520ceb37393; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_rating
    ADD CONSTRAINT "PK_04b7709a435e0c07520ceb37393" PRIMARY KEY (id);


--
-- Name: installed_packages PK_08cc9197c39b028c1e9beca225940576fd1a5804; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.installed_packages
    ADD CONSTRAINT "PK_08cc9197c39b028c1e9beca225940576fd1a5804" PRIMARY KEY ("packageName");


--
-- Name: promotion_connection_project PK_0c63d9094bf8ca78349ba860147; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_connection_project
    ADD CONSTRAINT "PK_0c63d9094bf8ca78349ba860147" PRIMARY KEY ("projectId");


--
-- Name: instance_ai_events PK_12489cd6197feeac2089acc7ef6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_events
    ADD CONSTRAINT "PK_12489cd6197feeac2089acc7ef6" PRIMARY KEY ("threadId", seq);


--
-- Name: mcp_registry_server PK_12fd89a1fb8489513b0a91f5d31; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mcp_registry_server
    ADD CONSTRAINT "PK_12fd89a1fb8489513b0a91f5d31" PRIMARY KEY (slug);


--
-- Name: workflow_publication_trigger_status PK_14aa18b83513fb92d7523909e02; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publication_trigger_status
    ADD CONSTRAINT "PK_14aa18b83513fb92d7523909e02" PRIMARY KEY ("workflowId", "nodeId");


--
-- Name: instance_ai_messages PK_156c6f287225e9befe0181bb02b; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_messages
    ADD CONSTRAINT "PK_156c6f287225e9befe0181bb02b" PRIMARY KEY (id);


--
-- Name: agent_task_definition PK_1756c11c637903e97629a7a784a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_task_definition
    ADD CONSTRAINT "PK_1756c11c637903e97629a7a784a" PRIMARY KEY (id);


--
-- Name: execution_metadata PK_17a0b6284f8d626aae88e1c16e4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_metadata
    ADD CONSTRAINT "PK_17a0b6284f8d626aae88e1c16e4" PRIMARY KEY (id);


--
-- Name: role_mapping_rule_project PK_198c5b5aea509d139274efcaf9a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_mapping_rule_project
    ADD CONSTRAINT "PK_198c5b5aea509d139274efcaf9a" PRIMARY KEY ("roleMappingRuleId", "projectId");


--
-- Name: project_relation PK_1caaa312a5d7184a003be0f0cb6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_relation
    ADD CONSTRAINT "PK_1caaa312a5d7184a003be0f0cb6" PRIMARY KEY ("projectId", "userId");


--
-- Name: chat_hub_sessions PK_1eafef1273c70e4464fec703412; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_sessions
    ADD CONSTRAINT "PK_1eafef1273c70e4464fec703412" PRIMARY KEY (id);


--
-- Name: agent_task_snapshot PK_2142a8bcda2360c3c5e34f82640; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_task_snapshot
    ADD CONSTRAINT "PK_2142a8bcda2360c3c5e34f82640" PRIMARY KEY ("versionId", "taskId");


--
-- Name: instance_ai_iteration_logs PK_21c2b214b44bc6c34a6d3551c90; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_iteration_logs
    ADD CONSTRAINT "PK_21c2b214b44bc6c34a6d3551c90" PRIMARY KEY (id);


--
-- Name: agent_execution_threads PK_22373dbf6ba6929d8ac50093309; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_threads
    ADD CONSTRAINT "PK_22373dbf6ba6929d8ac50093309" PRIMARY KEY (id);


--
-- Name: instance_ai_pending_confirmations PK_25c38179c8d45095b168adfff80; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_pending_confirmations
    ADD CONSTRAINT "PK_25c38179c8d45095b168adfff80" PRIMARY KEY ("requestId");


--
-- Name: type_availability_policy_scope PK_26178b723c376150b45eabdb8e7; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_availability_policy_scope
    ADD CONSTRAINT "PK_26178b723c376150b45eabdb8e7" PRIMARY KEY (id);


--
-- Name: agents_memory_entry_sources PK_278f05e98e74baaaa93f52b4bab; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_sources
    ADD CONSTRAINT "PK_278f05e98e74baaaa93f52b4bab" PRIMARY KEY (id);


--
-- Name: folder_tag PK_27e4e00852f6b06a925a4d83a3e; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folder_tag
    ADD CONSTRAINT "PK_27e4e00852f6b06a925a4d83a3e" PRIMARY KEY ("folderId", "tagId");


--
-- Name: agent_eval_run PK_280832ca3f1b43663cc0e25e77f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_run
    ADD CONSTRAINT "PK_280832ca3f1b43663cc0e25e77f" PRIMARY KEY (id);


--
-- Name: migration_finding_sync PK_2c7b962263dcafdf86a0ba7086d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migration_finding_sync
    ADD CONSTRAINT "PK_2c7b962263dcafdf86a0ba7086d" PRIMARY KEY ("targetVersion");


--
-- Name: instance_ai_threads PK_35575100e45cdedeb89ae0643e9; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_threads
    ADD CONSTRAINT "PK_35575100e45cdedeb89ae0643e9" PRIMARY KEY (id);


--
-- Name: role PK_35c9b140caaf6da09cfabb0d675; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT "PK_35c9b140caaf6da09cfabb0d675" PRIMARY KEY (slug);


--
-- Name: secrets_provider_connection PK_4350ae85e76f9ba7df1370acb5d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.secrets_provider_connection
    ADD CONSTRAINT "PK_4350ae85e76f9ba7df1370acb5d" PRIMARY KEY (id);


--
-- Name: instance_ai_resources PK_45b5b0b6f715dae4292b86603d8; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_resources
    ADD CONSTRAINT "PK_45b5b0b6f715dae4292b86603d8" PRIMARY KEY (id);


--
-- Name: workflow_review_request_reviewers PK_4715c6035e0ebc4f3e8716f1e34; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_reviewers
    ADD CONSTRAINT "PK_4715c6035e0ebc4f3e8716f1e34" PRIMARY KEY ("workflowReviewRequestId", "userId");


--
-- Name: agents_threads PK_4a3feb0a13ffe315c009cce64e5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_threads
    ADD CONSTRAINT "PK_4a3feb0a13ffe315c009cce64e5" PRIMARY KEY (id);


--
-- Name: instance_monitoring_report PK_4a5cb8aa51c67e4f5a7eb0f9509; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_monitoring_report
    ADD CONSTRAINT "PK_4a5cb8aa51c67e4f5a7eb0f9509" PRIMARY KEY (id);


--
-- Name: agent_workflow_dependency PK_4b9cb5e8db0dd16bb843b76465a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_workflow_dependency
    ADD CONSTRAINT "PK_4b9cb5e8db0dd16bb843b76465a" PRIMARY KEY ("agentId", "workflowId");


--
-- Name: project PK_4d68b1358bb5b766d3e78f32f57; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project
    ADD CONSTRAINT "PK_4d68b1358bb5b766d3e78f32f57" PRIMARY KEY (id);


--
-- Name: instance_ai_observations PK_4d9b514cdf0f0b577650caf2ac2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observations
    ADD CONSTRAINT "PK_4d9b514cdf0f0b577650caf2ac2" PRIMARY KEY (id);


--
-- Name: agent_channel_status PK_4e1ca943734d575679a56f4da90; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_channel_status
    ADD CONSTRAINT "PK_4e1ca943734d575679a56f4da90" PRIMARY KEY ("agentId", "integrationType", "credentialId", "hostId");


--
-- Name: agent_checkpoints PK_50a27cbafa6806c9b162304b5fd; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_checkpoints
    ADD CONSTRAINT "PK_50a27cbafa6806c9b162304b5fd" PRIMARY KEY ("runId");


--
-- Name: dynamic_credential_entry PK_5135ffcabecad4727ff6b9b803d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_entry
    ADD CONSTRAINT "PK_5135ffcabecad4727ff6b9b803d" PRIMARY KEY (credential_id, subject_id, resolver_id);


--
-- Name: workflow_dependency PK_52325e34cd7a2f0f67b0f3cad65; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_dependency
    ADD CONSTRAINT "PK_52325e34cd7a2f0f67b0f3cad65" PRIMARY KEY (id);


--
-- Name: instance_ai_checkpoints PK_5315a45f0846d1f9d128c18a2ed; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_checkpoints
    ADD CONSTRAINT "PK_5315a45f0846d1f9d128c18a2ed" PRIMARY KEY (key);


--
-- Name: agent_credential_dependency PK_546f5d9cfaf5ea78efcc6f5d0a2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_credential_dependency
    ADD CONSTRAINT "PK_546f5d9cfaf5ea78efcc6f5d0a2" PRIMARY KEY ("agentId", "credentialId");


--
-- Name: instance_ai_thread_grants PK_56107d26ebeabf780c5cf311d66; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_thread_grants
    ADD CONSTRAINT "PK_56107d26ebeabf780c5cf311d66" PRIMARY KEY ("threadId", "userId", "grantKey");


--
-- Name: invalid_auth_token PK_5779069b7235b256d91f7af1a15; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.invalid_auth_token
    ADD CONSTRAINT "PK_5779069b7235b256d91f7af1a15" PRIMARY KEY (token);


--
-- Name: evaluation_config PK_59c14dccf8989df94070c2dcfda; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_config
    ADD CONSTRAINT "PK_59c14dccf8989df94070c2dcfda" PRIMARY KEY (id);


--
-- Name: workflow_review_activity_comment PK_5a2a7dea8b7e6afa1001129da27; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_activity_comment
    ADD CONSTRAINT "PK_5a2a7dea8b7e6afa1001129da27" PRIMARY KEY (id);


--
-- Name: instance_ai_observation_cursors PK_5b6319b2e9a37c1064a72428f9a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observation_cursors
    ADD CONSTRAINT "PK_5b6319b2e9a37c1064a72428f9a" PRIMARY KEY ("observationScopeId");


--
-- Name: shared_workflow PK_5ba87620386b847201c9531c58f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shared_workflow
    ADD CONSTRAINT "PK_5ba87620386b847201c9531c58f" PRIMARY KEY ("workflowId", "projectId");


--
-- Name: workflow_published_version PK_5c76fb7ee939fe2530374d3f75a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_published_version
    ADD CONSTRAINT "PK_5c76fb7ee939fe2530374d3f75a" PRIMARY KEY ("workflowId");


--
-- Name: instance_ai_thread_tabs PK_61fc902b3494c9b06fbb86a7664; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_thread_tabs
    ADD CONSTRAINT "PK_61fc902b3494c9b06fbb86a7664" PRIMARY KEY ("threadId", "userId");


--
-- Name: folder PK_6278a41a706740c94c02e288df8; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folder
    ADD CONSTRAINT "PK_6278a41a706740c94c02e288df8" PRIMARY KEY (id);


--
-- Name: promotion_connection PK_65cec79aba16950b45592335204; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_connection
    ADD CONSTRAINT "PK_65cec79aba16950b45592335204" PRIMARY KEY (id);


--
-- Name: agent_history PK_65ffcfe7a8e112fb826311fb092; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_history
    ADD CONSTRAINT "PK_65ffcfe7a8e112fb826311fb092" PRIMARY KEY ("versionId");


--
-- Name: migration_finding PK_6673f5c38158b0d3c0e96f9f57d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migration_finding
    ADD CONSTRAINT "PK_6673f5c38158b0d3c0e96f9f57d" PRIMARY KEY (id);


--
-- Name: data_table_column PK_673cb121ee4a8a5e27850c72c51; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_table_column
    ADD CONSTRAINT "PK_673cb121ee4a8a5e27850c72c51" PRIMARY KEY (id);


--
-- Name: agent_files PK_692920e59217af7d124cd95106f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_files
    ADD CONSTRAINT "PK_692920e59217af7d124cd95106f" PRIMARY KEY (id);


--
-- Name: chat_hub_tools PK_696d26426c704fba79b2c195ef5; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_tools
    ADD CONSTRAINT "PK_696d26426c704fba79b2c195ef5" PRIMARY KEY (id);


--
-- Name: annotation_tag_entity PK_69dfa041592c30bbc0d4b84aa00; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.annotation_tag_entity
    ADD CONSTRAINT "PK_69dfa041592c30bbc0d4b84aa00" PRIMARY KEY (id);


--
-- Name: user_favorites PK_6c472a19a7423cfbbf6b7c75939; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT "PK_6c472a19a7423cfbbf6b7c75939" PRIMARY KEY (id);


--
-- Name: agent_background_job PK_6e0db58281aa2b4c956dc0d58e9; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_background_job
    ADD CONSTRAINT "PK_6e0db58281aa2b4c956dc0d58e9" PRIMARY KEY (id);


--
-- Name: promotion_provider PK_6e968555ff44699f59ad10be765; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_provider
    ADD CONSTRAINT "PK_6e968555ff44699f59ad10be765" PRIMARY KEY (id);


--
-- Name: project_pool_settings PK_6f5617b5fb0db43f92e39f5b626; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_pool_settings
    ADD CONSTRAINT "PK_6f5617b5fb0db43f92e39f5b626" PRIMARY KEY ("projectId");


--
-- Name: instance_ai_observational_memory PK_7192dd00cddba039bf1d3e6a098; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observational_memory
    ADD CONSTRAINT "PK_7192dd00cddba039bf1d3e6a098" PRIMARY KEY (id);


--
-- Name: agent_message_queue PK_733d8c959a6057f04f4da5ab721; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_message_queue
    ADD CONSTRAINT "PK_733d8c959a6057f04f4da5ab721" PRIMARY KEY (id);


--
-- Name: oauth_refresh_tokens PK_74abaed0b30711b6532598b0392; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_refresh_tokens
    ADD CONSTRAINT "PK_74abaed0b30711b6532598b0392" PRIMARY KEY (token);


--
-- Name: dynamic_credential_user_entry PK_74f548e633abc66dc27c8f0ca77; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_user_entry
    ADD CONSTRAINT "PK_74f548e633abc66dc27c8f0ca77" PRIMARY KEY ("credentialId", "userId", "resolverId");


--
-- Name: agent_chat_subscriptions PK_76598cf91038bee1f3ac94c94bc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_chat_subscriptions
    ADD CONSTRAINT "PK_76598cf91038bee1f3ac94c94bc" PRIMARY KEY ("agentId", "integrationType", "credentialId", "threadId");


--
-- Name: chat_hub_messages PK_7704a5add6baed43eef835f0bfb; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "PK_7704a5add6baed43eef835f0bfb" PRIMARY KEY (id);


--
-- Name: execution_annotations PK_7afcf93ffa20c4252869a7c6a23; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_annotations
    ADD CONSTRAINT "PK_7afcf93ffa20c4252869a7c6a23" PRIMARY KEY (id);


--
-- Name: workflow_publication_retry_state PK_7b73bc41b329a0d7ad736f79bb2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publication_retry_state
    ADD CONSTRAINT "PK_7b73bc41b329a0d7ad736f79bb2" PRIMARY KEY ("workflowId");


--
-- Name: type_availability_policy PK_7dc9809c6d53a6b8b8a62cd7798; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_availability_policy
    ADD CONSTRAINT "PK_7dc9809c6d53a6b8b8a62cd7798" PRIMARY KEY (id);


--
-- Name: agents_observation_locks PK_7e2e315162ac3d80587e15ac2c3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observation_locks
    ADD CONSTRAINT "PK_7e2e315162ac3d80587e15ac2c3" PRIMARY KEY ("agentId", "observationScopeId", "taskKind");


--
-- Name: credential_dependency PK_80212729ed0ffa0709417ab28f4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.credential_dependency
    ADD CONSTRAINT "PK_80212729ed0ffa0709417ab28f4" PRIMARY KEY (id);


--
-- Name: agents_messages PK_81020dc608dfb0af1ede386d907; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_messages
    ADD CONSTRAINT "PK_81020dc608dfb0af1ede386d907" PRIMARY KEY (id);


--
-- Name: ai_builder_temporary_workflow PK_85a87a1ba0f61999fe11dc56325; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_builder_temporary_workflow
    ADD CONSTRAINT "PK_85a87a1ba0f61999fe11dc56325" PRIMARY KEY ("workflowId");


--
-- Name: oauth_user_consents PK_85b9ada746802c8993103470f05; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_user_consents
    ADD CONSTRAINT "PK_85b9ada746802c8993103470f05" PRIMARY KEY (id);


--
-- Name: instance_version_history PK_874f58cb616935bf49d9dbd67e9; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_version_history
    ADD CONSTRAINT "PK_874f58cb616935bf49d9dbd67e9" PRIMARY KEY (id);


--
-- Name: chat_hub_session_tools PK_87aea76ff4c274c4a5ac838ebe3; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_session_tools
    ADD CONSTRAINT "PK_87aea76ff4c274c4a5ac838ebe3" PRIMARY KEY ("sessionId", "toolId");


--
-- Name: scheduled_job PK_893185383f029ca8d57bb781fa8; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scheduled_job
    ADD CONSTRAINT "PK_893185383f029ca8d57bb781fa8" PRIMARY KEY (id);


--
-- Name: migrations PK_8c82d7f526340ab734260ea46be; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT "PK_8c82d7f526340ab734260ea46be" PRIMARY KEY (id);


--
-- Name: installed_nodes PK_8ebd28194e4f792f96b5933423fc439df97d9689; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.installed_nodes
    ADD CONSTRAINT "PK_8ebd28194e4f792f96b5933423fc439df97d9689" PRIMARY KEY (name);


--
-- Name: shared_credentials PK_8ef3a59796a228913f251779cff; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shared_credentials
    ADD CONSTRAINT "PK_8ef3a59796a228913f251779cff" PRIMARY KEY ("credentialsId", "projectId");


--
-- Name: test_case_execution PK_90c121f77a78a6580e94b794bce; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_case_execution
    ADD CONSTRAINT "PK_90c121f77a78a6580e94b794bce" PRIMARY KEY (id);


--
-- Name: instance_ai_workflow_snapshots PK_93f2696eb321dfe1d7defe7073f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_workflow_snapshots
    ADD CONSTRAINT "PK_93f2696eb321dfe1d7defe7073f" PRIMARY KEY ("runId", "workflowName");


--
-- Name: deployment_key PK_94bb7aeb5def5a0284a5fe9f9a0; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deployment_key
    ADD CONSTRAINT "PK_94bb7aeb5def5a0284a5fe9f9a0" PRIMARY KEY (id);


--
-- Name: type_availability_policy_attachment PK_96c1ba2b399ed0aabb047d04f07; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_availability_policy_attachment
    ADD CONSTRAINT "PK_96c1ba2b399ed0aabb047d04f07" PRIMARY KEY ("scopeId", "policyId");


--
-- Name: user_api_keys PK_978fa5caa3468f463dac9d92e69; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_api_keys
    ADD CONSTRAINT "PK_978fa5caa3468f463dac9d92e69" PRIMARY KEY (id);


--
-- Name: execution_annotation_tags PK_979ec03d31294cca484be65d11f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_annotation_tags
    ADD CONSTRAINT "PK_979ec03d31294cca484be65d11f" PRIMARY KEY ("annotationId", "tagId");


--
-- Name: instance_credential_assignment PK_984b0a98726485c9a330cde6b2f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_credential_assignment
    ADD CONSTRAINT "PK_984b0a98726485c9a330cde6b2f" PRIMARY KEY ("credentialUseId");


--
-- Name: trusted_key_source PK_99e8908ce2c2cdccce487db7fc6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trusted_key_source
    ADD CONSTRAINT "PK_99e8908ce2c2cdccce487db7fc6" PRIMARY KEY (id);


--
-- Name: agents_observations PK_9ad319654d12c2649f7caf27135; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observations
    ADD CONSTRAINT "PK_9ad319654d12c2649f7caf27135" PRIMARY KEY (id);


--
-- Name: agent_chat_attachments PK_9c1250f77b41d1a0e71a3f1414a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_chat_attachments
    ADD CONSTRAINT "PK_9c1250f77b41d1a0e71a3f1414a" PRIMARY KEY (id);


--
-- Name: agents PK_9c653f28ae19c5884d5baf6a1d9; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents
    ADD CONSTRAINT "PK_9c653f28ae19c5884d5baf6a1d9" PRIMARY KEY (id);


--
-- Name: agents_memory_entry_locks PK_a8e0f570d04a174292bea104ae6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_locks
    ADD CONSTRAINT "PK_a8e0f570d04a174292bea104ae6" PRIMARY KEY ("agentId", "resourceId");


--
-- Name: agent_eval_dataset PK_ac887efbb3580a577f1442cfa89; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_dataset
    ADD CONSTRAINT "PK_ac887efbb3580a577f1442cfa89" PRIMARY KEY (id);


--
-- Name: workflow_review_request PK_ae17b90023bcd05e003cd8f64dc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request
    ADD CONSTRAINT "PK_ae17b90023bcd05e003cd8f64dc" PRIMARY KEY (id);


--
-- Name: workflow_review_request_authors PK_ae197bb5135d422f6392a879e0c; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_authors
    ADD CONSTRAINT "PK_ae197bb5135d422f6392a879e0c" PRIMARY KEY ("workflowReviewRequestId", "userId");


--
-- Name: webhook_entity PK_b21ace2e13596ccd87dc9bf4ea6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.webhook_entity
    ADD CONSTRAINT "PK_b21ace2e13596ccd87dc9bf4ea6" PRIMARY KEY ("webhookPath", method);


--
-- Name: workflow_publication_outbox PK_b3e2eeee36a4bd044d56468d311; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publication_outbox
    ADD CONSTRAINT "PK_b3e2eeee36a4bd044d56468d311" PRIMARY KEY (id);


--
-- Name: promotion_config PK_b4d534111f62d31699e6ceb544f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_config
    ADD CONSTRAINT "PK_b4d534111f62d31699e6ceb544f" PRIMARY KEY (id);


--
-- Name: insights_by_period PK_b606942249b90cc39b0265f0575; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_by_period
    ADD CONSTRAINT "PK_b606942249b90cc39b0265f0575" PRIMARY KEY (id);


--
-- Name: workflow_history PK_b6572dd6173e4cd06fe79937b58; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_history
    ADD CONSTRAINT "PK_b6572dd6173e4cd06fe79937b58" PRIMARY KEY ("versionId");


--
-- Name: dynamic_credential_resolver PK_b76cfb088dcdaf5275e9980bb64; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_resolver
    ADD CONSTRAINT "PK_b76cfb088dcdaf5275e9980bb64" PRIMARY KEY (id);


--
-- Name: agent_execution PK_ba438acc8532addc12d1ef17049; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution
    ADD CONSTRAINT "PK_ba438acc8532addc12d1ef17049" PRIMARY KEY (id);


--
-- Name: workflow_review_request_workflow PK_be3bf4facb054cf2b2b116b3b9c; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_workflow
    ADD CONSTRAINT "PK_be3bf4facb054cf2b2b116b3b9c" PRIMARY KEY (id);


--
-- Name: agents_memory_entries PK_bfbc45dc88f66fae4e4b4a15fec; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entries
    ADD CONSTRAINT "PK_bfbc45dc88f66fae4e4b4a15fec" PRIMARY KEY (id);


--
-- Name: scope PK_bfc45df0481abd7f355d6187da1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scope
    ADD CONSTRAINT "PK_bfc45df0481abd7f355d6187da1" PRIMARY KEY (slug);


--
-- Name: activity_event PK_c2c1e9fdda754a6bf7f664d7e04; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_event
    ADD CONSTRAINT "PK_c2c1e9fdda754a6bf7f664d7e04" PRIMARY KEY (id);


--
-- Name: oauth_clients PK_c4759172d3431bae6f04e678e0d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_clients
    ADD CONSTRAINT "PK_c4759172d3431bae6f04e678e0d" PRIMARY KEY (id);


--
-- Name: workflow_publish_history PK_c788f7caf88e91e365c97d6d04a; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publish_history
    ADD CONSTRAINT "PK_c788f7caf88e91e365c97d6d04a" PRIMARY KEY (id);


--
-- Name: processed_data PK_ca04b9d8dc72de268fe07a65773; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.processed_data
    ADD CONSTRAINT "PK_ca04b9d8dc72de268fe07a65773" PRIMARY KEY ("workflowId", context);


--
-- Name: chat_hub_agent_tools PK_cc8806fdea48297a7d497035d72; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_agent_tools
    ADD CONSTRAINT "PK_cc8806fdea48297a7d497035d72" PRIMARY KEY ("agentId", "toolId");


--
-- Name: agent_execution_message_links PK_cf07f3f98aad61dbb08fac1cdb9; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_message_links
    ADD CONSTRAINT "PK_cf07f3f98aad61dbb08fac1cdb9" PRIMARY KEY ("executionId", "messageId");


--
-- Name: agent_eval_result PK_d40a22dc56dc200313c1f0e41ac; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_result
    ADD CONSTRAINT "PK_d40a22dc56dc200313c1f0e41ac" PRIMARY KEY (id);


--
-- Name: agents_memory_entry_candidates PK_d5c36484cafd23222df4c564159; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_candidates
    ADD CONSTRAINT "PK_d5c36484cafd23222df4c564159" PRIMARY KEY (id);


--
-- Name: scheduled_task PK_d690af24e57e30594c1948af1e6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scheduled_task
    ADD CONSTRAINT "PK_d690af24e57e30594c1948af1e6" PRIMARY KEY (id);


--
-- Name: role_mapping_rule PK_d772c8ec1a89b52d31c882bc560; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_mapping_rule
    ADD CONSTRAINT "PK_d772c8ec1a89b52d31c882bc560" PRIMARY KEY (id);


--
-- Name: token_exchange_jti PK_d8e8a6f737d530fdd2dd716e89c; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.token_exchange_jti
    ADD CONSTRAINT "PK_d8e8a6f737d530fdd2dd716e89c" PRIMARY KEY (jti);


--
-- Name: settings PK_dc0fe14e6d9943f268e7b119f69ab8bd; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT "PK_dc0fe14e6d9943f268e7b119f69ab8bd" PRIMARY KEY (key);


--
-- Name: trusted_key PK_dc7d93798f3dbb6959f974c97e1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trusted_key
    ADD CONSTRAINT "PK_dc7d93798f3dbb6959f974c97e1" PRIMARY KEY ("sourceId", kid);


--
-- Name: oauth_access_tokens PK_dcd71f96a5d5f4bf79e67d322bf; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_access_tokens
    ADD CONSTRAINT "PK_dcd71f96a5d5f4bf79e67d322bf" PRIMARY KEY (token);


--
-- Name: data_table PK_e226d0001b9e6097cbfe70617cb; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_table
    ADD CONSTRAINT "PK_e226d0001b9e6097cbfe70617cb" PRIMARY KEY (id);


--
-- Name: instance_ai_mcp_registry_connections PK_e34e4d15d78eabbe8217e33ef03; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_mcp_registry_connections
    ADD CONSTRAINT "PK_e34e4d15d78eabbe8217e33ef03" PRIMARY KEY (id);


--
-- Name: workflow_builder_session PK_e69ef0d385986e273423b0e8695; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_builder_session
    ADD CONSTRAINT "PK_e69ef0d385986e273423b0e8695" PRIMARY KEY (id);


--
-- Name: evaluation_collection PK_e720b6efc1e45b878ebb0b2ca30; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_collection
    ADD CONSTRAINT "PK_e720b6efc1e45b878ebb0b2ca30" PRIMARY KEY (id);


--
-- Name: ai_preference PK_e7dbbeec9da3e06f6a20669e6e7; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_preference
    ADD CONSTRAINT "PK_e7dbbeec9da3e06f6a20669e6e7" PRIMARY KEY (id);


--
-- Name: user PK_ea8f538c94b6e352418254ed6474a81f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT "PK_ea8f538c94b6e352418254ed6474a81f" PRIMARY KEY (id);


--
-- Name: agents_observation_cursors PK_eb777ac57ab872d38f8ebd19317; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observation_cursors
    ADD CONSTRAINT "PK_eb777ac57ab872d38f8ebd19317" PRIMARY KEY ("agentId", "observationScopeId");


--
-- Name: insights_raw PK_ec15125755151e3a7e00e00014f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_raw
    ADD CONSTRAINT "PK_ec15125755151e3a7e00e00014f" PRIMARY KEY (id);


--
-- Name: poller_state PK_eda59336a5dd1e6a12f4d4b7287; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.poller_state
    ADD CONSTRAINT "PK_eda59336a5dd1e6a12f4d4b7287" PRIMARY KEY ("workflowId", "nodeId");


--
-- Name: workflow_review_activity PK_f1e66ba0b645dec566057ad21e6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_activity
    ADD CONSTRAINT "PK_f1e66ba0b645dec566057ad21e6" PRIMARY KEY (id);


--
-- Name: chat_hub_agents PK_f39a3b36bbdf0e2979ddb21cf78; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_agents
    ADD CONSTRAINT "PK_f39a3b36bbdf0e2979ddb21cf78" PRIMARY KEY (id);


--
-- Name: insights_metadata PK_f448a94c35218b6208ce20cf5a1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_metadata
    ADD CONSTRAINT "PK_f448a94c35218b6208ce20cf5a1" PRIMARY KEY ("metaId");


--
-- Name: agent_task_run_lock PK_f593adaf7230e964d3c25deda64; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_task_run_lock
    ADD CONSTRAINT "PK_f593adaf7230e964d3c25deda64" PRIMARY KEY ("agentId", "taskId");


--
-- Name: agents_resources PK_fa6b20b2d31a9991529dbf8ef7d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_resources
    ADD CONSTRAINT "PK_fa6b20b2d31a9991529dbf8ef7d" PRIMARY KEY (id);


--
-- Name: oauth_authorization_codes PK_fb91ab932cfbd694061501cc20f; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_authorization_codes
    ADD CONSTRAINT "PK_fb91ab932cfbd694061501cc20f" PRIMARY KEY (code);


--
-- Name: binary_data PK_fc3691585b39408bb0551122af6; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.binary_data
    ADD CONSTRAINT "PK_fc3691585b39408bb0551122af6" PRIMARY KEY ("fileId");


--
-- Name: instance_ai_observation_locks PK_fc491dd378b9448655c3c683f85; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observation_locks
    ADD CONSTRAINT "PK_fc491dd378b9448655c3c683f85" PRIMARY KEY ("observationScopeId", "taskKind");


--
-- Name: role_scope PK_role_scope; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_scope
    ADD CONSTRAINT "PK_role_scope" PRIMARY KEY ("roleSlug", "scopeSlug");


--
-- Name: oauth_user_consents UQ_083721d99ce8db4033e2958ebb4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_user_consents
    ADD CONSTRAINT "UQ_083721d99ce8db4033e2958ebb4" UNIQUE ("userId", "clientId");


--
-- Name: evaluation_config UQ_3c3c99a712e971835c52292e44c; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_config
    ADD CONSTRAINT "UQ_3c3c99a712e971835c52292e44c" UNIQUE ("workflowId", name);


--
-- Name: data_table_column UQ_8082ec4890f892f0bc77473a123; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_table_column
    ADD CONSTRAINT "UQ_8082ec4890f892f0bc77473a123" UNIQUE ("dataTableId", name);


--
-- Name: data_table UQ_b23096ef747281ac944d28e8b0d; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_table
    ADD CONSTRAINT "UQ_b23096ef747281ac944d28e8b0d" UNIQUE ("projectId", name);


--
-- Name: role_mapping_rule UQ_b33ac896ad3099fc8de36fdc1c4; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_mapping_rule
    ADD CONSTRAINT "UQ_b33ac896ad3099fc8de36fdc1c4" UNIQUE (type, "order");


--
-- Name: user_favorites UQ_cf6ae658ead9ffc124723413c65; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT "UQ_cf6ae658ead9ffc124723413c65" UNIQUE ("userId", "resourceId", "resourceType");


--
-- Name: user UQ_e12875dfb3b1d92d7d7c5377e2; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT "UQ_e12875dfb3b1d92d7d7c5377e2" UNIQUE (email);


--
-- Name: workflow_builder_session UQ_ec2aa73632932d485a1d5192ce1; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_builder_session
    ADD CONSTRAINT "UQ_ec2aa73632932d485a1d5192ce1" UNIQUE ("workflowId", "userId");


--
-- Name: auth_identity auth_identity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_identity
    ADD CONSTRAINT auth_identity_pkey PRIMARY KEY ("providerId", "providerType");


--
-- Name: auth_provider_sync_history auth_provider_sync_history_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_provider_sync_history
    ADD CONSTRAINT auth_provider_sync_history_pkey PRIMARY KEY (id);


--
-- Name: credentials_entity credentials_entity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.credentials_entity
    ADD CONSTRAINT credentials_entity_pkey PRIMARY KEY (id);


--
-- Name: event_destinations event_destinations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_destinations
    ADD CONSTRAINT event_destinations_pkey PRIMARY KEY (id);


--
-- Name: execution_data execution_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_data
    ADD CONSTRAINT execution_data_pkey PRIMARY KEY ("executionId");


--
-- Name: execution_entity pk_e3e63bbf986767844bbe1166d4e; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_entity
    ADD CONSTRAINT pk_e3e63bbf986767844bbe1166d4e PRIMARY KEY (id);


--
-- Name: workflows_tags pk_workflows_tags; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflows_tags
    ADD CONSTRAINT pk_workflows_tags PRIMARY KEY ("workflowId", "tagId");


--
-- Name: tag_entity tag_entity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tag_entity
    ADD CONSTRAINT tag_entity_pkey PRIMARY KEY (id);


--
-- Name: variables variables_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.variables
    ADD CONSTRAINT variables_pkey PRIMARY KEY (id);


--
-- Name: workflow_entity workflow_entity_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_entity
    ADD CONSTRAINT workflow_entity_pkey PRIMARY KEY (id);


--
-- Name: workflow_statistics_delta workflow_statistics_delta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_statistics_delta
    ADD CONSTRAINT workflow_statistics_delta_pkey PRIMARY KEY (id);


--
-- Name: workflow_statistics workflow_statistics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_statistics
    ADD CONSTRAINT workflow_statistics_pkey PRIMARY KEY (id);


--
-- Name: IDX_02751202c9a2ad75f2d8e14f5e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_02751202c9a2ad75f2d8e14f5e" ON public.instance_ai_iteration_logs USING btree ("threadId", "taskKey", "createdAt");


--
-- Name: IDX_0468a9dc35597314e641d4722a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_0468a9dc35597314e641d4722a" ON public.agent_execution_threads USING btree ("agentId");


--
-- Name: IDX_070b5de842ece9ccdda0d9738b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_070b5de842ece9ccdda0d9738b" ON public.workflow_publish_history USING btree ("workflowId", "versionId");


--
-- Name: IDX_07cb1e4a302629c5fa5d74d2bb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_07cb1e4a302629c5fa5d74d2bb" ON public.agents_observations USING btree ("agentId", "observationScopeId", status);


--
-- Name: IDX_0babdf6e3b897a86fe4678355e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_0babdf6e3b897a86fe4678355e" ON public.instance_ai_pending_confirmations USING btree ("checkpointKey");


--
-- Name: IDX_0d5db648188d338df7fb2a8064; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_0d5db648188d338df7fb2a8064" ON public.instance_ai_observations USING btree ("observationScopeId", status, "createdAt", id);


--
-- Name: IDX_0e2f8bf92a7a9c88b89670f701; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_0e2f8bf92a7a9c88b89670f701" ON public.agent_execution_threads USING btree ("projectId");


--
-- Name: IDX_0edf1226b77ddc525eae493807; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_0edf1226b77ddc525eae493807" ON public.agents_memory_entries USING btree ("supersededBy");


--
-- Name: IDX_10fe500ee8877351841799369b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_10fe500ee8877351841799369b" ON public.agent_execution_message_links USING btree ("executionId", direction, "position");


--
-- Name: IDX_127ee1078ffa952bb37b511efa; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_127ee1078ffa952bb37b511efa" ON public.agents_observations USING btree ("supersededBy");


--
-- Name: IDX_1443a75e59adbfb796071d6639; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_1443a75e59adbfb796071d6639" ON public.agents_memory_entries USING btree ("resourceId");


--
-- Name: IDX_14f68deffaf858465715995508; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_14f68deffaf858465715995508" ON public.folder USING btree ("projectId", id);


--
-- Name: IDX_16db3adb7b19df1ee55ff06b27; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_16db3adb7b19df1ee55ff06b27" ON public.instance_ai_mcp_registry_connections USING btree ("userId", "serverSlug", "credentialId");


--
-- Name: IDX_1d11050a381548c42c32cc25c4; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_1d11050a381548c42c32cc25c4" ON public.user_favorites USING btree ("resourceType", "resourceId");


--
-- Name: IDX_1d8ab99d5861c9388d2dc1cf73; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_1d8ab99d5861c9388d2dc1cf73" ON public.insights_metadata USING btree ("workflowId");


--
-- Name: IDX_1dd5c393ad0517be3c31a7af83; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_1dd5c393ad0517be3c31a7af83" ON public.user_favorites USING btree ("userId");


--
-- Name: IDX_1e31657f5fe46816c34be7c1b4; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_1e31657f5fe46816c34be7c1b4" ON public.workflow_history USING btree ("workflowId");


--
-- Name: IDX_1eeb64cb9d66a927988de759e6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_1eeb64cb9d66a927988de759e6" ON public.instance_ai_messages USING btree ("threadId");


--
-- Name: IDX_1ef35bac35d20bdae979d917a3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_1ef35bac35d20bdae979d917a3" ON public.user_api_keys USING btree ("apiKey");


--
-- Name: IDX_2349d84b4f2a660fc264f38fef; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_2349d84b4f2a660fc264f38fef" ON public.agent_message_queue USING btree ("executionId");


--
-- Name: IDX_2b23f3f24a70bebb990203b011; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_2b23f3f24a70bebb990203b011" ON public.instance_ai_checkpoints USING btree ("threadId");


--
-- Name: IDX_2c579b1068b66359de1b4d2de5; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_2c579b1068b66359de1b4d2de5" ON public.promotion_connection_project USING btree ("connectionId");


--
-- Name: IDX_32cdd799675715fb1d2a8683e9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_32cdd799675715fb1d2a8683e9" ON public.instance_ai_events USING btree ("threadId", "runId");


--
-- Name: IDX_35a78869286c65d9330d02b88f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_35a78869286c65d9330d02b88f" ON public.role_mapping_rule_project USING btree ("projectId");


--
-- Name: IDX_39b07732e819fb561d74c38763; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_39b07732e819fb561d74c38763" ON public.ai_builder_temporary_workflow USING btree ("threadId");


--
-- Name: IDX_39ca447735d378e365f4227abf; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_39ca447735d378e365f4227abf" ON public.agent_eval_run USING btree ("datasetId");


--
-- Name: IDX_401b94abf83d1ac7a841f31330; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_401b94abf83d1ac7a841f31330" ON public.instance_ai_thread_grants USING btree ("userId");


--
-- Name: IDX_40a2d1248a6d984f442de2fac1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_40a2d1248a6d984f442de2fac1" ON public.agent_eval_result USING btree ("runId");


--
-- Name: IDX_4109834dc3cb1c77748ed11e13; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_4109834dc3cb1c77748ed11e13" ON public.instance_ai_thread_tabs USING btree ("userId");


--
-- Name: IDX_451d387a182fa8dd8002dfc3a7; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_451d387a182fa8dd8002dfc3a7" ON public.agents_memory_entry_sources USING btree ("threadId");


--
-- Name: IDX_45dafc48fe2ce95eac30fc8ffd; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_45dafc48fe2ce95eac30fc8ffd" ON public.agent_files USING btree ("agentId", "createdAt");


--
-- Name: IDX_4c72ebdb265d1775bf61147af0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_4c72ebdb265d1775bf61147af0" ON public.chat_hub_tools USING btree ("ownerId", name);


--
-- Name: IDX_4cfd8a70ebb0a5b0cf047dca3c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_4cfd8a70ebb0a5b0cf047dca3c" ON public.agents_observations USING btree ("observationScopeId");


--
-- Name: IDX_4ea340a1847ad0e40a0b0360fe; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_4ea340a1847ad0e40a0b0360fe" ON public.ai_preference USING btree ("projectId");


--
-- Name: IDX_501e2d1701a10e24fb69ab5fc5; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_501e2d1701a10e24fb69ab5fc5" ON public.agents_observations USING btree ("parentId");


--
-- Name: IDX_5123f71435736664d2676084a8; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_5123f71435736664d2676084a8" ON public.agents_memory_entry_candidates USING btree ("resourceId");


--
-- Name: IDX_54fa1b94f34a409beafae567a4; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_54fa1b94f34a409beafae567a4" ON public.agents_threads USING btree ("resourceId");


--
-- Name: IDX_56900edc3cfd16612e2ef2c6a8; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_56900edc3cfd16612e2ef2c6a8" ON public.binary_data USING btree ("sourceType", "sourceId");


--
-- Name: IDX_5e31c210f896d539964bf99fe3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_5e31c210f896d539964bf99fe3" ON public.agent_checkpoints USING btree ("agentId");


--
-- Name: IDX_5ec8e8c8d3539f3696cf73b43b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_5ec8e8c8d3539f3696cf73b43b" ON public.credential_dependency USING btree ("credentialId");


--
-- Name: IDX_5f0643f6717905a05164090dde; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_5f0643f6717905a05164090dde" ON public.project_relation USING btree ("userId");


--
-- Name: IDX_60b6a84299eeb3f671dfec7693; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_60b6a84299eeb3f671dfec7693" ON public.insights_by_period USING btree ("periodStart", type, "periodUnit", "metaId");


--
-- Name: IDX_61448d56d61802b5dfde5cdb00; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_61448d56d61802b5dfde5cdb00" ON public.project_relation USING btree ("projectId");


--
-- Name: IDX_62476b94b56d9dc7ed9ed75d3d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_62476b94b56d9dc7ed9ed75d3d" ON public.dynamic_credential_entry USING btree (subject_id);


--
-- Name: IDX_63d3c3a68b9cebf05f967f0b1c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_63d3c3a68b9cebf05f967f0b1c" ON public.agent_execution USING btree ("threadId", "createdAt");


--
-- Name: IDX_63d7bbae72c767cf162d459fcc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_63d7bbae72c767cf162d459fcc" ON public.user_api_keys USING btree ("userId", label);


--
-- Name: IDX_674705e4c8a3d3eb0736f8e8ee; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_674705e4c8a3d3eb0736f8e8ee" ON public.type_availability_policy_attachment USING btree ("policyId");


--
-- Name: IDX_6806b43c8a0d11460f0c2552eb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_6806b43c8a0d11460f0c2552eb" ON public.agent_chat_attachments USING btree ("projectId", "threadId");


--
-- Name: IDX_6b55089892e447c2f82e5ec60e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_6b55089892e447c2f82e5ec60e" ON public.agents_observation_locks USING btree ("observationScopeId");


--
-- Name: IDX_6dc22e132cf1a34e5bca672b99; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_6dc22e132cf1a34e5bca672b99" ON public.agents_memory_entry_candidates USING btree ("agentId", "resourceId", status, "createdAt", id);


--
-- Name: IDX_6edec973a6450990977bb854c3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_6edec973a6450990977bb854c3" ON public.dynamic_credential_user_entry USING btree ("resolverId");


--
-- Name: IDX_768189b506cc26c4fe878b87cb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_768189b506cc26c4fe878b87cb" ON public.instance_ai_checkpoints USING btree ("runId");


--
-- Name: IDX_76e212c6867fbaa06bf0decd6f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_76e212c6867fbaa06bf0decd6f" ON public.instance_ai_messages USING btree ("resourceId");


--
-- Name: IDX_7e9556f25f995653997be3322b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_7e9556f25f995653997be3322b" ON public.agent_chat_attachments USING btree ("agentId", "threadId");


--
-- Name: IDX_87aa187d27ea67eafd16490515; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_87aa187d27ea67eafd16490515" ON public.agents_observation_cursors USING btree ("observationScopeId");


--
-- Name: IDX_87cd5a8da20304b089ea2f83fe; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_87cd5a8da20304b089ea2f83fe" ON public.agent_history USING btree ("agentId");


--
-- Name: IDX_88d7006b4ae5e8fd891189886b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_88d7006b4ae5e8fd891189886b" ON public.migration_finding USING btree ("workflowId");


--
-- Name: IDX_8d6481028c7d874ef4d2eabff9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_8d6481028c7d874ef4d2eabff9" ON public.migration_finding USING btree ("targetVersion", "ruleId", "workflowId");


--
-- Name: IDX_8e4b4774db42f1e6dda3452b2a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_8e4b4774db42f1e6dda3452b2a" ON public.test_case_execution USING btree ("testRunId");


--
-- Name: IDX_91ee85fa9619dd6776725e117b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_91ee85fa9619dd6776725e117b" ON public.credential_dependency USING btree ("dependencyType", "dependencyId");


--
-- Name: IDX_92f13cb6bc694227e069447f7b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_92f13cb6bc694227e069447f7b" ON public.instance_ai_observational_memory USING btree ("lookupKey");


--
-- Name: IDX_93d62baabe9858816b5adafb44; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_93d62baabe9858816b5adafb44" ON public.agent_background_job USING btree ("parentThreadId", status);


--
-- Name: IDX_9594c0983cfee1c8ff49b05848; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_9594c0983cfee1c8ff49b05848" ON public.agents_memory_entry_locks USING btree ("resourceId");


--
-- Name: IDX_9626b8dc1bee96a86a3ee09d73; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_9626b8dc1bee96a86a3ee09d73" ON public.instance_credential_assignment USING btree ("credentialId");


--
-- Name: IDX_97f863fa83c4786f1956508496; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_97f863fa83c4786f1956508496" ON public.execution_annotations USING btree ("executionId");


--
-- Name: IDX_9917feaa6ed5705046432b117f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_9917feaa6ed5705046432b117f" ON public.promotion_connection USING btree ("providerId");


--
-- Name: IDX_9c9ee9df586e60bb723234e499; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_9c9ee9df586e60bb723234e499" ON public.dynamic_credential_resolver USING btree (type);


--
-- Name: IDX_9cadae6591c64498f1b58a2cef; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_9cadae6591c64498f1b58a2cef" ON public.agent_eval_rating USING btree ("resultId");


--
-- Name: IDX_9d3a6fd750f7746de453cf4d5e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_9d3a6fd750f7746de453cf4d5e" ON public.agent_eval_dataset USING btree ("agentId");


--
-- Name: IDX_UniqueRoleDisplayName; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_UniqueRoleDisplayName" ON public.role USING btree ("displayName");


--
-- Name: IDX_a03e04e94bea8439dd166d4b52; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_a03e04e94bea8439dd166d4b52" ON public.agents_memory_entries USING btree ("agentId", "resourceId", "contentHash");


--
-- Name: IDX_a2694df196a66064edbdbe38b9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a2694df196a66064edbdbe38b9" ON public.agent_workflow_dependency USING btree ("workflowId");


--
-- Name: IDX_a30d560207c4071d98aa03c179; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a30d560207c4071d98aa03c179" ON public.agents USING btree ("projectId");


--
-- Name: IDX_a353ac251315ef0af6ad3c9f0a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_a353ac251315ef0af6ad3c9f0a" ON public.agents_memory_entry_sources USING btree ("memoryEntryId", "observationId", "evidenceHash");


--
-- Name: IDX_a3697779b366e131b2bbdae297; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a3697779b366e131b2bbdae297" ON public.execution_annotation_tags USING btree ("tagId");


--
-- Name: IDX_a36dc616fabc3f736bb82410a2; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a36dc616fabc3f736bb82410a2" ON public.dynamic_credential_user_entry USING btree ("userId");


--
-- Name: IDX_a371ee6b8e0ebb5635f8baa46d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a371ee6b8e0ebb5635f8baa46d" ON public.instance_ai_workflow_snapshots USING btree ("workflowName", status);


--
-- Name: IDX_a48ce930c3bc7604894b8f0eaa; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a48ce930c3bc7604894b8f0eaa" ON public.evaluation_collection USING btree ("workflowId");


--
-- Name: IDX_a4ff2d9b9628ea988fa9e7d0bf; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a4ff2d9b9628ea988fa9e7d0bf" ON public.workflow_dependency USING btree ("workflowId");


--
-- Name: IDX_a680ac96aae02dc887bbaac512; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_a680ac96aae02dc887bbaac512" ON public.instance_ai_observational_memory USING btree (scope, "threadId", "resourceId");


--
-- Name: IDX_a7c67724df9ef3d12f6da773c1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a7c67724df9ef3d12f6da773c1" ON public.agent_channel_status USING btree ("expiresAt");


--
-- Name: IDX_a80e0ee839a2f10ba4b86e1999; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_a80e0ee839a2f10ba4b86e1999" ON public.instance_ai_observations USING btree ("supersededBy");


--
-- Name: IDX_ac7ada75df7cc8ced228921d5a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_ac7ada75df7cc8ced228921d5a" ON public.agents_memory_entry_candidates USING btree ("threadId");


--
-- Name: IDX_activity_event_project; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_activity_event_project" ON public.activity_event USING btree ("projectId", id);


--
-- Name: IDX_activity_event_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_activity_event_user" ON public.activity_event USING btree ("userId", id);


--
-- Name: IDX_ae51b54c4bb430cf92f48b623f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_ae51b54c4bb430cf92f48b623f" ON public.annotation_tag_entity USING btree (name);


--
-- Name: IDX_aff2807b31eccbafe59d0474f0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_aff2807b31eccbafe59d0474f0" ON public.agents_memory_entries USING btree ("agentId", "resourceId", status, "createdAt", id);


--
-- Name: IDX_agent_background_job_childExecutionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_agent_background_job_childExecutionId" ON public.agent_background_job USING btree ("childExecutionId") WHERE ("childExecutionId" IS NOT NULL);


--
-- Name: IDX_agent_background_job_parentThreadId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_background_job_parentThreadId" ON public.agent_background_job USING btree ("parentThreadId") WHERE (("settledAt" IS NOT NULL) AND ("notifiedAt" IS NULL));


--
-- Name: IDX_agent_background_job_timeoutAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_background_job_timeoutAt" ON public.agent_background_job USING btree ("timeoutAt") WHERE ((status)::text = 'running'::text);


--
-- Name: IDX_agent_checkpoints_thread; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_checkpoints_thread" ON public.agent_checkpoints USING btree ("agentId", "threadId", expired, "updatedAt");


--
-- Name: IDX_agent_checkpoints_threadId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_checkpoints_threadId" ON public.agent_checkpoints USING btree ("threadId");


--
-- Name: IDX_agent_execution_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_execution_status" ON public.agent_execution USING btree (status) WHERE ((status)::text = 'running'::text);


--
-- Name: IDX_agent_execution_threads_ownerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_execution_threads_ownerId" ON public.agent_execution_threads USING btree ("ownerId");


--
-- Name: IDX_agent_execution_threads_taskVersionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agent_execution_threads_taskVersionId" ON public.agent_execution_threads USING btree ("taskVersionId");


--
-- Name: IDX_agent_files_agentId_binaryDataId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_agent_files_agentId_binaryDataId" ON public.agent_files USING btree ("agentId", "binaryDataId");


--
-- Name: IDX_agent_files_agentId_fileName; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_agent_files_agentId_fileName" ON public.agent_files USING btree ("agentId", "fileName");


--
-- Name: IDX_agent_message_queue_threadId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_agent_message_queue_threadId" ON public.agent_message_queue USING btree ("threadId") WHERE ("executionId" IS NOT NULL);


--
-- Name: IDX_agents_mem_src_candidate_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_agents_mem_src_candidate_unique" ON public.agents_memory_entry_sources USING btree ("memoryEntryId", "candidateId", "evidenceHash") WHERE ("candidateId" IS NOT NULL);


--
-- Name: IDX_agents_memory_entry_sources_candidateId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agents_memory_entry_sources_candidateId" ON public.agents_memory_entry_sources USING btree ("candidateId");


--
-- Name: IDX_agents_messages_model_context; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agents_messages_model_context" ON public.agents_messages USING btree ("threadId", COALESCE("modelContextAt", "createdAt"), id);


--
-- Name: IDX_agents_messages_resourceId_threadId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agents_messages_resourceId_threadId" ON public.agents_messages USING btree ("resourceId", "threadId");


--
-- Name: IDX_agents_messages_threadId_createdAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agents_messages_threadId_createdAt" ON public.agents_messages USING btree ("threadId", "createdAt");


--
-- Name: IDX_agents_projectId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_agents_projectId" ON public.agents USING btree ("projectId");


--
-- Name: IDX_ba67ee8dc311830a2eea89b6e9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_ba67ee8dc311830a2eea89b6e9" ON public.instance_ai_pending_confirmations USING btree ("threadId");


--
-- Name: IDX_bb66e404c35996b0d694617750; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_bb66e404c35996b0d694617750" ON public.role_mapping_rule USING btree (role);


--
-- Name: IDX_be7d0a2fd1360c9fa09baf84f6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_be7d0a2fd1360c9fa09baf84f6" ON public.agent_execution_message_links USING btree ("messageId");


--
-- Name: IDX_be9d0eca0b19fb93d4eb74b327; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_be9d0eca0b19fb93d4eb74b327" ON public.instance_ai_checkpoints USING btree ("resourceId");


--
-- Name: IDX_c1519757391996eb06064f0e7c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_c1519757391996eb06064f0e7c" ON public.execution_annotation_tags USING btree ("annotationId");


--
-- Name: IDX_c1db6ea2d031cc49100535e6c6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_c1db6ea2d031cc49100535e6c6" ON public.agent_message_queue USING btree ("threadId", id);


--
-- Name: IDX_c75ec632fe0b5b1905edb9cd7f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_c75ec632fe0b5b1905edb9cd7f" ON public.agent_channel_status USING btree ("hostId");


--
-- Name: IDX_cb7c15d22fd068a0806aa57fc0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_cb7c15d22fd068a0806aa57fc0" ON public.agents_memory_entry_sources USING btree ("observationId");


--
-- Name: IDX_cec8eea3bf49551482ccb4933e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_cec8eea3bf49551482ccb4933e" ON public.execution_metadata USING btree ("executionId", key);


--
-- Name: IDX_chat_hub_messages_sessionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_chat_hub_messages_sessionId" ON public.chat_hub_messages USING btree ("sessionId");


--
-- Name: IDX_chat_hub_sessions_owner_lastmsg_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_chat_hub_sessions_owner_lastmsg_id" ON public.chat_hub_sessions USING btree ("ownerId", "lastMessageAt" DESC, id);


--
-- Name: IDX_credential_dependency_credentialId_dependencyType_dependenc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_credential_dependency_credentialId_dependencyType_dependenc" ON public.credential_dependency USING btree ("credentialId", "dependencyType", "dependencyId");


--
-- Name: IDX_credentials_entity_is_global; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_credentials_entity_is_global" ON public.credentials_entity USING btree (id) WHERE ("isGlobal" = true);


--
-- Name: IDX_d46c6f00730c2ef8bcb6ee24b6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_d46c6f00730c2ef8bcb6ee24b6" ON public.agent_background_job USING btree ("parentAgentId");


--
-- Name: IDX_d61a12235d268a49af6a3c09c1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_d61a12235d268a49af6a3c09c1" ON public.dynamic_credential_entry USING btree (resolver_id);


--
-- Name: IDX_d634a0c93fd7de68a87eab951b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_d634a0c93fd7de68a87eab951b" ON public.evaluation_collection USING btree ("evaluationConfigId");


--
-- Name: IDX_d6870d3b6e4c185d33926f423c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_d6870d3b6e4c185d33926f423c" ON public.test_run USING btree ("workflowId");


--
-- Name: IDX_d7a4aba7440449865e2b924377; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_d7a4aba7440449865e2b924377" ON public.instance_ai_pending_confirmations USING btree ("expiresAt");


--
-- Name: IDX_daef2195a4a846eb70eed15e03; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_daef2195a4a846eb70eed15e03" ON public.instance_ai_observations USING btree ("parentId");


--
-- Name: IDX_deployment_key_data_encryption_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_deployment_key_data_encryption_active" ON public.deployment_key USING btree (type) WHERE (((status)::text = 'active'::text) AND ((type)::text = 'data_encryption'::text));


--
-- Name: IDX_deployment_key_instance_id_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_deployment_key_instance_id_active" ON public.deployment_key USING btree (type) WHERE (((status)::text = 'active'::text) AND ((type)::text = 'instance.id'::text));


--
-- Name: IDX_deployment_key_jwe_private_key_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_deployment_key_jwe_private_key_active" ON public.deployment_key USING btree (type, algorithm) WHERE (((status)::text = 'active'::text) AND ((type)::text = 'jwe.private-key'::text));


--
-- Name: IDX_deployment_key_signing_binary_data_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_deployment_key_signing_binary_data_active" ON public.deployment_key USING btree (type) WHERE (((status)::text = 'active'::text) AND ((type)::text = 'signing.binary_data'::text));


--
-- Name: IDX_deployment_key_signing_hmac_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_deployment_key_signing_hmac_active" ON public.deployment_key USING btree (type) WHERE (((status)::text = 'active'::text) AND ((type)::text = 'signing.hmac'::text));


--
-- Name: IDX_deployment_key_signing_jwt_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_deployment_key_signing_jwt_active" ON public.deployment_key USING btree (type) WHERE (((status)::text = 'active'::text) AND ((type)::text = 'signing.jwt'::text));


--
-- Name: IDX_df5fd25c8bbfd2b042602600d8; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_df5fd25c8bbfd2b042602600d8" ON public.instance_ai_pending_confirmations USING btree ("userId");


--
-- Name: IDX_e3e49861a5452db63b036a2561; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_e3e49861a5452db63b036a2561" ON public.agents_memory_entry_candidates USING btree ("agentId", "runId", "toolCallId");


--
-- Name: IDX_e43e630272995a93dfeb94ab3e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_e43e630272995a93dfeb94ab3e" ON public.agent_background_job USING btree ("settledAt");


--
-- Name: IDX_e48a201071ab85d9d09119d640; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_e48a201071ab85d9d09119d640" ON public.workflow_dependency USING btree ("dependencyKey");


--
-- Name: IDX_e7fe1cfda990c14a445937d0b9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_e7fe1cfda990c14a445937d0b9" ON public.workflow_dependency USING btree ("dependencyType");


--
-- Name: IDX_e9059770c01bfda6062d78d9f8; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_e9059770c01bfda6062d78d9f8" ON public.ai_preference USING btree ("userId");


--
-- Name: IDX_execution_entity_deduplicationKey; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_execution_entity_deduplicationKey" ON public.execution_entity USING btree ("deduplicationKey") WHERE ("deduplicationKey" IS NOT NULL);


--
-- Name: IDX_execution_entity_deletedAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_execution_entity_deletedAt" ON public.execution_entity USING btree ("deletedAt");


--
-- Name: IDX_execution_entity_workflowId_status_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_execution_entity_workflowId_status_id" ON public.execution_entity USING btree ("workflowId", status, id) WHERE ("deletedAt" IS NULL);


--
-- Name: IDX_f1857f6716aa258393dd6f3324; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_f1857f6716aa258393dd6f3324" ON public.agents_memory_entry_candidates USING btree ("sourceMessageId");


--
-- Name: IDX_f36dea4d38fe92e0e8f44d5a56; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_f36dea4d38fe92e0e8f44d5a56" ON public.instance_ai_threads USING btree ("resourceId");


--
-- Name: IDX_f45d0535a2ed59b6c2dd6da98a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_f45d0535a2ed59b6c2dd6da98a" ON public.agent_task_definition USING btree ("agentId");


--
-- Name: IDX_f9573af4ed653f13b0ba1f7b12; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_f9573af4ed653f13b0ba1f7b12" ON public.agents_memory_entry_sources USING btree ("agentId", "threadId");


--
-- Name: IDX_fc7bf858660bfafd19181e8e35; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_fc7bf858660bfafd19181e8e35" ON public.agents_messages USING btree ("threadId", "createdAt");


--
-- Name: IDX_fd7542bb123074760285dc1bbf; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_fd7542bb123074760285dc1bbf" ON public.evaluation_config USING btree ("workflowId");


--
-- Name: IDX_fec7ee37062350d6a4a2979327; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_fec7ee37062350d6a4a2979327" ON public.agent_credential_dependency USING btree ("credentialId");


--
-- Name: IDX_insights_raw_timestamp_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_insights_raw_timestamp_id" ON public.insights_raw USING btree ("timestamp", id);


--
-- Name: IDX_instance_ai_threads_projectId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_instance_ai_threads_projectId" ON public.instance_ai_threads USING btree ("projectId");


--
-- Name: IDX_instance_ai_threads_resourceId_updatedAt_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_instance_ai_threads_resourceId_updatedAt_id" ON public.instance_ai_threads USING btree ("resourceId", "updatedAt", id);


--
-- Name: IDX_instance_monitoring_report_reportDate; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_instance_monitoring_report_reportDate" ON public.instance_monitoring_report USING btree ("reportDate") WHERE ("reportDate" IS NOT NULL);


--
-- Name: IDX_promotion_config_connectionId_direction; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_promotion_config_connectionId_direction" ON public.promotion_config USING btree ("connectionId", direction);


--
-- Name: IDX_promotion_connection_scope; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_promotion_connection_scope" ON public.promotion_connection USING btree (scope) WHERE ((scope)::text = 'instance'::text);


--
-- Name: IDX_role_scope_scopeSlug; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_role_scope_scopeSlug" ON public.role_scope USING btree ("scopeSlug");


--
-- Name: IDX_scheduled_job_concurrencyLimit; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_job_concurrencyLimit" ON public.scheduled_job USING btree ("concurrencyLimit") WHERE ("concurrencyLimit" IS NOT NULL);


--
-- Name: IDX_scheduled_job_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_scheduled_job_name" ON public.scheduled_job USING btree (name);


--
-- Name: IDX_scheduled_job_nextRunAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_job_nextRunAt" ON public.scheduled_job USING btree ("nextRunAt") WHERE ((enabled = true) AND ("nextRunAt" IS NOT NULL));


--
-- Name: IDX_scheduled_job_ownerType_ownerId_ownerMemberId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_job_ownerType_ownerId_ownerMemberId" ON public.scheduled_job USING btree ("ownerType", "ownerId", "ownerMemberId");


--
-- Name: IDX_scheduled_task_finishedAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_task_finishedAt" ON public.scheduled_task USING btree ("finishedAt") WHERE ("finishedAt" IS NOT NULL);


--
-- Name: IDX_scheduled_task_jobId_scheduledFor; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_scheduled_task_jobId_scheduledFor" ON public.scheduled_task USING btree ("jobId", "scheduledFor");


--
-- Name: IDX_scheduled_task_leaseExpiresAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_task_leaseExpiresAt" ON public.scheduled_task USING btree ("leaseExpiresAt") WHERE ((status)::text = 'running'::text);


--
-- Name: IDX_scheduled_task_missedAfter; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_task_missedAfter" ON public.scheduled_task USING btree ("missedAfter") WHERE (((status)::text = 'pending'::text) AND ("missedAfter" IS NOT NULL));


--
-- Name: IDX_scheduled_task_runAt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_scheduled_task_runAt" ON public.scheduled_task USING btree ("runAt") WHERE ((status)::text = 'pending'::text);


--
-- Name: IDX_secrets_provider_connection_providerKey; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_secrets_provider_connection_providerKey" ON public.secrets_provider_connection USING btree ("providerKey");


--
-- Name: IDX_shared_workflow_projectId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_shared_workflow_projectId" ON public.shared_workflow USING btree ("projectId");


--
-- Name: IDX_test_run_collectionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_test_run_collectionId" ON public.test_run USING btree ("collectionId");


--
-- Name: IDX_test_run_evaluationConfigId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_test_run_evaluationConfigId" ON public.test_run USING btree ("evaluationConfigId");


--
-- Name: IDX_type_availability_policy_kind_createdAt_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_type_availability_policy_kind_createdAt_id" ON public.type_availability_policy USING btree (kind, "createdAt", id);


--
-- Name: IDX_workflow_dependency_publishedVersionId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_dependency_publishedVersionId" ON public.workflow_dependency USING btree ("publishedVersionId");


--
-- Name: IDX_workflow_entity_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_entity_name" ON public.workflow_entity USING btree (name);


--
-- Name: IDX_workflow_entity_sourceWorkflowId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_entity_sourceWorkflowId" ON public.workflow_entity USING btree ("sourceWorkflowId") WHERE ("sourceWorkflowId" IS NOT NULL);


--
-- Name: IDX_workflow_publication_outbox_active_workflow_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_workflow_publication_outbox_active_workflow_status" ON public.workflow_publication_outbox USING btree ("workflowId", status) WHERE ((status)::text = ANY ((ARRAY['pending'::character varying, 'in_progress'::character varying])::text[]));


--
-- Name: IDX_workflow_review_activity_comment_activity; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_review_activity_comment_activity" ON public.workflow_review_activity_comment USING btree ("activityId", id);


--
-- Name: IDX_workflow_review_activity_request; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_review_activity_request" ON public.workflow_review_activity USING btree ("workflowReviewRequestId", id);


--
-- Name: IDX_workflow_review_request_authors_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_review_request_authors_user" ON public.workflow_review_request_authors USING btree ("userId", "workflowReviewRequestId");


--
-- Name: IDX_workflow_review_request_project_state; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_review_request_project_state" ON public.workflow_review_request USING btree ("projectId", state);


--
-- Name: IDX_workflow_review_request_reviewers_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_review_request_reviewers_user" ON public.workflow_review_request_reviewers USING btree ("userId", "workflowReviewRequestId");


--
-- Name: IDX_workflow_review_request_workflow_workflow_request; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_workflow_review_request_workflow_workflow_request" ON public.workflow_review_request_workflow USING btree ("workflowId", "workflowReviewRequestId");


--
-- Name: IDX_workflow_statistics_workflow_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "IDX_workflow_statistics_workflow_name" ON public.workflow_statistics USING btree ("workflowId", name);


--
-- Name: UQ_workflow_review_request_workflow_request_workflow; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "UQ_workflow_review_request_workflow_request_workflow" ON public.workflow_review_request_workflow USING btree ("workflowReviewRequestId", "workflowId");


--
-- Name: idx_07fde106c0b471d8cc80a64fc8; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_07fde106c0b471d8cc80a64fc8 ON public.credentials_entity USING btree (type);


--
-- Name: idx_16f4436789e804e3e1c9eeb240; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_16f4436789e804e3e1c9eeb240 ON public.webhook_entity USING btree ("webhookId", method, "pathLength");


--
-- Name: idx_812eb05f7451ca757fb98444ce; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_812eb05f7451ca757fb98444ce ON public.tag_entity USING btree (name);


--
-- Name: idx_execution_entity_stopped_at_status_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_execution_entity_stopped_at_status_deleted_at ON public.execution_entity USING btree ("stoppedAt", status, "deletedAt") WHERE (("stoppedAt" IS NOT NULL) AND ("deletedAt" IS NULL));


--
-- Name: idx_execution_entity_wait_till_status_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_execution_entity_wait_till_status_deleted_at ON public.execution_entity USING btree ("waitTill", status, "deletedAt") WHERE (("waitTill" IS NOT NULL) AND ("deletedAt" IS NULL));


--
-- Name: idx_execution_entity_workflow_id_started_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_execution_entity_workflow_id_started_at ON public.execution_entity USING btree ("workflowId", "startedAt") WHERE (("startedAt" IS NOT NULL) AND ("deletedAt" IS NULL));


--
-- Name: idx_workflows_tags_workflow_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_workflows_tags_workflow_id ON public.workflows_tags USING btree ("workflowId");


--
-- Name: pk_credentials_entity_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX pk_credentials_entity_id ON public.credentials_entity USING btree (id);


--
-- Name: pk_tag_entity_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX pk_tag_entity_id ON public.tag_entity USING btree (id);


--
-- Name: pk_workflow_entity_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX pk_workflow_entity_id ON public.workflow_entity USING btree (id);


--
-- Name: project_relation_role_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX project_relation_role_idx ON public.project_relation USING btree (role);


--
-- Name: project_relation_role_project_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX project_relation_role_project_idx ON public.project_relation USING btree ("projectId", role);


--
-- Name: uq_type_availability_attachment_slot; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX uq_type_availability_attachment_slot ON public.type_availability_policy_attachment USING btree ("scopeId", "isFloor", priority);


--
-- Name: uq_type_availability_policy_scope_instance; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX uq_type_availability_policy_scope_instance ON public.type_availability_policy_scope USING btree (kind) WHERE ("projectId" IS NULL);


--
-- Name: uq_type_availability_policy_scope_project; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX uq_type_availability_policy_scope_project ON public.type_availability_policy_scope USING btree (kind, "projectId") WHERE ("projectId" IS NOT NULL);


--
-- Name: user_role_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX user_role_idx ON public."user" USING btree ("roleSlug");


--
-- Name: variables_global_key_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX variables_global_key_unique ON public.variables USING btree (key) WHERE ("projectId" IS NULL);


--
-- Name: variables_project_key_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX variables_project_key_unique ON public.variables USING btree ("projectId", key) WHERE ("projectId" IS NOT NULL);


--
-- Name: deployment_key prevent_deployment_key_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER prevent_deployment_key_delete BEFORE DELETE ON public.deployment_key FOR EACH STATEMENT EXECUTE FUNCTION public.prevent_deployment_key_delete();


--
-- Name: deployment_key prevent_deployment_key_truncate; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER prevent_deployment_key_truncate BEFORE TRUNCATE ON public.deployment_key FOR EACH STATEMENT EXECUTE FUNCTION public.prevent_deployment_key_delete();


--
-- Name: workflow_entity workflow_version_increment; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER workflow_version_increment BEFORE UPDATE ON public.workflow_entity FOR EACH ROW EXECUTE FUNCTION public.increment_workflow_version();


--
-- Name: workflow_builder_session FK_00290cdeee4d4d7db84709be936; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_builder_session
    ADD CONSTRAINT "FK_00290cdeee4d4d7db84709be936" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: agent_execution_threads FK_0468a9dc35597314e641d4722aa; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_threads
    ADD CONSTRAINT "FK_0468a9dc35597314e641d4722aa" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: processed_data FK_06a69a7032c97a763c2c7599464; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.processed_data
    ADD CONSTRAINT "FK_06a69a7032c97a763c2c7599464" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: workflow_entity FK_08d6c67b7f722b0039d9d5ed620; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_entity
    ADD CONSTRAINT "FK_08d6c67b7f722b0039d9d5ed620" FOREIGN KEY ("activeVersionId") REFERENCES public.workflow_history("versionId") ON DELETE RESTRICT;


--
-- Name: agents_observation_locks FK_093e44ae20f2518e97d83a95433; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observation_locks
    ADD CONSTRAINT "FK_093e44ae20f2518e97d83a95433" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: agents_messages FK_0a8057a61afabd2999608ffd0d9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_messages
    ADD CONSTRAINT "FK_0a8057a61afabd2999608ffd0d9" FOREIGN KEY ("threadId") REFERENCES public.agents_threads(id) ON DELETE CASCADE;


--
-- Name: instance_ai_pending_confirmations FK_0babdf6e3b897a86fe4678355eb; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_pending_confirmations
    ADD CONSTRAINT "FK_0babdf6e3b897a86fe4678355eb" FOREIGN KEY ("checkpointKey") REFERENCES public.instance_ai_checkpoints(key) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_locks FK_0ccf6d9ea6f44fa1c264fc2f795; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_locks
    ADD CONSTRAINT "FK_0ccf6d9ea6f44fa1c264fc2f795" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: agent_execution_threads FK_0e2f8bf92a7a9c88b89670f701c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_threads
    ADD CONSTRAINT "FK_0e2f8bf92a7a9c88b89670f701c" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entries FK_0edf1226b77ddc525eae4938079; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entries
    ADD CONSTRAINT "FK_0edf1226b77ddc525eae4938079" FOREIGN KEY ("supersededBy") REFERENCES public.agents_memory_entries(id);


--
-- Name: workflow_review_request_workflow FK_0f6f0f2c6d46b806fee02962ac2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_workflow
    ADD CONSTRAINT "FK_0f6f0f2c6d46b806fee02962ac2" FOREIGN KEY ("workflowVersionId") REFERENCES public.workflow_history("versionId") ON DELETE SET NULL;


--
-- Name: instance_ai_observation_locks FK_103e2e5f454860b28ea05a82c74; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observation_locks
    ADD CONSTRAINT "FK_103e2e5f454860b28ea05a82c74" FOREIGN KEY ("observationScopeId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: instance_ai_thread_tabs FK_1087a0774e95922e3b5c9af8dd0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_thread_tabs
    ADD CONSTRAINT "FK_1087a0774e95922e3b5c9af8dd0" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: type_availability_policy_attachment FK_118709fc9fe21d3406f81665a53; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_availability_policy_attachment
    ADD CONSTRAINT "FK_118709fc9fe21d3406f81665a53" FOREIGN KEY ("scopeId") REFERENCES public.type_availability_policy_scope(id) ON DELETE CASCADE;


--
-- Name: agents_observations FK_127ee1078ffa952bb37b511efad; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observations
    ADD CONSTRAINT "FK_127ee1078ffa952bb37b511efad" FOREIGN KEY ("supersededBy") REFERENCES public.agents_observations(id);


--
-- Name: agents_memory_entries FK_1443a75e59adbfb796071d66393; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entries
    ADD CONSTRAINT "FK_1443a75e59adbfb796071d66393" FOREIGN KEY ("resourceId") REFERENCES public.agents_resources(id) ON DELETE CASCADE;


--
-- Name: project_secrets_provider_access FK_18e5c27d2524b1638b292904e48; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_secrets_provider_access
    ADD CONSTRAINT "FK_18e5c27d2524b1638b292904e48" FOREIGN KEY ("secretsProviderConnectionId") REFERENCES public.secrets_provider_connection(id) ON DELETE CASCADE;


--
-- Name: agent_task_snapshot FK_1acedce6690392ef1611cca8b88; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_task_snapshot
    ADD CONSTRAINT "FK_1acedce6690392ef1611cca8b88" FOREIGN KEY ("versionId") REFERENCES public.agent_history("versionId") ON DELETE CASCADE;


--
-- Name: instance_ai_mcp_registry_connections FK_1d25707354d2012da256eb2ec0a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_mcp_registry_connections
    ADD CONSTRAINT "FK_1d25707354d2012da256eb2ec0a" FOREIGN KEY ("serverSlug") REFERENCES public.mcp_registry_server(slug) ON DELETE CASCADE;


--
-- Name: insights_metadata FK_1d8ab99d5861c9388d2dc1cf733; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_metadata
    ADD CONSTRAINT "FK_1d8ab99d5861c9388d2dc1cf733" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE SET NULL;


--
-- Name: user_favorites FK_1dd5c393ad0517be3c31a7af836; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT "FK_1dd5c393ad0517be3c31a7af836" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: workflow_history FK_1e31657f5fe46816c34be7c1b4b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_history
    ADD CONSTRAINT "FK_1e31657f5fe46816c34be7c1b4b" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_mcp_registry_connections FK_1e826120e7e53ebc4681f026de8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_mcp_registry_connections
    ADD CONSTRAINT "FK_1e826120e7e53ebc4681f026de8" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_messages FK_1eeb64cb9d66a927988de759e6e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_messages
    ADD CONSTRAINT "FK_1eeb64cb9d66a927988de759e6e" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: chat_hub_messages FK_1f4998c8a7dec9e00a9ab15550e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_1f4998c8a7dec9e00a9ab15550e" FOREIGN KEY ("revisionOfMessageId") REFERENCES public.chat_hub_messages(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request FK_21d5f5a831d2e38960030bb4f60; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request
    ADD CONSTRAINT "FK_21d5f5a831d2e38960030bb4f60" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: oauth_user_consents FK_21e6c3c2d78a097478fae6aaefa; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_user_consents
    ADD CONSTRAINT "FK_21e6c3c2d78a097478fae6aaefa" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: agent_message_queue FK_2349d84b4f2a660fc264f38fef3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_message_queue
    ADD CONSTRAINT "FK_2349d84b4f2a660fc264f38fef3" FOREIGN KEY ("executionId") REFERENCES public.agent_execution(id);


--
-- Name: insights_metadata FK_2375a1eda085adb16b24615b69c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_metadata
    ADD CONSTRAINT "FK_2375a1eda085adb16b24615b69c" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE SET NULL;


--
-- Name: chat_hub_messages FK_25c9736e7f769f3a005eef4b372; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_25c9736e7f769f3a005eef4b372" FOREIGN KEY ("retryOfMessageId") REFERENCES public.chat_hub_messages(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request FK_2817c3a0245197b498818c447cb; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request
    ADD CONSTRAINT "FK_2817c3a0245197b498818c447cb" FOREIGN KEY ("updatedById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: agents_memory_entries FK_28e981fb675e9b44ce02f0ec1dd; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entries
    ADD CONSTRAINT "FK_28e981fb675e9b44ce02f0ec1dd" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: activity_event FK_29654477f37189453b353d3f46a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_event
    ADD CONSTRAINT "FK_29654477f37189453b353d3f46a" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: instance_ai_checkpoints FK_2b23f3f24a70bebb990203b011e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_checkpoints
    ADD CONSTRAINT "FK_2b23f3f24a70bebb990203b011e" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: chat_hub_agent_tools FK_2b53d796b3dbae91b1a9553c048; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_agent_tools
    ADD CONSTRAINT "FK_2b53d796b3dbae91b1a9553c048" FOREIGN KEY ("agentId") REFERENCES public.chat_hub_agents(id) ON DELETE CASCADE;


--
-- Name: execution_metadata FK_31d0b4c93fb85ced26f6005cda3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_metadata
    ADD CONSTRAINT "FK_31d0b4c93fb85ced26f6005cda3" FOREIGN KEY ("executionId") REFERENCES public.execution_entity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_observational_memory FK_34018c303885cd37093458e6409; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observational_memory
    ADD CONSTRAINT "FK_34018c303885cd37093458e6409" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE SET NULL;


--
-- Name: instance_ai_events FK_35909c5576a4a6c1d6a6fb71caa; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_events
    ADD CONSTRAINT "FK_35909c5576a4a6c1d6a6fb71caa" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: role_mapping_rule_project FK_35a78869286c65d9330d02b88f5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_mapping_rule_project
    ADD CONSTRAINT "FK_35a78869286c65d9330d02b88f5" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: ai_builder_temporary_workflow FK_39b07732e819fb561d74c38763f; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_builder_temporary_workflow
    ADD CONSTRAINT "FK_39b07732e819fb561d74c38763f" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: agent_eval_run FK_39ca447735d378e365f4227abff; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_run
    ADD CONSTRAINT "FK_39ca447735d378e365f4227abff" FOREIGN KEY ("datasetId") REFERENCES public.agent_eval_dataset(id) ON DELETE CASCADE;


--
-- Name: workflow_review_activity_comment FK_3cd755e8ce44ee49bdf7e9222ec; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_activity_comment
    ADD CONSTRAINT "FK_3cd755e8ce44ee49bdf7e9222ec" FOREIGN KEY ("activityId") REFERENCES public.workflow_review_activity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_thread_grants FK_401b94abf83d1ac7a841f31330e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_thread_grants
    ADD CONSTRAINT "FK_401b94abf83d1ac7a841f31330e" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: agent_eval_result FK_40a2d1248a6d984f442de2fac1b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_result
    ADD CONSTRAINT "FK_40a2d1248a6d984f442de2fac1b" FOREIGN KEY ("runId") REFERENCES public.agent_eval_run(id) ON DELETE CASCADE;


--
-- Name: instance_ai_thread_tabs FK_4109834dc3cb1c77748ed11e13a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_thread_tabs
    ADD CONSTRAINT "FK_4109834dc3cb1c77748ed11e13a" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: shared_credentials FK_416f66fc846c7c442970c094ccf; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shared_credentials
    ADD CONSTRAINT "FK_416f66fc846c7c442970c094ccf" FOREIGN KEY ("credentialsId") REFERENCES public.credentials_entity(id) ON DELETE CASCADE;


--
-- Name: agent_chat_attachments FK_41c246c30af3d2108d93e15dd5e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_chat_attachments
    ADD CONSTRAINT "FK_41c246c30af3d2108d93e15dd5e" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: variables FK_42f6c766f9f9d2edcc15bdd6e9b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.variables
    ADD CONSTRAINT "FK_42f6c766f9f9d2edcc15bdd6e9b" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: chat_hub_agent_tools FK_43e70f04c53344f82483d0570f6; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_agent_tools
    ADD CONSTRAINT "FK_43e70f04c53344f82483d0570f6" FOREIGN KEY ("toolId") REFERENCES public.chat_hub_tools(id) ON DELETE CASCADE;


--
-- Name: chat_hub_agents FK_441ba2caba11e077ce3fbfa2cd8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_agents
    ADD CONSTRAINT "FK_441ba2caba11e077ce3fbfa2cd8" FOREIGN KEY ("ownerId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_sources FK_451d387a182fa8dd8002dfc3a77; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_sources
    ADD CONSTRAINT "FK_451d387a182fa8dd8002dfc3a77" FOREIGN KEY ("threadId") REFERENCES public.agents_threads(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_sources FK_4706f6223313959b7437a2b48df; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_sources
    ADD CONSTRAINT "FK_4706f6223313959b7437a2b48df" FOREIGN KEY ("memoryEntryId") REFERENCES public.agents_memory_entries(id) ON DELETE CASCADE;


--
-- Name: agents_observations FK_4cfd8a70ebb0a5b0cf047dca3cf; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observations
    ADD CONSTRAINT "FK_4cfd8a70ebb0a5b0cf047dca3cf" FOREIGN KEY ("observationScopeId") REFERENCES public.agents_threads(id) ON DELETE CASCADE;


--
-- Name: ai_preference FK_4ea340a1847ad0e40a0b0360fe4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_preference
    ADD CONSTRAINT "FK_4ea340a1847ad0e40a0b0360fe4" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: agents_observations FK_501e2d1701a10e24fb69ab5fc5f; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observations
    ADD CONSTRAINT "FK_501e2d1701a10e24fb69ab5fc5f" FOREIGN KEY ("parentId") REFERENCES public.agents_observations(id);


--
-- Name: agents_memory_entry_candidates FK_5123f71435736664d2676084a85; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_candidates
    ADD CONSTRAINT "FK_5123f71435736664d2676084a85" FOREIGN KEY ("resourceId") REFERENCES public.agents_resources(id) ON DELETE CASCADE;


--
-- Name: agent_eval_run FK_54ee897f442cc7393a6d6165334; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_run
    ADD CONSTRAINT "FK_54ee897f442cc7393a6d6165334" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: instance_ai_observation_cursors FK_5b6319b2e9a37c1064a72428f9a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observation_cursors
    ADD CONSTRAINT "FK_5b6319b2e9a37c1064a72428f9a" FOREIGN KEY ("observationScopeId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: agent_chat_attachments FK_5c048535b2132b40dfed2e640e5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_chat_attachments
    ADD CONSTRAINT "FK_5c048535b2132b40dfed2e640e5" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: workflow_published_version FK_5c76fb7ee939fe2530374d3f75a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_published_version
    ADD CONSTRAINT "FK_5c76fb7ee939fe2530374d3f75a" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE RESTRICT;


--
-- Name: agent_checkpoints FK_5e31c210f896d539964bf99fe32; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_checkpoints
    ADD CONSTRAINT "FK_5e31c210f896d539964bf99fe32" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: credential_dependency FK_5ec8e8c8d3539f3696cf73b43bf; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.credential_dependency
    ADD CONSTRAINT "FK_5ec8e8c8d3539f3696cf73b43bf" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE CASCADE;


--
-- Name: project_relation FK_5f0643f6717905a05164090dde7; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_relation
    ADD CONSTRAINT "FK_5f0643f6717905a05164090dde7" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: workflow_review_activity FK_61048bf6220dd354c955a9d9379; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_activity
    ADD CONSTRAINT "FK_61048bf6220dd354c955a9d9379" FOREIGN KEY ("workflowReviewRequestId") REFERENCES public.workflow_review_request(id) ON DELETE CASCADE;


--
-- Name: project_relation FK_61448d56d61802b5dfde5cdb002; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_relation
    ADD CONSTRAINT "FK_61448d56d61802b5dfde5cdb002" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request_workflow FK_619f5b0544bcec60c3387e82f2f; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_workflow
    ADD CONSTRAINT "FK_619f5b0544bcec60c3387e82f2f" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: insights_by_period FK_6414cfed98daabbfdd61a1cfbc0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_by_period
    ADD CONSTRAINT "FK_6414cfed98daabbfdd61a1cfbc0" FOREIGN KEY ("metaId") REFERENCES public.insights_metadata("metaId") ON DELETE CASCADE;


--
-- Name: oauth_authorization_codes FK_64d965bd072ea24fb6da55468cd; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_authorization_codes
    ADD CONSTRAINT "FK_64d965bd072ea24fb6da55468cd" FOREIGN KEY ("clientId") REFERENCES public.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: agents_observation_cursors FK_64e92819f4b413661ed6e2c3c3d; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observation_cursors
    ADD CONSTRAINT "FK_64e92819f4b413661ed6e2c3c3d" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: chat_hub_session_tools FK_6596a328affd8d4967ffb303eee; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_session_tools
    ADD CONSTRAINT "FK_6596a328affd8d4967ffb303eee" FOREIGN KEY ("toolId") REFERENCES public.chat_hub_tools(id) ON DELETE CASCADE;


--
-- Name: type_availability_policy_attachment FK_674705e4c8a3d3eb0736f8e8eee; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_availability_policy_attachment
    ADD CONSTRAINT "FK_674705e4c8a3d3eb0736f8e8eee" FOREIGN KEY ("policyId") REFERENCES public.type_availability_policy(id) ON DELETE RESTRICT;


--
-- Name: agent_credential_dependency FK_6a6948884969cb4204a1975578b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_credential_dependency
    ADD CONSTRAINT "FK_6a6948884969cb4204a1975578b" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: chat_hub_messages FK_6afb260449dd7a9b85355d4e0c9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_6afb260449dd7a9b85355d4e0c9" FOREIGN KEY ("executionId") REFERENCES public.execution_entity(id) ON DELETE SET NULL;


--
-- Name: agents_observation_locks FK_6b55089892e447c2f82e5ec60ed; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observation_locks
    ADD CONSTRAINT "FK_6b55089892e447c2f82e5ec60ed" FOREIGN KEY ("observationScopeId") REFERENCES public.agents_threads(id) ON DELETE CASCADE;


--
-- Name: activity_event FK_6bf94d5542661d2e1b9e0c41436; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_event
    ADD CONSTRAINT "FK_6bf94d5542661d2e1b9e0c41436" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: insights_raw FK_6e2e33741adef2a7c5d66befa4e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.insights_raw
    ADD CONSTRAINT "FK_6e2e33741adef2a7c5d66befa4e" FOREIGN KEY ("metaId") REFERENCES public.insights_metadata("metaId") ON DELETE CASCADE;


--
-- Name: workflow_publish_history FK_6eab5bd9eedabe9c54bd879fc40; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publish_history
    ADD CONSTRAINT "FK_6eab5bd9eedabe9c54bd879fc40" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: dynamic_credential_user_entry FK_6edec973a6450990977bb854c38; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_user_entry
    ADD CONSTRAINT "FK_6edec973a6450990977bb854c38" FOREIGN KEY ("resolverId") REFERENCES public.dynamic_credential_resolver(id) ON DELETE CASCADE;


--
-- Name: project_pool_settings FK_6f5617b5fb0db43f92e39f5b626; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_pool_settings
    ADD CONSTRAINT "FK_6f5617b5fb0db43f92e39f5b626" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: oauth_access_tokens FK_7234a36d8e49a1fa85095328845; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_access_tokens
    ADD CONSTRAINT "FK_7234a36d8e49a1fa85095328845" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: type_availability_policy_scope FK_73c152c542cea477208c3106193; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_availability_policy_scope
    ADD CONSTRAINT "FK_73c152c542cea477208c3106193" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: installed_nodes FK_73f857fc5dce682cef8a99c11dbddbc969618951; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.installed_nodes
    ADD CONSTRAINT "FK_73f857fc5dce682cef8a99c11dbddbc969618951" FOREIGN KEY (package) REFERENCES public.installed_packages("packageName") ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: oauth_access_tokens FK_78b26968132b7e5e45b75876481; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_access_tokens
    ADD CONSTRAINT "FK_78b26968132b7e5e45b75876481" FOREIGN KEY ("clientId") REFERENCES public.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: workflow_builder_session FK_7983c618db48f47bf5a4cc1e1e4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_builder_session
    ADD CONSTRAINT "FK_7983c618db48f47bf5a4cc1e1e4" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: agent_channel_status FK_7a723e6aad04d88057dea6a21f4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_channel_status
    ADD CONSTRAINT "FK_7a723e6aad04d88057dea6a21f4" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: workflow_publication_retry_state FK_7b73bc41b329a0d7ad736f79bb2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publication_retry_state
    ADD CONSTRAINT "FK_7b73bc41b329a0d7ad736f79bb2" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: chat_hub_sessions FK_7bc13b4c7e6afbfaf9be326c189; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_sessions
    ADD CONSTRAINT "FK_7bc13b4c7e6afbfaf9be326c189" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE SET NULL;


--
-- Name: folder FK_804ea52f6729e3940498bd54d78; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folder
    ADD CONSTRAINT "FK_804ea52f6729e3940498bd54d78" FOREIGN KEY ("parentFolderId") REFERENCES public.folder(id) ON DELETE CASCADE;


--
-- Name: shared_credentials FK_812c2852270da1247756e77f5a4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shared_credentials
    ADD CONSTRAINT "FK_812c2852270da1247756e77f5a4" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request_reviewers FK_81d0a2584aa4e8e5e0d6aa68f32; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_reviewers
    ADD CONSTRAINT "FK_81d0a2584aa4e8e5e0d6aa68f32" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: ai_builder_temporary_workflow FK_85a87a1ba0f61999fe11dc56325; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_builder_temporary_workflow
    ADD CONSTRAINT "FK_85a87a1ba0f61999fe11dc56325" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_sources FK_87640d646b020c3be8e16cd0fa6; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_sources
    ADD CONSTRAINT "FK_87640d646b020c3be8e16cd0fa6" FOREIGN KEY ("candidateId") REFERENCES public.agents_memory_entry_candidates(id) ON DELETE CASCADE;


--
-- Name: agent_history FK_8771675f44c58fb40e0feb9ee35; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_history
    ADD CONSTRAINT "FK_8771675f44c58fb40e0feb9ee35" FOREIGN KEY ("publishedById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: agents_observation_cursors FK_87aa187d27ea67eafd164905154; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observation_cursors
    ADD CONSTRAINT "FK_87aa187d27ea67eafd164905154" FOREIGN KEY ("observationScopeId") REFERENCES public.agents_threads(id) ON DELETE CASCADE;


--
-- Name: agent_history FK_87cd5a8da20304b089ea2f83fec; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_history
    ADD CONSTRAINT "FK_87cd5a8da20304b089ea2f83fec" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: migration_finding FK_88d7006b4ae5e8fd891189886be; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migration_finding
    ADD CONSTRAINT "FK_88d7006b4ae5e8fd891189886be" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_mcp_registry_connections FK_8b42c08a531d76410980c639a5b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_mcp_registry_connections
    ADD CONSTRAINT "FK_8b42c08a531d76410980c639a5b" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: instance_ai_iteration_logs FK_8bfcc6c51fd3d69b1eae8aebd49; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_iteration_logs
    ADD CONSTRAINT "FK_8bfcc6c51fd3d69b1eae8aebd49" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: trusted_key FK_8c2938d746943dd8f608d23c891; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trusted_key
    ADD CONSTRAINT "FK_8c2938d746943dd8f608d23c891" FOREIGN KEY ("sourceId") REFERENCES public.trusted_key_source(id) ON DELETE CASCADE;


--
-- Name: test_case_execution FK_8e4b4774db42f1e6dda3452b2af; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_case_execution
    ADD CONSTRAINT "FK_8e4b4774db42f1e6dda3452b2af" FOREIGN KEY ("testRunId") REFERENCES public.test_run(id) ON DELETE CASCADE;


--
-- Name: instance_ai_thread_grants FK_908202dbc0a9b52f669c11d730c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_thread_grants
    ADD CONSTRAINT "FK_908202dbc0a9b52f669c11d730c" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: data_table_column FK_930b6e8faaf88294cef23484160; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_table_column
    ADD CONSTRAINT "FK_930b6e8faaf88294cef23484160" FOREIGN KEY ("dataTableId") REFERENCES public.data_table(id) ON DELETE CASCADE;


--
-- Name: agents FK_940597dfe9753375309ce6aeea0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents
    ADD CONSTRAINT "FK_940597dfe9753375309ce6aeea0" FOREIGN KEY ("activeVersionId") REFERENCES public.agent_history("versionId") ON DELETE SET NULL;


--
-- Name: dynamic_credential_user_entry FK_945ba70b342a066d1306b12ccd2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_user_entry
    ADD CONSTRAINT "FK_945ba70b342a066d1306b12ccd2" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE CASCADE;


--
-- Name: folder_tag FK_94a60854e06f2897b2e0d39edba; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folder_tag
    ADD CONSTRAINT "FK_94a60854e06f2897b2e0d39edba" FOREIGN KEY ("folderId") REFERENCES public.folder(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_locks FK_9594c0983cfee1c8ff49b05848b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_locks
    ADD CONSTRAINT "FK_9594c0983cfee1c8ff49b05848b" FOREIGN KEY ("resourceId") REFERENCES public.agents_resources(id) ON DELETE CASCADE;


--
-- Name: execution_annotations FK_97f863fa83c4786f19565084960; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_annotations
    ADD CONSTRAINT "FK_97f863fa83c4786f19565084960" FOREIGN KEY ("executionId") REFERENCES public.execution_entity(id) ON DELETE CASCADE;


--
-- Name: chat_hub_agents FK_9c61ad497dcbae499c96a6a78ba; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_agents
    ADD CONSTRAINT "FK_9c61ad497dcbae499c96a6a78ba" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE SET NULL;


--
-- Name: agent_eval_rating FK_9cadae6591c64498f1b58a2cef3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_rating
    ADD CONSTRAINT "FK_9cadae6591c64498f1b58a2cef3" FOREIGN KEY ("resultId") REFERENCES public.agent_eval_result(id) ON DELETE CASCADE;


--
-- Name: workflow_review_activity_comment FK_9cfac4b106553d0930a1962bea0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_activity_comment
    ADD CONSTRAINT "FK_9cfac4b106553d0930a1962bea0" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: agent_eval_dataset FK_9d3a6fd750f7746de453cf4d5ed; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_dataset
    ADD CONSTRAINT "FK_9d3a6fd750f7746de453cf4d5ed" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: chat_hub_sessions FK_9f9293d9f552496c40e0d1a8f80; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_sessions
    ADD CONSTRAINT "FK_9f9293d9f552496c40e0d1a8f80" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE SET NULL;


--
-- Name: agent_workflow_dependency FK_a2694df196a66064edbdbe38b94; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_workflow_dependency
    ADD CONSTRAINT "FK_a2694df196a66064edbdbe38b94" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: agents FK_a30d560207c4071d98aa03c179c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents
    ADD CONSTRAINT "FK_a30d560207c4071d98aa03c179c" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: execution_annotation_tags FK_a3697779b366e131b2bbdae2976; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_annotation_tags
    ADD CONSTRAINT "FK_a3697779b366e131b2bbdae2976" FOREIGN KEY ("tagId") REFERENCES public.annotation_tag_entity(id) ON DELETE CASCADE;


--
-- Name: dynamic_credential_user_entry FK_a36dc616fabc3f736bb82410a22; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_user_entry
    ADD CONSTRAINT "FK_a36dc616fabc3f736bb82410a22" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: shared_workflow FK_a45ea5f27bcfdc21af9b4188560; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shared_workflow
    ADD CONSTRAINT "FK_a45ea5f27bcfdc21af9b4188560" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: evaluation_collection FK_a48ce930c3bc7604894b8f0eaad; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_collection
    ADD CONSTRAINT "FK_a48ce930c3bc7604894b8f0eaad" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: workflow_dependency FK_a4ff2d9b9628ea988fa9e7d0bf8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_dependency
    ADD CONSTRAINT "FK_a4ff2d9b9628ea988fa9e7d0bf8" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: oauth_user_consents FK_a651acea2f6c97f8c4514935486; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_user_consents
    ADD CONSTRAINT "FK_a651acea2f6c97f8c4514935486" FOREIGN KEY ("clientId") REFERENCES public.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_refresh_tokens FK_a699f3ed9fd0c1b19bc2608ac53; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_refresh_tokens
    ADD CONSTRAINT "FK_a699f3ed9fd0c1b19bc2608ac53" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: dynamic_credential_entry FK_a6d1dd080958304a47a02952aab; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_entry
    ADD CONSTRAINT "FK_a6d1dd080958304a47a02952aab" FOREIGN KEY (credential_id) REFERENCES public.credentials_entity(id) ON DELETE CASCADE;


--
-- Name: agent_message_queue FK_a74f9154a59430986112d70cb16; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_message_queue
    ADD CONSTRAINT "FK_a74f9154a59430986112d70cb16" FOREIGN KEY ("threadId") REFERENCES public.agent_execution_threads(id) ON DELETE CASCADE;


--
-- Name: instance_ai_observations FK_a80e0ee839a2f10ba4b86e19998; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observations
    ADD CONSTRAINT "FK_a80e0ee839a2f10ba4b86e19998" FOREIGN KEY ("supersededBy") REFERENCES public.instance_ai_observations(id);


--
-- Name: folder FK_a8260b0b36939c6247f385b8221; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folder
    ADD CONSTRAINT "FK_a8260b0b36939c6247f385b8221" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request_authors FK_a9c79ab0c352aa0496c39ea56a4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_authors
    ADD CONSTRAINT "FK_a9c79ab0c352aa0496c39ea56a4" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: oauth_authorization_codes FK_aa8d3560484944c19bdf79ffa16; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_authorization_codes
    ADD CONSTRAINT "FK_aa8d3560484944c19bdf79ffa16" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_candidates FK_ac7ada75df7cc8ced228921d5a9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_candidates
    ADD CONSTRAINT "FK_ac7ada75df7cc8ced228921d5a9" FOREIGN KEY ("threadId") REFERENCES public.agents_threads(id) ON DELETE CASCADE;


--
-- Name: agent_files FK_aca4514cb500494b64356c2e164; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_files
    ADD CONSTRAINT "FK_aca4514cb500494b64356c2e164" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: chat_hub_messages FK_acf8926098f063cdbbad8497fd1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_acf8926098f063cdbbad8497fd1" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE SET NULL;


--
-- Name: agent_execution FK_add2432fb6034cc18b6af299dce; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution
    ADD CONSTRAINT "FK_add2432fb6034cc18b6af299dce" FOREIGN KEY ("threadId") REFERENCES public.agent_execution_threads(id) ON DELETE CASCADE;


--
-- Name: ai_preference FK_aeb2ce3354b55bd61c8d7e17169; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_preference
    ADD CONSTRAINT "FK_aeb2ce3354b55bd61c8d7e17169" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: agent_execution_threads FK_agent_execution_threads_owner; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_threads
    ADD CONSTRAINT "FK_agent_execution_threads_owner" FOREIGN KEY ("ownerId") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: oauth_refresh_tokens FK_b388696ce4d8be7ffbe8d3e4b69; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.oauth_refresh_tokens
    ADD CONSTRAINT "FK_b388696ce4d8be7ffbe8d3e4b69" FOREIGN KEY ("clientId") REFERENCES public.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_candidates FK_b3d0f5fe54565580bc1f5febb6e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_candidates
    ADD CONSTRAINT "FK_b3d0f5fe54565580bc1f5febb6e" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: workflow_publish_history FK_b4cfbc7556d07f36ca177f5e473; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publish_history
    ADD CONSTRAINT "FK_b4cfbc7556d07f36ca177f5e473" FOREIGN KEY ("versionId") REFERENCES public.workflow_history("versionId") ON DELETE SET NULL;


--
-- Name: agent_task_run_lock FK_b57a2862ae869aab24e54cefd48; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_task_run_lock
    ADD CONSTRAINT "FK_b57a2862ae869aab24e54cefd48" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: workflow_publication_trigger_status FK_b7b496d8d1a21158c65f475cd88; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publication_trigger_status
    ADD CONSTRAINT "FK_b7b496d8d1a21158c65f475cd88" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: chat_hub_tools FK_b8030b47af9213f1fd15450fb7f; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_tools
    ADD CONSTRAINT "FK_b8030b47af9213f1fd15450fb7f" FOREIGN KEY ("ownerId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request_reviewers FK_ba29e1cc5cdba43ce7b810b3ddd; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_reviewers
    ADD CONSTRAINT "FK_ba29e1cc5cdba43ce7b810b3ddd" FOREIGN KEY ("workflowReviewRequestId") REFERENCES public.workflow_review_request(id) ON DELETE CASCADE;


--
-- Name: instance_ai_pending_confirmations FK_ba67ee8dc311830a2eea89b6e96; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_pending_confirmations
    ADD CONSTRAINT "FK_ba67ee8dc311830a2eea89b6e96" FOREIGN KEY ("threadId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: role_mapping_rule FK_bb66e404c35996b0d6946177501; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_mapping_rule
    ADD CONSTRAINT "FK_bb66e404c35996b0d6946177501" FOREIGN KEY (role) REFERENCES public.role(slug) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: project_secrets_provider_access FK_bd264b81209355b543878deedb1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_secrets_provider_access
    ADD CONSTRAINT "FK_bd264b81209355b543878deedb1" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: agent_execution_message_links FK_be7d0a2fd1360c9fa09baf84f60; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_message_links
    ADD CONSTRAINT "FK_be7d0a2fd1360c9fa09baf84f60" FOREIGN KEY ("messageId") REFERENCES public.agents_messages(id) ON DELETE CASCADE;


--
-- Name: workflow_publish_history FK_c01316f8c2d7101ec4fa9809267; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publish_history
    ADD CONSTRAINT "FK_c01316f8c2d7101ec4fa9809267" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: execution_annotation_tags FK_c1519757391996eb06064f0e7c8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_annotation_tags
    ADD CONSTRAINT "FK_c1519757391996eb06064f0e7c8" FOREIGN KEY ("annotationId") REFERENCES public.execution_annotations(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request FK_c218d1df94adc3b169dee3cc06c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request
    ADD CONSTRAINT "FK_c218d1df94adc3b169dee3cc06c" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request_authors FK_c255ae5087010c1ab73ac8684af; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_authors
    ADD CONSTRAINT "FK_c255ae5087010c1ab73ac8684af" FOREIGN KEY ("workflowReviewRequestId") REFERENCES public.workflow_review_request(id) ON DELETE CASCADE;


--
-- Name: data_table FK_c2a794257dee48af7c9abf681de; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_table
    ADD CONSTRAINT "FK_c2a794257dee48af7c9abf681de" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: agents_memory_entry_sources FK_c38e8a57a36b880e39a52ada2e8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_sources
    ADD CONSTRAINT "FK_c38e8a57a36b880e39a52ada2e8" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: project_relation FK_c6b99592dc96b0d836d7a21db91; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_relation
    ADD CONSTRAINT "FK_c6b99592dc96b0d836d7a21db91" FOREIGN KEY (role) REFERENCES public.role(slug);


--
-- Name: agents_memory_entry_sources FK_cb7c15d22fd068a0806aa57fc03; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_sources
    ADD CONSTRAINT "FK_cb7c15d22fd068a0806aa57fc03" FOREIGN KEY ("observationId") REFERENCES public.agents_observations(id) ON DELETE CASCADE;


--
-- Name: chat_hub_messages FK_chat_hub_messages_agentId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_chat_hub_messages_agentId" FOREIGN KEY ("agentId") REFERENCES public.chat_hub_agents(id) ON DELETE SET NULL;


--
-- Name: chat_hub_sessions FK_chat_hub_sessions_agentId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_sessions
    ADD CONSTRAINT "FK_chat_hub_sessions_agentId" FOREIGN KEY ("agentId") REFERENCES public.chat_hub_agents(id) ON DELETE SET NULL;


--
-- Name: agents_observations FK_d206432be97b7ed88d187479b1b; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_observations
    ADD CONSTRAINT "FK_d206432be97b7ed88d187479b1b" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: agent_background_job FK_d46c6f00730c2ef8bcb6ee24b67; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_background_job
    ADD CONSTRAINT "FK_d46c6f00730c2ef8bcb6ee24b67" FOREIGN KEY ("parentAgentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request FK_d53ef208e6055f328dd7b897e51; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request
    ADD CONSTRAINT "FK_d53ef208e6055f328dd7b897e51" FOREIGN KEY ("closedById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: instance_ai_observations FK_d54fc84a6c8ac91b5e0db0378a4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observations
    ADD CONSTRAINT "FK_d54fc84a6c8ac91b5e0db0378a4" FOREIGN KEY ("observationScopeId") REFERENCES public.instance_ai_threads(id) ON DELETE CASCADE;


--
-- Name: dynamic_credential_entry FK_d61a12235d268a49af6a3c09c13; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dynamic_credential_entry
    ADD CONSTRAINT "FK_d61a12235d268a49af6a3c09c13" FOREIGN KEY (resolver_id) REFERENCES public.dynamic_credential_resolver(id) ON DELETE CASCADE;


--
-- Name: evaluation_collection FK_d634a0c93fd7de68a87eab951b2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_collection
    ADD CONSTRAINT "FK_d634a0c93fd7de68a87eab951b2" FOREIGN KEY ("evaluationConfigId") REFERENCES public.evaluation_config(id) ON DELETE CASCADE;


--
-- Name: test_run FK_d6870d3b6e4c185d33926f423c8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_run
    ADD CONSTRAINT "FK_d6870d3b6e4c185d33926f423c8" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: shared_workflow FK_daa206a04983d47d0a9c34649ce; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shared_workflow
    ADD CONSTRAINT "FK_daa206a04983d47d0a9c34649ce" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_observations FK_daef2195a4a846eb70eed15e039; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_observations
    ADD CONSTRAINT "FK_daef2195a4a846eb70eed15e039" FOREIGN KEY ("parentId") REFERENCES public.instance_ai_observations(id);


--
-- Name: folder_tag FK_dc88164176283de80af47621746; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folder_tag
    ADD CONSTRAINT "FK_dc88164176283de80af47621746" FOREIGN KEY ("tagId") REFERENCES public.tag_entity(id) ON DELETE CASCADE;


--
-- Name: role_mapping_rule_project FK_dd7ce4dfa09e95b36a626bd9de3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_mapping_rule_project
    ADD CONSTRAINT "FK_dd7ce4dfa09e95b36a626bd9de3" FOREIGN KEY ("roleMappingRuleId") REFERENCES public.role_mapping_rule(id) ON DELETE CASCADE;


--
-- Name: workflow_published_version FK_df3428a541b802d6a63ac56e330; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_published_version
    ADD CONSTRAINT "FK_df3428a541b802d6a63ac56e330" FOREIGN KEY ("publishedVersionId") REFERENCES public.workflow_history("versionId") ON DELETE RESTRICT;


--
-- Name: instance_ai_pending_confirmations FK_df5fd25c8bbfd2b042602600d8e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_pending_confirmations
    ADD CONSTRAINT "FK_df5fd25c8bbfd2b042602600d8e" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: agent_eval_rating FK_e06a7408573a3e152e673977d2c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_rating
    ADD CONSTRAINT "FK_e06a7408573a3e152e673977d2c" FOREIGN KEY ("ratedById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: user_api_keys FK_e131705cbbc8fb589889b02d457; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_api_keys
    ADD CONSTRAINT "FK_e131705cbbc8fb589889b02d457" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: chat_hub_messages FK_e22538eb50a71a17954cd7e076c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_e22538eb50a71a17954cd7e076c" FOREIGN KEY ("sessionId") REFERENCES public.chat_hub_sessions(id) ON DELETE CASCADE;


--
-- Name: workflow_review_request_workflow FK_e44b652e6dc99ef1364a2d85504; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_workflow
    ADD CONSTRAINT "FK_e44b652e6dc99ef1364a2d85504" FOREIGN KEY ("workflowReviewRequestId") REFERENCES public.workflow_review_request(id) ON DELETE CASCADE;


--
-- Name: test_case_execution FK_e48965fac35d0f5b9e7f51d8c44; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_case_execution
    ADD CONSTRAINT "FK_e48965fac35d0f5b9e7f51d8c44" FOREIGN KEY ("executionId") REFERENCES public.execution_entity(id) ON DELETE SET NULL;


--
-- Name: agent_workflow_dependency FK_e5511a5e9eab71b7e516bdc04e9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_workflow_dependency
    ADD CONSTRAINT "FK_e5511a5e9eab71b7e516bdc04e9" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: chat_hub_messages FK_e5d1fa722c5a8d38ac204746662; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_messages
    ADD CONSTRAINT "FK_e5d1fa722c5a8d38ac204746662" FOREIGN KEY ("previousMessageId") REFERENCES public.chat_hub_messages(id) ON DELETE CASCADE;


--
-- Name: chat_hub_session_tools FK_e649bf1295f4ed8d4299ed290f9; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_session_tools
    ADD CONSTRAINT "FK_e649bf1295f4ed8d4299ed290f9" FOREIGN KEY ("sessionId") REFERENCES public.chat_hub_sessions(id) ON DELETE CASCADE;


--
-- Name: agent_execution_message_links FK_e78f470a036d01f9e395d53bb59; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_message_links
    ADD CONSTRAINT "FK_e78f470a036d01f9e395d53bb59" FOREIGN KEY ("executionId") REFERENCES public.agent_execution(id) ON DELETE CASCADE;


--
-- Name: agent_chat_subscriptions FK_e79153bd179c011e779d5016796; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_chat_subscriptions
    ADD CONSTRAINT "FK_e79153bd179c011e779d5016796" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: ai_preference FK_e9059770c01bfda6062d78d9f8e; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_preference
    ADD CONSTRAINT "FK_e9059770c01bfda6062d78d9f8e" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: chat_hub_sessions FK_e9ecf8ede7d989fcd18790fe36a; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_hub_sessions
    ADD CONSTRAINT "FK_e9ecf8ede7d989fcd18790fe36a" FOREIGN KEY ("ownerId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: user FK_eaea92ee7bfb9c1b6cd01505d56; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT "FK_eaea92ee7bfb9c1b6cd01505d56" FOREIGN KEY ("roleSlug") REFERENCES public.role(slug);


--
-- Name: agent_eval_dataset FK_eda9e5fa5558d3f16bc2f6c21b6; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_eval_dataset
    ADD CONSTRAINT "FK_eda9e5fa5558d3f16bc2f6c21b6" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: workflow_publication_trigger_status FK_ef1994db9d0ac1b6a5c89b5f729; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_publication_trigger_status
    ADD CONSTRAINT "FK_ef1994db9d0ac1b6a5c89b5f729" FOREIGN KEY ("versionId") REFERENCES public.workflow_history("versionId") ON DELETE CASCADE;


--
-- Name: agent_execution_threads FK_f00b52d74fe11838e1fe086deea; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_execution_threads
    ADD CONSTRAINT "FK_f00b52d74fe11838e1fe086deea" FOREIGN KEY ("taskVersionId") REFERENCES public.agent_history("versionId") ON DELETE SET NULL;


--
-- Name: agents_memory_entry_candidates FK_f1857f6716aa258393dd6f33243; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agents_memory_entry_candidates
    ADD CONSTRAINT "FK_f1857f6716aa258393dd6f33243" FOREIGN KEY ("sourceMessageId") REFERENCES public.agents_messages(id) ON DELETE SET NULL;


--
-- Name: evaluation_collection FK_f4561f38b5a22a4f090d5cd3eae; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_collection
    ADD CONSTRAINT "FK_f4561f38b5a22a4f090d5cd3eae" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: agent_task_definition FK_f45d0535a2ed59b6c2dd6da98a0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_task_definition
    ADD CONSTRAINT "FK_f45d0535a2ed59b6c2dd6da98a0" FOREIGN KEY ("agentId") REFERENCES public.agents(id) ON DELETE CASCADE;


--
-- Name: workflow_review_activity FK_fcf78b037a72fc7aa01ab237e08; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_activity
    ADD CONSTRAINT "FK_fcf78b037a72fc7aa01ab237e08" FOREIGN KEY ("createdById") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- Name: evaluation_config FK_fd7542bb123074760285dc1bbf3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation_config
    ADD CONSTRAINT "FK_fd7542bb123074760285dc1bbf3" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: agent_credential_dependency FK_fec7ee37062350d6a4a2979327d; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.agent_credential_dependency
    ADD CONSTRAINT "FK_fec7ee37062350d6a4a2979327d" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE CASCADE;


--
-- Name: instance_ai_threads FK_instance_ai_threads_projectId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_ai_threads
    ADD CONSTRAINT "FK_instance_ai_threads_projectId" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: instance_credential_assignment FK_instance_credential_assignment_credential; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instance_credential_assignment
    ADD CONSTRAINT "FK_instance_credential_assignment_credential" FOREIGN KEY ("credentialId") REFERENCES public.credentials_entity(id) ON DELETE RESTRICT;


--
-- Name: poller_state FK_poller_state_workflowId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.poller_state
    ADD CONSTRAINT "FK_poller_state_workflowId" FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: promotion_config FK_promotion_config_connectionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_config
    ADD CONSTRAINT "FK_promotion_config_connectionId" FOREIGN KEY ("connectionId") REFERENCES public.promotion_connection(id) ON DELETE CASCADE;


--
-- Name: promotion_connection_project FK_promotion_connection_project_connectionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_connection_project
    ADD CONSTRAINT "FK_promotion_connection_project_connectionId" FOREIGN KEY ("connectionId") REFERENCES public.promotion_connection(id) ON DELETE CASCADE;


--
-- Name: promotion_connection_project FK_promotion_connection_project_projectId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_connection_project
    ADD CONSTRAINT "FK_promotion_connection_project_projectId" FOREIGN KEY ("projectId") REFERENCES public.project(id) ON DELETE CASCADE;


--
-- Name: promotion_connection FK_promotion_connection_providerId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotion_connection
    ADD CONSTRAINT "FK_promotion_connection_providerId" FOREIGN KEY ("providerId") REFERENCES public.promotion_provider(id) ON DELETE RESTRICT;


--
-- Name: role_scope FK_role; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_scope
    ADD CONSTRAINT "FK_role" FOREIGN KEY ("roleSlug") REFERENCES public.role(slug) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: scheduled_task FK_scheduled_task_jobId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scheduled_task
    ADD CONSTRAINT "FK_scheduled_task_jobId" FOREIGN KEY ("jobId") REFERENCES public.scheduled_job(id) ON DELETE CASCADE;


--
-- Name: role_scope FK_scope; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_scope
    ADD CONSTRAINT "FK_scope" FOREIGN KEY ("scopeSlug") REFERENCES public.scope(slug) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: test_run FK_test_run_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_run
    ADD CONSTRAINT "FK_test_run_collection_id" FOREIGN KEY ("collectionId") REFERENCES public.evaluation_collection(id) ON DELETE SET NULL;


--
-- Name: test_run FK_test_run_evaluation_config_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_run
    ADD CONSTRAINT "FK_test_run_evaluation_config_id" FOREIGN KEY ("evaluationConfigId") REFERENCES public.evaluation_config(id) ON DELETE SET NULL;


--
-- Name: workflow_review_request_workflow FK_workflow_review_request_workflow_baselineVersionId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_review_request_workflow
    ADD CONSTRAINT "FK_workflow_review_request_workflow_baselineVersionId" FOREIGN KEY ("baselineVersionId") REFERENCES public.workflow_history("versionId") ON DELETE SET NULL;


--
-- Name: auth_identity auth_identity_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_identity
    ADD CONSTRAINT "auth_identity_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."user"(id);


--
-- Name: credentials_entity credentials_entity_resolverId_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.credentials_entity
    ADD CONSTRAINT "credentials_entity_resolverId_foreign" FOREIGN KEY ("resolverId") REFERENCES public.dynamic_credential_resolver(id) ON DELETE SET NULL;


--
-- Name: execution_data execution_data_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_data
    ADD CONSTRAINT execution_data_fk FOREIGN KEY ("executionId") REFERENCES public.execution_entity(id) ON DELETE CASCADE;


--
-- Name: execution_entity fk_execution_entity_workflow_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.execution_entity
    ADD CONSTRAINT fk_execution_entity_workflow_id FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: webhook_entity fk_webhook_entity_workflow_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.webhook_entity
    ADD CONSTRAINT fk_webhook_entity_workflow_id FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: workflow_entity fk_workflow_parent_folder; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflow_entity
    ADD CONSTRAINT fk_workflow_parent_folder FOREIGN KEY ("parentFolderId") REFERENCES public.folder(id) ON DELETE CASCADE;


--
-- Name: workflows_tags fk_workflows_tags_tag_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflows_tags
    ADD CONSTRAINT fk_workflows_tags_tag_id FOREIGN KEY ("tagId") REFERENCES public.tag_entity(id) ON DELETE CASCADE;


--
-- Name: workflows_tags fk_workflows_tags_workflow_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workflows_tags
    ADD CONSTRAINT fk_workflows_tags_workflow_id FOREIGN KEY ("workflowId") REFERENCES public.workflow_entity(id) ON DELETE CASCADE;


--
-- Name: project projects_creatorId_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project
    ADD CONSTRAINT "projects_creatorId_foreign" FOREIGN KEY ("creatorId") REFERENCES public."user"(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict heeHF4DuxvBcaogB6hpof4mIvobR1mKGMvqrnNVAUgO0lcbEUaBjXTZvQZWo5rr

