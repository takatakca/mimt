## 2026-12-14 05:06 EST / 10:06 UTC — TAK Auth downstream MIMT OIDC discovery hardening

**Verdict: SOURCE/CI PROGRESS VERIFIED; LIVE AUTH ACCEPTANCE BLOCKED.**

- Exact source-level gap addressed in both current MIMT API trees: discovery response issuer was not compared to configured issuer; endpoint URLs were not constrained by HTTPS + approved origins; discovery/token requests followed redirects; remote JWKS cache was one hour.
- Primary repo PR #3: `takatakca/mimt`, branch `fix/auth-oidc-discovery-allowlist-20261214`, exact head `fe0cb7666cddc9a0ca5035b044aa7e4a38448e53`, OPEN / ready-for-review / UNMERGED. Exact CI `49260742774`, job `151553793343`, COMPLETED / SUCCESS. `pnpm typecheck` passed; API suite 23 files, 184 passed / 10 skipped; new `takatakDiscovery.test.ts` 16/16 passed; mobile 29/29 and shared 6/6 passed; public site build/static checks passed.
- Mirror repo PR #212: `takatakca/mimtcaapp`, same branch name, exact head `914939e5e7e5d8a48975317e943378853f8e65ab`, OPEN / ready-for-review / UNMERGED. CI `49260752925` check + e2e COMPLETED / SUCCESS (typecheck; 1,214 passed / 141 pre-existing skips; web/webphone builds and E2E passed). PostgreSQL run `49260752890` jobs `151553989651` and `151553990127` COMPLETED / SUCCESS: migrations/schema idempotency plus repo-contract suite 1,355 passed / zero skipped.
- The first pre-fixture run `49260486944` failed three existing `auth.test.ts` cases because their synthetic discovery omitted the issuer field. The fixture was corrected in both repos; the exact final heads above are green. This failure and correction are retained in WORKLOG.
- Implementation: exact `discovery.issuer === TAKATAK_ISSUER`; clean HTTPS URLs; token/JWKS endpoints limited to issuer origin plus explicit `TAKATAK_ALLOWED_ENDPOINT_ORIGINS`; explicit `TAKATAK_JWKS_URL` preflighted before sending authorization code; discovery/token `redirect:error`; JWKS `redirect:manual` and `cache:no-store`; JWKS in-memory cache maximum 10 minutes. `TAKATAK_ALLOWED_ENDPOINT_ORIGINS` remains empty by default; no runtime value was added. A cross-origin merged JWKS URL must be explicitly owner-approved and allowlisted.
- Scope deliberately does **not** change client IDs, redirects, nonce requirement, phone scope, issuer authority, merged-JWKS publication or key material. Supabase documentation says the OIDC nonce is optional unless requested; the owner still must decide MIMT's mandatory-nonce policy. The actual merged Auth + MIMT handoff keyset is not identified.
- Live evidence remains the 09:35 UTC read-only sample: Supabase discovery issuer `https://pcjfahhlozsseqqevimi.supabase.co/auth/v1` and public ES256 KID `e17e2689-2d2c-4112-941b-64c3ee49d0f9`; no token issued. Legacy backend healthy at served SHA `8e3614626d847e720c0c62a0ae9291486c0f844c` (43 behind backend main) with legacy RSA KID `takatak-2026-12`. V1 public health/login/MIMT JWKS returned HTTP 503; no current V1 served SHA or handoff JWKS receipt. The current verifier environment cannot independently refresh these URLs, so do not represent the 09:35 sample as a fresh 10:06 probe.
- Exact remaining owner/operator gates: confirm canonical issuer; public Auth KID(s) + configured MIMT handoff KID; merged-JWKS publisher + exact URL containing both key families; actual web/mobile client IDs and shared-vs-separate decision; registered redirects + API allowlist; nonce and phone-scope policy; authorized read-only Coolify identity, V1 deployed SHA/image/health/log/rollback receipt. No production auth transaction, runtime secret/config access, email/OTP/SMS, logout/revocation, reset, DB action, purchase, external send, merge or deployment.
- Keep PRs #3 and #212 paired; review and exact-head certify both source trees before any future merge. Do not deploy until live V1 and merged-JWKS acceptance evidence exists.

# MIMT — Relève automatique d'agent

## 15 décembre 2026 UTC — Sécurité du verrou et contrats SQL

Branche `codex/mimt-secondary-security-20261215`, base vérifiée [d291ff6143cb87e785870ab282ad38b7553e70fc](https://github.com/takatakca/mimt/commit/d291ff6143cb87e785870ab282ad38b7553e70fc). La [CI de base](https://github.com/takatakca/mimt/actions/runs/49375350349/job/151959037954) annonçait 168 tests API réussis, dix ignorés. Elle fournissait seulement la connexion de concurrence. Le fichier `.github/workflows/ci.yml` utilise maintenant deux bases temporaires séparées et refuse un rapport incomplet. [Procédure locale](../apps/api/README.md#contrats-postgresql-sur-une-instance-jetable).

Sous Node 22.24.0 et pnpm 10.28.0, installation figée, typecheck, builds API et vitrine, 178 tests API, 29 mobiles, six partagés, sept tests de liens et 1 037 liens sur 30 pages réussis. PostgreSQL 17.12 local, préambule refusé sur le mauvais nom de base. Les deux audits renvoient encore le code 1. Vérifier la CI PostgreSQL 16 sur la branche de revue. Aucun déploiement ni secret réel.

## Relève automatique MIMT — 14 décembre 2026 — continuation read-only

## Reprise MIMT — 14 décembre 2026 — contrôle successeur 36+ preuves read-only

### Décision

**NON FINALISÉ — BLOQUÉ.** La CI GitHub est verte pour le code et les notes, mais aucun SHA réellement servi ni health/readiness HTTP de production n'est prouvé. Le site marketing public est lisible par le lecteur Web, tandis que les endpoints bruts ne peuvent pas être récupérés depuis le réseau de cette session. Le contenu commercial FR/EN et la source `main` divergent sur les prix, les caps, l'IA et l'App Web. Aucune décision de Matt n'est déduite.

### Dépôt, SHA, CI et artifact

- Dépôt : `takatakca/mimt`, public, non archivé, branche par défaut `main`.
- HEAD actuel contrôlé : `b2afd6f05426f53f4a542b60338d8294ecc49142`, commit documentaire `docs(mimt): record final successor re-verification`. Branche reportée non protégée (`protected:false` dans l'objet branch GitHub).
- CI exacte du HEAD : [#49304244433](https://github.com/takatakca/mimt/actions/runs/49304244433) = `completed / success`, push sur le même SHA, run 102. Job `check` #151704325368 et toutes les étapes = success : checkout, pnpm setup/install, build shared, typecheck, tests (dont PostgreSQL isolé), endpoint form check, build Web, export bilingue, tests export/liens/ancrages et publication artifact.
- Artifact exact : `mimt-web-static`, id `16759344843`, 1 310 632 octets, digest `sha256:c5326879e2a181f7fe6ee644dfce585d2f65b8e75371680f6838ee0507231a0f`, créé 2026-12-14T14:05:13Z, expiration 2026-12-21T14:05:12Z. Artifact CI ≠ preuve de livraison.
- CD same-SHA Web [#49304492916](https://github.com/takatakca/mimt/actions/runs/49304492916) = `completed / skipped`; API [#49304492817](https://github.com/takatakca/mimt/actions/runs/49304492817) = `completed / skipped`. Aucun déploiement n'est confirmé.
- Le workflow Web reste soumis à `MIMT_WEB_DEPLOY_ENABLED=true` et `MIMT_WEB_PARITY_REVIEWED=true`, CI push-success main et cible/secrets SSH; le workflow API requiert `MIMT_API_DEPLOY_ENABLED=true` et webhook/token Coolify. Aucune valeur de variable ou secret n'a été lue ou modifiée. Aucune gate ouverte.

### Pull requests et issues

- PR #2 [bilingual SEO / AI claims guardrails](https://github.com/takatakca/mimt/pull/2) : `open`, `merged:false`, `mergeable:false`; head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, base `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`; CI PR-head #48655783242 success. Changement limité à la suite de tests, docs et guardrails; PR laissée intacte.
- PR #3 [OIDC discovery and endpoint trust](https://github.com/takatakca/mimt/pull/3) : `open`, `merged:false`, `draft:false`; head `2823f453570071df498c4a7e0c3e9c81298656d3`, base `df95d5d0df853f8db2241dd7827e5fec5b6bc7d5`; CI #49271886022 success. Deux lectures metadata pendant cette reprise retournent `mergeable:true`; les reprises précédentes ont retourné true et false de manière fluctuante. **Mergeability non fiable : ne pas l'utiliser comme feu vert.** Reviews : seule réponse de bot Claude « Code review skipped » faute de crédits d'usage; aucune revue humaine attestée, zéro fil inline. PR non touchée.
- Recherche `repo:takatakca/mimt is:issue is:open` : 0 issue ouverte.
- L'endpoint branch protection a déjà renvoyé 403 `Resource not accessible by integration`; l'objet branch expose `protected:false`. Une règle supplémentaire ne doit pas être supposée.

### Prix et limites — public vs source main

Sources publiques observées : accueil FR et EN crawlés le 14 décembre; `/forfaits/`, `/comparer/`, `/ia/`, `/app-web/`, `/accessibilite/` FR crawlés le 14 décembre; `/en/plans/`, `/en/ai/`, `/en/web-app/` crawlés il y a 3 jours; `/en/compare/` crawlée il y a 2 mois. Conserver la date de crawl avec toute conclusion anglaise.

| Offre | Site public (valeurs visibles) | `packages/shared/src/plans.ts` dans main |
|---|---|---|
| Gratuit | 120 min/mois entre applis MIMT; textos illimités entre applis; aucun vrai numéro | Free : 30 min sortantes PSTN, 60 entrantes, 50 SMS; 1 appel simultané; récupération après 30 jours |
| Essentiel | 12,99 $/mois ou 142,89 $/an; 60 min sortantes, 120 entrantes, 150 textos | Plan interne `lock` : 4,99 $/mois ou 39,99 $/an; 30 min sortantes, 60 entrantes, 50 SMS. Aucun équivalent public "Essentiel" à ce prix dans la source main |
| Premium | 29,99 $/mois ou 329,89 $/an; 200 min sortantes, 300 entrantes, 400 textos (dont 50 MMS), 20 min transcription | 19,99 $/mois; 500 min sortantes, 1 000 entrantes, 500 SMS |
| Affaires | 34,99 $/ligne/mois; 300 min sortantes, 400 entrantes, 300 textos (dont 50 MMS) | 34,99 $/ligne/mois; 1 000 min sortantes, 2 000 entrantes, 500 SMS |
| Affaires Pro | 44,99 $/ligne/mois; 350 min sortantes, 450 entrantes, 400 textos, 750 min enregistrement | 44,99 $/ligne/mois; 1 000 min sortantes, 2 000 entrantes, 1 000 SMS |

La gratuité publique de 120 minutes est app-à-app; elle ne doit pas être comparée comme si elle représentait 120 minutes PSTN. Malgré cette distinction, les limites payantes, la structure de plans et Premium ne correspondent pas à la source main. Le comparateur EN vieux de 2 mois affiche encore Free 30 min / 50 texts et Premium 19,99 $ / 500 min, identiques à l'ancien état source; les pages Plans EN 3 jours plus récentes donnent les valeurs 120 / 12,99 / 29,99 du site FR. L'âge de crawl rend le comparateur anglais non représentatif de la page EN actuelle.

### Claims IA, App Web et parité FR/EN

- Public FR `/ia/` et EN `/en/ai/` nomment Claude/Anthropic, annoncent une conversation de réceptionniste limitée à 5 minutes et plafonds IA mensuels de 2 $ Premium / 10 $ Affaires / 25 $ Affaires Pro.
- Source main `AiPage.tsx` décrit des fonctions planifiées, dit fournisseur et conditions à confirmer et précise qu'aucun plafond ni fournisseur n'est contractuellement confirmé. `check-export.mjs` bloque Claude/Anthropic et les promesses de plafond IA dans l'export public.
- Public `/app-web/` et `/en/web-app/` annoncent connexion TAKATAK ou code SMS, appels navigateur, textos, messagerie vocale et portail Affaires; le lecteur Web pour `https://app.mimt.ca/` renvoie le titre `MIMT Web` et zéro ligne de contenu.
- Source main `WebAppPage.tsx` dit `En préparation / In development` et que les connexions ne sont pas encore ouvertes au public.
- Parité FR/EN additionnelle : FR forfaits dit voicemail-to-email en préparation et portage non ouvert; EN Plans (crawl il y a 3 jours) inclut voicemail-to-email et indique `Transfers open at launch`. L'ancienne page EN Compare (crawl il y a 2 mois) affirme que le service n'a pas encore lancé, Free à 30 min et Premium à 19,99 $.
- **NO-GO éditorial et commercial.** Aucun prix, plan, limite, disponibilité, fournisseur IA ou wording légal ne doit être modifié ou propagé tant que Matt n'a pas approuvé la source canonique par écrit et que contrats/API/contrôles de coûts n'ont pas été établis.

### SEO, HTTP et preuve publique du déploiement

- Source main : `site.ts` génère les metadata canonical et alternates `fr-CA`, `en-CA`, `x-default`; `robots.ts` autorise `/` et réfère `https://mimt.ca/sitemap.xml`; `sitemap.ts` génère les routes; `check-export.mjs` valide les assets robots/sitemap et l'export local des 28 routes bilingues.
- Lecteur Web : les URL raw `/deploy-version.txt`, `/robots.txt`, `/sitemap.xml`, `api.mimt.ca/healthz` et `api.mimt.ca/readyz` ont renvoyé « not accessible ». Pas de raw response body/head/headers donc SHA servi, HTTP headers, status/JSON health/readiness, canonical/hreflang Live et sitemap Live **non certifiés**.
- Runtime lecture seule : `getent ahosts` ne retourne aucune adresse pour `mimt.ca`, `api.mimt.ca` et `app.mimt.ca`. GET antérieurs : curl code 6 `Could not resolve host`. HEAD (max 5 s) : `mimt.ca/deploy-version.txt` = `curl: (6) Could not resolve host: mimt.ca` (exit 6); `api.mimt.ca/healthz` = `curl: (28) Resolving timed out after 5001 milliseconds` (exit 28); `api.mimt.ca/readyz` = `curl: (6) Could not resolve host: api.mimt.ca` (exit 6); `mimt.ca/robots.txt` = `curl: (28) Resolving timed out after 5000 milliseconds` (exit 28); `mimt.ca/sitemap.xml` = `curl: (6) Could not resolve host: mimt.ca` (exit 6). Aucun HTTP status ou header reçu.
- **Limite DNS/réseau de l'environnement de vérification**, pas preuve de panne publique. Le texte marketing consultable par le lecteur Web ne démontre pas le SHA réellement servi ou le runtime API.
- Accessibilité publique : la page FR vise WCAG 2.1 AA, décrit skip-link, titres, alt, langue, focus visible et réduction d'animation; elle nomme le sélecteur de numéro et la démo vocale IA comme éléments difficiles au lecteur d'écran. Déclaration/objectif ≠ audit WCAG certifié.

### Google Drive et limites d'accès

- Avant audit et après lecture GitHub : recherche Google Drive retourne exactement `status=DISABLED_BY_ADMIN`, `installation_policy=NOT_AVAILABLE`, `installed=false`. Aucun outil Drive de lecture/écriture n'est disponible. Les notes Drive n'ont donc pas pu être lues et aucune synchronisation ne peut être revendiquée.
- Aucune action Coolify effectuée; aucun secret ni PII consulté. Aucun incident HTTP 503 n'a été observé dans cette reprise. Ne pas confondre l'erreur DNS de cette session avec un 503 Coolify.
- `main` non protégé selon l'objet branch; aucun secret/gate modifié. Aucune commande, compte, OTP, appel, commande réelle, achat, paiement ou email.

### Contrôles indépendants (41)

1. Identité et métadonnées du dépôt; 2. branche/main SHA; 3. AGENTS.md; 4. AGENT_HANDOFF; 5. PROJECT_STATUS; 6. TASK_QUEUE; 7. DEPLOYMENT; 8. DECISIONS; 9. WORKLOG; 10. découverte d'accès Drive; 11. CI run exact SHA; 12. workflow-runs par SHA; 13. job et toutes les étapes CI; 14. artifact/digest/expiration; 15. CD Web exact-SHA; 16. CD API exact-SHA; 17–18. deux lectures PR #2; 19–20. deux lectures PR #3; 21. CI de PR #2; 22. CI de PR #3; 23. fichiers/reviews/threads des deux PR; 24. recherche issues; 25. source plans.ts; 26. source MIMT-MVP; 27. HomePage/PlansPage/ComparePage; 28. AiPage/WebAppPage/export guard; 29. canonical/hreflang source; 30. robots source; 31. sitemap source; 32. accueil FR; 33. accueil EN; 34. forfaits FR; 35. plans EN; 36. IA FR et EN; 37. comparer FR et EN (date de crawl notée); 38. App Web FR/EN et app root; 39. accessibilité FR; 40. raw endpoint opens + DNS/getent; 41. curl GET/HEAD exact errors.
- Seconde re-vérification après note initiale à réaliser après le commit documentaire et la tentative Drive, puis rapporter le SHA final des notes, CI et CD.


### Prochaine reprise

Démarrer par vérifier le HEAD/CI de ce commit de notes, puis PR #2/#3 et issues. Le premier blocage produit reste la décision de Matt sur l'offre/caps, claims IA, portage/voicemail et disponibilité App Web. L'accès réseau doit ensuite fournir raw SHA, HTTP headers, health/readiness, robots/sitemap et canonical/hreflang. Garder PR #2/#3 ouvertes jusqu'à revue humaine; la mergeability fluctuante de #3 n'est pas un feu vert. Puis seulement staging, infra et validation opérateur après autorisation distincte. **NON FINALISÉ — BLOQUÉ.**


### Addendum — seconde re-vérification après commit de notes — 14 décembre 2026, 09:03 EST

- **HEAD final de cette passe :** `main` = `3d5707aa10835376cf292328cdba516543ed3bd7`; les six fichiers documentaires modifiés (PROJECT_STATUS, TASK_QUEUE, DEPLOYMENT, DECISIONS, AGENT_HANDOFF, WORKLOG) sont relus après le push et contiennent le statut successor.
- **CI note commit #3d5707a :** [#49303833945](https://github.com/takatakca/mimt/actions/runs/49303833945) = `completed / success`. Ses workflows Web [#49303838936](https://github.com/takatakca/mimt/actions/runs/49303838936) et API [#49304039662](https://github.com/takatakca/mimt/actions/runs/49304039662) sont `completed / skipped`.
- **Correction du snapshot claim :** la CI du commit de claim WORKLOG `814429cc8d741fa95caedac354819340d7b651a6`, qui était encore `in_progress` au relevé initial, s'est terminée `completed / success` ([#49303129736](https://github.com/takatakca/mimt/actions/runs/49303129736)). Il s'agit d'une validation de documentation seulement, pas d'une preuve de déploiement.
- **PRs revalidées :** PR #2 reste open/unmerged/mergeable false, CI #48655783242 success; PR #3 reste open/unmerged, head `2823f453570071df498c4a7e0c3e9c81298656d3`, CI #49271886022 success. L'indicateur mergeability de PR #3 a alterné false/true/false/true selon les lectures indépendantes; le statut est donc **instable** et ne doit pas servir de feu vert. Aucune revue humaine n'est enregistrée. Issue ouverte : zéro.
- **Relecture publique seconde passe :** accueil FR/EN, forfaits FR, IA FR, App Web FR, accessibilité FR et comparateur anglais ont renvoyé les mêmes revendications et les mêmes divergences. Le comparateur anglais demeure un crawl âgé de deux mois; l'App Web `app.mimt.ca` ne livre aucune ligne lisible. Cette lecture ne vérifie toujours pas la fonctionnalité réelle de l'App Web ou l'API.
- **Aucun changement autre que les notes** : aucun code, merge PR, secret, gate, DB, DNS, Coolify, SSH, deployment, restart, suppression, courriel, achat, paiement ou transaction.
- **Verdict maintenu : NON FINALISÉ.**


## Relève successorale MIMT — 14 décembre 2026 — 25 contrôles / seconde passe

## Reprise MIMT — 14 décembre 2026 — successeur / 25 contrôles read-only

- **État de décision : BLOQUÉ / NON FINALISÉ.** Cette reprise ne certifie ni le service public à 100 %, ni une publication, ni la conformité télécom/juridique. Aucun arbitrage produit n'est attribué à Matt. Périmètre strictement MIMT, inspections GET/lecture seule et mise à jour documentaire seulement.
- **HEAD de code vérifié avant ce commit de notes :** `main` = `0f4973bf21e7cecde7c9a7c55733e6804b7236f1` (14 décembre, 13:41:30 UTC), dépôt public `takatakca/mimt`. La note de claim temporaire a été ajoutée à `WORKLOG.md` au commit `814429cc8d741fa95caedac354819340d7b651a6`; son CI #49303129736 était `in_progress` lors du dernier relevé et n'est pas considérée comme preuve LIVE ou de release. Ce commit documentaire ci-présent est construit sur ce HEAD et doit être suivi séparément jusqu'à conclusion CI.
- **CI du code source au SHA exact :** run [#49299831369](https://github.com/takatakca/mimt/actions/runs/49299831369) = `completed / success`, push sur `main`, exact SHA `0f4973b`. Job `check` #151688891563 : installation pnpm, build shared, typecheck, tests dont concurrence PostgreSQL isolée, vérification endpoint formulaires, build Web, export bilingue, tests export/liens/ancrages, artifact — toutes étapes `success`.
- **Artifact de ce run :** `mimt-web-static`, id `16759630858`, taille empaquetée `1,310,511` octets, digest `sha256:af074b978007319cb6e370c58cef36a593a012bb984ec73d7fce6402c196b9f2`, expiration `2026-12-21T13:42:38Z`. Un artifact CI n'est pas une preuve de déploiement.
- **CD same-SHA :** Web [#49300068433](https://github.com/takatakca/mimt/actions/runs/49300068433) = `completed / skipped`, job #151689730367 skipped. API [#49300068354](https://github.com/takatakca/mimt/actions/runs/49300068354) = `completed / skipped`, job #151689730787 skipped. Aucun déploiement n'a été exécuté ou prouvé.
- **Branches / protection :** l'objet GitHub `main` renvoie `protected:false`, `protection.enabled:false`, vérifications requises absentes/enforcement `off`. L'endpoint distinct branch-protection a renvoyé exactement HTTP 403 `Resource not accessible by integration`; aucune protection ou règleset supplémentaire n'a été certifiée.
- **PR #2 :** [WEB bilingual SEO/AI claims guardrails](https://github.com/takatakca/mimt/pull/2) est `open`, `merged:false`, `mergeable:false`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, base SHA `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`; CI #48655783242 success. Aucune revue humaine enregistrée; seule réponse du bot Claude indique « Code review skipped » faute de crédits; aucun fil inline. PR laissée intacte.
- **PR #3 :** [TAKATAK OIDC discovery and endpoint trust](https://github.com/takatakca/mimt/pull/3) est `open`, `merged:false`, `draft:false`, head `2823f453570071df498c4a7e0c3e9c81298656d3`, base `df95d5d0df853f8db2241dd7827e5fec5b6bc7d5`, 9 commits / 7 fichiers, mergeable true à la lecture; CI exact-head #49271886022 success. Aucun avis technique humain / aucun fil inline; Claude bot a indiqué « Code review skipped » faute de crédits. PR non fusionnée/non modifiée/non déployée.
- **Issues :** recherche GitHub `repo:takatakca/mimt is:issue is:open` = 0 issue ouverte. PR #2 et #3 demeurent les deux PR ouvertes.
- **Contrôle de sécurité :** le `main` audité conserve encore l'ancienne implémentation OIDC dans `apps/api/src/auth/takatak.ts` : discovery sans égalité stricte du claim issuer, URLs token/JWKS sans allowlist d'origine dans le code main, redirections non refusées explicitement et cache JWKS d'une heure. PR #3 propose des garde-fous (issuer égal à la valeur configurée, endpoints HTTPS/origines autorisées, redirect refusé pour discovery/token, JWKS redirect manuel/no-store, cache 10 min et tests de frontières de confiance). Cela réduit le risque si revu et fusionné, mais **n'est pas présent sur main ni prouvé en production**. Les clés/KID réels, issuer, clients, redirects, publisher/URL merged JWKS, nonce et phone scope restent à confirmer par l'owner. Aucun secret ni environnement runtime consulté.
- **Pages publiques recrawlées :** accueil FR/EN, forfaits FR/EN, comparer FR/EN, IA FR/EN, App Web FR/EN, Affaires FR, accessibilité FR et 9-1-1 FR sont lisibles. `app.mimt.ca` ne fournit aucune ligne lisible au lecteur (titre seul / 0 lignes selon l'outil); aucune connexion, code SMS, appel, essai de paiement ou soumission n'a été faite.
- **Divergence produit LIVE ↔ main (NO-GO éditorial P0) :** live FR affiche Free = 120 min app-à-app, Essentiel 12,99 $/mois, Premium 29,99 $/mois avec 200 min sortantes / 300 entrantes / 400 textos; main `packages/shared/src/plans.ts` affiche Free = 30 min PSTN sortantes / 60 entrantes / 50 SMS, Premium = 19,99 $ avec 500/1000/500 caps. LIVE AI page identifie Claude/Anthropic, conversation IA 5 min et plafonds de coût mensuel 2 $ / 10 $ / 25 $; `main` `AiPage.tsx` déclare fonctions planifiées, fournisseur/conditions à confirmer, et `check-export.mjs` refuse Claude/Anthropic/AI monthly cap dans l'export. LIVE App Web affirme compte commun, login TAKATAK/SMS, appels/textos/voicemail/Business portal; `main` `WebAppPage.tsx` dit « In development / not yet publicly available ». Aucun prix, claim, fournisseur ou disponibilité changé.
- **Parité FR/EN :** FR forfaits dit voicemail-to-email « En préparation » et portage « pas encore ouvert »; EN Plans inclut voicemail-to-email et affirme transfert sans frais « Transfers open at launch ». EN comparer est un crawl vieux de 2 mois et affiche encore 30 min / 50 texts, Premium 19,99 $, et features non disponibles; FR comparer crawlé aujourd'hui affiche Free 120 min / Premium 29,99 $. FR Affaires indique portage en préparation; EN Plans présente une offre de portage ouverte au lancement. Ce sont des états et dates de crawl différents; ne pas les traiter comme la même version.
- **SEO :** le source main a 14 paires FR/EN, canonical et hreflang fr-CA/en-CA/x-default dans `site.ts`, `robots.ts` autorise `/` et référence `https://mimt.ca/sitemap.xml`, `sitemap.ts` génère les routes; CI export checke assets + 28 pages. Le Web reader ne montre pas les raw HTML `head`, `robots.txt` ni `sitemap.xml`; le live canonical/hreflang/robots/sitemap reste donc non certifié. Aucun Search Console / recrawl n'a été lancé.
- **Accessibilité :** la page publique vise WCAG 2.1 AA et documente un lien skip-to-content, structure des titres, alt, langue, focus visible, réduction d'animation; elle reconnaît explicitement que le sélecteur de numéro et la démo IA vocale sont plus difficiles avec lecteur d'écran. Ceci n'est pas un audit WCAG certifié. Tests manuels clavier/VoiceOver/TalkBack sur navigateurs/devices autorisés restent P1.
- **Performance :** note d'audit indépendante 08:41 EST sur un build main antérieur (#49299263346 / SHA `9cda473ce0fd3c0467a004c850f5a7f7c7233049`) : HTML 25,8–76,2 kB, JS référencé 569–575 kB brut (≈174–177 kB gzip), CSS 23,2 kB brut (≈5,5 kB gzip), 4 fontes WOFF2 préchargées ≈236,8 kB, 13–14 requêtes locales initiales. Estimations d'artifact seulement, pas profil du nouveau artifact exact ni CWV LIVE; aucun LCP/INP/CLS/TTFB inventé. Lighthouse mobile/desktop demeure bloqué par l'observabilité réseau.
- **Sécu / conformité publique :** la page 9-1-1 rappelle panne Internet/courant, adresse enregistrée et limites T9-1-1; confidentialité publique mentionne fournisseurs/transferts hors Québec/Canada et évaluation avant lancement. Les mentions publiques et l'avis juridique `LegalReview` à valider dans le code ne constituent pas une preuve d'approbation juridique, de carrier, de CRTC/CCTS ou Loi 25. Confirmations écrites owner/opérateur/conformité requises.
- **Endpoints / réseau :** re-probe local read-only du 14 décembre : `getent ahosts` retourne zéro adresse pour `mimt.ca`, `api.mimt.ca`, `app.mimt.ca`; `curl` renvoie exactement `curl: (6) Could not resolve host: mimt.ca`, `curl: (6) Could not resolve host: api.mimt.ca`, `curl: (6) Could not resolve host: app.mimt.ca` pour `/deploy-version.txt`, `/healthz`, `/readyz`, `app.mimt.ca/` et `mimt.ca/en/`. Le lecteur Web n'accède pas non plus à /healthz, /readyz, deploy-version.txt, robots.txt et sitemap.xml. **Limite DNS/réseau de cette session; ce n'est pas un diagnostic de panne publique.** Aucun SHA live, header HTTP, readiness ou parcours App Web réel certifié.
- **Coolify :** aucun appel à Coolify, aucun webhook/token lu ou utilisé, aucune action d'exécution. Recherche dans les notes MIMT pour incident `Coolify 503` = aucun résultat; aucun 503 observé à citer verbatim dans ce cycle. Dépendance parkée en attente d'accès et d'autorisation ciblés.
- **Drive :** tentative de découverte Google Drive effectuée; le connecteur retourne exactement `status=DISABLED_BY_ADMIN`, `installation_policy=NOT_AVAILABLE`, `installed=false`. Synchronisation Drive impossible; aucune prétention de sync. Notes GitHub seulement.
- **25 contrôles indépendants et seconde vérification :** (1) identité/état du dépôt; (2) AGENTS.md; (3) cinq notes de continuité + WORKLOG; (4) HEAD + date/message/branche; (5) comparaison d'ancêtres entre l'ancien HEAD et le nouveau; (6) état protection `main`; (7) CI #49299831369 et chaque étape; (8) artifact exact/digest/expiration; (9) CD Web même SHA; (10) CD API même SHA; (11) PR #2/head/base/mergeability/CI/reviews/threads; (12) PR #3/head/base/mergeability/CI/reviews/threads; (13) issues ouvertes; (14) valeurs/caps source `plans.ts`; (15) code OIDC main vs diff PR #3; (16) routes publiques FR; (17) routes publiques EN + comparaison des dates de crawl; (18) pricing / transfert / voicemail parity; (19) claims IA et limitations; (20) claims App Web vs page réelle app; (21) SEO source et URLs raw LIVE; (22) accessibilité publique/source; (23) profil performance artifact historique; (24) 9-1-1/confidentialité/legal review; (25) DNS + curl exact sur cinq endpoints. La seconde vérification a ensuite relu le HEAD, les PRs, la file d'issues, les dernières Actions runs, le WORKLOG et le début de TASK_QUEUE après le commit claim.
- **Aucun changement produit/production :** pas de merge ou commentaire PR, pas de code édité, pas de secrets/variables interrogés ou modifiés, pas de base de données/migration/RLS, DNS, Coolify, SSH, déploiement, restart, suppression, compte, téléphone, OTP, appel, achat, paiement, commande, email ou message externe.


### Reprise exacte
Reprendre sur le dernier `main` après le commit documentaire ci-présent. Refaire immédiatement une seconde lecture indépendante du SHA/Actions/PRs/issues et du haut de ces notes. Puis traiter la file `docs/TASK_QUEUE.md` dans l'ordre P0. Ne pas répéter un audit déjà enregistré sans nouvel élément; ne pas fusionner PR #2 ou #3, ne pas toucher à WEB-02, ne pas lire de secret, ne pas appeler Coolify, ne pas déployer. **NON FINALISÉ.**


## Reprise MIMT — 14 décembre 2026 — cycle 3 / état de clôture de cette reprise

- **HEAD vérifié avant cette mise à jour :** `1ce948d2592965613d5204aa7912b281bbbce03d`, dépôt `takatakca/mimt`, branche `main`, public/non archivé. CI cycle 2 [#49243905261](https://github.com/takatakca/mimt/actions/runs/49243905261) = `completed / success`, job `check` et toutes les étapes en succès. Sur ce même SHA, CD Web [#49244072118](https://github.com/takatakca/mimt/actions/runs/49244072118) et API [#49244072047](https://github.com/takatakca/mimt/actions/runs/49244072047) = `completed / skipped`; aucun déploiement.
- **Historique des 3 cycles :** vérification initiale sur `17dd9ba7bde7290be18e10c1748d7d46b7dc7026`, CI #48832189865 success, CD Web/API #48832405601/#48832405248 skipped; cycle 1 notes commit `2ac5c55a0e3cbdd9cddc008ba1f19d5b2b6bd671`, CI #49243626958 success, CD Web/API #49243898740/#49243898748 skipped; cycle 2 notes commit `1ce948d2592965613d5204aa7912b281bbbce03d`, CI #49243905261 success, CD Web/API #49244072118/#49244072047 skipped. Tous les runs CI suivis à leur conclusion.
- **Contrôle LIVE cycle 3 :** lecteur Web : accueil FR `https://mimt.ca/`, accueil EN `https://mimt.ca/en/`, comparateur `/comparer/`, IA `/ia/` et App Web marketing `/app-web/` lisibles; `https://app.mimt.ca/` renvoie seulement le titre « MIMT Web », sans lignes de contenu; `/deploy-version.txt`, `api.mimt.ca/healthz` et `api.mimt.ca/readyz` restent non accessibles via ce lecteur. Runtime indépendant : `curl: (6) Could not resolve host` sur chacune des cinq URL (version, healthz, readyz, app, EN); `getent ahosts` renvoie zéro adresse pour `mimt.ca`, `api.mimt.ca`, `app.mimt.ca`. **Limite DNS/réseau de cette session, pas preuve d'une panne publique.** Aucun SHA LIVE, statut API, connexion, appel ou parcours App Web n'est prouvé.
- **Contenu et parité :** public FR/EN continue d'annoncer Gratuit à 120 min MIMT↔MIMT, Essentiel 12,99 $, Premium 29,99 $, fonctions IA nommant Claude/Anthropic et App Web avec login/appels/textos. `main` garde Free à 30 min PSTN sortantes/50 SMS et Premium à 19,99 $, plus les statuts waitlist/Coming soon, App Web « not yet publicly available », IA « planned/not yet available » et fournisseur/conditions non confirmés. La FAQ publique présente aussi les prix comme proposés et confirmés avant paiement. Divergence réelle, à arbitrer par le propriétaire; aucun changement de prix/produit/copy/fournisseur n'a été fait.
- **PR #2 / WEB-02 :** reste `open`, non fusionnée, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`; CI PR #48655783242 success. La valeur GitHub mergeability a varié : précédente lecture `false/dirty`, dernière lecture `null/unknown`; ne pas considérer mergeability résolue. PR #2 et fichiers WEB-02 non touchés.
- **Drive :** aucun outil Drive n'est exposé dans la session; les notes antérieures précisent `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`. Synchronisation impossible; notes GitHub seulement.
- **Statut : BLOQUÉ / NON TERMINÉ.** Les deux workflows déploiement sont explicitement conditionnés par activation et approbations; leurs valeurs/secret values ne sont pas exposées ici, non lues et non modifiées. Blocage produit exact : validation écrite du propriétaire de l'offre/prix/claims, du fournisseur/traitement IA et du statut de disponibilité App Web. Blocage infrastructure exact : autorisation d'activation des gates + cible/identité SSH et secrets SSH/known_hosts via coffre, ou Coolify webhook/token via coffre; staging, base MIMT Canada, backup/rollback, accès migrations/RLS. Blocage opérateur/conformité exact : confirmer carrier, méthode 9-1-1, CRTC/CCTS/Loi 25/confidentialité et comptes/appareils natifs pour E2E. Blocage de vérification : DNS/réseau runtime ci-dessus.
- **Prochaine étape précise :** propriétaire produit approuve par écrit l'offre, les prix, les claims IA et l'accès App Web; responsable infra fournit autorisations et accès ciblés SSH ou Coolify via gestionnaire de secrets, staging + DB Canada + backup/rollback + migrations/RLS; responsable opérateur/conformité confirme carrier/9-1-1/CRTC/CCTS/Loi 25 et fournit appareils/comptes de test. Ensuite seulement : revue FR/EN en staging, backup, audit/migrations/RLS, tests readiness et E2E autorisés, activation contrôlée des gates, déploiement et vérification indépendante du SHA servi + health/readiness + parcours publics.
- Aucun courriel, achat, paiement, commande, partage PII, secret, changement DNS/gate/DB, déploiement, merge PR #2 ni modification WEB-02.

---


## Reprise MIMT — 14 décembre 2026 — cycle 2

- **HEAD au début du cycle :** `2ac5c55a0e3cbdd9cddc008ba1f19d5b2b6bd671`; CI du commit documentaire #49243626958 déclenchée et suivie, résultat encore `in_progress` lors du point de contrôle. Ce run doit être suivi jusqu'à conclusion.
- **Pages publiques lisibles aujourd'hui :** `https://mimt.ca/`, `/en/`, `/comparer/`, `/ia/` et `/app-web/` renvoient du contenu au lecteur Web. La page FR affiche Gratuit à 120 min app↔app, Essentiel 12,99 $ et Premium 29,99 $; le comparateur reprend 120 min app↔app et Premium 29,99 $. La FAQ publique précise que les prix sont proposés et confirmés avant toute inscription payante. La page IA nomme Claude/Anthropic, annonce une réceptionniste limitée à 5 minutes et des plafonds IA mensuels; la page App Web décrit appels, textos, messagerie vocale et portail.
- **Source `main` au HEAD ci-dessus :** `packages/shared/src/plans.ts` fixe Free à 30 min sortantes PSTN, 60 min entrantes, 50 SMS sortants et Premium à 19,99 $. `apps/web/components/pages/HomePage.tsx` conserve le badge Coming soon, la liste d'attente, des fonctions IA planifiées et « Launch to come » pour l'App Web. `WebAppPage.tsx` précise « In development » et « not yet publicly available »; `AiPage.tsx` précise que les fonctions sont planifiées, sans fournisseur ni plafond contractuellement confirmé. Écart public/source important; **aucun prix, claim, statut de disponibilité ou fournisseur n'est modifié** sans décision produit écrite et preuve.
- **Conditions vérifiées dans les workflows (sans lecture des secrets) :** Web exige `MIMT_WEB_DEPLOY_ENABLED == 'true'`, `MIMT_WEB_PARITY_REVIEWED == 'true'`, une CI push réussie sur `main` du même dépôt, les variables HOST/PORT/USER/REMOTE_DIR et les secrets SSH private key/known_hosts; le workflow refuse un SHA périmé, exige le marqueur distant `.mimt-web-managed = mimt.ca`, sauvegarde avant transfert, n'utilise pas `rsync --delete` et vérifie `deploy-version.txt` contre le SHA. API exige `MIMT_API_DEPLOY_ENABLED == 'true'`, une CI push réussie sur `main` du même dépôt, les secrets webhook/token Coolify, vérifie le commit réellement déployé et `/readyz` (`.ok=true`, `.db=up`, `.twilio=true`, `.stripe=true`). Les valeurs des variables/secrets ne sont pas exposées à cette session; elles n'ont pas été lues ni changées. Les CD #48832405601/#48832405248 sur le HEAD initial étaient `skipped`.
- **Probe endpoints depuis le runtime :** `curl` a retourné exactement `curl: (6) Could not resolve host` pour `mimt.ca`, `api.mimt.ca` et `app.mimt.ca` sur les cinq URL `/deploy-version.txt`, `/healthz`, `/readyz`, `app.mimt.ca/` et `mimt.ca/en/`; `getent ahosts` n'a retourné aucune adresse pour ces trois hôtes. Le lecteur Web peut pourtant lire les pages marketing ci-dessus. **C'est une limite DNS/réseau de l'environnement de test, pas une preuve de panne publique.** Aucun SHA servi, readiness API, connexion ou appel App Web réel n'est prouvé.
- **PR #2 / WEB-02 :** reste `open`, non fusionnée, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, `mergeable:false / dirty`; check CI #48655783242 = success. Non touchée, non fusionnée.
- **Drive :** aucun outil/connecteur Drive disponible dans la session; les notes précédentes indiquent `DISABLED_BY_ADMIN / NOT_AVAILABLE`. Aucune synchronisation possible ou revendiquée.
- **Blocages non résolus :** décision écrite du propriétaire sur offre/prix/copy/IA/App Web; approbation explicite des gates et accès SSH/Coolify fournis par coffre; staging, DB MIMT Canada, sauvegarde/rollback et accès migrations/RLS; confirmation carrier, 9-1-1, CRTC/CCTS, Loi 25 et comptes/appareils pour E2E. Aucun secret/gate/DB/DNS/production modifié; aucun courriel, achat, paiement ou commande.
- **Suite :** suivre CI #49243626958 jusqu'à sa conclusion; poursuivre les probes LIVE en lecture seule; réaliser cycle 3 et republier/re-lire les notes. Aucun déploiement avant réception des décisions et accès autorisés.

---


## Reprise MIMT — 14 décembre 2026 — cycle 1

- **Dépôt / HEAD :** `main` sur `17dd9ba7bde7290be18e10c1748d7d46b7dc7026` (commit de notes du 11 décembre). Dépôt `takatakca/mimt`, non archivé; accès GitHub lecture/écriture disponible.
- **CI du HEAD exact :** [#48832189865](https://github.com/takatakca/mimt/actions/runs/48832189865) = `completed / success`. Job `check` et toutes ses étapes réussis : installation pnpm, build shared, typecheck, tests PostgreSQL isolés, contrôle endpoint formulaires, build site, export bilingue, tests et vérification liens/ancrages, publication artifact.
- **CD sur le même HEAD :** Web [#48832405601](https://github.com/takatakca/mimt/actions/runs/48832405601) et API [#48832405248](https://github.com/takatakca/mimt/actions/runs/48832405248) = `completed / skipped`. Aucun déploiement exécuté.
- **PR #2 / WEB-02 :** `test(web): enforce bilingual SEO and AI claim guardrails`, toujours `open`, non fusionnée, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`; GitHub retourne actuellement `mergeable:false / mergeable_state:dirty`. Le check CI #48655783242 = success; état PR inchangé et non touché.
- **LIVE public :** `https://mimt.ca/en/` a retourné le contenu HTML/textuel le 14 décembre. Le lecteur Web n'a pas pu récupérer `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz` ni `https://app.mimt.ca/`. Cela ne prouve pas une panne publique. Aucun SHA servi, état API ou parcours App Web n'est attesté.
- **Google Drive :** aucun outil/connecteur Drive n'est exposé dans les outils disponibles pour cette reprise; les notes antérieures indiquent `DISABLED_BY_ADMIN / NOT_AVAILABLE`. Aucune synchronisation Drive n'est possible ou revendiquée; notes GitHub seulement.
- **Périmètre :** vérification et documentation seulement. Aucun courriel, achat/paiement/commande, changement de prix ou de claims, modification PR #2/WEB-02, secret, DB, gate, DNS ou déploiement.
- **Suite :** analyser la concordance du contenu public anglais avec les sources `main`, confirmer les conditions exactes des workflows sans lire ni changer les secrets, puis réessayer indépendamment les endpoints publics et mettre à jour cette relève avec les résultats. Statut final à conserver : non terminé tant que LIVE et les autorisations propriétaires ne sont pas prouvés.

---


## CI/CD et état LIVE — 11 décembre 2026 — HEAD vérifié `e1697dabe23edcc8df0e61251bc4cc422f58db4b`

- **CI :** [#48831819290](https://github.com/takatakca/mimt/actions/runs/48831819290) = **success**, toutes les étapes réussies (pnpm install, build shared, typecheck, tests PostgreSQL isolés, formulaire endpoint check, build du site, export FR/EN, tests et vérification des liens/ancrages, publication de l'artifact).
- **Déploiements sur ce HEAD :** Web [#48832050201](https://github.com/takatakca/mimt/actions/runs/48832050201) et API [#48832050454](https://github.com/takatakca/mimt/actions/runs/48832050454) = **skipped**. Aucun déploiement.
- **Preuve LIVE :** les cinq URL demandées — `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz`, `https://app.mimt.ca/`, `https://mimt.ca/en/` — ne sont pas récupérables via le lecteur Web. Les cinq tentatives curl échouent en résolution DNS (`Could not resolve host` pour mimt.ca/api.mimt.ca/app.mimt.ca) et `getent ahosts` ne trouve aucune adresse. Aucune preuve du SHA servi, de health/readiness, du parcours App Web ni de l'anglais. Il s'agit de la limite réseau/DNS de cette vérification, pas d'une preuve que les domaines ou services publics sont en panne.
- **PR #2 :** toujours **open**, `merged:false`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`. La réponse récente est `mergeable:false / mergeable_state:dirty`; d'autres lectures proches avaient retourné `null/unknown`. La mergeabilité n'est donc pas tenue pour stable; PR #2 reste inchangée/non fusionnée. WEB-02 laissé intact.
- **Drive :** `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`; aucune écriture ni synchronisation Drive possible. Notes GitHub seulement.
- **Gates :** inchangés et fermés. Web attend les autorisations d'activation et de revue de parité, la cible SSH et ses credentials; API attend l'activation et les secrets Coolify. Ne pas activer sans approbation explicite et accès valides.
- **Blocages exacts :** propriétaire produit doit valider par écrit l'offre, les prix, les claims IA et la disponibilité de l'App Web; responsable infra doit fournir accès autorisés SSH/docroot ou Coolify + secrets par coffre, staging, DB MIMT Canada, backup/rollback et migrations/RLS; responsable opérateur/conformité doit confirmer carrier, méthode 9-1-1, CRTC/CCTS et Loi 25, puis appareils et comptes natifs pour E2E.
- **Prochaine action précise :** recueillir ces décisions/autorisations via les canaux prévus; ensuite staging et backup, audit/migrations/RLS, tests opérateur autorisés, déploiement contrôlé, preuve externe du SHA servi et vérification des cinq parcours FR/EN/API.
- Aucun courriel, achat, paiement, partage de données personnelles, secret, changement DB/gate, déploiement, PR #2 ou WEB-02 modifié.

---

## Re-vérification — 11 décembre 2026 — état courant avant notes

- **main :** HEAD `5918708632f30405aafa4ec101df7a27d5987cba`.
- **CI :** [#48829926690](https://github.com/takatakca/mimt/actions/runs/48829926690) = **success**; toutes les étapes sont réussies, dont tests PostgreSQL isolés, typecheck, build/export bilingue, contrôle de liens et publication d'artifact.
- **CD sur le même SHA :** Web [#48830108688](https://github.com/takatakca/mimt/actions/runs/48830108688) et API [#48830108762](https://github.com/takatakca/mimt/actions/runs/48830108762) = **skipped**; aucun déploiement.
- **LIVE :** les cinq URL (`/deploy-version.txt`, `/healthz`, `/readyz`, App Web et `/en/`) ont été ouvertes par le lecteur Web sans récupération. Les cinq requêtes curl échouent à résoudre leurs hôtes (`Could not resolve host`); `getent ahosts` ne trouve aucune adresse pour `mimt.ca`, `api.mimt.ca`, `app.mimt.ca`. Aucune preuve de SHA servi, health/readiness, App Web ou page anglaise. Cela décrit les limites de résolution DNS/réseau de cette vérification et ne démontre pas une panne publique.
- **PR #2 :** GitHub la retourne **open**, `merged:false`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, `mergeable:false`, `mergeable_state:dirty` dans la réponse la plus récente. Gardée intacte; aucun changement ni merge. WEB-02 reste réservé et intact.
- **Drive :** Google Drive `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`; écriture impossible, aucun sync revendiqué.
- **Gates :** inchangés et fermés. Web exige approbation d'activation/parité, cible et credentials SSH; API exige activation et secrets Coolify. Ne pas activer avant autorisations explicites.
- **Blocages propriétaires/opérateur :** (1) validation écrite canonique du produit, des prix et claims (IA, disponibilité App Web); (2) accès hébergeur/docroot/SSH ou Coolify et coffre de secrets; (3) staging, base distincte MIMT Canada, sauvegarde/rollback, accès migration/RLS; (4) transporteur, plan de test 9-1-1 et validation CRTC/CCTS/Loi 25; (5) appareils/comptes natifs et autorisation des tests E2E.
- **Prochaine action précise :** responsable produit confirme par écrit l'offre et les claims; responsable infra fournit autorisations et accès sécurisés SSH/Coolify, staging et DB Canada avec backup/rollback/migrations/RLS; responsable opérateur/conformité confirme carrier, exigences 9-1-1 et validations, puis fournit les appareils/comptes de test. Ensuite seulement : audit/migrations contrôlées, tests autorisés, déploiement gated, et preuve externe du SHA servi et des cinq parcours.
- Aucun courriel, achat, paiement, partage de données personnelles, secret, changement DB/gate ou déploiement effectué.

---

## Vérification — 11 décembre 2026 — HEAD `81773991d618ebb3f33181b43b96f14112daf5f6`

- CI #48829396312 : **success**, toutes les étapes vertes.
- CD Web #48829621382 et API #48829621403 : **skipped**, aucun déploiement.
- Les cinq URL LIVE demandées restent non vérifiables via le lecteur Web. `curl` ne résout pas `mimt.ca`, `api.mimt.ca` ou `app.mimt.ca`; `getent` ne renvoie aucune adresse; les endpoints DoH Google ne sont pas accessibles depuis la session. Ce sont des limites de réseau/DNS de vérification, pas une preuve de panne publique ni de disponibilité LIVE. Aucun SHA servi, `/healthz`, `/readyz`, App Web ou parité EN n'est prouvé.
- Google Drive : `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`; GitHub seulement, aucune sync Drive.
- PR #2 reste open, non fusionnée, mergeability unknown; aucun changement PR #2 ou WEB-02.
- Gates de déploiement fermés. Bloqueurs : approbation écrite de l'offre/claims/prix/disponibilité/fournisseur IA; SSH ou Coolify et secrets fournis via coffre; staging + DB MIMT Canada + backup/rollback + migrations/RLS; validations carrier/9-1-1/CRTC/CCTS/Loi 25; appareils et comptes natifs autorisés pour E2E.
- Prochaine action : les responsables produit, infra et opérateur/conformité fournissent respectivement les décisions canoniques, accès/autorisation/infra sécurisés, puis validations et appareils de test. Ensuite backup, audit/migrations/RLS, tests autorisés, déploiement contrôlé et preuve externe du SHA et des cinq parcours.
- Aucun courriel, achat, paiement, partage de données personnelles, changement secret/DB/gate ou déploiement.

---

## Vérification opérationnelle — 11 décembre 2026 — HEAD contrôlé `9b29d2ebf0119ba12a691cfbe7d92aee6112632b`

- **HEAD / branche :** `main` contrôlée sur `9b29d2ebf0119ba12a691cfbe7d92aee6112632b`.
- **CI exacte :** [#48802740788](https://github.com/takatakca/mimt/actions/runs/48802740788) = **success** sur ce SHA. Job `check` entièrement vert : setup/checkout, pnpm install, build shared, typecheck, tests avec PostgreSQL isolé, contrôle de l'endpoint public des formulaires, build du site, export bilingue, tests/audit des liens et publication de l'artifact.
- **CD sur le même SHA :** Web [#48802934857](https://github.com/takatakca/mimt/actions/runs/48802934857) = **skipped**; API [#48802934841](https://github.com/takatakca/mimt/actions/runs/48802934841) = **skipped**. Le job deploy de chacun est skipped; aucun déploiement n'a été exécuté.
- **Vérification LIVE en lecture seule :** nouveau test des cinq URL : `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz`, `https://app.mimt.ca/`, `https://mimt.ca/en/`. Cette fois les cinq sont non accessibles par le lecteur Web. Les requêtes curl HEAD échouent avec `Could not resolve host` pour les trois hôtes `mimt.ca`, `api.mimt.ca` et `app.mimt.ca`; `getent ahosts` ne retourne aucune adresse. Ce constat est une limite de résolution DNS/réseau de l'environnement de vérification et ne prouve pas que les domaines ou services publics sont en panne. Aucun SHA servi, statut HTTP/JSON de `/healthz` ou `/readyz`, parcours fonctionnel App Web ni contenu/parité EN n'est prouvé.
- **Google Drive :** statut vérifié `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`. Aucun outil Drive accessible; notes mises à jour sur GitHub seulement. Ne pas prétendre à une synchronisation Drive.
- **PR #2 / WEB-02 :** PR #2 reste **open**, `merged:false`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, `mergeable:null`, `mergeable_state: unknown`; aucune modification, aucun merge. WEB-02 est laissé intact et réservé à son fil.
- **Gates de déploiement :** laissés fermés. Le workflow Web exige `MIMT_WEB_DEPLOY_ENABLED=true`, `MIMT_WEB_PARITY_REVIEWED=true`, la cible/identité SSH et les secrets SSH/known-hosts. Le workflow API exige `MIMT_API_DEPLOY_ENABLED=true` et les secrets webhook/token Coolify. Les valeurs/approbations ne sont pas accessibles ni établies dans cette session; ne pas les inventer/activer.
- **Statut global : NON TERMINÉ / LIVE non vérifié.** Blocages précis côté propriétaire/opérateur : décision écrite du propriétaire sur les offres/prix/claims disponibles, disponibilité App Web et fournisseur IA; autorisations et accès hébergement/docroot/SSH et Coolify/secret manager; environnement staging, base MIMT Canada, accès migration/RLS, sauvegarde et rollback; contrat/carrier et validations 9-1-1, CRTC/CCTS, Loi 25/confidentialité; appareils/comptes natifs et autorisation pour E2E opérateur.
- **Prochaine action exacte :** responsable produit/propriétaire : approuver par écrit l'offre, les prix et claims canoniques; responsable infra : fournir via les canaux de secrets les autorisations/gates et accès SSH + cible ou Coolify webhook/token, ainsi que DB Canada/staging/backup/rollback et accès migration/RLS; responsable opérateur/conformité : confirmer carrier/9-1-1/CRTC/CCTS/Loi 25 et fournir appareils/comptes de test. Après réception seulement : backup, audit/migrations/RLS, tests readiness + opérateur autorisés, déploiement contrôlé, puis preuve externe du SHA servi et des cinq URL/parcours.
- Aucun courriel, achat, paiement, partage de donnée personnelle, changement secret/DB/gate ou déploiement n'a été effectué.

---

## Vérification LIVE — 11 décembre 2026 — HEAD `4e4e372a599765d5a2f0c3764680689652500340`

- **main / CI :** HEAD vérifié `4e4e372a599765d5a2f0c3764680689652500340`. CI [#48721587822](https://github.com/takatakca/mimt/actions/runs/48721587822) = **success** (job `check`, toutes les étapes, dont tests PostgreSQL isolés, export bilingue et artifact).
- **CD le plus récent sur ce SHA :** Web [#48721740875](https://github.com/takatakca/mimt/actions/runs/48721740875) = **skipped**; API [#48721740802](https://github.com/takatakca/mimt/actions/runs/48721740802) = **skipped**. Les runs précédents sur le même SHA [Web #48721635363](https://github.com/takatakca/mimt/actions/runs/48721635363) et [API #48721635396](https://github.com/takatakca/mimt/actions/runs/48721635396) sont également **skipped**. Aucun déploiement de ce SHA n'a eu lieu.
- **URLs publiques testées à nouveau :** `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz` et `https://mimt.ca/en/` sont non accessibles via le lecteur Web. `https://app.mimt.ca/` renvoie au lecteur uniquement le titre « MIMT Web » et zéro ligne de contenu; ce n'est pas une preuve de parcours App Web fonctionnel. `curl -sSIL` échoue avec `Could not resolve host` pour les trois hôtes `mimt.ca`, `api.mimt.ca`, `app.mimt.ca`. C'est une limite DNS/réseau de cette session, pas un constat que les sites publics sont en panne. Aucun SHA servi, état HTTP/JSON /healthz ou /readyz, authentification ou appel Web, ni contenu/parité EN n'est confirmé.
- **Drive :** Google Drive reste `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`; aucune capacité Drive n'est disponible. Mise à jour GitHub uniquement, aucun prétendu sync Drive.
- **PR #2 / WEB-02 :** PR #2 toujours **open**, `merged:false`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, `mergeable:null`, état `unknown`; laissée intacte. WEB-02 réservé à son fil et non modifié.
- **Gates et conditions :** aucun gate n'a été modifié. Le workflow Web exige `MIMT_WEB_DEPLOY_ENABLED == 'true'`, `MIMT_WEB_PARITY_REVIEWED == 'true'`, variables cible SSH et secrets `MIMT_WEB_SSH_PRIVATE_KEY` / `MIMT_WEB_KNOWN_HOSTS`; le workflow API exige `MIMT_API_DEPLOY_ENABLED == 'true'` et secrets `MIMT_COOLIFY_DEPLOY_WEBHOOK` / `MIMT_COOLIFY_DEPLOY_TOKEN`. Leur disponibilité/valeur n'est pas lisible par cette session; ne pas les inventer ou activer.
- **Statut : NON TERMINÉ — LIVE non vérifiable.** Blocages exacts : accès réseau/DNS de vérification live dans cette session; déploiements volontairement inactifs faute de toutes les autorisations/conditions propriétaires constatées; décision écrite du propriétaire sur l'offre/prix/claims commerciaux, disponibilité App Web et fournisseur IA; accès autorisé à l'hébergement/docroot/SSH, Coolify/secret manager, DB MIMT Canada, backup/rollback et migrations/RLS; validation transporteur/9-1-1, CRTC/CCTS, Loi 25/confidentialité et appareils/comptes natifs pour E2E.
- **Prochaine action précise :** Matt doit approuver par écrit l'offre/claims et fournir l'accès/autorisation de release, valeurs d'activation + cible SSH/clefs ou webhook/token Coolify via le gestionnaire de secrets, accès DB Canada et staging/backup/rollback, ainsi que validations télécom/légales et appareils de test. Ensuite audit/migrations/RLS, tests opérateur/readiness, déploiement contrôlé, puis preuve indépendante du SHA servi, `/healthz`, `/readyz`, App Web et `/en/`.
- Aucun courriel, achat, paiement, changement de secret, modification DB, changement de gate, déploiement ou modification de PR #2/WEB-02 effectué.

---

## Vérification — 11 décembre 2026 — CI et état LIVE

- **HEAD contrôlé avant cette mise à jour :** `9586ea1fc7e3bf84ed799fca512682543561e57b` sur `main`.
- **CI exacte :** [#48687459036](https://github.com/takatakca/mimt/actions/runs/48687459036) = **success** sur ce SHA. Le job `check` et chacune de ses étapes ont terminé en **success** (installation pnpm, build shared, typecheck, tests avec PostgreSQL isolé, vérification de l'endpoint public des formulaires, build du site, export FR/EN, tests du vérificateur de liens, contrôle des liens/ancrages et publication de l'artifact).
- **CD exact sur le même SHA :** [Web #48687638147](https://github.com/takatakca/mimt/actions/runs/48687638147) = **skipped**; [API #48687638289](https://github.com/takatakca/mimt/actions/runs/48687638289) = **skipped**. Aucun déploiement Web ou API de ce commit n'a été exécuté.
- **Vérification LIVE :** les tentatives de lecture de `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz`, `https://app.mimt.ca/` et `https://mimt.ca/en/` ne sont pas récupérables via le lecteur Web. Les requêtes curl ont échoué à résoudre `mimt.ca`, `api.mimt.ca` et `app.mimt.ca` (`Could not resolve host`). Cette limite d'accès/DNS de la session **ne prouve pas une panne publique**; elle ne fournit aucune preuve du SHA servi, de la santé/readiness API, de l'App Web ou de la parité anglaise.
- **Drive :** Google Drive reste `DISABLED_BY_ADMIN / NOT_AVAILABLE`, `installed:false`; aucun accès/outil Drive n'est disponible. Les notes sont mises à jour dans GitHub seulement; aucune écriture Drive n'est possible dans cette session.
- **PR parallèle :** PR #2, « test(web): enforce bilingual SEO and AI claim guardrails », reste **open** sur le head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`; elle n'a pas été modifiée ni fusionnée. WEB-02 reste réservé à son fil.
- **Statut global : NON TERMINÉ / LIVE non vérifié.** Les conditions des déploiements restent fermées. Bloqueurs propriétaires : décision écrite de Matt sur l'offre, prix et claims canoniques (y compris IA/disponibilité); accès autorisés à l'hébergement/docroot/SSH et Coolify/secret-manager; base dédiée MIMT Canada, sauvegarde/rollback et accès migrations/RLS; fournisseur/carrier et validations 9-1-1, télécom, CRTC/CCTS, Loi 25/confidentialité; comptes et appareils natifs pour E2E opérateur.
- **Prochaine action exacte :** obtenir ces décisions, accès et validations. Ensuite seulement : staging, backup/rollback, audit et application contrôlée des migrations/RLS, tests readiness et opérateur autorisés, déploiement gated, puis preuve du SHA servi, `/healthz`, `/readyz`, App Web et parcours anglais.
- Aucun secret, paiement, achat, changement DB, ouverture de gate, déploiement ou courriel n'a été effectué; aucun courriel ne doit être envoyé.

---

## Suivi — 10 décembre 2026, 20:06 EST

- **CI du commit de notes précédent :** [#48672478079](https://github.com/takatakca/mimt/actions/runs/48672478079) est **success** sur `cf43d4ae65db45fb701b0f7284a9ca86a89c4b69`; toutes les étapes, y compris tests PostgreSQL isolés, typecheck, export bilingue, contrôles de liens et publication de l'artifact, sont réussies.
- **CD déclenché automatiquement après cette CI :** [Web #48672645328](https://github.com/takatakca/mimt/actions/runs/48672645328) et [API #48672645418](https://github.com/takatakca/mimt/actions/runs/48672645418) sont tous deux **skipped**. Les workflows sont actifs, mais leurs conditions d'activation/approbation et secrets ne sont pas satisfaites; aucun déploiement de `cf43d4a` n'a eu lieu.
- **Endpoints re-testés :** le lecteur Web ne peut toujours pas accéder à `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz`, `https://app.mimt.ca/` ni `https://mimt.ca/en/`. Les outils de cette session ne fournissent donc ni SHA servi, ni readiness API, ni preuve de l'App Web ou de la parité anglaise. Les échecs précédents de résolution DNS curl restent une limitation de cet environnement, pas un diagnostic de panne.
- **Drive :** nouvelle recherche Plugin Directory confirme `google-drive` = `DISABLED_BY_ADMIN`, `NOT_AVAILABLE`, `installed:false`; aucun outil Drive n'est disponible. Les notes sont maintenues dans GitHub uniquement.
- **PR #2 :** toujours `open`, `merged:false`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`; `mergeable:null`, état `unknown` dans la réponse actuelle. Ne pas décrire comme dirty/mergeable, ne pas modifier ni fusionner; WEB-02 reste réservé.
- **Statut et prochaine action :** non LIVE vérifié. Attendre décision écrite de Matt sur l'offre/claims canoniques et accès autorisés à l'hébergement SSH/Coolify/secrets, DB MIMT Canada, sauvegarde/rollback, fournisseur et validations télécom/légales et appareils de test. Ensuite seulement staging, DB/migrations/RLS, tests readiness et télécom, puis CD gated et vérification du SHA servi. Aucun achat, paiement, secret, base, réglage CD ou déploiement modifié.

---
## Suivi — 10 décembre 2026, 18:24 EST — CI, CD et vérification publique

- **SHA et CI :** le code testé était 39423b5f0efcb1ad4760d020afa8d9220f91ec17. Les runs [#48665829759](https://github.com/takatakca/mimt/actions/runs/48665829759) et [#48666121804](https://github.com/takatakca/mimt/actions/runs/48666121804) sont **success**; installation, build partagé, typecheck, tests dont PostgreSQL isolé, build/export bilingue et contrôle des liens sont réussis. La reprise du journal a été poussée au commit 8072168142607b046b50b5db43d13ac107e78355; le présent commit met à jour les notes de suivi.
- **CD exact sur le SHA testé :** API [#48667121036](https://github.com/takatakca/mimt/actions/runs/48667121036) et Web [#48667121011](https://github.com/takatakca/mimt/actions/runs/48667121011) sont **skipped**. Le YAML Web exige les variables d'activation et d'approbation de parité, SSH/host keys, marqueur distant, sauvegarde et vérification de deploy-version.txt; le YAML API exige l'activation et les secrets Coolify, puis vérifie le commit et /readyz. Aucun job de déploiement n'a été exécuté pour 39423b5.
- **Endpoints :** tentatives de lecture de https://mimt.ca/deploy-version.txt, https://api.mimt.ca/healthz, https://api.mimt.ca/readyz, https://app.mimt.ca/ et https://mimt.ca/en/ non récupérées par le lecteur Web. Requêtes HTTPS curl depuis le runtime : curl: (6) Could not resolve host pour mimt.ca, api.mimt.ca, app.mimt.ca. C'est une limite de DNS/réseau de cet environnement, **pas une preuve que le service public est en panne**. Aucun SHA servi, /healthz, /readyz ou parcours App Web n'est attesté.
- **Pages publiques :** le lecteur Web a retourné le contenu actuel de https://mimt.ca/ et https://mimt.ca/comparer/. L'accueil affiche Gratuit 120 min app-à-app, Essentiel 12,99 $/mois, Premium 29,99 $/mois et activation dès paiement; la FAQ indique aussi prix proposés à confirmer avant inscription payante et App Web en préparation. Le comparateur mentionne base Canada prévue/Loi 25. Ces éléments contredisent toujours les offres et statuts pré-lancement de main; aucune copie commerciale, fournisseur IA ou claim légal n'a été modifié.
- **PR parallèle :** PR #2 reste **open / non merged**, head b7a1916765f71a6ca1bcb37e90d61fe043a1c834. La réponse API GitHub actuelle la signale mergeable=false / mergeable_state=dirty; la PR est laissée intacte, ainsi que WEB-02 et ses fichiers.
- **Accès et suite :** Google Drive reste DISABLED_BY_ADMIN / NOT_AVAILABLE; les notes sont mises à jour dans GitHub uniquement. Les accès hébergement/docroot/SSH, Coolify/secrets, DB MIMT Canada, validations contractuelles IA/telecom/9-1-1/CRTC/CCTS/Loi 25 et appareils natifs ne sont pas fournis. Prochaine tâche : décision écrite de Matt sur l'offre canonique + accès MIMT autorisés; puis staging, backup/rollback, DB/migrations/RLS, tests opérateur et déploiement gated. Garder les gates fermés. Aucun achat, paiement, appel 9-1-1, secret, DB ou déploiement modifié.

---
## Reprise — re-vérification LIVE et arbitrage des écarts publics — 10 décembre 2026

- **Périmètre relu :** `AGENTS.md`, `WORKLOG.md`, notes de relève/statut/file/déploiement/décisions, branches, PR, issues et workflows. Pas de Google Drive : le connecteur Google Drive est `DISABLED_BY_ADMIN / NOT_AVAILABLE`; aucun outil Drive n'est disponible dans cette session.
- **GitHub :** HEAD initial de cette reprise `91e2028ef473ca73c936c70e04a867e58542324a`, CI #48660165432 **success**. Les CD Web #48660396177 et API #48660396273 sur ce SHA sont **skipped**. Le worklog de reprise est réclamé au SHA `f7d269f5c4a32fea7f7ec799c4c40fec0366a6c4`; CI #48665126584 **success** (install, typecheck, tests PostgreSQL isolé, build/export Web et liens); CD Web #48665746096 et API #48665746119 **skipped**. Le commit d'audit des notes `6e2fc353da822c6c0d155b9b297d2a3ef8a944bc` a la CI #48665829759 encore **queued** lors de cette mise à jour.
- **Nouvelle vérification publique :** le lecteur Web a retourné aujourd'hui une capture textuelle de `https://mimt.ca/` et `https://mimt.ca/comparer/`. `https://app.mimt.ca/` retourne seulement un titre sans contenu textuel. Les URL `/deploy-version.txt`, `api.mimt.ca/healthz`, `api.mimt.ca/readyz`, `app.mimt.ca/` et `mimt.ca/en/` ne sont pas accessibles par le lecteur. Les requêtes HTTPS directes depuis le runtime ont échoué avec `curl: (6) Could not resolve host` pour `mimt.ca`, `api.mimt.ca` et `app.mimt.ca`. **Cela décrit la limite réseau/DNS de cet environnement, pas une panne publique démontrée.** Aucun SHA live ni état de santé API ne peut être attesté.
- **Écart produit désormais visible en FR :** le site public montre Gratuit 120 min d'appels MIMT↔MIMT, Essentiel 12,99 $/mois et Premium 29,99 $/mois, et affiche l'activation dès paiement. Le dépôt `main` garde `PLANS.free` à 30 minutes PSTN/50 SMS, `PLANS.premium` à 19,99 $ et la page Comparer reprend ces anciennes limites. Le HomePage GitHub dit « Bientôt », liste d'attente et prix proposés. La page publique affirme aussi « offert maintenant / activé dès paiement », mais son FAQ indique que les prix sont proposés et confirmés avant inscription payante. L'app Web est promue depuis l'accueil, mais le FAQ annonce qu'elle est en préparation; le dépôt `WebAppPage` dit qu'elle n'est pas ouverte au public. La page publique mentionne Claude/Anthropic; `AiPage` GitHub indique que le fournisseur/les conditions ne sont pas confirmés. **Aucun prix, plan, statut de lancement ou fournisseur n'a été modifié** : la source de vérité nécessite la décision explicite de Matt.
- **Branches réconciliées :** `agent/security-e911-exact-bypass-20261016` n'a aucun commit en avance sur main (branche en retard); `agent/security-rate-limiter-20261014` est à 44 commits derrière et son ancienne variante (100 000 buckets, purge >24 h) est moins stricte que main (50 000, purge après re-remplissage complet) : ne pas réintroduire. `agent/web01-en-seo-parity-20261016` et `agent/web-ai-claims-20261014` dupliquent les garde-fous désormais présents dans la PR #2. `agent/web04-link-attributes-20261014-3` est derrière main sans commits uniques.
- **Travail parallèle préservé :** PR #2 `test(web): enforce bilingual SEO and AI claim guardrails` reste ouverte, non fusionnée, `mergeable=true / clean`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, CI #48655783242 **success**. Ne pas toucher à sa branche ni au travail WEB-02/fichiers de consentement.
- **Accès externes :** recherche du connecteur Google Drive : désactivé par politique admin. Supabase n'est pas installé/connecté dans les outils disponibles; aucune base de production consultable. Aucun accès Coolify/Twilio/Stripe ou secret n'est exposé.
- **Blocages owner à lever :** décision commerciale canonique (plans/prix/minutes/SMS/état de lancement et funnel de paiement), confirmation du fournisseur IA et des termes/consentements, accès MIMT autorisé au docroot/SSH et au gestionnaire de secrets, projet PostgreSQL/Supabase MIMT Canada distinct avec migrations/RLS/sauvegardes/restauration, fournisseur et validation 9-1-1, CRTC/CCTS/Loi 25/taxes, comptes/appareils natifs.
- **Prochaine action exacte :** après décision produit et connexions autorisées, aligner code et site sur une seule source approuvée; tester staging + E2E + rôles/RLS + backup/rollback; déployer via les gates existants seulement après approbation et vérifier un SHA servi exact et `/readyz`. Ne jamais tester en composant le 9-1-1. Aucun achat, paiement, changement de secret ni déploiement n'a été effectué.

---

## Confirmation après mise à jour des notes — 10 décembre 2026

- Le dernier commit documentaire observé sur `main` avant cette confirmation est `bdaa5c4e94e24fc1ab275c637ca585c3eabee983`; CI #48659784958 **success** (typecheck, tests dont PostgreSQL isolé, build Web, export bilingue et vérificateur de liens).
- Les CD API #48660001117 et Web #48660000920 sur ce SHA sont **skipped**. Les relances CD #48659993821 et #48659993659 sont également **skipped**. Aucun SHA déployé n'est prouvé.
- PR parallèle #2 demeure ouverte/non fusionnée, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, CI #48655783242 **success**. Son périmètre reste réservé à l'autre fil; WEB-02 reste également hors périmètre.
- **Conclusion :** notes et CI dépôt vérifiées; statut LIVE demeure non établi. Conserver les blocages et la prochaine action décrits ci-dessous.

---

## Contrôle d'exploitation complémentaire — 10 décembre 2026, 17:08 EST

- **Périmètre :** contrôle read-only distinct du travail de la PR #2 et de WEB-02. Dépôt exact `takatakca/mimt`; branche `main` observée à `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`. CI main #38942679092 : **success**.
- **Déploiement :** les derniers jobs API #48655971113 et Web #48655971149, tous deux sur le SHA ci-dessus, sont **skipped**. Aucun déploiement de ce SHA n'est démontré.
- **Travail parallèle :** PR #2 `test(web): enforce bilingual SEO and AI claim guardrails`, branche `agent/mimt-finalization-20261210`, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, état open / mergeable / non merged; CI #48655783242 **success**. Ses fichiers/sa branche ne sont pas modifiés ici. Le travail WEB-02 et ses fichiers de consentement restent réservés à l'autre agent.
- **Contrôle public effectué le 10 décembre :** les pages marketing FR `https://mimt.ca/` et EN `https://mimt.ca/en/` sont lisibles. Le lecteur n'a pas confirmé `/deploy-version.txt`, `api.mimt.ca/healthz`, `api.mimt.ca/readyz` ni `app.mimt.ca/`. Cette limite de lecture n'est pas une preuve de panne; elle signifie que SHA servi, API, App Web et parcours télécom LIVE demeurent **non vérifiés**.
- **Blocages exacts :** décision Matt sur la source de vérité commerciale et le statut d'offre; accès autorisé à l'hébergement/docroot et au gestionnaire de secrets; base PostgreSQL/Supabase MIMT distincte en région Canada; migrations, RLS, sauvegarde/restauration; validation du fournisseur 9-1-1, des obligations CRTC/CCTS et des documents Loi 25/conditions; comptes et appareils de test natifs. Aucun projet d'un autre produit ne doit être réutilisé.
- **Connecteurs :** aucun connecteur Google Drive disponible dans cette session; les notes de continuité sont mises à jour dans GitHub seulement.
- **Prochaine action exacte :** obtenir la décision produit et les accès explicitement autorisés; ensuite vérifier la bonne base MIMT, migrations/RLS, backups/restauration et secrets dans le coffre avant tout déploiement gated. Garder les workflows fermés jusqu'à preuve; ne jamais tester en composant le 9-1-1. Aucun achat, paiement, appel, changement de secrets ou déploiement n'a été effectué.

---

## Relève du 16 octobre 2026 — OPS-03 : empêcher les acquittements périmés des webhooks TAKATAK

- **Dépôt / branche :** `takatakca/mimt`, `main`. HEAD à l'entrée `855aa1700bebb3f428993d6430768bc1b326d584` (CI [#38883358108](https://github.com/takatakca/mimt/actions/runs/38883358108) réussie). Vérification des 12 derniers commits, branches, workflows, PR/issues : aucune PR ni issue ouverte. `WEB-02` consentement demeure `active` chez un autre agent dans `WORKLOG.md` ; ses fichiers n'ont pas été touchés.
- **Dernière tâche terminée :** `OPS-03` : protéger le traitement *at-least-once* de `takatak_outbox` contre les anciens travailleurs qui terminent après qu'un second travailleur a repris le bail. `markOutboxDelivered` et `markOutboxFailed` prennent la date du bail d'origine et la vérifient atomiquement (`next_attempt_at = expectedLeaseUntil`) avec `delivered_at is null`. Si le bail a changé, retour `false` sans toucher à la ligne. Les compteurs de `deliverOutbox` n'enregistrent que des acquittements réellement appliqués. **Aucune migration ajoutée.**
- **Fichiers de code :** `apps/api/src/repo/types.ts`, `apps/api/src/repo/memory.ts`, `apps/api/src/repo/postgres.ts`, `apps/api/src/services/outbox.ts`, `apps/api/test/outbox-leasing.test.ts`, `apps/api/test/repo.contract.test.ts`. Documents : `WORKLOG.md`, les cinq `docs/` obligatoires et `apps/api/README.md`.
- **Dernier SHA de code poussé :** `2f4e8c5a38769151ffea1f618d76adba20a35505`. Première CI [#38942025805](https://github.com/takatakca/mimt/actions/runs/38942025805) a échoué sur une variable manquante dans un **test** TypeScript; commit correctif `2f4e8c5a`, puis CI [#38942191701](https://github.com/takatakca/mimt/actions/runs/38942191701) **réussie** (Node 22, `pnpm typecheck`, tests dont PostgreSQL 16 isolé, build Web et export bilingue). Le commit de mise à jour de cette relève change à nouveau HEAD : vérifier sa CI dans GitHub avant de déclarer la documentation vérifiée.
- **Déploiement :** workflows Web [#38942429951](https://github.com/takatakca/mimt/actions/runs/38942429951) et API [#38942429824](https://github.com/takatakca/mimt/actions/runs/38942429824) pour le SHA de code **skipped**. Aucun SHA démontré servi par `mimt.ca` ou `api.mimt.ca`. Aucun appel réel Twilio/933/9-1-1, aucune opération de base en production.
- **Blocages / accès :** projet PostgreSQL/Supabase MIMT canadien séparé non vérifié; appliquer les migrations et auditer RLS seulement dans cette base dédiée après autorisation, sans créer de projet facturable; secrets Coolify/SSH du bon hébergeur et clés Twilio/Stripe, validations CRTC, Loi 25 et E911 manquants. La livraison demeure *at-least-once* (un HTTP 200 suivi d'une perte de connexion avant acquittement peut être retransmis). TAKATAK doit dédupliquer par l'identifiant stable `id`, non par un identifiant de client partagé. Le contrôle des quotas par route Fastify reste local.
- **Tâche suivante exacte :** lire HEAD + CI du commit documentaire, confirmer absence de nouvelle PR/revendication, vérifier côté receveur TAKATAK le traitement idempotent des webhooks MIMT, et poursuivre la parité EN/permissions ou l'homologation API sans collision avec `WEB-02`. Activer les déploiements uniquement après preuve serveur, sauvegardes, migrations, secrets, exigences télécom/9-1-1 et contrôle réel du SHA.

---



**Confirmation complémentaire — 16 octobre 2026 :** CI du code optimisé `9305b270` : [#38882978609](https://github.com/takatakca/mimt/actions/runs/38882978609) **réussie**. CI de la relève `16aee1b5` : [#38883162397](https://github.com/takatakca/mimt/actions/runs/38883162397) **réussie**. La tâche horaire autorisée « MIMT — Reprise GitHub » a été réactivée, sans permission supplémentaire de déployer. Cette confirmation produit un nouveau commit documentaire, dont il faut revérifier le SHA/CI après push. API/Web toujours `skipped`; aucune mise en production confirmée.


## Reprise du 16 octobre 2026 — OPS-02 nettoyage des quotas partagés

- **Dépôt/branche et reprise :** `takatakca/mimt`, `main` initial `79086ed301efc13605614968539dd56654f7c3b5`; CI initiale [#38792683175](https://github.com/takatakca/mimt/actions/runs/38792683175) réussie; aucune PR/issue ouverte.
- **Dernière tâche code terminée :** `OPS-02` — limiter `pruneExpiredRateBuckets` à 1–10 000 lignes par transaction (1 000 par défaut), `FOR UPDATE SKIP LOCKED` et nouvelle vérification d'expiration avant suppression; ajouter exécution automatique après écoute HTTP et toutes les cinq minutes, jusqu'à 10 lots de 1 000 par passage. Le nettoyage ne bloque aucun chemin E911 ni callback; une erreur DB émet seulement un avertissement sans secrets ni paramètres.
- **Fichiers modifiés :** `WORKLOG.md`, `apps/api/src/fraud/postgresRateLimiter.ts`, `apps/api/src/server.ts`, `apps/api/test/postgres-rate-limiter.test.ts`; cette session actualise aussi les cinq documents `docs/` et `apps/api/README.md`.
- **Dernier code poussé :** `9305b270d3fae5bf1ad19a36c5112d460ce6d405` (optimisation). Première version `e9a523520e62480ff9ee4be08e00c014426dff62` : [CI #38882774176](https://github.com/takatakca/mimt/actions/runs/38882774176) **réussie** avec PostgreSQL isolé, typage, tests et export Web. CI optimisée [#38882978609](https://github.com/takatakca/mimt/actions/runs/38882978609) lancée; consulter sa conclusion puis la CI du nouveau SHA documentaire.
- **Vérifications :** fichiers GitHub et historique, branches/PR/issues, schéma SQL, tests des buckets expirés et actifs, plusieurs nettoyeurs simultanés via Postgres 16 sur GitHub Actions. Tentatives de lecture de `https://api.mimt.ca/healthz`, `/readyz` et `https://mimt.ca/deploy-version.txt` non accessibles depuis l'outil Web; impossible d'affirmer une panne réelle ou un déploiement. Supabase connecté: cinq projets, aucun MIMT.
- **Déploiement :** workflows API/Web `skipped` pour le dernier SHA technique contrôlé; aucune migration ni configuration de secret effectuée, aucun SHA live prouvé. Respect des garde-fous 9-1-1, de la séparation des données et de la non-création de projet Supabase facturable.
- **Problèmes et accès nécessaires :** base Supabase MIMT indépendante région Canada et migrations 0001–0004 + buckets partagés, `RATE_LIMIT_HMAC_KEY`, ressources Coolify API réelles et SSH site, clés Twilio/Stripe et accords juridiques/CRTC/E911. `WEB-02` consentement est toujours marqué actif par un autre agent; ne pas modifier ses fichiers sans relève explicite. Vérifier l'idempotence des webhooks TAKATAK côté récepteur.
- **Prochaine action exacte :** 1) lire SHA/CI de `main`; 2) confirmer #38882978609 et CI documentaire ; 3) auditer la limite Fastify de routes spécifiques et le récepteur des webhooks sans toucher au dépôt maître; 4) si un projet MIMT dédié/secret sécurisé et l'hébergeur sont autorisés et réellement vérifiés, appliquer et contrôler les migrations/RLS, déployer progressivement et comparer le SHA public. Ne pas activer CD sinon.

---


## Relève vérifiée — 15 octobre 2026 (SECURITY-03C et OPS-01)

- **Dernière tâche terminée :** `OPS-01`, réservation atomique avec `FOR UPDATE SKIP LOCKED` de la file des webhooks TAKATAK et bail de 120 s; limitation HTTP partagée `SECURITY-03C` réalisée juste avant. Les exceptions 9-1-1 et callbacks signés sont préservées.
- **Tâche en cours / prochaine :** audit opérationnel de la réception idempotente des événements côté TAKATAK (sans modifier le dépôt maître depuis MIMT), revue des risques de limitation par route encore locale, finalisation de WEB-01/WEB-02 et validation de l'infrastructure MIMT.
- **Dernier SHA fonctionnel poussé :** `35b693ace8e846fe43c4addd3a45d069a8b1b3a5`, [CI `38792255274`](https://github.com/takatakca/mimt/actions/runs/38792255274) **réussie**, dont PostgreSQL 16 isolé et concurrence des prises en charge; `SECURITY-03C` SHA `356e53126c552eeeb054194d2c508d0574a814ab`, [CI `38791371698`](https://github.com/takatakca/mimt/actions/runs/38791371698) réussie. **Le commit de cette relève fera avancer HEAD; lire la branche au prochain lancement.**
- **Fichiers modifiés :** `WORKLOG.md`; `apps/api/src/app.ts`, `apps/api/src/routes/e911.ts`, `apps/api/test/shared-http-limit.test.ts`; `apps/api/src/repo/types.ts`, `apps/api/src/repo/memory.ts`, `apps/api/src/repo/postgres.ts`, `apps/api/src/services/outbox.ts`, `apps/api/test/outbox-leasing.test.ts`; puis les cinq documents `docs/` et le README API.
- **Vérifications exécutées :** GitHub HEAD `657ea866` au départ, PR/issues ouverts : aucun; inspection du code, des workflows et de la relève. GitHub Actions a exécuté `pnpm typecheck`, `pnpm test` dont services PostgreSQL 16 isolés, `pnpm --filter @mimt/web build` et contrôles des 28 routes Web. Une CI initiale `38791193077` échouait sur un type TS strict; corrigée au SHA `356e5312`, CI verte. Aucun test sur transporteur, serveur MIMT ou accès 9-1-1 réel.
- **Déploiement réel :** `Deploy MIMT Website` et `Deploy MIMT API` sur `35b693ac` **skipped** ([runs API `38792424529`](https://github.com/takatakca/mimt/actions/runs/38792424529), [Web `38792424513`](https://github.com/takatakca/mimt/actions/runs/38792424513)); pas de preuve SHA sur `mimt.ca` ni d'une API `api.mimt.ca` en santé. Les URL `/deploy-version.txt`, `/healthz`, `/readyz` n'étaient pas accessibles via l'outil de consultation; cela ne prouve pas une panne réelle.
- **Blocages :** les cinq projets Supabase accessibles ne comprennent toujours **aucun projet MIMT identifiable**. Ne jamais appliquer ces migrations à TAKATAK STAGING ou aux autres entreprises. Accès Coolify/SSH, drapeaux et secrets GitHub, Twilio, Stripe, identification du responsable de la vie privée, conformité CRTC et 9-1-1 restent à confirmer. Les quotas spécifiques `@fastify/rate-limit` sont locaux, malgré le garde HTTP global partagé; les événements TAKATAK ont une garantie *at-least-once* et exigent une déduplication par ID chez le receveur.
- **Accès et action exacte suivante :** vérifier le HEAD et la CI documentaire; maintenir les drapeaux CD fermés. Faire contrôler par l'agent TAKATAK la déduplication du champ stable `id` des webhooks; identifier un projet DB MIMT canadien non facturable sans accord préalable, ou solliciter l'autorisation si des coûts seraient engagés; installer et auditer les migrations, configurer `RATE_LIMIT_HMAC_KEY`, valider le serveur réel et `readyz`. Sinon poursuivre les tâches de test/défense indépendantes sans déploiement.

---


## Relève du 15 octobre 2026 — TEL-01 schéma & RLS comme condition de disponibilité

- **Dernière tâche terminée :** `PostgresRepository.ping()` impose désormais les 24 tables critiques de la base télécom MIMT avec RLS activé avant que `GET /readyz` rende un état DB prêt; plus de simple `SELECT 1`. Tests avec Postgres 16 isolé : table absente, métadonnées complètes, puis RLS désactivé. Aucun contenu client réel ni connexion à un autre produit.
- **Dernier commit technique poussé :** `5c30e0351889ae8ff8464e9b0480808e200a9d70` ; [CI GitHub #38776170530](https://github.com/takatakca/mimt/actions/runs/38776170530) **réussie**. Les modifications du commit sont `apps/api/src/repo/postgres.ts`, `apps/api/test/postgres-rate-limiter.test.ts` ; `WORKLOG.md` revendique et ferme TEL-01. La présente mise à jour documentaire fera avancer HEAD : vérifier `main` et sa CI en reprise.
- **Vérifications réalisées :** état initial `main` `e5cbe7bf` avec CI verte, branches/commits, aucune PR/issue ouverte; tests PostgreSQL en CI `38776170530` et suite TypeScript/Web. Les URL `mimt.ca/deploy-version.txt`, `api.mimt.ca/healthz` et `api.mimt.ca/readyz` n'ont pas pu être confirmées accessibles depuis l'outil web.
- **Déploiement :** aucun nouveau SHA démontré en production, CD API/Web `skipped`. Les bases Supabase connectées consultées sont toujours au nombre de cinq **sans projet MIMT identifiable**. Migration de buckets HMAC non appliquée en production, secret HMAC non installé, pas d'essai Twilio/9-1-1.
- **Problèmes connus :** vérification de structure/RLS ne remplace pas un test des politiques par rôles `anon`/`authenticated`, ni un test réel de tout le schéma; tests positifs utilisent des tables factices uniquement dans la base CI éphémère. Global HTTP rate-limit Fastify et tâches outbox restent locaux. Consentement WEB-02 toujours attribué à un autre agent tant qu'il est actif dans WORKLOG.
- **Prochaine action exacte :** lire SHA et CI de main, identifier/créer le projet Supabase MIMT dédié Canada avec approbation des coûts, appliquer les migrations `0001`–`0004` et `20261015173000` dans la bonne base, contrôler l'absence d'accès direct aux tables sensibles, configurer le HMAC privé, puis vérifier `readyz` et version réellement déployée. Si ces accès sont absents, avancer la centralisation du rate-limit HTTP Fastify et la coordination de l'outbox en code sans toucher au 9-1-1.

---


## Relève du 15 octobre 2026 — SECURITY-03B (tests SQL validés)

- **Dépôt / main initial :** `takatakca/mimt`, SHA `e5cbe7bfadfe68e9e5c4400f39b25ebf16071e25` ; CI initiale `38734604699` verte; aucune PR/issue ouverte, CD ignoré. Tâche WEB-02 déjà active par un autre agent, non touchée.
- **Dernière tâche code terminée :** limiteur métier partagé PostgreSQL (`OTP`, `SMS`, appels sortants ordinaires, leads), consommation atomique via transaction + verrou, fail-closed si stockage indisponible, clés HMAC-SHA256 avec secret `RATE_LIMIT_HMAC_KEY` séparé et purge uniquement des buckets expirés. Aucun changement au chemin prioritaire du 9-1-1.
- **Commit technique le plus récent :** `e5079982f4551f3cc6b05c15bf51d5292f3e8226`, [CI réussie #38775431115](https://github.com/takatakca/mimt/actions/runs/38775431115) avec tests PostgreSQL 16 isolé (concurrence 50 requêtes sur deux pools, recharge, RLS, panne de base, purge et protection de clés). Première CI SQL `38774365493` échouée sur délimiteur mal formé; correctif `8256196` puis CI `38774727808` réussie; HMAC `75652f3` puis CI `38775103461` réussie. Le présent commit documentaire fera avancer HEAD ; le revérifier au prochain passage.
- **Fichiers modifiés :** `WORKLOG.md`, `apps/api/src/fraud/postgresRateLimiter.ts`, `apps/api/src/bootstrap.ts`, `apps/api/src/config.ts`, `apps/api/src/jobs/pruneRateBuckets.ts`, `apps/api/test/postgres-rate-limiter.test.ts`, `apps/api/test/config.test.ts`, `apps/api/package.json`, `apps/api/.env.example`, `apps/api/README.md`, `.github/workflows/ci.yml`, `supabase/migrations/20261015173000_shared_rate_limit_buckets.sql`, `supabase/README.md` et les cinq fichiers de relève.
- **Vérifications exécutées :** API GitHub `branches/main`, historique/branches, PR/issues, workflows; GitHub Actions `pnpm typecheck`, `pnpm test` avec Postgres 16, export statique et vérification des liens ; interrogation en lecture de la connexion Supabase : **cinq projets existants, aucun MIMT identifié**. Pas de migration exécutée sur un serveur client.
- **Statut de déploiement :** dernier CD Web et API consultés `skipped`, aucun SHA en production démontré. Pas de configuration SSH/Coolify MIMT validée. Aucun appel 9-1-1 ni essai opérateur réel exécuté.
- **Blocages / limites :** absence de base dédiée MIMT; secret HMAC à placer dans le coffre-fort; migration `20261015173000` non appliquée en production; limite `@fastify/rate-limit` par IP toujours en mémoire par réplica, jobs/outbox non distribués. **Ne pas déclarer production multi-réplica prête.** Secrets Twilio/Stripe/IdP, conformité 9-1-1 et revues réglementaires toujours non vérifiés.
- **Tâche actuelle / prochaine action exacte :** vérifier HEAD et CI du commit documentaire; créer/identifier projet Supabase MIMT Canada dédié avec contrôle du propriétaire et coût, appliquer et auditer migrations `0001` à `0004` puis `20261015173000` dans un ordre contrôlé (ne pas appliquer dans TAKATAK); configurer `RATE_LIMIT_HMAC_KEY` et tester `readyz`; avancer un magasin central pour le rate-limit HTTP et la coordination outbox avant tout déploiement multi-réplica. Réaliser parité visuelle Web FR/EN et l'approbation 9-1-1 avant lancement.

---


## Session du 15 octobre 2026 — SECURITY-03A : limiteur mémoire borné

- **HEAD vérifié au démarrage :** `06817d3a53fa77f47549378e37861f8c8249bd69` sur `main`; CI [#38647530229](https://github.com/takatakca/mimt/actions/runs/38647530229) réussie, CD API et Web `skipped`. Aucun PR ni issue ouverts. WEB-02 (consentement) était `active` dans `WORKLOG.md`; aucun de ses fichiers n'a été touché.
- **Dernière tâche terminée / code poussé :** `SECURITY-03A` au SHA `4d0f81c6c32fa51712ff323cfe5af800a3c6d5ef`; `InMemoryRateLimiter` avec 50 000 entrées max, rejet des clés nouvelles si saturé, purge seulement de buckets inactifs et pleinement remplis, protections contre horloge reculant et règles invalides. Trois tests ajoutés au dossier fraude.
- **Vérifications :** revue GitHub du code et des utilisations des limiteurs, contrôle des chemins d'appels 9-1-1 ; GitHub Actions CI [#38734095766](https://github.com/takatakca/mimt/actions/runs/38734095766) **réussie** (typecheck, tests, build et export). Le 9-1-1 n'utilise pas les limites d'appels ordinaires avant son traitement dédié; aucune simulation d'appel réel réalisée.
- **Fichiers modifiés :** `WORKLOG.md`, `apps/api/src/fraud/rateLimiter.ts`, `apps/api/test/fraud.test.ts`, et les cinq documents de relève. Le commit documentaire de cette session fera avancer `main`; toujours relire le HEAD au début de la prochaine session.
- **État déploiement réel :** aucun nouveau SHA prouvé sur `mimt.ca` ou `api.mimt.ca`. Les dernières exécutions CD consultées sont `skipped`, aucun SSH/Coolify MIMT, projet Supabase MIMT ou essai Twilio validé.
- **Problèmes connus :** ce limiteur reste **par processus** et fail-closed sous forte pression de clés distinctes; plusieurs réplicas peuvent contourner globalement les plafonds. **Ne pas lancer plusieurs réplicas** avant d'installer et tester un magasin partagé atomique. Les formulaires WEB-02 sont pris en charge par un autre agent. Les autorisations réglementaires, 9-1-1, secrets, nom du responsable des données, contrats restent non vérifiés.
- **Accès nécessaires :** serveur/hôte SSH contrôlé et marqueur Web, espace backups, instance Coolify MIMT, projet Postgres MIMT dédié Canada avec migrations/RLS, secrets IdP/Twilio/Stripe et revue 9-1-1. Ne pas emprunter des bases TAKATAK.
- **Concurrence et branches :** branche antérieure `agent/security-rate-limiter-20261014` vérifiée après le commit ; elle contient une autre proposition de limitation mémoire (100 000 clés, balayage à 24 h). **Ne pas fusionner/cherry-picker cette branche automatiquement** : comparer d'abord au `main` testé (50 000 clés, TTL par règle), puis fermer/rebaser uniquement après revue. Aucune PR ouverte lors du contrôle.
- **Prochaine action exacte :** lire HEAD et CI, vérifier les modifications du propriétaire WEB-02, puis traiter `SECURITY-03B` en préparant un mécanisme de limitation atomique partagé (SQL/Redis dans un projet MIMT dédié) avec tests de concurrence sans activer la production; ou avancer la parité visuelle WEB-01 en environnement autorisé. Continuer la documentation et les contrôles avant CD.

---


## WEB-04 — reprise du 14 octobre 2026 (branche isolée)

- Base vérifiée : `main` `c95f1cde0e2253cfbedff13e0bd953039ffd663c`, CI [38632496153](https://github.com/takatakca/mimt/actions/runs/38632496153) réussie; CD Web et API ignorés (`skipped`). Aucun PR/issue ouvert au début de la reprise.
- Branche de travail : `agent/web04-link-attributes-20261014-3`; corrige les faux positifs `data-href`/`data-id` du vérificateur HTML, avec trois tests de régression. Tests locaux Node : **7/7**; `node --check` : réussi. **CI complète de la branche à vérifier**, aucune preuve de publication.
- Concurrence : `WEB-02` consentement actif dans `WORKLOG.md`; branches `agent/security-rate-limiter-20261014` et `agent/web-ai-claims-20261014` laissées intactes. Aucun changement API, DB, Twilio, 9-1-1 ou aux drapeaux de déploiement.
- Suite : ouvrir une PR vers `main`, lire sa CI et ses logs, corriger avant fusion; parité visuelle EN/staging et formulaire/API avec base MIMT dédiée toujours non validés. Ne pas activer `MIMT_WEB_PARITY_REVIEWED`.

## Relève vérifiée — 14 octobre 2026 (sécurité API et qualité Web)

- **Dépôt/branche :** `takatakca/mimt`, `main`. **Dernier commit technique poussé et testé :** `319e8794d715222213be3476eb57b75490c365ad` ; cette relève documentaire produit un nouveau SHA HEAD à lire dans GitHub.
- **Dernière tâche terminée :** audit de liens et sections de 28 pages statiques avec quatre tests Node; restriction de l'IP client transmise par le proxy aux CIDR explicites.
- **Tâche en cours / suivante :** terminer `WEB-01` (parité Web anglaise réellement publiée); puis `WEB-02` (base Supabase MIMT indépendante, API de formulaires), sans toucher à TAKATAK.
- **Fichiers modifiés :** `WORKLOG.md`, `apps/web/scripts/check-links.mjs`, `apps/web/scripts/check-links.test.mjs`, `.github/workflows/ci.yml`, `apps/api/src/config.ts`, `apps/api/src/app.ts`, `apps/api/test/config.test.ts`, `apps/api/test/proxy-trust.test.ts`, `apps/api/.env.example`, `apps/api/README.md` et cinq documents `docs/`.
- **Vérifications réellement exécutées :** inspection GitHub HEAD/PR/issues (aucun ouvert), `AGENTS.md`, `WORKLOG.md`, docs, workflows; `pnpm typecheck`, `pnpm test`, `pnpm --filter @mimt/web build`, `node apps/web/scripts/check-export.mjs`, `node --test apps/web/scripts/check-links.test.mjs`, `node apps/web/scripts/check-links.mjs` **par GitHub Actions**. Runs verts : [38625918929](https://github.com/takatakca/mimt/actions/runs/38625918929) au SHA `501839f9` et [38626239265](https://github.com/takatakca/mimt/actions/runs/38626239265) au SHA `319e8794`.
- **Déploiements réels :** `Deploy MIMT Website` et `Deploy MIMT API` sur `319e8794` sont **skipped**, pas de preuve de publication. Aucun appel 9-1-1 réel, aucune migration appliquée, aucun déploiement opérateur.
- **Erreurs/blocages :** le site EN en ligne n'a pas pu être récupéré; ancien texte public IA à valider; les accès SSH/marqueur, la racine mimt.ca, le projet Supabase MIMT et la ressource Coolify/Twilio ne sont pas établis. Le rate limiter d'API est en mémoire par instance.
- **Accès manquants :** variables GitHub CD Web et Coolify configurées sur les bonnes ressources; CIDR réel du reverse-proxy; projet DB MIMT Canada et migrations; Twilio, Stripe et validation juridique/CRTC. Ne pas exposer les secrets dans le dépôt ou chat.
- **Action exacte à la reprise :** vérifier HEAD `main` et sa CI, auditer `mimt.ca/en/`, `/en/ai/`, `/en/compare/`, `/en/web-app/` contre export GitHub en staging; si accès live impossible, avancer tests `SECURITY-03`. Ne régler les drapeaux de déploiement qu'avec validation d'hébergement, sauvegarde et preuve SHA.

---


**Date du constat :** 2026-10-14.

## Confirmation CI et relève — 14 octobre 2026

- **Dernier commit fonctionnel confirmé poussé :** `aaa8b62926722914359c7021d61e1ec09019bd22` (garde-fous bilingues de pré-lancement et références 9-1-1 dans `apps/web/scripts/check-export.mjs`).
- **CI de ce commit :** réussie, run [38624276434](https://github.com/takatakca/mimt/actions/runs/38624276434) ; comprend installation, build partagé, typecheck, tests, build site, export et vérification de 28 routes.
- **Dernier commit documentaire après confirmation CI :** lire le SHA actuel de `main` avant toute nouvelle écriture; ce document fait avancer la branche.
- **Déploiements :** `Deploy MIMT Website` et `Deploy MIMT API` restent `skipped` ; **aucune publication du nouveau SHA vérifiée**.
- **Blocage :** revue éditoriale/site EN et validation du chemin SSH, projet Supabase MIMT, secrets Coolify/Twilio, exigences réglementaires.
- **Tâche actuelle exacte :** terminer l'audit parité anglais en environnement accessible et faire signer les différences documentées dans `docs/WEB_PARITY_AUDIT.md`; ensuite vérifier les prérequis WEB-02 et WEB-03 sans contourner les drapeaux ni les essais 9-1-1.
- **Fichiers additionnels de cette session :** `apps/web/scripts/check-export.mjs`; six documents `docs/` et `WORKLOG.md` mis à jour. Commande CI ajoutée : `node apps/web/scripts/check-export.mjs` (exécutée avec succès dans GitHub Actions).

---

## Relève précédente — WEB-01, 14 octobre 2026

- **Dernière tâche code terminée :** durcissement de `.github/workflows/deploy-web.yml` au commit `100e29e7a707024c3f9a80869958fd1677d78184`, parité IA au commit `53c71675de05e24b9f01b652f38d0e7b08396acf`, comparateur au commit `fda2694dacccb85a19a9fd24dcf0d0abf05522f3` et audit `docs/WEB_PARITY_AUDIT.md` au commit `756ada90bc8f0d6cb890b1ea504494d2878bb52a`. Le SHA HEAD continuera à évoluer lors de la mise à jour de cette relève : lire `main`.
- **Tâche actuelle :** terminer la validation de parité du contenu du site public dans les deux langues et la vérification d'intégration des services. Ne pas remplacer silencieusement la version en ligne.
- **CI confirmée :** le commit `100e29e` (sauvegarde avant publication) a réussi; les CI du code contenu `53c71675`, `fda2694d`, et de l'audit `756ada90` étaient en cours/en file au contrôle, vérifier les résultats GitHub Actions. Les workflows `Deploy MIMT Website` / `Deploy MIMT API` étaient `skipped`, non publiés.
- **Fichiers touchés :** `WORKLOG.md`, `apps/web/components/pages/AiPage.tsx`, `ComparePage.tsx`, `.github/workflows/deploy-web.yml`, `docs/WEB_PARITY_AUDIT.md`, les cinq fichiers de relève, `apps/web/README.md`.
- **Vérifications effectuées :** API GitHub de `main`, workflows (CI et CD), issues/PR ouverts (aucun); consultation web des pages `mimt.ca/`, `/ia/`, `/comparer/`, `/app-web/`; page anglaise non vérifiable via l'outil web. Aucun test SSH, Twilio, Supabase DB ou vrai 9-1-1 exécuté.
- **Problèmes ouverts :** le site live annonce un fournisseur IA et des plafonds qui ne sont pas validés dans GitHub. L'API `api.mimt.ca/healthz` et le hash `mimt.ca/deploy-version.txt` n'ont pas été vérifiés accessibles; pas de projet Supabase MIMT confirmé. `MIMT_WEB_PARITY_REVIEWED` doit être validée avant publication, et le marqueur distant doit contenir exactement `mimt.ca`.
- **Prochaine action exacte :** 1) vérifier la CI du dernier HEAD; 2) réconcilier la copie anglaise avec la production; 3) valider éditorialement `docs/WEB_PARITY_AUDIT.md` avant de régler les drapeaux CD; 4) si l'hébergement est disponible, vérifier la racine/SSH, le marqueur, la sauvegarde et le SHA après déploiement; sinon avancer WEB-02 (base et formulaire) sans toucher aux bases TAKATAK.

---

 **Dépôt :** `takatakca/mimt`. **Branche :** `main`. Source de vérité : GitHub, consulter `git rev-parse HEAD` ou l'API de la branche **avant toute écriture**. La tâche horaire **« MIMT — Reprise GitHub »** a été **réactivée** le 14 octobre 2026, après reprise confirmée des écritures GitHub. Elle effectue au plus une passe par heure selon les autorisations; elle ne constitue pas un processus permanent et ne prouve aucun déploiement. Ce fichier n'exécute rien à lui seul et la fréquence horaire n'est pas un traitement permanent.

## Dernière tâche terminée

- Ajout code du collecteur privé des formulaires site : `POST /v1/public/leads`, validation, limite d'abus, repos mémoire/Postgres, tests, migration `0004_public_leads.sql`.
- **Dernier commit de code et documentation technique poussé :** `91b95e4b5acaa502991b1f42999492f248e52b84`. Les commits de relève ultérieurs font avancer `main`; relire la branche pour le SHA de tête.
- CI confirmées vertes : `629c4c7`, `fda368c`, `d4b168d`, `91b95e4`. CI du commit de relève `d703251` en attente lors de cette mise à jour. Les workflows API/Web CD sont `skipped`.

## Tâche en cours

- Vérifier la CI des derniers changements GitHub, puis les preuves de déploiement.
- Les 5 documents obligatoires sont créés; les mettre à jour à chaque reprise.
- Vérifier les différences entre `mimt.ca` en ligne et `apps/web` avant toute publication destructive.

## Fichiers modifiés dans cette reprise

- `WORKLOG.md`.
- `apps/api/src/app.ts`, `apps/api/src/routes/publicLeads.ts`, `apps/api/test/public-leads.test.ts`.
- `apps/api/src/repo/types.ts`, `apps/api/src/repo/memory.ts`, `apps/api/src/repo/postgres.ts`.
- `supabase/migrations/0004_public_leads.sql`.
- `docs/PROJECT_STATUS.md`, `docs/TASK_QUEUE.md`, `docs/AGENT_HANDOFF.md`, `docs/DEPLOYMENT.md`, `docs/DECISIONS.md`.

## Vérifications réellement exécutées

- GitHub : lecture `AGENTS.md`, `WORKLOG.md`, arborescence et dernier SHA de `main`.
- GitHub : 0 PR ouvert, 0 issue ouverte (constat de la reprise).
- GitHub Actions : CI verte antérieure; déploiements site `skipped`.
- Inspection du site public `https://mimt.ca/`, `/ia/`, `/app-web/` ; présence vérifiée des pages, **pas la version SHA**.
- Détection publique : `https://app.mimt.ca/` répond, mais les appels/navigation restent non vérifiés; `https://api.mimt.ca/healthz` non confirmé.
- Connexion Supabase : `list_projects` retourne TAKATAK STAGING, FESTI ICE, TAKATAK User Official Dashboard V1, takatak-foodhub et ALKAO, **aucun projet MIMT**. Ne pas appliquer de migration MIMT dans ces autres projets.
- Aucun `DATABASE_URL`, credential Twilio, clé SSH, projet Supabase ou accès Coolify n'a été emprunté ni inventé.

## Problèmes et blocages connus

1. Formulaires : migration non appliquée et API non déployée; site bascule actuellement vers courriel si `NEXT_PUBLIC_FORMS_ENDPOINT` est absent.
2. Site : hébergeur et racine documentaires non confirmés; flux GitHub SSH désactivé, marqueur serveur et secrets manquants.
3. Site en ligne : certaines promesses et mentions de fournisseur IA semblent différer du code actuellement versionné; ne pas les remplacer silencieusement.
4. Opérateur Twilio, réglage 9-1-1, conformité et stores : pas de tests/validation réels.
5. Aucun nom de détenteur de données/personne chargée de la vie privée confirmé dans la notice légale.

## Statut réel du déploiement

- `mimt.ca` : accessible publiquement, mais aucune preuve que le SHA GitHub récent y soit publié.
- `Deploy MIMT Website` : **skipped**, `MIMT_WEB_DEPLOY_ENABLED` non configuré.
- `Deploy MIMT API` : **skipped**, `MIMT_API_DEPLOY_ENABLED` non configuré (et aucun Coolify MIMT validé).
- `api.mimt.ca` : disponibilité non confirmée ; nouvelle route de leads non disponible publiquement de façon vérifiée.
- Build local : pas réalisé (environnement local sans accès au clone GitHub); utiliser CI distante pour les tests.

## Accès nécessaires, jamais dans le chat

- GitHub Actions : variables `MIMT_WEB_*`, secrets SSH dédiés et empreinte known_hosts.
- Hébergeur effectif : racine du domaine mimt.ca, port SSH, compte et marqueur.
- Coolify/API : hostname, instance Docker et variables de production privées.
- Supabase MIMT : projet Canadien, migration 0004, sauvegardes, RLS.
- Twilio, Stripe, TAKATAK IdP, app stores ; validations réglementaires.

## Prochaine action exacte

1. **Lire ce fichier, `AGENTS.md`, `WORKLOG.md`, `docs/TASK_QUEUE.md`.**
2. Lire le vrai SHA `main` et l'exécution GitHub CI associée à `91b95e4` (ou commit ultérieur).
3. En cas d'échec, examiner le job et son log, corriger au plus petit diff, relancer CI et consigner le SHA.
4. Sinon continuer `WEB-02` : identifier/créer un projet Supabase MIMT **séparé et autorisé**, appliquer les migrations, déployer l'API via le CD Coolify, vérifier un vrai POST et la RLS, puis activer la variable `MIMT_WEB_FORMS_ENDPOINT`. Sans accès, poursuivre `WEB-01` (parité du site public).
5. **Ne pas** activer la publication destructive ou annoncer le télécom lancé sans vérification de la cible et des exigences 9-1-1.

## Relève de finalisation — 10 décembre 2026 (America/Toronto)

Dépôt exact confirmé : `takatakca/mimt` (description MIMT telecom API/mobile/site), branche `main`. Le dépôt `takatakca/mimtcaapp` est distinct et n'a pas été modifié. HEAD `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`; aucune PR/issue ouverte lors du contrôle. CI #38942679092 verte; Web CD #38942819041 et API CD #38942818999 `skipped`. Une CI verte ne prouve pas un déploiement.

L'audit public FR/EN et le benchmark Fongo/Quo/RingCentral sont consignés dans [FINALIZATION_AUDIT_2026-12-10.md](FINALIZATION_AUDIT_2026-12-10.md). Écarts importants : /forfaits vs /comparer (Free/Premium/prix/limites), IA (Claude/Anthropic, délai de cinq minutes et caps affichés publiquement malgré l'absence de confirmation fournisseur/API dans le dépôt), et App Web FR « en préparation » vs EN connexion/appels annoncés. La page d'accueil EN invite au paiement tandis que le code source est en pré-lancement/liste d'attente. Ne pas modifier prix, capacités ni promesses sans confirmation du propriétaire et preuve d'exécution.

Branche d'audit créée : `agent/mimt-finalization-20261210`, SHA `c25a9cc1329d74172512efbb84475cb4d058398d`. Elle ajoute des tests export pour 14 paires canoniques/hreflang et des garde-fous IA; PR [#2](https://github.com/takatakca/mimt/pull/2) ouverte; CI pull_request [#48655394241](https://github.com/takatakca/mimt/actions/runs/48655394241) terminée avec succès (install frozen, build shared, typecheck, tests PostgreSQL isolés, site build, guards IA, 28 routes, canonical/hreflang, liens). L'upload d'artéfact est skipped pour pull_request. PR fusionnable mais non fusionnée. Aucun fichier de consentement WEB-02 ni autre repo n'a été touché.

**Blocage de production inchangé :** pas de preuve d'un hébergement Coolify/SSH et docroot MIMT autorisés, d'une base Supabase MIMT distincte en région Canada, de migrations appliquées/RLS/restauration, de secrets dans le coffre, de fournisseur 9-1-1, ni de validation juridique/CRTC/CCTS. Les workflows de déploiement sont sautés. Endpoints de santé et SHA de publication non confirmés; l'erreur DNS de l'environnement de travail n'est pas une preuve d'indisponibilité publique. Google Drive connector absent; notes conservées dans GitHub.

**Prochaine étape Matt :** confirmer l'offre commerciale/état de lancement (plans, limites, fonctionnalités IA, app mobile/Web/Affaires), puis fournir accès autorisé aux ressources d'hébergement/base et insérer les secrets lui-même dans le coffre approuvé. Aucun secret à coller dans le chat. Pas de paiement, test payant, signature, appel 9-1-1, changement de production ni courriel externe effectué.

2026-12-18 — Taktak. La section du 10 décembre ci-dessus est historique. PR #2 actualisée sur a5238f10, 11 tests locaux réussis. Vérifier la nouvelle CI avant fusion. Déploiement non confirmé.
