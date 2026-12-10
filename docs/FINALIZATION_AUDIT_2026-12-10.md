# MIMT — finalization audit, 10 December 2026

**Audit date:** 2026-12-10 (America/Toronto).  
**Repository:** [takatakca/mimt](https://github.com/takatakca/mimt), default branch `main`.  
**Main SHA observed:** `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`.  
**Audit branch:** `agent/mimt-finalization-20261210`; current audit/code branch SHA: `c25a9cc1329d74172512efbb84475cb4d058398d`. This branch is not production.

## Executive result

**MIMT is not proven 100% finalized or live. Do not represent it as launched.** The public marketing pages are indexable and readable, but the actual app, API, database, telecom connectivity, live release SHA, backups/rollback, and legal/provider readiness were not demonstrated. The public site currently contains divergent FR/EN and site/source statements that must be reconciled before another publication.

No production setting, database, account, secret, payment, signing credential, data record, or external message was changed. The PR is not merged because the connected GitHub interface could not verify the current Actions deployment variables or environments; merging to main would start the gated deployment workflows, so their present skip state must be proven first. The active WEB-02 consent work was not touched.

## Exact repository and GitHub evidence

- The exact repository is `takatakca/mimt`; its description identifies the MIMT telecom API/mobile app/site. A separate `takatakca/mimtcaapp` repository also exists, but it was not treated as MIMT and was not accessed or changed.
- `main` was at `dc75a3921bb9483752ab1f2f3aa189822c5a44ff` when checked. No open PRs or open issues were returned.
- Main CI run [#38942679092](https://github.com/takatakca/mimt/actions/runs/38942679092) completed successfully. Its single `check` job passed frozen pnpm install, shared package build, TypeScript, tests (including PostgreSQL concurrency), configured forms endpoint validation, website build, bilingual export, link checker unit tests, exported-link checking and static artifact publication.
- Website deployment run [#38942819041](https://github.com/takatakca/mimt/actions/runs/38942819041) and API deployment run [#38942818999](https://github.com/takatakca/mimt/actions/runs/38942818999) both concluded `skipped`. A green CI is not a deployment.
- GitHub `main` does not have a verified release SHA from the public `deploy-version.txt` endpoint. No production proof was found in the project notes.
- Several old agent branches exist. The old E911 and WEB-04 branches are behind/equal to main; the rate-limiter branch is substantially diverged and was not merged. The EN SEO branch contained tests but was behind main; its relevant logic was re-authored on the current audit branch rather than merging stale history.

## Public website observations

Public pages were retrieved through the web reader on the audit date. Crawl/cache ages differ by page; a direct authenticated browser session and the production origin should be used for final visual and HTTP verification.

| Page | Observed public copy | Risk / discrepancy |
| --- | --- | --- |
| [French plans](https://mimt.ca/forfaits/) and [English plans](https://mimt.ca/en/plans/) | Free is app-to-app only, no telephone number, with 120 app-to-app call minutes; Essential is $12.99/month; Premium is $29.99/month. Premium lists 200 outbound, 300 inbound minutes, 400 texts, 50 outbound MMS and 20 voicemail transcription minutes. | This is different from the repository's current plan source of truth. |
| [French comparison](https://mimt.ca/comparer/) | States Free has 30 outbound minutes and 50 texts, Premium $19.99, and 30-day inactivity reclamation. | Conflicts with the plans page. The reader showed an older crawl; reconfirm from a real browser before editing. |
| [French AI](https://mimt.ca/ia/) and [English AI](https://mimt.ca/en/ai/) | Name Claude/Anthropic, promise a five-minute receptionist-call limit, and publish monthly AI cost caps ($2/$10/$25 by plan). | Repository copy explicitly says provider and usage caps are not contractually confirmed. No provider contract, consent evidence or production/API enforcement was verified. These are not approved as facts by this audit. |
| [French Web app](https://mimt.ca/app-web/) | Says the Web app is in preparation and not open to the public. | Contradicts English page. |
| [English Web app](https://mimt.ca/en/web-app/) | Describes TAKATAK/SMS sign-in, browser calling, synchronized texts/voicemail and a business portal. | Public claims exceed what was proven from the repository's pre-launch WebAppPage and the unavailable live app inspection. |
| [French Business](https://mimt.ca/affaires/) and [English Business](https://mimt.ca/en/business/) | Advertise setup in five minutes, number reservation, Stripe payment, bilingual IVR, ring groups, schedules and AI receptionist. | Cannot call the offer operational without the app/API/database, provider, actual payment flow, business feature tests and legal review being proven. |
| [English home](https://mimt.ca/en/) | Shows number selection, says the number is held for ten minutes, "live as soon as you pay", free number transfer and no contract. | Repository home page instead says "Coming soon" and directs visitors to a waitlist. This is a release-state/conversion discrepancy. |

### Repository source of truth observed

- `packages/shared/src/plans.ts` still defines Free with 30 outbound PSTN minutes / 60 inbound / 50 outbound SMS; Premium at $19.99 with 500 outbound minutes / 1,000 inbound / 500 SMS; Business at $34.99 per line; Business Pro at $44.99.
- `apps/web/components/pages/AiPage.tsx` says the provider and terms are not confirmed, and the AI features remain planned.
- `apps/web/components/pages/WebAppPage.tsx` says sign-in and calling are not publicly available.
- `apps/web/components/pages/ComparePage.tsx` and home pages render proposed plans from `@mimt/shared`, so the GitHub static export cannot reproduce the current live pricing without a deliberate product/plan decision.
- `apps/mobile/README.md` still records native-device verification gaps: app-store billing, AdMob server-side reward validation, MMS upload, Android push service interaction, real AdMob/brand assets, consent reads, live lists and real-device call/CallKit/audio/push testing.
- API/Supabase notes require a separate MIMT database, applied migrations, active RLS and secrets before readiness; the project notes have no evidence those prerequisites were completed.

**No price, product capability, AI provider, usage cap, launch-status or contractual terms were edited.** Matt must confirm the commercial source of truth and the actual implemented service before these two versions are reconciled.

## Competitor benchmark

Public vendor pages checked for feature and funnel positioning (not purchased or trialled):

- **Fongo Mobile** ([official feature page](https://www.fongo.com/services/fongo-mobile/)): free Canadian local number, Canada-wide calling, unlimited Fongo-to-Fongo messaging, visual voicemail, caller ID, call waiting/forwarding, conferencing and group messaging; carrier SMS and international calling are add-ons. The free numbered offer is materially stronger than MIMT's current proposed app-to-app-only Free tier.
- **Fongo Works** ([official overview](https://www.fongo.com/services/fongo-works/), [features](https://www.fongo.com/services/fongo-works/features/)): free local business number, Canada-wide calling, automated receptionist, up to six extensions, mobile app, voicemail and forwarding; Pro is advertised at $10/month for added features. This is a significant low-price benchmark for MIMT Business.
- **Quo** ([official pricing](https://www.quo.com/pricing)): page currently offers a seven-day trial and shows $19 Starter / $33 Business per user per month on monthly billing. Starter includes a phone number, US/Canada calls and messaging, voicemail transcripts and Sona AI; Business adds summaries/transcripts, group calling, custom ring order, transfers, CRM integrations and phone menus. Currency should be confirmed before direct CAD comparison.
- **RingCentral** ([Canadian storefront pricing](https://www.ringcentral.com/ca/en/shared/content/dc/plan-pricing-updated-pricing.html)): offers Essentials/Standard/Premium tiers with US/Canada calling, business numbers, SMS/voicemail-to-text and higher-tier collaboration/API capabilities. Currency was not unambiguously exposed in the retrieved excerpt; not used as a CAD price baseline.

### UX, conversion, SEO and performance

- The competitors make their entry offer and first action clear: Fongo Mobile leads with free download and free calling; Fongo Works advertises a free business setup without card; Quo offers a visible seven-day trial and monthly/annual choice.
- MIMT's current live EN home has a prominent number-selection path and immediate activation language, but repository home code uses a waitlist/pre-launch path. The correct funnel must be chosen by Matt after the underlying live service is verified; do not drive users into payment for an unverified product.
- Source code defines 14 FR/EN route pairs and `pageMeta()` emits canonical, `fr-CA`, `en-CA` and `x-default` metadata; the sitemap code also declares language alternates. Before this audit, CI did not assert those emitted tags. The current audit branch adds checks for all 28 exported language pages.
- No numeric Lighthouse/PageSpeed/CrUX score or Core Web Vitals measurement was obtained. The PageSpeed API could not be reached from the available execution environment; no score is inferred. The public sitemap/robots endpoints and app/API health/version endpoints could not be inspected through the available reader. Direct HTTP probing from the execution environment also failed at DNS resolution, so this is **not evidence that those hosts are down**.
- A browser-based Lighthouse/PageSpeed run, live sitemap and canonical checks, and visual review at mobile/desktop widths remain required before asserting performance, accessibility or live SEO quality.

## Code guardrails on the audit branch

The branch adds non-production checks only:

1. A 14-pair bilingual export audit checks one canonical URL and exactly one reciprocal `fr-CA`, `en-CA`, and `x-default` alternate for each of the 28 exported pages, with five regression tests.
2. An AI-claim guard blocks unverified provider names (Claude/Anthropic), monthly AI spend-cap claims and five-minute duration promises from the AI pages until contract and API enforcement are confirmed, with six regression tests.
3. Both unit-test suites are wired into CI, and the static export validates the complete set of page metadata.

These checks are on `agent/mimt-finalization-20261210` at PR head `329d87604eed227085babed30b91194861437210`. PR [#2](https://github.com/takatakca/mimt/pull/2) is open; full GitHub Actions CI [#48655394241](https://github.com/takatakca/mimt/actions/runs/48655394241) completed successfully (typecheck, full tests including isolated PostgreSQL concurrency, web build, AI claim tests, static export, canonical/hreflang tests and link checks). Artifact publication was skipped for the pull_request event. PR is not merged. They do not rewrite or deploy public copy.

## Production blockers

1. **Product decision/source of truth (Matt):** confirm plan prices/caps, number/free-tier model, AI provider and caps, whether app/web/business are actually offered now, and the exact FR/EN release state. Do not share secrets in chat.
2. **Hosting proof:** authorized Coolify or hosting session; identify the exact MIMT API and website resources, verify document root and `.mimt-web-managed` marker, check the deployed commit, establish a complete backup outside docroot and test rollback. GitHub deployment variables/secrets are not proven configured.
3. **Database:** provision/identify a distinct Canada-region MIMT Supabase/PostgreSQL project (never TAKATAK's), review and apply all migrations in order, prove permissions/RLS for anon/authenticated/service roles, backups and restoration, then pass `/readyz`.
4. **Secrets and service accounts:** Matt must place the existing Twilio, Stripe, HMAC, Coolify and push credentials directly into the approved secret manager. No keys in chat; no new purchase, payment, card, paid trial or account change was made.
5. **Telecom/legal:** confirm carrier/subaccount, Canadian number regulatory requirements, 9-1-1 partner and NG9-1-1 readiness, lawful notices/acknowledgements, CRTC/CCTS and Quebec privacy/tax reviews. No real 9-1-1 test call was attempted.
6. **Native release:** real iOS/Android test devices and authorized development credentials are needed for CallKit/PushKit/FCM/VoIP audio and store billing tests; no signing or store submission.
7. **Cross-project dependency:** TAKATAK's receiving webhook must deduplicate stable outbox event IDs after crash/retry. This MIMT audit did not modify any TAKATAK repository.

## Connectors and actions not performed

- No Google Drive connector was present in the available tool list. Drive was not retried; project notes remain in GitHub.
- No purchase, paid trial, card, production signing, secret access/rotation, account change, logout, deletion, external send, live payment, phone call or production deployment was performed.
- No message was sent to `takatak@muse.ai`; the requested `TERMINÉ — MIMT` email is not prepared/sent because the project is not complete.

## Next safe sequence

1. Run the audit branch's full PR CI and record exact results.
2. Have Matt confirm the commercial/product source of truth and provide authorized read-only/secret-manager/hosting access through approved systems.
3. Verify site/app/API/DB/telecom and backups/rollback with test accounts only; resolve FR/EN content and price differences after evidence.
4. Complete native, E911-provider, legal and payment-path verification; only then consider the runbook's explicit gated deployment.
5. Verify the exact live SHA, `/readyz`, all route status, backup/rollback and post-deploy smoke tests. Do not claim LIVE before those proofs.
