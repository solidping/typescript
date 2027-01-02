# Changelog

## [0.16.0](https://github.com/solidping/typescript/compare/v0.15.0...v0.16.0) (2027-01-02)

The client now follows the SolidPing API up to v0.82.0, which brings heartbeats on a cron schedule, incidents opened by other tools and on-call schedules with hours.

**Breaking (types):** an on-call schedule can now leave hours without anybody, so `userUid` is `string | null` in `OncallPreviewSlot`. Code that reads it as a `string` has to handle `null`.

### Features

* **api:** heartbeats: expect a job at the times of a cron expression (`schedule`), choose how late its signal may be (`graceSeconds`) and how long a run may last (`maxRunSeconds`), see what a heartbeat received and what it waits for (`heartbeat` in `Check`), and preview the next times of an expression (`previewSchedule`) ([#52](https://github.com/solidping/typescript/issues/52))
* **api:** incidents: open and close them from the alerts of another tool (`receiveAlert`, with an integration of type `alerts`); an incident names the source that opened it (`alertSource`) and the list can be filtered by source (`integrationUid` in `listIncidents`) ([#52](https://github.com/solidping/typescript/issues/52))
* **api:** incidents: `IncidentDetail` says who resolved the incident (`resolvedBy`) and how it closed (`resolutionType`) ([#52](https://github.com/solidping/typescript/issues/52))
* **api:** on-call: give a schedule its hours (`activeHours`) and the schedule that answers outside them (`offHoursScheduleUid`), see when somebody is on call again (`nextActiveAt`), and preview a schedule before saving it (`previewOncallScheduleDraft`); a preview slot names the schedule and the override behind it (`scheduleUid`, `overrideUid`) ([#52](https://github.com/solidping/typescript/issues/52))
* **api:** status pages: subscribe to chosen components of a page (`componentUids`), and change them later as an admin (`updateStatusPageSubscriber`) or as the subscriber, with the link of the emails (`getManagedStatusPageSubscription`, `updateManagedStatusPageSubscription`) ([#52](https://github.com/solidping/typescript/issues/52))
* **api:** `CreateChannelRequest` takes a `slug`, `ReportSchedule` gives the number of recipients (`recipientCount`), and `SystemWorker` says when an agent counts as offline (`offlineAfterSeconds`, `maxIdleSeconds`) and whether it ignored an upgrade (`upgradeIgnored`) ([#52](https://github.com/solidping/typescript/issues/52))
* **api:** SolidPing API bumped from v0.81.0 to v0.82.0 ([#52](https://github.com/solidping/typescript/issues/52)) ([f5538b6](https://github.com/solidping/typescript/commit/f5538b6d33572581ed852f35e646f2f6b5776916))

## [0.15.0](https://github.com/solidping/typescript/compare/v0.14.0...v0.15.0) (2027-01-01)

The client now follows the SolidPing API up to v0.81.0, which brings single sign-on and SCIM to organizations.

### Features

* **api:** single sign-on: give an organization its own identity provider: create, update and delete it (`createIdentityProvider`, `updateIdentityProvider`, `deleteIdentityProvider`), prepare its settings as a draft (`saveIdentityProviderDraft`), try them (`startIdentityProviderTest`, `getIdentityProviderTest`) and put them in use (`activateIdentityProvider`); the sign-ins it refused can be listed and resolved (`listIdentityProviderRefusals`, `resolveIdentityProviderRefusal`). Most of these operations also exist for the identity provider of the whole server, with the suffix `OfServer` ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** single sign-on: verify the mail domains of an organization and have their accounts sign in only with its identity provider (`addOrgDomain`, `checkOrgDomain`, `updateOrgDomain`, `listOrgDomains`, `listOrgDomainAccounts`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** single sign-on: require it for an organization (`requiredSsoProviders` in `UpdateOrgSettingsRequest`); the `Error` type has the matching codes, such as `SSO_REQUIRED` and `SSO_SIGN_IN_REQUIRED`, and `UserSummary` says what the session is missing (`ssoRequired`, `managedBy`, `limitedTo`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** single sign-on: find the identity provider of an email address (`lookupSsoProvider`), list the one of an organization first (`org` in `listAuthProviders`), and link an existing account to it (`getSsoLink`, `confirmSsoLink`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** SCIM: manage members and teams from an identity provider (`getScimConnection`, `createScimToken`, `revokeScimToken`, `deleteScimConnection`); `Team` says whether it is managed this way (`managedByScim`) and the role it gives (`role`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** two-factor authentication: prove the second factor in a session already open (`stepUp2FA`), finish the registration of a passkey (`finishPasskeyRegistration`), and get a new access token when two-factor authentication is switched on (`accessToken` in `Confirm2FAResponse`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** results: see which agent of a private location ran a result (`agent`) and filter the results by agent (`agentUid`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** `CheckTypeInfo` says whether a check type accepts a script that judges its result (`supportsResultScript`), `OrgAgent` when a second process started to use the identity of the agent (`identitySharedSince`), and `EscalationPolicy` whether it is the default one (`isDefault`) ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** `ConfirmRegistrationRequest` takes the `password` chosen at sign-up, needed without the `sign_up` cookie (error code `REGISTRATION_PASSWORD_REQUIRED`); Dutch (`nl`) is a new language ([#50](https://github.com/solidping/typescript/issues/50))
* **api:** SolidPing API bumped from v0.80.0 to v0.81.0 ([#50](https://github.com/solidping/typescript/issues/50)) ([d7c8c7d](https://github.com/solidping/typescript/commit/d7c8c7d7cec5c41dea6c2ee9eada165fcd572f14))

## [0.14.0](https://github.com/solidping/typescript/compare/v0.13.0...v0.14.0) (2026-12-29)

The client now follows the SolidPing API up to v0.80.0. The API is the same as in v0.79.1, so no operation, type or documentation changes in the client.

### Features

* **api:** SolidPing API bumped from v0.79.1 to v0.80.0; the client is now tested against the v0.80.0 server ([#47](https://github.com/solidping/typescript/issues/47)) ([0ce128c](https://github.com/solidping/typescript/commit/0ce128c30db01d22998ddcea286106d56a032cee))

## [0.13.0](https://github.com/solidping/typescript/compare/v0.12.0...v0.13.0) (2026-12-29)

The client now follows the SolidPing API up to v0.79.1. No operation or type changes: only the documentation of a field does.

### Features

* **api:** SolidPing API bumped from v0.79.0 to v0.79.1; the documentation of `regions` in `UpdateCheckRequest` now says how to make a check that runs in a private location automatic: send an empty `regions` list and `placement: 'auto'` together ([#45](https://github.com/solidping/typescript/issues/45)) ([ce8b41f](https://github.com/solidping/typescript/commit/ce8b41f694e32653c19a1205570c7b15117cda85))

## [0.12.0](https://github.com/solidping/typescript/compare/v0.11.0...v0.12.0) (2026-12-28)

The client now follows the SolidPing API up to v0.79.0.

**Breaking (types):** a one-time maintenance window can now be open-ended, so `endAt` is `string | null` in `MaintenanceWindow` and `MaintenanceWindowOccurrence`. Code that reads it as a `string` has to handle `null`.

### Features

* **api:** maintenance windows: create an open-ended one-time window (`endAt` is optional in `CreateMaintenanceWindowRequest`), clear the end of an existing one (`endAt: null` in `UpdateMaintenanceWindowRequest`) and end it now (`endMaintenanceWindow`) ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** checks: run a check on one agent of a private location (`agentUid`, with the `agent` it runs on), filter the checks by agent (`agentUid`), and move the checks of an agent to another one (`moveAgentChecks`) ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** checks: detect a check that answers much slower than usual, without choosing a threshold (`slowAuto`, with the usual response time per region in `slowBaseline`) ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** checks: alert without a listed incident (`quietIncidents`); the incident list leaves these incidents out unless `quiet` is `include` or `only` ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** checks: add or remove integrations (`integrations`) and add a dependency (`dependsOn`) on several checks at once in `BulkCheckChanges`; a skipped check can have the reason `unchanged` and a `code` ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** checks: new type `reputation`; `CheckTypeInfo` gives the default confirmation period of a type (`defaultConfirmationPeriodSeconds`) and whether discovery can create checks from labels (`autoCreateFromLabels`) ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** agents: see when and why an agent started (`startedAt`, `startReason`), the networks it may reach (`lanAccess`) and how many checks only run on it (`dedicatedChecks`); `Region` lists its active agents (`agents`) and `PrivateRegion` the checks that look at the agent's own machine (`localChecks`) ([#43](https://github.com/solidping/typescript/issues/43))
* **api:** SolidPing API bumped from v0.78.1 to v0.79.0; it also adds `relayThroughAgent`, an internal WebSocket endpoint for SolidPing's own workers ([#43](https://github.com/solidping/typescript/issues/43)) ([bb7ac96](https://github.com/solidping/typescript/commit/bb7ac96d70bc4c56bad64764bccb0fa7f4994323))

## [0.11.0](https://github.com/solidping/typescript/compare/v0.10.0...v0.11.0) (2026-12-26)

The client now follows the SolidPing API up to v0.78.1.

### Features

* **api:** sign-up: send the confirmation email of a pending sign-up again (`resendConfirmation`) ([#40](https://github.com/solidping/typescript/issues/40))
* **api:** sign-in: the error codes `EMAIL_NOT_CONFIRMED` (the sign-up still waits for its email confirmation) and `LOCAL_LOGIN_DISABLED` (password login is switched off) are now part of the `Error` type ([#40](https://github.com/solidping/typescript/issues/40))
* **api:** SolidPing API bumped from v0.78.0 to v0.78.1 ([#40](https://github.com/solidping/typescript/issues/40)) ([18aa37b](https://github.com/solidping/typescript/commit/18aa37b6ffdc1749dc1825d3de4b88620d9f5a65))

## [0.10.0](https://github.com/solidping/typescript/compare/v0.9.0...v0.10.0) (2026-12-24)

The client now follows the SolidPing API up to v0.78.0.

### Features

* **api:** checks: list the checks that had a failed run in the last 24 hours, with their last failed runs and their incident if one opened (`listRecentFailures`), filtered by `q`, `status`, `type`, `checkGroupUid` and `labels` ([#38](https://github.com/solidping/typescript/issues/38))
* **api:** Telegram: list the chats a bot recently heard from, to find the chat ID (`findTelegramChats`); a refused Telegram channel test now says why (`TELEGRAM_*` values of `code` in `ChannelTestResult`) ([#38](https://github.com/solidping/typescript/issues/38))
* **api:** status pages: clear the default language of a page with `language: null` in `UpdateStatusPageRequest`, so that it follows the visitor's browser; an open publication can be resolved without a `bodyMarkdown`, which posts a standard recovery message ([#38](https://github.com/solidping/typescript/issues/38))
* **api:** Ukrainian (`uk`) is accepted as a user's language and in translations ([#38](https://github.com/solidping/typescript/issues/38))
* **api:** SolidPing API bumped from v0.77.0 to v0.78.0 ([#38](https://github.com/solidping/typescript/issues/38)) ([c91bb84](https://github.com/solidping/typescript/commit/c91bb847639e503bc2b0ffe520967cf52ef72e77))

## [0.9.0](https://github.com/solidping/typescript/compare/v0.8.0...v0.9.0) (2026-12-23)

The client now follows the SolidPing API up to v0.77.0.

**Breaking:** the discovery scan operations are gone from the API and from the client: `listDiscoveryTypes`, `startDiscoveryScan`, `listDiscoveryScans`, `getDiscoveryScan` and `cancelDiscoveryScan`, with the types `DiscoveryType`, `DiscoveryScan`, `DiscoveryScanProgress` and `StartDiscoveryScanRequest`. Discovery is now a setting of a check: see the discovery entry below.

### Features

* **api:** discovery: list the checks with discovery on (`listDiscoverySources`), list what a check's target holds now (`runCheckDiscovery`) and restore a dismissed suggestion (`restoreDiscoveredCheck`); `listDiscoveredChecks` filters by state and source check ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** checks: invert a check's result (`inverted`), new types `lan-scan`, `mqtt-listen` and `pterodactyl`, and the first-boot samples are marked (`sample`); `getCheckStats` takes the filters `q`, `type`, `status`, `labels` and `checkGroupUid` ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** check templates: save a check as a template, share it, create checks from it and update the linked ones (`saveCheckAsTemplate`, `listSharedTemplates`, `getSharedTemplate`, `resolveTemplate`, `createCheckFromTemplate`, `listTemplateLinkedChecks`, `propagateTemplate`, `detachTemplateLink`, `setTemplateVisibility`, `downloadTemplateDocument`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** knowledge: write contexts and notes on an organization, a group or a check, with their versions (`listKnowledge`, `createKnowledge`, `getKnowledge`, `updateKnowledge`, `deleteKnowledge`, `listKnowledgeVersions`, `revertKnowledge`, `validateKnowledge`, `knowledgeTriggerMatches`), and read the effective context of a check or an incident (`getCheckContext`, `getIncidentContext`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** agents and private regions: manage an organization's agents (`listAgents`, `updateAgent`, `revokeAgent`), its private regions (`listPrivateRegions`, `createPrivateRegion`, `updatePrivateRegion`, `deletePrivateRegion`) and its default regions (`getOrgDefaultRegions`, `setOrgDefaultRegions`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** compliance: export the audit log (`exportEvents`), download the evidence pack of a period (`getEvidencePack`), read the evidence API (`getEvidenceIndex`, `getEvidenceInventory`, `getEvidenceIncidents`, `getEvidenceChanges`, `getEvidenceAvailability`, `listEvidenceTokens`), and get the access review and monitoring coverage reports (`getAccessReview`, `completeAccessReview`, `getMonitoringCoverage`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** channels: stream the audit log through an integration (`auditStream`, `testAuditStream`, `retryAuditStream`, `skipAuditStream`) and manage the tokens of an AI agent integration (`listAgentTokens`, `createAgentToken`, `revokeAgentToken`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** sign-in: optional username (`username`), passkey step-up (`beginPasskeyStepUp`, `finishPasskeyStepUp`), mobile app sign-in (`getAppSignIn`, `confirmAppSignIn`, `cancelAppSignIn`), a redirect mode with PKCE for the device authorization, and scoped tokens (`scopes`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** org settings: require two-factor authentication (`requireTwoFactor`) and keep the audit log longer than the server does (`auditRetentionDays`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** status pages: set the refresh interval (`refreshIntervalSeconds`), hide the past incidents or the recent updates (`pastIncidents`, `recentUpdates`), and get the web app manifest (`statusPageManifest`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** the dependency graph can be returned as a Mermaid flowchart (`format`, `status` in `getOrgDependencyGraph`), and the progress of the getting-started guide can be read (`getOnboardingProgress`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** system: list the live workers (`listSystemWorkers`), manage the cloud regions (`getSystemRegions`, `setSystemRegions`) and the signing keys (`listSigningKeys`, `rotateSigningKey`, `revokeSigningKey`), and follow the encryption status and the server-wide audit streams (`getEncryptionStatus`, `listSystemAuditStreams`, `retrySystemAuditStream`) ([#36](https://github.com/solidping/typescript/issues/36))
* **api:** SolidPing API bumped from v0.68.0 to v0.77.0 ([#36](https://github.com/solidping/typescript/issues/36)) ([974864a](https://github.com/solidping/typescript/commit/974864a4d0a74ed53fe83d771914a90dc4452724))

## [0.8.0](https://github.com/fclairamb/solidping-typescript/compare/v0.7.0...v0.8.0) (2026-12-12)

The client now follows the SolidPing API up to v0.68.0.

### Features

* **api:** account: a user can export their data (`exportMe`) and delete their account, confirming with their email (`deleteMe`) ([#31](https://github.com/fclairamb/solidping-typescript/issues/31))
* **api:** scheduling: a super admin can read the verdicts of the last daily scheduling review per region (`getLastSchedulingReview`); a region's advice comes as a code to word on the client side (`adviceCode`), with the pool per worker, the capacity left without the largest worker, and the busiest seconds and minute peaks of the hour ([#31](https://github.com/fclairamb/solidping-typescript/issues/31))
* **api:** SolidPing API bumped from v0.67.1 to [v0.68.0](https://github.com/fclairamb/solidping-typescript/commit/ff5de40afcad68abf4893a27eafdd1abf80a4970) ([#31](https://github.com/fclairamb/solidping-typescript/issues/31))

## [0.7.0](https://github.com/fclairamb/solidping-typescript/compare/v0.6.0...v0.7.0) (2026-12-10)

The client now follows the SolidPing API up to v0.67.1.

### Features

* **api:** org settings: `availabilityExcludeMaintenance` now also applies to the availability API, badges and the uptime report email, not only the dashboard; status pages and SLOs keep their own setting (documentation of the field updated) ([#28](https://github.com/fclairamb/solidping-typescript/issues/28))
* **api:** SolidPing API bumped from v0.67.0 to [v0.67.1](https://github.com/fclairamb/solidping-typescript/commit/dc84ec3fb11374eea1108e1254375f35f146e6c9) ([#28](https://github.com/fclairamb/solidping-typescript/issues/28))

## [0.6.0](https://github.com/fclairamb/solidping-typescript/compare/v0.5.0...v0.6.0) (2026-12-10)

The client now follows the SolidPing API up to v0.67.0.

### Features

* **api:** availability: planned maintenance can be left out of availability. An availability bucket gains a `maintenance` status and counts the probes taken during a maintenance window (`maintenanceChecks`, `maintenanceFailures`); a status page sets it with `excludeMaintenance` in its availability settings, and an organization for its dashboards with `availabilityExcludeMaintenance` (`getOrgSettings`, `updateOrgSettings`) ([#26](https://github.com/fclairamb/solidping-typescript/issues/26))
* **api:** SolidPing API bumped from v0.66.0 to [v0.67.0](https://github.com/fclairamb/solidping-typescript/commit/a5da3049841e4223c31d0c7754f308ffa99dd1de) ([#26](https://github.com/fclairamb/solidping-typescript/issues/26))

## [0.5.0](https://github.com/fclairamb/solidping-typescript/compare/v0.4.0...v0.5.0) (2026-12-08)

The client now follows the SolidPing API up to v0.66.0.

### Features

* **api:** teams: manage teams, their members and their rights on check groups (`listTeams`, `createTeam`, `getTeam`, `updateTeam`, `deleteTeam`, `addTeamMember`, `removeTeamMember`, `setTeamLink`, `removeTeamLink`, `listCheckGroupTeams`), and checks and check groups report whether the caller may edit them (`canEdit`) ([#24](https://github.com/fclairamb/solidping-typescript/issues/24))
* **api:** check groups: nest a group in another (`parentUid`), and get a free slug for a name (`suggestCheckGroupSlug`) ([#24](https://github.com/fclairamb/solidping-typescript/issues/24))
* **api:** incidents: a declared incident covers any number of checks and check groups (`checks`, `checkGroups`, `targets`), editable while it is open (`addIncidentTargets`, `removeIncidentTarget`) ([#24](https://github.com/fclairamb/solidping-typescript/issues/24))
* **api:** status pages: a component can aggregate checks picked by labels or by hand (`selector`, `ResourceSelector`) ([#24](https://github.com/fclairamb/solidping-typescript/issues/24))
* **api:** the dependency graph can include checks without dependencies (`includeIsolated`), and a super admin can preview the daily scheduling review (`getSchedulingReview`) ([#24](https://github.com/fclairamb/solidping-typescript/issues/24))
* **api:** SolidPing API bumped from v0.65.0 to [v0.66.0](https://github.com/fclairamb/solidping-typescript/commit/0864124ba7ba5d8617fed825b2a92cb7e03cd088) ([#24](https://github.com/fclairamb/solidping-typescript/issues/24))

## [0.4.0](https://github.com/fclairamb/solidping-typescript/compare/v0.3.0...v0.4.0) (2026-12-06)

The client now follows the SolidPing API up to v0.65.0.

### Features

* **api:** system: read the anonymous usage ping's state and its exact payload (`getUsage`, `UsageResponse`) ([#22](https://github.com/fclairamb/solidping-typescript/issues/22))
* **api:** status pages: configure the visitor subscription widget (`subscriptions` in a page's settings, `SubscriptionsSettings`, with `hidden` to hide it on the public page) ([#22](https://github.com/fclairamb/solidping-typescript/issues/22))
* **api:** `getCurrentUser` reports `credentialsEncryptionDisabled` to a super admin when stored secrets are not encrypted ([#22](https://github.com/fclairamb/solidping-typescript/issues/22))
* **api:** SolidPing API bumped from v0.64.0 to [v0.65.0](https://github.com/fclairamb/solidping-typescript/commit/ffe5a7d9c62bc80ddbd053b3331b8f4c9ac73bec) ([#22](https://github.com/fclairamb/solidping-typescript/issues/22))

## [0.3.0](https://github.com/fclairamb/solidping-typescript/compare/v0.2.0...v0.3.0) (2026-12-04)

The client now follows the SolidPing API up to v0.64.0.

### Features

* **api:** checks: reset a check's history before a date (`resetCheckHistory`), with `dryRun` to preview what would be deleted ([#20](https://github.com/fclairamb/solidping-typescript/issues/20))
* **api:** incidents: a publication and its updates declare the impact on each status page component (`components`, `ComponentImpact`: `degraded_performance`, `partial_outage`, `major_outage`), and report what changed (`componentChanges`); a page's rollup and its sections gain a `partial` status and `statusCounts` ([#20](https://github.com/fclairamb/solidping-typescript/issues/20))
* **api:** status pages: a section's display options live under `settings` (`columns`: 1, 2 or 3, and `collapsedByDefault`) ([#20](https://github.com/fclairamb/solidping-typescript/issues/20))
* **api:** an update appended to a publication no longer needs `bodyMarkdown` when it only changes component impacts ([#20](https://github.com/fclairamb/solidping-typescript/issues/20))
* **api:** SolidPing API bumped from v0.62.1 to [v0.64.0](https://github.com/fclairamb/solidping-typescript/commit/bab8572dbfc75c56695401629224ef8478fc358e) ([#20](https://github.com/fclairamb/solidping-typescript/issues/20))

## [0.2.0](https://github.com/fclairamb/solidping-typescript/compare/v0.1.0...v0.2.0) (2026-12-03)

The client now follows the SolidPing API up to v0.62.1.

### Features

* **api:** incidents: declare an incident by hand (`declareIncident`), and write its postmortem (`draftIncidentPostmortem` drafts it, `updateIncidentPostmortem` saves it) ([#10](https://github.com/fclairamb/solidping-typescript/issues/10))
* **api:** status pages: set a page's theme (`theme` in its settings) ([#10](https://github.com/fclairamb/solidping-typescript/issues/10)), and add many resources to a section in one call (`bulkCreateStatusPageResources`) ([#12](https://github.com/fclairamb/solidping-typescript/issues/12))
* **api:** agents: download an agent release (`downloadAgentRelease`) ([#12](https://github.com/fclairamb/solidping-typescript/issues/12)), list the sealing recipients (`listSealingRecipients`) and rotate an agent's sealing key (`rotateAgentSealingKey`) ([#13](https://github.com/fclairamb/solidping-typescript/issues/13))
* **api:** `getCheckStats` takes a `with` query parameter to return only the counts or only the availability ([#19](https://github.com/fclairamb/solidping-typescript/issues/19))
* **api:** SolidPing API bumped from v0.59 to v0.62.1: [v0.60.0](https://github.com/fclairamb/solidping-typescript/commit/15b2c2c4cb52ef4c37b0a736211fedcfc1cb9be6) ([#10](https://github.com/fclairamb/solidping-typescript/issues/10)), [v0.61.0](https://github.com/fclairamb/solidping-typescript/commit/42e36a7cb8b1ea599bd4ac1d7063ee070d46d62e) ([#12](https://github.com/fclairamb/solidping-typescript/issues/12)), [v0.62.0](https://github.com/fclairamb/solidping-typescript/commit/1a2b3492b33841befe9c3a5b4345a7c7b2ee93e8) ([#13](https://github.com/fclairamb/solidping-typescript/issues/13)), [v0.62.1](https://github.com/fclairamb/solidping-typescript/commit/ac6ede443a4aa4afbf457d672b2c3059727246be) ([#19](https://github.com/fclairamb/solidping-typescript/issues/19))

## 0.1.0 (2026-11-29)


### Features

* TypeScript SDK generated from SolidPing's OpenAPI spec ([#5](https://github.com/fclairamb/solidping-typescript/issues/5)) ([3a3d6eb](https://github.com/fclairamb/solidping-typescript/commit/3a3d6eb333f0911a8192073175473b15faed1ef3))
