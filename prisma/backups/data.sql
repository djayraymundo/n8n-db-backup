SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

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

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag") FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: annotation_tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."annotation_tag_entity" ("id", "name", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role" ("slug", "displayName", "description", "roleType", "systemRole") FROM stdin;
global:owner	Owner	Owner	global	t
global:admin	Admin	Admin	global	t
global:member	Member	Member	global	t
project:admin	Project Admin	Project Admin	project	t
project:personalOwner	Project Owner	Project Owner	project	t
project:editor	Project Editor	Project Editor	project	t
project:viewer	Project Viewer	Project Viewer	project	t
credential:owner	Credential Owner	Credential Owner	credential	t
credential:user	Credential User	Credential User	credential	t
workflow:owner	Workflow Owner	Workflow Owner	workflow	t
workflow:editor	Workflow Editor	Workflow Editor	workflow	t
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user" ("id", "email", "firstName", "lastName", "password", "personalizationAnswers", "createdAt", "updatedAt", "settings", "disabled", "mfaEnabled", "mfaSecret", "mfaRecoveryCodes", "role", "lastActiveAt", "roleSlug") FROM stdin;
b3a11bb1-2ff5-4ff6-8784-ba8a26d0e8ec	djay.raymundo@gmail.com	DJ	Raymundo	$2a$10$9CinutzJVRSGTkGctLzqGeVNHdEUskfKtEQf1aHF20RJCsi8eMeFu	{"version":"v4","personalization_survey_submitted_at":"2025-08-27T21:06:08.374Z","personalization_survey_n8n_version":"1.108.2","automationGoalDevops":["ci-cd","data-syncing","reporting"],"companySize":"personalUser","companyType":"education","role":"it","reportedSource":"youtube"}	2025-08-27 20:35:13.632+00	2025-08-27 21:06:09.637+00	{"userActivated": false}	f	f	\N	\N	global:owner	2025-08-27	global:owner
\.


--
-- Data for Name: auth_identity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."auth_identity" ("userId", "providerId", "providerType", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: auth_provider_sync_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."auth_provider_sync_history" ("id", "providerType", "runMode", "status", "startedAt", "endedAt", "scanned", "created", "updated", "disabled", "error") FROM stdin;
\.


--
-- Data for Name: credentials_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."credentials_entity" ("name", "data", "type", "createdAt", "updatedAt", "id", "isManaged") FROM stdin;
Airtable Personal Access Token account	U2FsdGVkX1/3rH9qa1Vk2rFwpcWpzfXCgMC30WZ4Snhksp+XB3gTgs0RQDScjkZyP5WGLdcCkP/+43wEnexqeh61eBBDZYmEKNl71/iXLa7SGIQ7bgH9dnmHsMMEs9RpkJlOwjQgQWGcoANSukwxUyond+8zhwLJMVSa9Iq97bw=	airtableTokenApi	2025-08-27 21:32:20.678+00	2025-08-27 21:32:20.43+00	oeob51enikFCoWoS	f
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project" ("id", "name", "type", "createdAt", "updatedAt", "icon", "description") FROM stdin;
4qC0SGFgz4DF0yR7	DJ Raymundo <djay.raymundo@gmail.com>	personal	2025-08-27 20:37:23.281+00	2025-08-27 21:05:24.373+00	\N	\N
\.


--
-- Data for Name: data_store; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."data_store" ("id", "name", "projectId", "sizeBytes", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: data_store_column; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."data_store_column" ("id", "name", "type", "index", "dataStoreId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: event_destinations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."event_destinations" ("id", "destination", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: folder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."folder" ("id", "name", "parentFolderId", "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_entity" ("name", "active", "nodes", "connections", "createdAt", "updatedAt", "settings", "staticData", "pinData", "versionId", "triggerCount", "id", "meta", "parentFolderId", "isArchived") FROM stdin;
1st Test Trial	f	[{"parameters":{"rule":{"interval":[{}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.2,"position":[0,0],"id":"630d201c-6514-4062-a5cc-77997c7c607f","name":"Schedule Trigger"},{"parameters":{"operation":"create","base":{"__rl":true,"value":"app2cYOBTMmIPOIdo","mode":"list","cachedResultName":"AI Project Tracker","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo"},"table":{"__rl":true,"value":"tblNaK19lL1bJFE2H","mode":"list","cachedResultName":"Team Members","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo/tblNaK19lL1bJFE2H"},"columns":{"mappingMode":"defineBelow","value":{"Active":false,"Full Name":"Aia Lois","Email Address":"aialois@gmail.com","Role":"Data Scientist","Start Date":"="},"matchingColumns":[],"schema":[{"id":"Full Name","displayName":"Full Name","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Email Address","displayName":"Email Address","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Role","displayName":"Role","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"Project Manager","value":"Project Manager"},{"name":"AI Engineer","value":"AI Engineer"},{"name":"Data Scientist","value":"Data Scientist"},{"name":"QA Specialist","value":"QA Specialist"},{"name":"Business Analyst","value":"Business Analyst"},{"name":"Other","value":"Other"}],"readOnly":false,"removed":false},{"id":"Profile Photo","displayName":"Profile Photo","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Projects Assigned","displayName":"Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Milestones Assigned","displayName":"Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Start Date","displayName":"Start Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Active","displayName":"Active","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"boolean","readOnly":false,"removed":false},{"id":"Total Projects Assigned","displayName":"Total Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Total Milestones Assigned","displayName":"Total Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Upcoming Milestones","displayName":"Upcoming Milestones","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Current Project Statuses","displayName":"Current Project Statuses","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Overdue Milestones Count","displayName":"Overdue Milestones Count","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Milestone Completion Rate (%)","displayName":"Milestone Completion Rate (%)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Workload Summary (AI)","displayName":"Workload Summary (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Skill/Responsibility Suggestions (AI)","displayName":"Skill/Responsibility Suggestions (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.airtable","typeVersion":2.1,"position":[208,0],"id":"eed78023-0f5c-46bb-8ff3-a690a6f1c366","name":"Create a record","credentials":{"airtableTokenApi":{"id":"oeob51enikFCoWoS","name":"Airtable Personal Access Token account"}}}]	{"Schedule Trigger":{"main":[[{"node":"Create a record","type":"main","index":0}]]}}	2025-08-27 21:27:05.279+00	2025-08-27 21:41:26.339+00	{"executionOrder":"v1"}	\N	{}	1d90ed8f-50be-44ad-99b2-c73bc67dbf3a	0	MB9RkBgVcdCi2IPG	{"templateCredsSetupCompleted":true}	\N	f
\.


--
-- Data for Name: execution_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_entity" ("id", "finished", "mode", "retryOf", "retrySuccessId", "startedAt", "stoppedAt", "waitTill", "status", "workflowId", "deletedAt", "createdAt") FROM stdin;
1	t	manual	\N	\N	2025-08-27 21:27:11.139+00	2025-08-27 21:27:11.513+00	\N	success	MB9RkBgVcdCi2IPG	\N	2025-08-27 21:27:09.042+00
2	t	manual	\N	\N	2025-08-27 21:34:28.75+00	2025-08-27 21:34:29.974+00	\N	success	MB9RkBgVcdCi2IPG	\N	2025-08-27 21:34:27.929+00
\.


--
-- Data for Name: execution_annotations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_annotations" ("id", "executionId", "vote", "note", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_annotation_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_annotation_tags" ("annotationId", "tagId") FROM stdin;
\.


--
-- Data for Name: execution_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_data" ("executionId", "workflowData", "data") FROM stdin;
1	{"id":"MB9RkBgVcdCi2IPG","name":"My workflow","active":false,"nodes":[{"parameters":{"notice":"","rule":{"interval":[{"field":"days","daysInterval":1,"triggerAtHour":0,"triggerAtMinute":0}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.2,"position":[0,0],"id":"630d201c-6514-4062-a5cc-77997c7c607f","name":"Schedule Trigger"}],"connections":{},"settings":{"executionOrder":"v1"},"pinData":{}}	[{"startData":"1","resultData":"2","executionData":"3"},{"destinationNode":"4","runNodeFilter":"5"},{"runData":"6","pinData":"7","lastNodeExecuted":"4"},{"contextData":"8","nodeExecutionStack":"9","metadata":"10","waitingExecution":"11","waitingExecutionSource":"12"},"Schedule Trigger",["4"],{"Schedule Trigger":"13"},{},{},[],{},{},{},["14"],{"startTime":1756330031472,"executionIndex":0,"source":"15","hints":"16","executionTime":40,"executionStatus":"17","data":"18"},[],[],"success",{"main":"19"},["20"],["21"],{"json":"22","pairedItem":"23"},{"timestamp":"24","Readable date":"25","Readable time":"26","Day of week":"27","Year":"28","Month":"29","Day of month":"30","Hour":"31","Minute":"30","Second":"32","Timezone":"33"},{"item":0},"2025-08-27T17:27:11.478-04:00","August 27th 2025, 5:27:11 pm","5:27:11 pm","Wednesday","2025","August","27","17","11","America/New_York (UTC-04:00)"]
2	{"id":"MB9RkBgVcdCi2IPG","name":"My workflow","active":false,"nodes":[{"parameters":{"notice":"","rule":{"interval":[{"field":"days","daysInterval":1,"triggerAtHour":0,"triggerAtMinute":0}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.2,"position":[0,0],"id":"630d201c-6514-4062-a5cc-77997c7c607f","name":"Schedule Trigger"},{"parameters":{"authentication":"airtableTokenApi","resource":"record","operation":"create","base":{"__rl":true,"value":"app2cYOBTMmIPOIdo","mode":"list","cachedResultName":"AI Project Tracker","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo"},"table":{"__rl":true,"value":"tblNaK19lL1bJFE2H","mode":"list","cachedResultName":"Team Members","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo/tblNaK19lL1bJFE2H"},"columns":{"mappingMode":"defineBelow","value":{"Active":false,"Full Name":"Aia Lois","Email Address":"aialois@gmail.com","Role":"Data Scientist"},"matchingColumns":[],"schema":[{"id":"Full Name","displayName":"Full Name","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Email Address","displayName":"Email Address","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Role","displayName":"Role","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"Project Manager","value":"Project Manager"},{"name":"AI Engineer","value":"AI Engineer"},{"name":"Data Scientist","value":"Data Scientist"},{"name":"QA Specialist","value":"QA Specialist"},{"name":"Business Analyst","value":"Business Analyst"},{"name":"Other","value":"Other"}],"readOnly":false,"removed":false},{"id":"Profile Photo","displayName":"Profile Photo","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Projects Assigned","displayName":"Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Milestones Assigned","displayName":"Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Start Date","displayName":"Start Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Active","displayName":"Active","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"boolean","readOnly":false,"removed":false},{"id":"Total Projects Assigned","displayName":"Total Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Total Milestones Assigned","displayName":"Total Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Upcoming Milestones","displayName":"Upcoming Milestones","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Current Project Statuses","displayName":"Current Project Statuses","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Overdue Milestones Count","displayName":"Overdue Milestones Count","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Milestone Completion Rate (%)","displayName":"Milestone Completion Rate (%)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Workload Summary (AI)","displayName":"Workload Summary (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Skill/Responsibility Suggestions (AI)","displayName":"Skill/Responsibility Suggestions (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.airtable","typeVersion":2.1,"position":[208,0],"id":"eed78023-0f5c-46bb-8ff3-a690a6f1c366","name":"Create a record","credentials":{"airtableTokenApi":{"id":"oeob51enikFCoWoS","name":"Airtable Personal Access Token account"}}}],"connections":{"Schedule Trigger":{"main":[[{"node":"Create a record","type":"main","index":0}]]}},"settings":{"executionOrder":"v1"},"pinData":{}}	[{"startData":"1","resultData":"2","executionData":"3"},{"destinationNode":"4","runNodeFilter":"5"},{"runData":"6","pinData":"7","lastNodeExecuted":"4"},{"contextData":"8","nodeExecutionStack":"9","metadata":"10","waitingExecution":"11","waitingExecutionSource":"12"},"Create a record",["13","4"],{"Schedule Trigger":"14","Create a record":"15"},{},{},[],{},{},{},"Schedule Trigger",["16"],["17"],{"startTime":1756330031472,"executionIndex":0,"source":"18","hints":"19","executionTime":40,"executionStatus":"20","data":"21"},{"startTime":1756330469079,"executionIndex":1,"source":"22","hints":"23","executionTime":894,"executionStatus":"20","data":"24"},[],[],"success",{"main":"25"},["26"],[],{"main":"27"},["28"],{"previousNode":"13","previousNodeOutput":0,"previousNodeRun":0},["29"],["30"],["31"],{"json":"32","pairedItem":"33"},{"json":"34","pairedItem":"35"},{"timestamp":"36","Readable date":"37","Readable time":"38","Day of week":"39","Year":"40","Month":"41","Day of month":"42","Hour":"43","Minute":"42","Second":"44","Timezone":"45"},{"item":0},{"id":"46","createdTime":"47","fields":"48"},{"item":0},"2025-08-27T17:27:11.478-04:00","August 27th 2025, 5:27:11 pm","5:27:11 pm","Wednesday","2025","August","27","17","11","America/New_York (UTC-04:00)","reczTfuefGL18VqJ4","2025-08-27T21:34:30.000Z",{"Full Name":"49","Email Address":"50","Role":"51","Total Projects Assigned":0,"Total Milestones Assigned":0,"Current Project Statuses":"52","Overdue Milestones Count":0,"Milestone Completion Rate (%)":0,"Workload Summary (AI)":"53","Skill/Responsibility Suggestions (AI)":"54"},"Aia Lois","aialois@gmail.com","Data Scientist",[],{"state":"55","errorType":"56","value":null,"isStale":false},{"state":"55","errorType":"56","value":null,"isStale":false},"error","emptyDependency"]
\.


--
-- Data for Name: execution_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_metadata" ("id", "executionId", "key", "value") FROM stdin;
\.


--
-- Data for Name: tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."tag_entity" ("name", "createdAt", "updatedAt", "id") FROM stdin;
\.


--
-- Data for Name: folder_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."folder_tag" ("folderId", "tagId") FROM stdin;
\.


--
-- Data for Name: insights_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_metadata" ("metaId", "workflowId", "projectId", "workflowName", "projectName") FROM stdin;
\.


--
-- Data for Name: insights_by_period; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_by_period" ("id", "metaId", "type", "value", "periodUnit", "periodStart") FROM stdin;
\.


--
-- Data for Name: insights_raw; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_raw" ("id", "metaId", "type", "value", "timestamp") FROM stdin;
\.


--
-- Data for Name: installed_packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."installed_packages" ("packageName", "installedVersion", "authorName", "authorEmail", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: installed_nodes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."installed_nodes" ("name", "type", "latestVersion", "package") FROM stdin;
\.


--
-- Data for Name: invalid_auth_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."invalid_auth_token" ("token", "expiresAt") FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."migrations" ("id", "timestamp", "name") FROM stdin;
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
94	1752669793000	AddInputsOutputsToTestCaseExecution1752669793000
95	1754475614601	CreateDataStoreTables1754475614601
\.


--
-- Data for Name: processed_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."processed_data" ("workflowId", "context", "createdAt", "updatedAt", "value") FROM stdin;
\.


--
-- Data for Name: project_relation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project_relation" ("projectId", "userId", "role", "createdAt", "updatedAt") FROM stdin;
4qC0SGFgz4DF0yR7	b3a11bb1-2ff5-4ff6-8784-ba8a26d0e8ec	project:personalOwner	2025-08-27 20:37:23.281+00	2025-08-27 20:37:23.281+00
\.


--
-- Data for Name: scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."scope" ("slug", "displayName", "description") FROM stdin;
annotationTag:create	Create Annotation Tag	Allows creating new annotation tags.
annotationTag:read	annotationTag:read	\N
annotationTag:update	annotationTag:update	\N
annotationTag:delete	annotationTag:delete	\N
annotationTag:list	annotationTag:list	\N
annotationTag:*	annotationTag:*	\N
auditLogs:manage	auditLogs:manage	\N
auditLogs:*	auditLogs:*	\N
banner:dismiss	banner:dismiss	\N
banner:*	banner:*	\N
community:register	community:register	\N
community:*	community:*	\N
communityPackage:install	communityPackage:install	\N
communityPackage:uninstall	communityPackage:uninstall	\N
communityPackage:update	communityPackage:update	\N
communityPackage:list	communityPackage:list	\N
communityPackage:manage	communityPackage:manage	\N
communityPackage:*	communityPackage:*	\N
credential:share	credential:share	\N
credential:move	credential:move	\N
credential:create	credential:create	\N
credential:read	credential:read	\N
credential:update	credential:update	\N
credential:delete	credential:delete	\N
credential:list	credential:list	\N
credential:*	credential:*	\N
externalSecretsProvider:sync	externalSecretsProvider:sync	\N
externalSecretsProvider:create	externalSecretsProvider:create	\N
externalSecretsProvider:read	externalSecretsProvider:read	\N
externalSecretsProvider:update	externalSecretsProvider:update	\N
externalSecretsProvider:delete	externalSecretsProvider:delete	\N
externalSecretsProvider:list	externalSecretsProvider:list	\N
externalSecretsProvider:*	externalSecretsProvider:*	\N
externalSecret:list	externalSecret:list	\N
externalSecret:use	externalSecret:use	\N
externalSecret:*	externalSecret:*	\N
eventBusDestination:test	eventBusDestination:test	\N
eventBusDestination:create	eventBusDestination:create	\N
eventBusDestination:read	eventBusDestination:read	\N
eventBusDestination:update	eventBusDestination:update	\N
eventBusDestination:delete	eventBusDestination:delete	\N
eventBusDestination:list	eventBusDestination:list	\N
eventBusDestination:*	eventBusDestination:*	\N
ldap:sync	ldap:sync	\N
ldap:manage	ldap:manage	\N
ldap:*	ldap:*	\N
license:manage	license:manage	\N
license:*	license:*	\N
logStreaming:manage	logStreaming:manage	\N
logStreaming:*	logStreaming:*	\N
orchestration:read	orchestration:read	\N
orchestration:list	orchestration:list	\N
orchestration:*	orchestration:*	\N
project:create	project:create	\N
project:read	project:read	\N
project:update	project:update	\N
project:delete	project:delete	\N
project:list	project:list	\N
project:*	project:*	\N
saml:manage	saml:manage	\N
saml:*	saml:*	\N
securityAudit:generate	securityAudit:generate	\N
securityAudit:*	securityAudit:*	\N
sourceControl:pull	sourceControl:pull	\N
sourceControl:push	sourceControl:push	\N
sourceControl:manage	sourceControl:manage	\N
sourceControl:*	sourceControl:*	\N
tag:create	tag:create	\N
tag:read	tag:read	\N
tag:update	tag:update	\N
tag:delete	tag:delete	\N
tag:list	tag:list	\N
tag:*	tag:*	\N
user:resetPassword	user:resetPassword	\N
user:changeRole	user:changeRole	\N
user:enforceMfa	user:enforceMfa	\N
user:create	user:create	\N
user:read	user:read	\N
user:update	user:update	\N
user:delete	user:delete	\N
user:list	user:list	\N
user:*	user:*	\N
variable:create	variable:create	\N
variable:read	variable:read	\N
variable:update	variable:update	\N
variable:delete	variable:delete	\N
variable:list	variable:list	\N
variable:*	variable:*	\N
workersView:manage	workersView:manage	\N
workersView:*	workersView:*	\N
workflow:share	workflow:share	\N
workflow:execute	workflow:execute	\N
workflow:move	workflow:move	\N
workflow:create	workflow:create	\N
workflow:read	workflow:read	\N
workflow:update	workflow:update	\N
workflow:delete	workflow:delete	\N
workflow:list	workflow:list	\N
workflow:*	workflow:*	\N
folder:create	folder:create	\N
folder:read	folder:read	\N
folder:update	folder:update	\N
folder:delete	folder:delete	\N
folder:list	folder:list	\N
folder:move	folder:move	\N
folder:*	folder:*	\N
insights:list	insights:list	\N
insights:*	insights:*	\N
oidc:manage	oidc:manage	\N
oidc:*	oidc:*	\N
dataStore:create	dataStore:create	\N
dataStore:read	dataStore:read	\N
dataStore:update	dataStore:update	\N
dataStore:delete	dataStore:delete	\N
dataStore:list	dataStore:list	\N
dataStore:readRow	dataStore:readRow	\N
dataStore:writeRow	dataStore:writeRow	\N
dataStore:listProject	dataStore:listProject	\N
dataStore:*	dataStore:*	\N
*	*	\N
\.


--
-- Data for Name: role_scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_scope" ("roleSlug", "scopeSlug") FROM stdin;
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
global:owner	credential:move
global:owner	credential:create
global:owner	credential:read
global:owner	credential:update
global:owner	credential:delete
global:owner	credential:list
global:owner	externalSecretsProvider:sync
global:owner	externalSecretsProvider:create
global:owner	externalSecretsProvider:read
global:owner	externalSecretsProvider:update
global:owner	externalSecretsProvider:delete
global:owner	externalSecretsProvider:list
global:owner	externalSecret:list
global:owner	externalSecret:use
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
global:owner	orchestration:read
global:owner	project:create
global:owner	project:read
global:owner	project:update
global:owner	project:delete
global:owner	project:list
global:owner	saml:manage
global:owner	securityAudit:generate
global:owner	sourceControl:pull
global:owner	sourceControl:push
global:owner	sourceControl:manage
global:owner	tag:create
global:owner	tag:read
global:owner	tag:update
global:owner	tag:delete
global:owner	tag:list
global:owner	user:resetPassword
global:owner	user:changeRole
global:owner	user:enforceMfa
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
global:owner	workersView:manage
global:owner	workflow:share
global:owner	workflow:execute
global:owner	workflow:move
global:owner	workflow:create
global:owner	workflow:read
global:owner	workflow:update
global:owner	workflow:delete
global:owner	workflow:list
global:owner	folder:move
global:owner	insights:list
global:owner	oidc:manage
global:owner	dataStore:list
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
global:admin	credential:move
global:admin	credential:create
global:admin	credential:read
global:admin	credential:update
global:admin	credential:delete
global:admin	credential:list
global:admin	externalSecretsProvider:sync
global:admin	externalSecretsProvider:create
global:admin	externalSecretsProvider:read
global:admin	externalSecretsProvider:update
global:admin	externalSecretsProvider:delete
global:admin	externalSecretsProvider:list
global:admin	externalSecret:list
global:admin	externalSecret:use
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
global:admin	orchestration:read
global:admin	project:create
global:admin	project:read
global:admin	project:update
global:admin	project:delete
global:admin	project:list
global:admin	saml:manage
global:admin	securityAudit:generate
global:admin	sourceControl:pull
global:admin	sourceControl:push
global:admin	sourceControl:manage
global:admin	tag:create
global:admin	tag:read
global:admin	tag:update
global:admin	tag:delete
global:admin	tag:list
global:admin	user:resetPassword
global:admin	user:changeRole
global:admin	user:enforceMfa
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
global:admin	workersView:manage
global:admin	workflow:share
global:admin	workflow:execute
global:admin	workflow:move
global:admin	workflow:create
global:admin	workflow:read
global:admin	workflow:update
global:admin	workflow:delete
global:admin	workflow:list
global:admin	folder:move
global:admin	insights:list
global:admin	oidc:manage
global:admin	dataStore:list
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
global:member	dataStore:list
project:admin	credential:share
project:admin	credential:move
project:admin	credential:create
project:admin	credential:read
project:admin	credential:update
project:admin	credential:delete
project:admin	credential:list
project:admin	project:read
project:admin	project:update
project:admin	project:delete
project:admin	project:list
project:admin	sourceControl:push
project:admin	workflow:execute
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
project:admin	dataStore:create
project:admin	dataStore:read
project:admin	dataStore:update
project:admin	dataStore:delete
project:admin	dataStore:readRow
project:admin	dataStore:writeRow
project:admin	dataStore:listProject
project:personalOwner	credential:share
project:personalOwner	credential:move
project:personalOwner	credential:create
project:personalOwner	credential:read
project:personalOwner	credential:update
project:personalOwner	credential:delete
project:personalOwner	credential:list
project:personalOwner	project:read
project:personalOwner	project:list
project:personalOwner	workflow:share
project:personalOwner	workflow:execute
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
project:personalOwner	dataStore:create
project:personalOwner	dataStore:read
project:personalOwner	dataStore:update
project:personalOwner	dataStore:delete
project:personalOwner	dataStore:readRow
project:personalOwner	dataStore:writeRow
project:personalOwner	dataStore:listProject
project:editor	credential:create
project:editor	credential:read
project:editor	credential:update
project:editor	credential:delete
project:editor	credential:list
project:editor	project:read
project:editor	project:list
project:editor	workflow:execute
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
project:editor	dataStore:create
project:editor	dataStore:read
project:editor	dataStore:update
project:editor	dataStore:delete
project:editor	dataStore:readRow
project:editor	dataStore:writeRow
project:editor	dataStore:listProject
project:viewer	credential:read
project:viewer	credential:list
project:viewer	project:read
project:viewer	project:list
project:viewer	workflow:read
project:viewer	workflow:list
project:viewer	folder:read
project:viewer	folder:list
project:viewer	dataStore:read
project:viewer	dataStore:readRow
project:viewer	dataStore:listProject
credential:owner	credential:share
credential:owner	credential:move
credential:owner	credential:read
credential:owner	credential:update
credential:owner	credential:delete
credential:user	credential:read
workflow:owner	workflow:share
workflow:owner	workflow:execute
workflow:owner	workflow:move
workflow:owner	workflow:read
workflow:owner	workflow:update
workflow:owner	workflow:delete
workflow:editor	workflow:execute
workflow:editor	workflow:read
workflow:editor	workflow:update
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."settings" ("key", "value", "loadOnStartup") FROM stdin;
ui.banners.dismissed	["V1"]	t
features.ldap	{"loginEnabled":false,"loginLabel":"","connectionUrl":"","allowUnauthorizedCerts":false,"connectionSecurity":"none","connectionPort":389,"baseDn":"","bindingAdminDn":"","bindingAdminPassword":"","firstNameAttribute":"","lastNameAttribute":"","emailAttribute":"","loginIdAttribute":"","ldapIdAttribute":"","userFilter":"","synchronizationEnabled":false,"synchronizationInterval":60,"searchPageSize":0,"searchTimeout":60}	t
features.oidc	{"clientId":"","clientSecret":"","discoveryEndpoint":"","loginEnabled":false}	t
userManagement.authenticationMethod	email	t
features.sourceControl.sshKeys	{"encryptedPrivateKey":"U2FsdGVkX19j3iVQnCjCXfano+3CI6Le8/p+LODm/tj3tOb95r9vbSPSVnHSWhI9a6AKQidb7RyaFBp2K/SWqktCFfAF/pttcI9j/lWcP6Ay+iNo9TCh3pzqUY/hmRRDq3Fm433+br3QkbkU9hIz0dGhGi8XylgnYbrSMec+H4ck7jwWNGvMFpN7KhrzpHX11+hftJjHCynzu48oWcAxPWOcXd/u36qAGLe2lDZLzEKHQYd/jJ9KN2kRAbxXkDIC57fwVZlFrzqbKuMuWfDrfnyIfoUxBeoAEzOpPzJq0oZBWguHlK5PkJy9jq/oIBlY7VSVzgjHti7qEgkT3tIKCL5JrLTrg3+S6DcphELPe6dhMdgyGxISEZ3nqsknDjNYOffjeuhuiulz+VEBtAf92NwpvPhkvyfiqBFJDfKNSTIYPdWmz6XxiwaVBww7VdKxYSBoxnCz/VZCvdLr9jXaY/2VSUa7aBKlzO5RlV6UvsVJhCKXHn17ewz3bUlJsTjCK57z0cHaGfABYCf2C22Fhnc6uTbPYjkoYoso4OtnZxYpVl+10KcXMqSDo2DXIUdq","publicKey":"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA8nqXTnjF3UkEp76cxJwW/SPoIINb2piWg70wPfrnQs n8n deploy key"}	t
features.sourceControl	{"branchName":"main","keyGeneratorType":"ed25519"}	t
userManagement.isInstanceOwnerSetUp	true	t
license.cert	eyJsaWNlbnNlS2V5IjoiLS0tLS1CRUdJTiBMSUNFTlNFIEtFWS0tLS0tXG5WOWdXZy9tV2lpa0I5ZkNFQXQxcWNxaWZpaWFsV3VydnFDWVl6UWRaS3ZINlRJVWIwRlhxd2QyK1k4OTVaWUxWXG5yQnNpR1MvOWZMWmJXQllmZVFBaThqWUVnT0hhNmhadVRKbmVKQ3FNOVVRNlBTMUtPRGIvT0txb0JudGo1dkRhXG5xQ09kNzlBbWI3YWhGUFIxRkFiMDA1b2cwakgzTVhSYk5jNklGRjF5ZngwczRHWjBvL3RjMmwwenU4ZG1XS3ZlXG52ZTdUOEdrSlB4a09OSEtKa2kvL1RHNDhVdXRwdnNyTlBlU2lKVGl0b0lsK1l0YVdjNzhIK0Jua3F0ZjM3bzFaXG5FRWlxUzlEVDdncyt5VnplYnNyUmhDSE5paDJQQ3lEZTQvVXhveFFjcmNmVk02aXJubG9VeUJ0VGlmSGs3UmxBXG5EVVhDRFlVOFVlUW5KWUZFOGp3SHl3PT18fFUyRnNkR1ZrWDEvbENPZXNnVVQwWUNidFQxOHZCU1ZFaWNiUDJaXG5xSG9aTmI5a3dpeVlKU1NnNmgyYnNwUXJ3OXRhZHdNVTNmM3lCWTZ4YUpXYU90d2Z6U0w5cENoZ2JQekNMQlV4XG5TaTk5TFZUVGFoNGJKQVNvVWx5NS9QUWFaV3JTako1R2tnQ2NpSnVtM2s5ZjRxcVp3WmFRNnNXZ0t1RWVwR3RLXG5sQWUzT1EyUVdJOEZRSHc5N0pSa0FWWVh2b1JFNHk3clBYRjI5RzZQcmtLNVNPanVud2kvWklGM0xjTWdUQ1c1XG5FMFVySmkyZU92dmVzeExwZlV6eDFrK3VEUmQ4K3ZwdjJ0K1NSQy84VmRUWHJiK3JqR2xMRTUvTDJKeUtBbDlLXG52c3B3cUJhcTI0VFBlMHhyYlNmR09ZU29Ka0ZxRUZabnJrc3AyQWhRckllVnJCOEJETkltYUVwdCtmUUJaQXoyXG55RFNOOERZRE41ZUh0b3VaclgzWGx1SS8wUFArUE0yNGpqTDBTSTlDOTJCK2ZrcFRDRzdQYWFGUUlVeWJPV0Z5XG5FVnR1ckhsM3Q5eE9nOS9hOTAxNjVGVzA0dXFmMEY3SmFXS1VIajk2RXowdUNSSWJGb3VoaWdvdWJ1b2lsOGNkXG5iMkQ0UE8rVWVSQ01jSmhzYVdKZVpoN3FvSnNlazdoaDc0dituS2IrSFhQZ1JEajBFenAySVA0YmlEMElxMzlhXG5id2FVeUo0NXh3bUtLYnNhZkFCK1lSdFRsU0tPSHp0Y3JITEhrZUg4Uk5XN09BRUVUOThLMmZYVFFTQkdBdi9YXG5rUEFDRE5qNWdTU2RSR1FiY1V3SUFuRndkTHR3dE9DeTlSZjRDdWNCU3dIL1VBeVZlbXRzaFRnQm5nYzVqQUd3XG5HN1hSRVdoR1hHYlJaeUlFY0JGajNtWG9DR0lNT0RVYjh4NzErUUpWL1V0RFZtczVNNndwbFpGb1pRTDBsRmIwXG5HMUgremNpMklaS3lmWTdRYWdSQ0ZXV1JTc090L3U5YWkyV2RIQXhBeUFIKytLTzJuTFU1M1BMUndPZVE3RlBTXG5HT04wdGo2S2FIbWtCajN4Wjl6SkluVVFIRnhvdGNOR3Q4amhvVjZSTDlUa2pzNUZaNnhiRkxqZDlrdEZIaVcrXG56WVltTyt6VmhlVHBPODZZWUNkR0VIOE1laEU2UXF3bjN3cWV0Rm5OTmZqazU3OFVsTGRCZVYvWjd3LzlDQnFlXG5pVHlGZE1weVI1VkROMzlTdkk5M1phS1Q2d0I4WElxZStBUTE0VW1JdVlRSXR4SFJxcDQ4MnQ2MGRuUkZOdFp1XG5mMG5WZFFlWFVXYzYyNGJXcDM3QkEwTFJGVHprTW5UamFBZktvY3A1SFlrUFV1NWtBRGRWeVFVNm5acURLSWFMXG5KNmE2NmMrZkhjajhlNHhBS0hqazdqZGFvNWZ1VVlTVmI1NEZ6UWdCTnpwSzdOZGpzd05pdWlEVUJKbHJGSUNMXG5WYktpS3IreVlkbHhUZkZjUEV1TFlocFhFYzRZdVVQcXMycWdRTFVUdnBQMWtJMjJZVFU1UUNwRlJ6N2QxUmE1XG5nWGV3RkFwRW5mZmVBSFhJSGRYRVMxK3B0YlhLRXMwS2hidlVVOWRTWUNCc1FzOExuYzduRFpuVCtIL0pYcEMxXG5pSVBpU0I0NUF2UDdXZjQ1Rkxjd2lESVRSUHpyUzE2QlVGTzVNOVdDVDNNZVZScGNVTXlPdW9Lb3B5dSt6TEhiXG5ncFQrOUJGTGZQREhIQmFnd01vOGt2cmtvMWVNVmNtRFhLTjBMTlBEKzh3ZHNyL2NYNTlzL3ZKbVM3b1ZJa3hGXG5QZ2pFcUdDTmpyTzJGc3N6cjBIaHBtWG9OTW1kM1dLY21PZ2FCaTNic3puUGpRYlk4OCtGS0UzeHNCWm8vTTFGXG5FNVlvZkVBMlVnb0wzWXkraW9PNlNxY0NsK0lXODR5NzhmQ1c1OTJwcVoyZi8rdnpBbm9MODA5akYyN0dFVjBoXG5iWjZFbm1GWko4ZGM1djRiUUcrMC9ZaXVra3U3TSs5U2h6Q0dtR0RwZitLcFBwUnBZck51cUNpMEN2cFNJSENKXG5reUt0L1pnNllsM25KRGRWTGFpc2dVYmVHZW9PSlBoOFZkWkViQWdqWE9uZTFEbzVzeUpQbElDdmRoRXBwVlpFXG51L2l2OFVtaWczaFQ1MmdxbWhZNk9RYmZIWm11TWRFZXFCTHFaOEtRbFkvMUZURzRNWEZvSWg1c3lHYmo2NTZwXG5JUkRFWVVFbVI1Z0RpbVJ2eUh6WWlVekgyQWcwVm5aSU45ZUhhUVpObzZRQVJIdFhLakN0YmpUeUFmTk5qRkFDXG5UT1JHK1ZnTWErbENoN1hoNTFSN1k3Y2JGRmEvcFZncE5UNldZa21xWU1GdG1vbmEyaHRnYkcybHh6cjMrMzZEXG5UWG52OU80MmRlbWVGNWxXQ2tMeTRnUFRxRTZLTDRDdDJlaS80NCtHWVlJb0V0cFhjOEhGbGZkQ20yYWgzL2Z4XG52ODV2em14alNMUlBjcVM4YXBJQmUwYm9GQUNER3NEbDR5Slk3UGFiS3lQK01sWXFlVmlCbVFRWWlLMUpWSWZ5XG5RYXZaeXZsYmh5azZrMVhGZE0rNWUvWWI3UzRJc2ZNdVZ1dEppTFVWaXUrOGJ6ME1PQWpETW9mckcrcFBjc0ZHXG56VndMeitQSHpZS1BJbWR1Z3E0MVBDZUttYzV4NExmaWdlUTVEUUFKajJEczR1SjVrdDU5ZmxsUDE1SVpWNGFNXG5oSS9WUFFBa3J1dEVCQTBwZ1oxdCtXTnpWUUJYOXVuUFA2YXZkY3hSdFNiSkhUVDQ5VTFJeDRrWFN1NEQ3SytkXG5JZW5LNGV6eVlaMXNPOVU3ZG9SVUVidzZlTnlDR2tPdk5MVjFQMXFoNmtUVnRQTXZHbFhLa3FoMkNlRFVaTkt5XG5nd2JsTkdqYjRNYXdZYVY4QUs0WitydGZmaHdub2o4T3dZVGl0SzJ3TW5JVVMvVHZGRFVNTVhFU3o3NW84Sk9FXG5BcjdvWEprTjN5RndBdzMybTlWQmFrNURkeGhuV2FRVHo0eVkvYzd4YlhmMER5cFE9PXx8ZVBjcnpGMHdSbmk3XG5RMGZidkVCMi9NQnlNQjhwVit6c1o5VkVuUklnbFViNUJYZnozT0ZXTnhPWEVML0hOSjZRT1VDVW1tYlFod21BXG5ZMFdlMnFQUWVDSnd0cWJUZkVsaFF2S1FCTitrMWdvTTFsbmlWQUlHRFBCMDhlcG1zaDJzU2NSbXF3WDRmRnNuXG5rcFp0NnY5eXFlU0pHRklHblpGMUZxVUZqeEIxS3NWY2toWjhnbUNhVmo3akppRVpYZnUzSDcveHVZRytHOHgxXG5sT3E5b1UySzNDdjFSWTNHdVpBRkZEcU1zanZiZjFsUXRNUDBOUVJYNmVvLzdyVWh0SGg4L3ZrazVQejVyd2FKXG5VK25uSkIrK2FpVC9hY1VrZnpKL0FMWmtGOFVlR3V4RmlLRlVWUXVDTUh2aC9TTlh0dHExc1FuUlNyV1pNT1BtXG51T2JFKzQvSm1RPT1cbi0tLS0tRU5EIExJQ0VOU0UgS0VZLS0tLS0iLCJ4NTA5IjoiLS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tXG5NSUlFRERDQ0FmUUNDUUNxZzJvRFQ4MHh3akFOQmdrcWhraUc5dzBCQVFVRkFEQklNUXN3Q1FZRFZRUUdFd0pFXG5SVEVQTUEwR0ExVUVDQXdHUW1WeWJHbHVNUTh3RFFZRFZRUUhEQVpDWlhKc2FXNHhGekFWQmdOVkJBTU1EbXhwXG5ZMlZ1YzJVdWJqaHVMbWx2TUI0WERUSXlNRFl5TkRBME1UQTBNRm9YRFRJek1EWXlOREEwTVRBME1Gb3dTREVMXG5NQWtHQTFVRUJoTUNSRVV4RHpBTkJnTlZCQWdNQmtKbGNteHBiakVQTUEwR0ExVUVCd3dHUW1WeWJHbHVNUmN3XG5GUVlEVlFRRERBNXNhV05sYm5ObExtNDRiaTVwYnpDQ0FTSXdEUVlKS29aSWh2Y05BUUVCQlFBRGdnRVBBRENDXG5BUW9DZ2dFQkFNQk0wNVhCNDRnNXhmbUNMd2RwVVR3QVQ4K0NCa3lMS0ZzZXprRDVLLzZXaGFYL1hyc2QvUWQwXG4yMEo3d2w1V2RIVTRjVkJtRlJqVndWemtsQ0syeVlKaThtang4c1hzR3E5UTFsYlVlTUtmVjlkc2dmdWhubEFTXG50blFaZ2x1Z09uRjJGZ1JoWGIvakswdHhUb2FvK2JORTZyNGdJRXpwa3RITEJUWXZ2aXVKbXJlZjdXYlBSdDRJXG5uZDlEN2xoeWJlYnloVjdrdXpqUUEvcFBLSFRGczhNVEhaOGhZVXhSeXJwbTMrTVl6UUQrYmpBMlUxRkljdGFVXG53UVhZV2FON3QydVR3Q3Q5ekFLc21ZL1dlT2J2bDNUWk41T05MQXp5V0dDdWxtNWN3S1IzeGJsQlp6WG5CNmdzXG5Pbk4yT0FkU3RjelRWQ3ljbThwY0ZVcnl0S1NLa0dFQ0F3RUFBVEFOQmdrcWhraUc5dzBCQVFVRkFBT0NBZ0VBXG5sSjAxd2NuMXZqWFhDSHVvaTdSMERKMWxseDErZGFmcXlFcVBBMjdKdStMWG1WVkdYUW9yUzFiOHhqVXFVa2NaXG5UQndiV0ZPNXo1ZFptTnZuYnlqYXptKzZvT2cwUE1hWXhoNlRGd3NJMlBPYmM3YkZ2MmVheXdQdC8xQ3BuYzQwXG5xVU1oZnZSeC9HQ1pQQ1d6My8yUlBKV1g5alFEU0hYQ1hxOEJXK0kvM2N1TERaeVkzZkVZQkIwcDNEdlZtYWQ2XG42V0hRYVVyaU4wL0xxeVNPcC9MWmdsbC90MDI5Z1dWdDA1WmliR29LK2NWaFpFY3NMY1VJaHJqMnVGR0ZkM0ltXG5KTGcxSktKN2pLU0JVUU9kSU1EdnNGVUY3WWRNdk11ckNZQTJzT05OOENaK0k1eFFWMUtTOWV2R0hNNWZtd2dTXG5PUEZ2UHp0RENpMC8xdVc5dE9nSHBvcnVvZGFjdCtFWk5rQVRYQ3ZaaXUydy9xdEtSSkY0VTRJVEVtNWFXMGt3XG42enVDOHh5SWt0N3ZoZHM0OFV1UlNHSDlqSnJBZW1sRWl6dEdJTGhHRHF6UUdZYmxoVVFGR01iQmI3amhlTHlDXG5MSjFXT0c2MkYxc3B4Q0tCekVXNXg2cFIxelQxbWhFZ2Q0TWtMYTZ6UFRwYWNyZDk1QWd4YUdLRUxhMVJXU0ZwXG5NdmRoR2s0TnY3aG5iOHIrQnVNUkM2aWVkUE1DelhxL001MGNOOEFnOGJ3K0oxYUZvKzBFSzJoV0phN2tpRStzXG45R3ZGalNkekNGbFVQaEtra1Vaa1NvNWFPdGNRcTdKdTZrV0JoTG9GWUtncHJscDFRVkIwc0daQTZvNkR0cWphXG5HNy9SazZ2YmFZOHdzTllLMnpCWFRUOG5laDVab1JaL1BKTFV0RUV0YzdZPVxuLS0tLS1FTkQgQ0VSVElGSUNBVEUtLS0tLSJ9	f
\.


--
-- Data for Name: shared_credentials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."shared_credentials" ("credentialsId", "projectId", "role", "createdAt", "updatedAt") FROM stdin;
oeob51enikFCoWoS	4qC0SGFgz4DF0yR7	credential:owner	2025-08-27 21:32:20.678+00	2025-08-27 21:32:20.678+00
\.


--
-- Data for Name: shared_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."shared_workflow" ("workflowId", "projectId", "role", "createdAt", "updatedAt") FROM stdin;
MB9RkBgVcdCi2IPG	4qC0SGFgz4DF0yR7	workflow:owner	2025-08-27 21:27:05.279+00	2025-08-27 21:27:05.279+00
\.


--
-- Data for Name: test_run; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."test_run" ("id", "workflowId", "status", "errorCode", "errorDetails", "runAt", "completedAt", "metrics", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: test_case_execution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."test_case_execution" ("id", "testRunId", "executionId", "status", "runAt", "completedAt", "errorCode", "errorDetails", "metrics", "createdAt", "updatedAt", "inputs", "outputs") FROM stdin;
\.


--
-- Data for Name: user_api_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user_api_keys" ("id", "userId", "label", "apiKey", "createdAt", "updatedAt", "scopes") FROM stdin;
\.


--
-- Data for Name: variables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."variables" ("key", "type", "value", "id") FROM stdin;
\.


--
-- Data for Name: webhook_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."webhook_entity" ("webhookPath", "method", "node", "webhookId", "pathLength", "workflowId") FROM stdin;
\.


--
-- Data for Name: workflow_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_history" ("versionId", "workflowId", "authors", "createdAt", "updatedAt", "nodes", "connections") FROM stdin;
45289c6e-cc07-432d-b796-c1fdfd97ac41	MB9RkBgVcdCi2IPG	DJ Raymundo	2025-08-27 21:27:06.776+00	2025-08-27 21:27:06.776+00	[{"parameters":{"rule":{"interval":[{}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.2,"position":[0,0],"id":"630d201c-6514-4062-a5cc-77997c7c607f","name":"Schedule Trigger"}]	{}
04d021cd-32c3-4b97-8d95-019f2676a2fe	MB9RkBgVcdCi2IPG	DJ Raymundo	2025-08-27 21:40:39.338+00	2025-08-27 21:40:39.338+00	[{"parameters":{"rule":{"interval":[{}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.2,"position":[0,0],"id":"630d201c-6514-4062-a5cc-77997c7c607f","name":"Schedule Trigger"},{"parameters":{"operation":"create","base":{"__rl":true,"value":"app2cYOBTMmIPOIdo","mode":"list","cachedResultName":"AI Project Tracker","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo"},"table":{"__rl":true,"value":"tblNaK19lL1bJFE2H","mode":"list","cachedResultName":"Team Members","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo/tblNaK19lL1bJFE2H"},"columns":{"mappingMode":"defineBelow","value":{"Active":false,"Full Name":"Aia Lois","Email Address":"aialois@gmail.com","Role":"Data Scientist","Start Date":"="},"matchingColumns":[],"schema":[{"id":"Full Name","displayName":"Full Name","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Email Address","displayName":"Email Address","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Role","displayName":"Role","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"Project Manager","value":"Project Manager"},{"name":"AI Engineer","value":"AI Engineer"},{"name":"Data Scientist","value":"Data Scientist"},{"name":"QA Specialist","value":"QA Specialist"},{"name":"Business Analyst","value":"Business Analyst"},{"name":"Other","value":"Other"}],"readOnly":false,"removed":false},{"id":"Profile Photo","displayName":"Profile Photo","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Projects Assigned","displayName":"Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Milestones Assigned","displayName":"Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Start Date","displayName":"Start Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Active","displayName":"Active","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"boolean","readOnly":false,"removed":false},{"id":"Total Projects Assigned","displayName":"Total Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Total Milestones Assigned","displayName":"Total Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Upcoming Milestones","displayName":"Upcoming Milestones","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Current Project Statuses","displayName":"Current Project Statuses","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Overdue Milestones Count","displayName":"Overdue Milestones Count","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Milestone Completion Rate (%)","displayName":"Milestone Completion Rate (%)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Workload Summary (AI)","displayName":"Workload Summary (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Skill/Responsibility Suggestions (AI)","displayName":"Skill/Responsibility Suggestions (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.airtable","typeVersion":2.1,"position":[208,0],"id":"eed78023-0f5c-46bb-8ff3-a690a6f1c366","name":"Create a record","credentials":{"airtableTokenApi":{"id":"oeob51enikFCoWoS","name":"Airtable Personal Access Token account"}}}]	{"Schedule Trigger":{"main":[[{"node":"Create a record","type":"main","index":0}]]}}
1d90ed8f-50be-44ad-99b2-c73bc67dbf3a	MB9RkBgVcdCi2IPG	DJ Raymundo	2025-08-27 21:41:27.313+00	2025-08-27 21:41:27.313+00	[{"parameters":{"rule":{"interval":[{}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.2,"position":[0,0],"id":"630d201c-6514-4062-a5cc-77997c7c607f","name":"Schedule Trigger"},{"parameters":{"operation":"create","base":{"__rl":true,"value":"app2cYOBTMmIPOIdo","mode":"list","cachedResultName":"AI Project Tracker","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo"},"table":{"__rl":true,"value":"tblNaK19lL1bJFE2H","mode":"list","cachedResultName":"Team Members","cachedResultUrl":"https://airtable.com/app2cYOBTMmIPOIdo/tblNaK19lL1bJFE2H"},"columns":{"mappingMode":"defineBelow","value":{"Active":false,"Full Name":"Aia Lois","Email Address":"aialois@gmail.com","Role":"Data Scientist","Start Date":"="},"matchingColumns":[],"schema":[{"id":"Full Name","displayName":"Full Name","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Email Address","displayName":"Email Address","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Role","displayName":"Role","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"Project Manager","value":"Project Manager"},{"name":"AI Engineer","value":"AI Engineer"},{"name":"Data Scientist","value":"Data Scientist"},{"name":"QA Specialist","value":"QA Specialist"},{"name":"Business Analyst","value":"Business Analyst"},{"name":"Other","value":"Other"}],"readOnly":false,"removed":false},{"id":"Profile Photo","displayName":"Profile Photo","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Projects Assigned","displayName":"Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Milestones Assigned","displayName":"Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Start Date","displayName":"Start Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Active","displayName":"Active","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"boolean","readOnly":false,"removed":false},{"id":"Total Projects Assigned","displayName":"Total Projects Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Total Milestones Assigned","displayName":"Total Milestones Assigned","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Upcoming Milestones","displayName":"Upcoming Milestones","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Current Project Statuses","displayName":"Current Project Statuses","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Overdue Milestones Count","displayName":"Overdue Milestones Count","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Milestone Completion Rate (%)","displayName":"Milestone Completion Rate (%)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":true,"removed":true},{"id":"Workload Summary (AI)","displayName":"Workload Summary (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Skill/Responsibility Suggestions (AI)","displayName":"Skill/Responsibility Suggestions (AI)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.airtable","typeVersion":2.1,"position":[208,0],"id":"eed78023-0f5c-46bb-8ff3-a690a6f1c366","name":"Create a record","credentials":{"airtableTokenApi":{"id":"oeob51enikFCoWoS","name":"Airtable Personal Access Token account"}}}]	{"Schedule Trigger":{"main":[[{"node":"Create a record","type":"main","index":0}]]}}
\.


--
-- Data for Name: workflow_statistics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_statistics" ("count", "latestEvent", "name", "workflowId", "rootCount") FROM stdin;
1	2025-08-27 21:34:30.297+00	data_loaded	MB9RkBgVcdCi2IPG	1
2	2025-08-27 21:34:31.677+00	manual_success	MB9RkBgVcdCi2IPG	0
\.


--
-- Data for Name: workflows_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflows_tags" ("workflowId", "tagId") FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id") FROM stdin;
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."objects" ("id", "bucket_id", "name", "owner", "created_at", "updated_at", "last_accessed_at", "metadata", "version", "owner_id", "user_metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads" ("id", "in_progress_size", "upload_signature", "bucket_id", "key", "version", "owner_id", "created_at", "user_metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads_parts" ("id", "upload_id", "size", "part_number", "bucket_id", "key", "etag", "owner_id", "version", "created_at") FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 1, false);


--
-- Name: auth_provider_sync_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."auth_provider_sync_history_id_seq"', 1, false);


--
-- Name: execution_annotations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_annotations_id_seq"', 1, false);


--
-- Name: execution_entity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_entity_id_seq"', 2, true);


--
-- Name: execution_metadata_temp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_metadata_temp_id_seq"', 1, false);


--
-- Name: insights_by_period_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_by_period_id_seq"', 1, false);


--
-- Name: insights_metadata_metaId_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_metadata_metaId_seq"', 1, false);


--
-- Name: insights_raw_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_raw_id_seq"', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."migrations_id_seq"', 95, true);


--
-- PostgreSQL database dump complete
--

RESET ALL;
