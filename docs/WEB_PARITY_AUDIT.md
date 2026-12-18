# WEB-01 — Audit de parité du site public MIMT

## Reprise audit parité MIMT — 14 décembre 2026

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


### Conclusion WEB-01

La divergence a été re-confirmée sur le crawl public FR du jour : Free 120 minutes app-app, Essential 12,99 $, Premium 29,99 $, limits and AI/Web App features as above. The live public pages must not be overwritten by exporting main; nor should source values silently be changed to match the public claims. Matt must choose the canonical product values and approve the legal/contractual support. The EN plans crawl (3 days) agrees on headline price/limits but differs from FR on porting and voicemail-to-email; EN compare (2 months) reflects the old source. WEB-01 remains NO-GO for parity signoff.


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

## Vérification de suivi — 10 décembre 2026, 20:06 EST

CI #48672478079 **success** sur `cf43d4a`; CD Web #48672645328 et API #48672645418 **skipped**. Nouvel essai de lecture de `deploy-version.txt`, `api.mimt.ca/healthz`, `api.mimt.ca/readyz`, `app.mimt.ca/` et `mimt.ca/en/` non concluant via le lecteur Web. Aucun SHA de production ou readiness n'est prouvé. Ne pas assimiler la non-accessibilité des outils à une panne publique. Les écarts de prix, disponibilité, IA et claims juridiques déjà consignés demeurent à arbitrer avant publication.

---
## Re-vérification publique — 10 décembre 2026, 18:24 EST

Le lecteur Web a de nouveau retourné la page d'accueil FR https://mimt.ca/ et le comparateur https://mimt.ca/comparer/. L'accueil montre Gratuit à 120 min app↔app, Essentiel 12,99 $/mois et Premium 29,99 $/mois, avec activation « dès le paiement »; la FAQ sur la même page indique cependant que les prix sont proposés et seront confirmés avant toute inscription payante, et que l'App Web est en préparation. Le comparateur affiche aussi 120 min app↔app, Premium 29,99 $ et Affaires à partir de 34,99 $/ligne, plus des déclarations de base Canada/Loi 25.

Comparaison main : packages/shared/src/plans.ts garde Free à 30 min PSTN/50 SMS et Premium à 19,99 $; HomePage.tsx conserve le statut « bientôt »/liste d'attente, et WebAppPage.tsx précise que l'app n'est pas ouverte au public. La page publique cite Claude/Anthropic tandis que la source IA du dépôt n'engage pas de fournisseur. Pas de décision commerciale, d'implémentation ou d'affirmation légale modifiée.

Lecture tentée sans succès pour /deploy-version.txt, api.mimt.ca/healthz, api.mimt.ca/readyz, app.mimt.ca/ et mimt.ca/en/. curl depuis le runtime retourne Could not resolve host pour mimt.ca, api.mimt.ca et app.mimt.ca; ne pas conclure à une panne publique. Aucun SHA live, API ready, app fonctionnelle ou parité EN n'est prouvé.

CI #48665829759 et #48666121804 : **success**. CD Web #48667121011 et API #48667121036 sur le SHA 39423b5 : **skipped**. Garder les gates fermés; l'étape suivante reste l'approbation de l'offre/claims et l'accès au staging/hosting/DB MIMT autorisés.

---
Date : 2026-10-14 · Source publique consultée : https://mimt.ca/ · Comparaison avec le code source `main` au commit `fda2694dacccb85a19a9fd24dcf0d0abf05522f3`.

**Statut : audit technique exécuté; validation éditoriale et contractuelle encore requise avant un premier remplacement du site public.** Aucun déploiement ni preuve de parité parfaite. La copie `apps/web` est en français et en anglais; la comparaison de contenu en ligne a pu être menée sur les pages françaises et non de manière exhaustive sur toutes les pages anglaises.

| Domaine | Contenu visible le 14 octobre 2026 | Réconciliation GitHub | Décision / suite |
| --- | --- | --- | --- |
| Accueil `/` | 3 forfaits Mobile, enjeux du 9-1-1, IA, App Web, liste d'attente | Le code couvre les mêmes catégories; les textes commerciaux et les détails d'options diffèrent | Garder l'avertissement « bientôt »; valider les options avant de les promettre |
| IA `/ia/` | Le site public nomme « Claude / Anthropic », annonce des plafonds IA de 2 $/10 $/25 $ et une durée de 5 minutes du réceptionniste | `AiPage.tsx` décrit les fonctions envisagées, le consentement, les forfaits proposés **sans fournisseur ni plafond confirmés** | **Ne pas recopier des engagements de fournisseur, coût ou durée avant contrats, garde-fous serveurs, et analyse Loi 25** |
| Comparateur `/comparer/` | Prix proposés, avertissements inactivité jours 20/27, 90 jours de quarantaine, mention conférence/textos de groupe, tableaux de différences | `ComparePage.tsx` intègre prix/limites tirés de `@mimt/shared`, anglais/français, données/IA/9-1-1 et liste de fonctions non disponibles | Les délais de recyclage doivent correspondre à l'implémentation, aux conditions et au transporteur avant publication ferme |
| App Web `/app-web/` | Le service est annoncé pour le lancement; appels, SMS, messagerie vocale et portail Affaires | `WebAppPage.tsx` donne le parcours prévu et signale qu'il n'est pas ouvert au public | Ne pas présenter un softphone ou un portail pleinement opérationnel avant essai réel |
| Formulaires | Liste d'attente, démo et contact visibles | Le site utilise `mailto:` sans API; le dépôt inclut un endpoint de leads protégé, **non encore déployé** | Projet DB dédié, migration 0004, endpoint HTTPS, test réel et consentement confirmé avant activation |
| Navigation/footer | Liens d'aide, mentions 9-1-1, CCTS/CPRST et app.mimt.ca | Navigation, SEO et la plupart des routes sont présents; certains liens/étiquettes secondaires diffèrent | Contrôler les deux langues, le clavier et tous les liens avant mise en service |

## Protections mises en code

- `.github/workflows/deploy-web.yml` ne peut lancer le job que si **`MIMT_WEB_DEPLOY_ENABLED=true` et `MIMT_WEB_PARITY_REVIEWED=true`**, après CI réussie.
- Le marqueur distant `.mimt-web-managed` doit contenir exactement **`mimt.ca`** (une ligne avec saut de ligne accepté par `cat`).
- Avant toute écriture, le workflow copie la racine actuelle dans `/home/<SSH USER>/.mimt-web-backups/<SHA>/`, hors du répertoire public.
- Le transfert utilise `rsync` **sans `--delete`**, avec sauvegarde des fichiers écrasés; protège `.htaccess` et le marqueur.
- Vérification finale de `deploy-version.txt` contre le SHA GitHub; l'existence seule du marqueur ou le succès de CI ne constitue pas une preuve de déploiement.

## Conditions d'approbation de la parité

Avant de régler `MIMT_WEB_PARITY_REVIEWED=true`, comparer le rendu FR/EN de la version GitHub en staging au site existant, prendre une sauvegarde, confirmer que les informations retirées ou reclassées « envisagées » correspondent aux décisions produit, puis valider le contenu juridique et les mentions 9-1-1. La variable sert uniquement à confirmer **cette revue**; elle ne remplace pas l'activation CD ni les essais opérateur.

Pour rollback : restaurer l'archive hors public sauvegardée avant le transfert; ne pas faire de force-push. Aucun de ces actes n'a été exécuté sur l'hébergeur dans cette session.

## Preuves consultées

- Site public le 2026-10-14 : https://mimt.ca/ , https://mimt.ca/ia/ , https://mimt.ca/comparer/ , https://mimt.ca/app-web/
- Code : `apps/web/components/pages/HomePage.tsx`, `AiPage.tsx`, `ComparePage.tsx`, `WebAppPage.tsx`, `packages/shared/src/plans.ts`.
- CI GitHub : succès du commit `100e29e7` (durcissement du déploiement); vérifier les runs ultérieurs dans GitHub Actions.

## Vérification anglaise complémentaire — 14 octobre 2026

L'outil de consultation Web n'a pas récupéré les pages `https://mimt.ca/en/`, `/en/ai/`, `/en/compare/` et `/en/web-app/`; les tentatives ne prouvent pas leur absence réelle. **Ne pas marquer la parité anglaise comme vérifiée**. Côté dépôt, la CI `38625918929` a validé les liens internes et les fragments de l'export bilingue, pas le rendu public. Faire une comparaison visuelle FR/EN en staging et conserver la validation éditoriale/legal avant la bascule.

## Revue anglaise textuelle du 14 octobre 2026

Les pages publiques /en/, /en/ai/, /en/compare/ et /en/web-app/ ont pu être récupérées par navigation depuis l'accueil EN. Comparaison avec HomePage.tsx, AiPage.tsx, ComparePage.tsx et WebAppPage.tsx : l'accueil conserve les catégories et les avertissements de pré-lancement. La page IA live annonce Claude/Anthropic, des plafonds mensuels 2/10/25 CAD, cinq minutes de réceptionniste et un masquage des cartes; la source GitHub ne garantit pas ces points. Le comparateur live détaille les avis aux jours 20/27 et la quarantaine de 90 jours, contrairement à la source plus générale. La page Web live détaille le clavier, les textos, la messagerie et le portail, tandis que la source précise que l'accès public n'est pas lancé.

**Statut :** comparaison textuelle EN documentée, mais parité visuelle/staging, validation commerciale, légale, 9-1-1 et SHA déployé non confirmés. Ne pas activer MIMT_WEB_PARITY_REVIEWED.

## Contrôle HTML EN/FR — 14 octobre 2026

Sur la branche `agent/web04-link-attributes-20261014-3`, le contrôle de liens ignore désormais `data-href` comme lien et `data-id` comme ancre. Trois nouveaux tests, suite Node locale 7/7. Cela ne prouve pas la parité visuelle EN en production. Revue éditoriale, juridique et validation des fonctions requises avant tout déploiement.

## Re-vérification du site FR et des endpoints — 10 décembre 2026

Le lecteur Web a retourné aujourd'hui le contenu FR de `https://mimt.ca/` et `https://mimt.ca/comparer/`. Les URL `https://mimt.ca/en/`, `/forfaits/`, `/ia/`, `/app-web/` et les endpoints version/santé ne sont pas récupérables par ce lecteur. `app.mimt.ca` renvoie uniquement un titre « MIMT Web » sans texte. Des requêtes HTTPS directes depuis le runtime ont échoué sur la résolution DNS des trois hôtes. **Ne pas conclure à une panne publique; le SHA servi et l'état de l'API restent non vérifiés.**

| Domaine | Public FR observé le 10 décembre | Source GitHub `main` | Écart et décision |
| --- | --- | --- | --- |
| Accueil / lancement | Numéro canadien à partir de 12,99 $, sélection de numéro, activation « dès paiement », CTA vers l'app Web | `HomePage.tsx` : badge « Bientôt », liste d'attente, tarifs proposés | Écart de statut et de funnel; owner doit confirmer le lancement avant réconciliation. |
| Forfaits | Free 120 min entre applications, Essentiel 12,99 $, Premium 29,99 $, caps montrés sur l'accueil | `packages/shared/src/plans.ts` : Free 30 min PSTN/50 SMS, Premium 19,99 $; `PlansPage/PlanCard` alimentés par cette source | Écart substantiel d'offre/prix/caps; ne pas modifier sans approbation de Matt et preuve de facturation/transporteur. |
| Comparateur | Free 120 min app↔app, Premium 29,99 $, Affaires dès 34,99 $/ligne; données Canada/Loi 25 mentionnées | `ComparePage.tsx` : Free 30 min/50 SMS, Premium 19,99 $, base Canada prévue/transferts à évaluer | Source live et main divergent; résidence et Loi 25 ne sont pas vérifiées ici. |
| IA | La page d'accueil inclut une démo et nomme Claude/Anthropic; consentement annoncé | `AiPage.tsx` : fournisseur et conditions non confirmés, fonctions pas encore disponibles | Aucune preuve de contrat, d'enforcement serveur, de caps ou de test consentement en production. |
| App Web | CTA de l'accueil vers `app.mimt.ca`; FAQ indique également que l'app est « en préparation » | `WebAppPage.tsx` : « pas encore ouvertes au public » | Crawl `app.mimt.ca` sans contenu textuel; aucune connexion/appel/SMS live vérifié. |
| FR/EN | `/en/` non récupérable dans le lecteur lors de cette reprise | 14 paires définies dans source; PR #2 ajoute tests canonical/hreflang | Parité EN et inspection visuelle non confirmées. |

**Actions sûres déjà exécutées :** relecture des notes et des workflows; vérification des branches; retentative de la version servie, `/healthz`, `/readyz`, App Web; comparaison page publique/source; aucun secret, compte, DB ou service tiers modifié. Les workflows CD Web/API du dernier SHA certifié restent `skipped`.

**Suite :** faire confirmer par Matt l'offre officielle et le statut de lancement, puis effectuer la revue en staging, backup/restore, migration/RLS, E2E, et seulement ensuite ouvrir les gates et vérifier le SHA servi. Ne pas toucher aux champs consentement WEB-02 ni à la PR #2 parallèle.


## Nouvelle vérification du site public — 10 décembre 2026

Les observations, les liens et le benchmark concurrentiel sont conservés dans [FINALIZATION_AUDIT_2026-12-10.md](FINALIZATION_AUDIT_2026-12-10.md). Les principaux écarts observés :

1. `/forfaits/` et `/en/plans/` affichent Free sans numéro et uniquement app-à-app, Essentiel à 12,99 $, Premium à 29,99 $, avec des allocations 60/120/150 et 200/300/400 (MMS et transcription détaillés). `/comparer/` affiche encore Free 30 minutes sortantes + 50 textos et Premium à 19,99 $. La source partagée dans GitHub reste Premium 19,99 $ et Free 30 minutes/50 SMS sortants PSTN. Les offres ne sont pas alignées entre toutes les pages ni avec la source de plans.
2. `/ia/` et `/en/ai/` nomment Claude/Anthropic, affichent un délai de 5 min et des caps IA; le code `AiPage.tsx` dit pourtant que fournisseur/caps ne sont pas confirmés. Ces claims doivent attendre contrats, consentement, limites API/facturation et validation juridique.
3. `/app-web/` FR dit que le service est en préparation; `/en/web-app/` EN décrit une connexion TAKATAK/SMS, appels browser et synchronisation. Le composant source reste explicitement pré-lancement.
4. `/en/` dit que le service est activé après paiement et présente la recherche de numéro; le source de la page d'accueil du dépôt est « Coming soon » et une liste d'attente. `/affaires/` et `/en/business/` vendent un setup en 5 minutes mais l'API/DB/VoIP de production n'a pas été prouvée.
5. Les sources de pageMeta/sitemap définissent déjà les canonical/hreflang. Les tests source vérifient désormais (sur la branche d'audit) les 14 paires FR/EN, les canonical et les valeurs `x-default`; PR #2 ouverte et CI #48655394241 réussie. La publication n'a pas été touchée.
6. Aucune mesure PageSpeed/Lighthouse/CrUX ni vérification visuelle réelle sur appareil n'a été obtenue. Ne pas attribuer de score. Les erreurs DNS de l'environnement et les limites du lecteur web ne démontrent pas une panne du serveur.

Ne pas synchroniser ni publier la version GitHub avant la décision Matt sur l'offre de référence et une revue FR/EN des pages, et avant backup/rollback/host marker et vérification du SHA. Le travail WEB-02 actif reste hors de portée.
