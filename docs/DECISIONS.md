# MIMT — Journal des décisions

## 15 décembre 2026 UTC — Sécurité du verrou et contrats SQL

Conserver la distinction entre les deux dépôts. Une CI verte de ce dépôt ne confirme aucune version servie. Séparer les tests SQL destructifs des tests de concurrence, limiter les rôles simulés à la CI et échouer si des tests API sont ignorés. Maintenir les versions majeures attendues des modules natifs jusqu’à validation des dépendances parentes.

## Journal des décisions MIMT — 14 décembre 2026 — état actuel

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


### Décisions à obtenir de Matt

1. Quelle est la grille commerciale source de vérité : Free app-app vs PSTN, Essentiel/lock, prix mensuels/annuels, caps, MMS/transcription et business/Pro ?
2. Le transfert est-il ouvert ou non; voicemail-to-email inclus ou en préparation; quel wording est canonique en FR et EN ?
3. L'IA Claude/Anthropic est-elle contractuellement approuvée ? Quelles limites (5 minutes et caps 2/10/25) sont réellement implémentées, comment le consentement est enregistré, et quelles analyses/transferts données sont autorisés ?
4. L'App Web est-elle réellement accessible en production, avec quels clients TAKATAK/OIDC, sign-in SMS et capabilities ? Qui accepte la preuve du parcours en lecture seule sans créer de compte ?
5. Qui autorise staging/infra/gates, avec quel backup/rollback et quelle DB MIMT Canada dédiée ?
6. Quel carrier/opérateur confirme le 9-1-1, et qui signe le volet CRTC/CCTS/Loi 25/privacy/transferts ?

Aucune décision n'a été prise ou attribuée au propriétaire au nom de Matt. Pas de merge, pas de déploiement, pas de secrets ni d'écriture de production. **NON FINALISÉ — BLOQUÉ.**


### Addendum — seconde re-vérification après commit de notes — 14 décembre 2026, 09:03 EST

- **HEAD final de cette passe :** `main` = `3d5707aa10835376cf292328cdba516543ed3bd7`; les six fichiers documentaires modifiés (PROJECT_STATUS, TASK_QUEUE, DEPLOYMENT, DECISIONS, AGENT_HANDOFF, WORKLOG) sont relus après le push et contiennent le statut successor.
- **CI note commit #3d5707a :** [#49303833945](https://github.com/takatakca/mimt/actions/runs/49303833945) = `completed / success`. Ses workflows Web [#49303838936](https://github.com/takatakca/mimt/actions/runs/49303838936) et API [#49304039662](https://github.com/takatakca/mimt/actions/runs/49304039662) sont `completed / skipped`.
- **Correction du snapshot claim :** la CI du commit de claim WORKLOG `814429cc8d741fa95caedac354819340d7b651a6`, qui était encore `in_progress` au relevé initial, s'est terminée `completed / success` ([#49303129736](https://github.com/takatakca/mimt/actions/runs/49303129736)). Il s'agit d'une validation de documentation seulement, pas d'une preuve de déploiement.
- **PRs revalidées :** PR #2 reste open/unmerged/mergeable false, CI #48655783242 success; PR #3 reste open/unmerged, head `2823f453570071df498c4a7e0c3e9c81298656d3`, CI #49271886022 success. L'indicateur mergeability de PR #3 a alterné false/true/false/true selon les lectures indépendantes; le statut est donc **instable** et ne doit pas servir de feu vert. Aucune revue humaine n'est enregistrée. Issue ouverte : zéro.
- **Relecture publique seconde passe :** accueil FR/EN, forfaits FR, IA FR, App Web FR, accessibilité FR et comparateur anglais ont renvoyé les mêmes revendications et les mêmes divergences. Le comparateur anglais demeure un crawl âgé de deux mois; l'App Web `app.mimt.ca` ne livre aucune ligne lisible. Cette lecture ne vérifie toujours pas la fonctionnalité réelle de l'App Web ou l'API.
- **Aucun changement autre que les notes** : aucun code, merge PR, secret, gate, DB, DNS, Coolify, SSH, deployment, restart, suppression, courriel, achat, paiement ou transaction.
- **Verdict maintenu : NON FINALISÉ.**


## Journal des décisions — reprise MIMT du 14 décembre 2026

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


### Décisions ouvertes (aucune réponse supposée)
1. **Produit :** quelles valeurs exactes (Free, Essentiel, Premium, Affaires, Business Pro), caps, transferts, voicemail-to-email, disponibilité App Web, features IA et limites mensuelles sont contractuelles et doivent être considérées comme source de vérité ?
2. **IA / données :** le fournisseur Claude/Anthropic, traitements hors Québec, consentements, masquage, caps mensuels et contrat de traitement sont-ils approuvés et réellement appliqués ?
3. **Identité :** quel issuer/KID/merged-JWKS publisher/URL, quels clients, redirects, origins, nonce et scopes sont autorisés pour le handoff TAKATAK → MIMT ?
4. **Télécom / légal :** quel carrier et modèle 9-1-1/CRTC/CCTS est confirmé; qui valide la Loi 25, les transferts hors Québec/Canada, les conditions et la confidentialité ?
5. **Production :** qui autorise les gates de Web et API, quelle cible staging/production et quelles preuves backup/rollback/DB Canada/RLS sont requises ? Les secrets restent dans un coffre; aucune valeur ne doit être ajoutée aux notes.
6. **Certification :** qui fournit le runner public avec DNS/réponses HTTP raw pour SHA, headers, health/readiness, SEO, CWV et App Web ?

**Règle :** pas d'arbitrage implicite, pas de merge, de gate, de DNS, de production ou de paiement sans l'autorisation explicite requise. **NON FINALISÉ.**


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

Mise à jour : 2026-10-14. Distinguer décisions approuvées, orientations de code et points encore sans validation.

| ID | Décision en vigueur | Raison / contrainte | Source / validation |
| --- | --- | --- | --- |
| D-01 | MIMT est un produit autonome, membre de GROUPE TAKATAK; TAKATAK reste l'autorité d'identité, de droits et d'activation | Ne pas fusionner les interfaces et ne pas créer un CRM maître concurrent | `AGENTS.md`, `README.md`, `docs/MIMT-MVP.md` |
| D-02 | Français d'abord, anglais second | Québec; site statique `/` + `/en/` | `apps/web` |
| D-03 | Marque électrique bleue sur bleu marine; vert réservé aux états | Cohérence de marque | `docs/BRAND.md` |
| D-04 | Next.js export statique pour mimt.ca, API Fastify Node 22 et app Expo native | Site hébergeable sans build lourd sur MochaHost; code partagé TypeScript | `README.md`, `apps/web/README.md` |
| D-05 | Base MIMT séparée de TAKATAK, RLS et accès serveur seulement aux secrets | Isolation réglementaire et par produit; Loi 25 | `supabase/README.md` |
| D-06 | 9-1-1 toujours prioritaire, malgré dépassements de forfait | Exigence télécom et sécurité | `AGENTS.md`, tests API |
| D-07 | Pas de déploiement SSH sans preuve de la racine de mimt.ca | Éviter écrasement d'un site public différent | `.github/workflows/deploy-web.yml` |
| D-08 | Les formulaires Web peuvent envoyer au serveur MIMT après configuration; sinon ouvrir un courriel | Le site reste utilisable sans API; ne pas feindre qu'un lead a été reçu | `apps/web/components/LeadForm.tsx` |
| D-09 | Demande de consentement marketing distincte du contact; désactivée par défaut; jamais une preuve de consentement vérifié sans étape de confirmation | LCAP / Loi 25; `public_leads.marketing_opt_in_requested` | `apps/api/src/routes/publicLeads.ts` |
| D-10 | Fonctions IA encore en projet et soumis à consentement, pas de fournisseur garanti par le seul code du site | Les textes live et les implémentations ne sont pas intégralement synchronisés | `apps/web/components/pages/AiPage.tsx` |
| D-11 | Tarifs présentés comme propositions, pas comme offres en vigueur | Marché et coûts transporteur à valider | `packages/shared/src/plans.ts`, `docs/MIMT-MVP.md` |

| D-12 | Une première publication du site exige une revue de parité explicite; aucune suppression de fichiers distants, sauvegarde pré-déploiement hors répertoire public, marqueur nommé `mimt.ca` | Eviter d'écraser un site existant plus complet | `.github/workflows/deploy-web.yml`, `docs/WEB_PARITY_AUDIT.md` |

| D-13 | Conserver dans la CI des assertions d'avis pré-lancement bilingues et de références au 9-1-1 dans les pages clés | Éviter qu'une page statique présente un service non ouvert comme déjà commercialisé | `apps/web/scripts/check-export.mjs`, CI run `38624276434` |

## Confirmation opérationnelle — 10 décembre 2026, 18:24 EST

Les re-vérifications CI #48665829759 et #48666121804 sont **success**; les jobs CD Web #48667121011 et API #48667121036 sont **skipped** sur le commit contrôlé 39423b5f0efcb1ad4760d020afa8d9220f91ec17. Les endpoints de version/santé n'ont pas été confirmés; la résolution DNS depuis la session est indisponible. Cette CI ne modifie aucune décision produit et n'autorise aucune mise en production. La prudence des décisions D-07, D-12, D-21 reste inchangée : pas de remplacement du site public ni d'activation CD avant approbation de contenu, accès serveur/secret manager, DB MIMT isolée, backup/rollback et validations juridiques/télécom/9-1-1.

---
## Confirmation opérationnelle — 10 décembre 2026, 20:06 EST

CI #48672478079 **success** sur `cf43d4a`; CD Web #48672645328 et API #48672645418 **skipped**. Pas de preuve de SHA servi ni de `/readyz`; Drive est `DISABLED_BY_ADMIN / NOT_AVAILABLE`. Aucune décision produit, activation CD, modification de secrets/DB ou mise en production n'est autorisée par ces résultats. Maintenir les gates jusqu'aux validations et accès propriétaire décrits ci-dessous.

---
## Décisions ou validations toujours ouvertes

- Confirmation du fournisseur, des tarifs finaux et des contrats légaux, notamment l'IA et les échanges hors Québec.
- Nom et fonction officiels du responsable de la protection des renseignements personnels; durées de rétention.
- Qui héberge le site public, comment accéder à sa racine documentaire, et si la synchronisation remplace le site en place ou passe par un staging.
- CRTC/CCTS, accès à Twilio production, routage 9-1-1, magasins Apple/Google, capacité PBX Affaires.
- Validation du canal d'envoi (courriel, API) et du processus de double confirmation marketing avant toute campagne.

**Vérification 2026-10-14 :** aucun projet MIMT n'apparaît dans les cinq projets de la connexion Supabase accessible. On ne réutilise **pas** TAKATAK STAGING comme base télécom MIMT.

**Réserve IA (WEB-01) :** la production publiée mentionne « Claude/Anthropic » et des limites monétaires IA qui ne sont pas vérifiées comme intégrées, contractées ou appliquées par l'API. La copie GitHub présente ces capacités comme prévues; ne pas engager contractuellement des fournisseurs ou des montants à partir du seul texte live.

## Décisions techniques — validation sécurité/qualité du 14 octobre 2026

- **D-14 / Proxys :** ne faire confiance à `X-Forwarded-For` que lorsque l'adresse IP immédiate est dans `TRUSTED_PROXY_CIDRS`. Aucun proxy fiable par défaut; ne pas autoriser tous les réseaux. Justification : empêcher les clients non fiables de contourner les limites IP en forgeant des en-têtes. Code `apps/api/src/app.ts`, `config.ts`; CI `38626239265` réussie.
- **D-15 / Liens :** refuser la publication d'un export Web comprenant des liens internes manquants ou des ancres invalides; vérifier les deux langues. Code `apps/web/scripts/check-links.mjs`; CI `38625918929` réussie.
- **Décision ouverte :** sélectionner les IP du proxy réel et une limitation de requêtes centralisée avant l'usage multi-instance. Ne jamais confondre contrôle de qualité du site statique et essai télécom réel.

## D-16 — Limiteur mémoire à capacité bornée (15 octobre 2026)

Il est interdit d'évincer une clé encore active pour accueillir de nouvelles clés de requêtes : cela effacerait son quota de sécurité. Le limiteur mono-processus purge seulement les entrées inactives dont la fenêtre de recharge est écoulée, puis **refuse** les nouvelles clés si les 50 000 emplacements sont occupés; les règles invalides et retours d'horloge ne donnent aucun jeton. Les règles anti-abus du 9-1-1 sont exclues de son chemin prioritaire. Ce mécanisme limite l'empreinte mémoire mais ne remplace pas un compteur partagé pour plusieurs instances. `apps/api/src/fraud/rateLimiter.ts`, CI `38734095766`.

## D-17 — Quotas métier atomiques privés (15 octobre 2026)

Implémenter les quotas anti-abus métier partagés sur la base PostgreSQL **MIMT uniquement** : une transaction et un verrou `SELECT FOR UPDATE` sérialisent les crédits par identité; conserver uniquement un HMAC-SHA256 des clés avec secret distinct `RATE_LIMIT_HMAC_KEY`, refuser les demandes limitées en cas de panne sans repli sur des quotas locaux. La table est privée avec RLS, ni `anon` ni `authenticated` ne doivent y avoir accès; les enregistrements expirés peuvent être purgés après la fenêtre de recharge plus une marge. Le chemin d'appel d'urgence 9-1-1 ne consulte pas ce limiteur. Code `apps/api/src/fraud/postgresRateLimiter.ts`, migration `20261015173000_shared_rate_limit_buckets.sql`; CI réelle `38775431115` réussie.

**Non approuvé :** activation en production ou plusieurs réplicas avant projet MIMT dédié, migration appliquée, secret sécurisé, limite HTTP distribuée et coordination de l'outbox. Cette décision ne prétend pas que les contraintes télécom/CRTC sont satisfaites.

## D-18 — Disponibilité Postgres conditionnée aux migrations et à RLS (15 octobre 2026)

Un simple `select 1` ne suffit pas à dire l'API télécom prête. `PostgresRepository.ping` vérifie les 24 tables de la base MIMT attendue (schéma `public`) avec RLS actif avant le statut `/readyz` ; une base partiellement migrée doit retourner `503`. Justification : éviter le faux « prêt » et l'ouverture d'une API privée dépourvue de protections structurelles. Code `apps/api/src/repo/postgres.ts`, test sur PostgreSQL isolé, [CI #38776170530](https://github.com/takatakca/mimt/actions/runs/38776170530) réussie. **Limite :** des politiques RLS incorrectes peuvent exister malgré le drapeau actif; des essais multi-rôles restent obligatoires avant production.

## Décisions D-17 et D-18 — 15 octobre 2026

- **D-17 / Quota HTTP inter-instances :** ajouter un contrôle de 300 requêtes/minute/IP à l'aide du même magasin PostgreSQL et des clés HMAC que les limites métier, sans rediriger les appels d'urgence, les opérations E911, la santé ni les callbacks signés dans un chemin bloqué par la base anti-abus. Les quotas par route fournis par Fastify restent locaux. Vérification CI `38791371698`.
- **D-18 / Outbox TAKATAK at-least-once :** réserver les événements via verrous de lignes `SKIP LOCKED` et `next_attempt_at` avec bail court, sans nouvelle table ni migration. Cette réservation résout la concurrence ordinaire des travailleurs, **pas** le cas succès HTTP suivi d'un crash avant l'acquittement SQL. Les récepteurs TAKATAK doivent implémenter l'idempotence sur l'ID stable. Vérification CI `38792255274`. Toute modification de TAKATAK nécessite une coordination distincte.

## D-19 — Maintenance en lots du limiteur d'abus (16 octobre 2026)

Les quotas partagés PostgreSQL conservés sous HMAC ne sont supprimés que lorsque leur délai complet de recharge et une heure de sécurité se sont écoulés. Les transactions doivent être **bornées** et les lignes concurrentes ignorées (`SKIP LOCKED`); une suppression intégrale sans limite risquerait de bloquer le service lorsque de nombreux clients ont été créés. L'API exécute la maintenance au démarrage puis à cadence de cinq minutes, 10 × 1 000 lignes maximum par passage; le traitement de l'urgence 9-1-1 ne dépend jamais de ce nettoyage. La surveillance de production demeure à vérifier.

**Confirmation complémentaire — 16 octobre 2026 :** CI du code optimisé `9305b270` : [#38882978609](https://github.com/takatakca/mimt/actions/runs/38882978609) **réussie**. CI de la relève `16aee1b5` : [#38883162397](https://github.com/takatakca/mimt/actions/runs/38883162397) **réussie**. La tâche horaire autorisée « MIMT — Reprise GitHub » a été réactivée, sans permission supplémentaire de déployer. Cette confirmation produit un nouveau commit documentaire, dont il faut revérifier le SHA/CI après push. API/Web toujours `skipped`; aucune mise en production confirmée.

## D-20 — Rejet des acquittements par travailleurs à bail périmé (16 octobre 2026)

Une réservation `takatak_outbox` n'accorde le droit d'acquitter ou de modifier les tentatives qu'au détenteur de la valeur exacte de `next_attempt_at` retournée par `claimDueOutbox`. PostgreSQL compare la valeur dans le `WHERE` de l'`UPDATE`; la mémoire suit la même règle. Cette protection ne remplace pas la déduplication `id` par le destinataire TAKATAK, nécessaire après une retransmission réseau. Aucune migration; CI `38942191701` réussie. Aucun chemin 9-1-1 affecté.

## D-21 — Contrôle de la source de vérité et des affirmations publiques — 10 décembre 2026

Le crawl public FR du 10 décembre montre Free à 120 minutes app-à-app, Essentiel à 12,99 $ et Premium à 29,99 $, avec activation « dès paiement ». Le même site indique ailleurs que l'offre et les prix sont proposés et confirmés avant inscription payante, et que l'App Web est encore en préparation. La page publique mentionne Claude/Anthropic, tandis que `AiPage.tsx` garde le fournisseur et les conditions non confirmés. Le comparateur live décrit les plans actuels différents de `PLANS` dans `packages/shared/src/plans.ts` (Free 30 min/50 SMS et Premium 19,99 $).

**Décision conservatoire :** un crawl public ne constitue pas une approbation commerciale, contractuelle ou de conformité. Ne pas modifier les prix, caps, disponibilité, parcours de paiement, statut de l'App Web ou fournisseur IA dans le code avant validation écrite de Matt et preuves contractuelles/API. Ne pas écraser le site live avec l'export main, ni activer les CD avant vérification des accès, du docroot, du backup/rollback, de la base MIMT Canada, des migrations/RLS et du fournisseur 9-1-1. La copie publique sur la résidence des données (base Canada / Loi 25) doit être vérifiée sur l'environnement réel avant de rester une promesse ferme.


## Suivi opérationnel — 11 décembre 2026

Aucune nouvelle décision propriétaire n'a été reçue ou approuvée pendant cette vérification. D-10 (fournisseur IA non garanti par le seul code) et D-11 (tarifs à confirmer) restent inchangées. CI #48687459036 est verte sur le HEAD `9586ea1fc7e3bf84ed799fca512682543561e57b`; les CD Web #48687638147 et API #48687638289 sont **skipped**. La vérification LIVE de `deploy-version.txt`, `/healthz`, `/readyz`, App Web et EN demeure non concluante (lecteur Web inaccessible; DNS curl non résolu dans cette session), donc aucun SHA servi/readiness/prod E2E n'est prouvé. Google Drive est `DISABLED_BY_ADMIN / NOT_AVAILABLE`; notes mises à jour dans GitHub seulement. Aucun prix, claim, fournisseur, accès, gate ou politique produit n'a été modifié.

---

tinguer décisions approuvées, orientations de code et points encore sans validation.

| ID | Décision en vigueur | Raison / contrainte | Source / validation |
| --- | --- | --- | --- |
| D-01 | MIMT est un produit autonome, membre de GROUPE TAKATAK; TAKATAK reste l'autorité d'identité, de droits et d'activation | Ne pas fusionner les interfaces et ne pas créer un CRM maître concurrent | `AGENTS.md`, `README.md`, `docs/MIMT-MVP.md` |
| D-02 | Français d'abord, anglais second | Québec; site statique `/` + `/en/` | `apps/web` |
| D-03 | Marque électrique bleue sur bleu marine; vert réservé aux états | Cohérence de marque | `docs/BRAND.md` |
| D-04 | Next.js export statique pour mimt.ca, API Fastify Node 22 et app Expo native | Site hébergeable sans build lourd sur MochaHost; code partagé TypeScript | `README.md`, `apps/web/README.md` |
| D-05 | Base MIMT séparée de TAKATAK, RLS et accès serveur seulement aux secrets | Isolation réglementaire et par produit; Loi 25 | `supabase/README.md` |
| D-06 | 9-1-1 toujours prioritaire, malgré dépassements de forfait | Exigence télécom et sécurité | `AGENTS.md`, tests API |
| D-07 | Pas de déploiement SSH sans preuve de la racine de mimt.ca | Éviter écrasement d'un site public différent | `.github/workflows/deploy-web.yml` |
| D-08 | Les formulaires Web peuvent envoyer au serveur MIMT après configuration; sinon ouvrir un courriel | Le site reste utilisable sans API; ne pas feindre qu'un lead a été reçu | `apps/web/components/LeadForm.tsx` |
| D-09 | Demande de consentement marketing distincte du contact; désactivée par défaut; jamais une preuve de consentement vérifié sans étape de confirmation | LCAP / Loi 25; `public_leads.marketing_opt_in_requested` | `apps/api/src/routes/publicLeads.ts` |
| D-10 | Fonctions IA encore en projet et soumis à consentement, pas de fournisseur garanti par le seul code du site | Les textes live et les implémentations ne sont pas intégralement synchronisés | `apps/web/components/pages/AiPage.tsx` |
| D-11 | Tarifs présentés comme propositions, pas comme offres en vigueur | Marché et coûts transporteur à valider | `packages/shared/src/plans.ts`, `docs/MIMT-MVP.md` |

| D-12 | Une première publication du site exige une revue de parité explicite; aucune suppression de fichiers distants, sauvegarde pré-déploiement hors répertoire public, marqueur nommé `mimt.ca` | Eviter d'écraser un site existant plus complet | `.github/workflows/deploy-web.yml`, `docs/WEB_PARITY_AUDIT.md` |

| D-13 | Conserver dans la CI des assertions d'avis pré-lancement bilingues et de références au 9-1-1 dans les pages clés | Éviter qu'une page statique présente un service non ouvert comme déjà commercialisé | `apps/web/scripts/check-export.mjs`, CI run `38624276434` |

## Confirmation opérationnelle — 10 décembre 2026, 18:24 EST

Les re-vérifications CI #48665829759 et #48666121804 sont **success**; les jobs CD Web #48667121011 et API #48667121036 sont **skipped** sur le commit contrôlé 39423b5f0efcb1ad4760d020afa8d9220f91ec17. Les endpoints de version/santé n'ont pas été confirmés; la résolution DNS depuis la session est indisponible. Cette CI ne modifie aucune décision produit et n'autorise aucune mise en production. La prudence des décisions D-07, D-12, D-21 reste inchangée : pas de remplacement du site public ni d'activation CD avant approbation de contenu, accès serveur/secret manager, DB MIMT isolée, backup/rollback et validations juridiques/télécom/9-1-1.

---
## Confirmation opérationnelle — 10 décembre 2026, 20:06 EST

CI #48672478079 **success** sur `cf43d4a`; CD Web #48672645328 et API #48672645418 **skipped**. Pas de preuve de SHA servi ni de `/readyz`; Drive est `DISABLED_BY_ADMIN / NOT_AVAILABLE`. Aucune décision produit, activation CD, modification de secrets/DB ou mise en production n'est autorisée par ces résultats. Maintenir les gates jusqu'aux validations et accès propriétaire décrits ci-dessous.

---
## Décisions ou validations toujours ouvertes

- Confirmation du fournisseur, des tarifs finaux et des contrats légaux, notamment l'IA et les échanges hors Québec.
- Nom et fonction officiels du responsable de la protection des renseignements personnels; durées de rétention.
- Qui héberge le site public, comment accéder à sa racine documentaire, et si la synchronisation remplace le site en place ou passe par un staging.
- CRTC/CCTS, accès à Twilio production, routage 9-1-1, magasins Apple/Google, capacité PBX Affaires.
- Validation du canal d'envoi (courriel, API) et du processus de double confirmation marketing avant toute campagne.

**Vérification 2026-10-14 :** aucun projet MIMT n'apparaît dans les cinq projets de la connexion Supabase accessible. On ne réutilise **pas** TAKATAK STAGING comme base télécom MIMT.

**Réserve IA (WEB-01) :** la production publiée mentionne « Claude/Anthropic » et des limites monétaires IA qui ne sont pas vérifiées comme intégrées, contractées ou appliquées par l'API. La copie GitHub présente ces capacités comme prévues; ne pas engager contractuellement des fournisseurs ou des montants à partir du seul texte live.

## Décisions techniques — validation sécurité/qualité du 14 octobre 2026

- **D-14 / Proxys :** ne faire confiance à `X-Forwarded-For` que lorsque l'adresse IP immédiate est dans `TRUSTED_PROXY_CIDRS`. Aucun proxy fiable par défaut; ne pas autoriser tous les réseaux. Justification : empêcher les clients non fiables de contourner les limites IP en forgeant des en-têtes. Code `apps/api/src/app.ts`, `config.ts`; CI `38626239265` réussie.
- **D-15 / Liens :** refuser la publication d'un export Web comprenant des liens internes manquants ou des ancres invalides; vérifier les deux langues. Code `apps/web/scripts/check-links.mjs`; CI `38625918929` réussie.
- **Décision ouverte :** sélectionner les IP du proxy réel et une limitation de requêtes centralisée avant l'usage multi-instance. Ne jamais confondre contrôle de qualité du site statique et essai télécom réel.

## D-16 — Limiteur mémoire à capacité bornée (15 octobre 2026)

Il est interdit d'évincer une clé encore active pour accueillir de nouvelles clés de requêtes : cela effacerait son quota de sécurité. Le limiteur mono-processus purge seulement les entrées inactives dont la fenêtre de recharge est écoulée, puis **refuse** les nouvelles clés si les 50 000 emplacements sont occupés; les règles invalides et retours d'horloge ne donnent aucun jeton. Les règles anti-abus du 9-1-1 sont exclues de son chemin prioritaire. Ce mécanisme limite l'empreinte mémoire mais ne remplace pas un compteur partagé pour plusieurs instances. `apps/api/src/fraud/rateLimiter.ts`, CI `38734095766`.

## D-17 — Quotas métier atomiques privés (15 octobre 2026)

Implémenter les quotas anti-abus métier partagés sur la base PostgreSQL **MIMT uniquement** : une transaction et un verrou `SELECT FOR UPDATE` sérialisent les crédits par identité; conserver uniquement un HMAC-SHA256 des clés avec secret distinct `RATE_LIMIT_HMAC_KEY`, refuser les demandes limitées en cas de panne sans repli sur des quotas locaux. La table est privée avec RLS, ni `anon` ni `authenticated` ne doivent y avoir accès; les enregistrements expirés peuvent être purgés après la fenêtre de recharge plus une marge. Le chemin d'appel d'urgence 9-1-1 ne consulte pas ce limiteur. Code `apps/api/src/fraud/postgresRateLimiter.ts`, migration `20261015173000_shared_rate_limit_buckets.sql`; CI réelle `38775431115` réussie.

**Non approuvé :** activation en production ou plusieurs réplicas avant projet MIMT dédié, migration appliquée, secret sécurisé, limite HTTP distribuée et coordination de l'outbox. Cette décision ne prétend pas que les contraintes télécom/CRTC sont satisfaites.

## D-18 — Disponibilité Postgres conditionnée aux migrations et à RLS (15 octobre 2026)

Un simple `select 1` ne suffit pas à dire l'API télécom prête. `PostgresRepository.ping` vérifie les 24 tables de la base MIMT attendue (schéma `public`) avec RLS actif avant le statut `/readyz` ; une base partiellement migrée doit retourner `503`. Justification : éviter le faux « prêt » et l'ouverture d'une API privée dépourvue de protections structurelles. Code `apps/api/src/repo/postgres.ts`, test sur PostgreSQL isolé, [CI #38776170530](https://github.com/takatakca/mimt/actions/runs/38776170530) réussie. **Limite :** des politiques RLS incorrectes peuvent exister malgré le drapeau actif; des essais multi-rôles restent obligatoires avant production.

## Décisions D-17 et D-18 — 15 octobre 2026

- **D-17 / Quota HTTP inter-instances :** ajouter un contrôle de 300 requêtes/minute/IP à l'aide du même magasin PostgreSQL et des clés HMAC que les limites métier, sans rediriger les appels d'urgence, les opérations E911, la santé ni les callbacks signés dans un chemin bloqué par la base anti-abus. Les quotas par route fournis par Fastify restent locaux. Vérification CI `38791371698`.
- **D-18 / Outbox TAKATAK at-least-once :** réserver les événements via verrous de lignes `SKIP LOCKED` et `next_attempt_at` avec bail court, sans nouvelle table ni migration. Cette réservation résout la concurrence ordinaire des travailleurs, **pas** le cas succès HTTP suivi d'un crash avant l'acquittement SQL. Les récepteurs TAKATAK doivent implémenter l'idempotence sur l'ID stable. Vérification CI `38792255274`. Toute modification de TAKATAK nécessite une coordination distincte.

## D-19 — Maintenance en lots du limiteur d'abus (16 octobre 2026)

Les quotas partagés PostgreSQL conservés sous HMAC ne sont supprimés que lorsque leur délai complet de recharge et une heure de sécurité se sont écoulés. Les transactions doivent être **bornées** et les lignes concurrentes ignorées (`SKIP LOCKED`); une suppression intégrale sans limite risquerait de bloquer le service lorsque de nombreux clients ont été créés. L'API exécute la maintenance au démarrage puis à cadence de cinq minutes, 10 × 1 000 lignes maximum par passage; le traitement de l'urgence 9-1-1 ne dépend jamais de ce nettoyage. La surveillance de production demeure à vérifier.

**Confirmation complémentaire — 16 octobre 2026 :** CI du code optimisé `9305b270` : [#38882978609](https://github.com/takatakca/mimt/actions/runs/38882978609) **réussie**. CI de la relève `16aee1b5` : [#38883162397](https://github.com/takatakca/mimt/actions/runs/38883162397) **réussie**. La tâche horaire autorisée « MIMT — Reprise GitHub » a été réactivée, sans permission supplémentaire de déployer. Cette confirmation produit un nouveau commit documentaire, dont il faut revérifier le SHA/CI après push. API/Web toujours `skipped`; aucune mise en production confirmée.

## D-20 — Rejet des acquittements par travailleurs à bail périmé (16 octobre 2026)

Une réservation `takatak_outbox` n'accorde le droit d'acquitter ou de modifier les tentatives qu'au détenteur de la valeur exacte de `next_attempt_at` retournée par `claimDueOutbox`. PostgreSQL compare la valeur dans le `WHERE` de l'`UPDATE`; la mémoire suit la même règle. Cette protection ne remplace pas la déduplication `id` par le destinataire TAKATAK, nécessaire après une retransmission réseau. Aucune migration; CI `38942191701` réussie. Aucun chemin 9-1-1 affecté.

## D-21 — Contrôle de la source de vérité et des affirmations publiques — 10 décembre 2026

Le crawl public FR du 10 décembre montre Free à 120 minutes app-à-app, Essentiel à 12,99 $ et Premium à 29,99 $, avec activation « dès paiement ». Le même site indique ailleurs que l'offre et les prix sont proposés et confirmés avant inscription payante, et que l'App Web est encore en préparation. La page publique mentionne Claude/Anthropic, tandis que `AiPage.tsx` garde le fournisseur et les conditions non confirmés. Le comparateur live décrit les plans actuels différents de `PLANS` dans `packages/shared/src/plans.ts` (Free 30 min/50 SMS et Premium 19,99 $).

**Décision conservatoire :** un crawl public ne constitue pas une approbation commerciale, contractuelle ou de conformité. Ne pas modifier les prix, caps, disponibilité, parcours de paiement, statut de l'App Web ou fournisseur IA dans le code avant validation écrite de Matt et preuves contractuelles/API. Ne pas écraser le site live avec l'export main, ni activer les CD avant vérification des accès, du docroot, du backup/rollback, de la base MIMT Canada, des migrations/RLS et du fournisseur 9-1-1. La copie publique sur la résidence des données (base Canada / Loi 25) doit être vérifiée sur l'environnement réel avant de rester une promesse ferme.


## Addendum d'audit — 10 décembre 2026 (aucune approbation produit)

Les pages publiques observées montrent une offre et un état de lancement différents des sources de vérité actuelles du dépôt : forfaits à 12,99/29,99 $ sur /forfaits et /en/plans, ancien prix Free/Premium sur /comparer, promesses IA (fournisseur Claude/Anthropic, limite 5 minutes, caps $2/$10/$25) et divergence d'ouverture de l'App Web FR/EN. Le code partagé conserve les anciens prix/limites; les pages IA et App Web du dépôt indiquent que certaines fonctions ne sont pas encore disponibles.

**Cet addendum n'autorise ni ne ratifie les promesses du site live.** Ne pas changer prix, caps, fournisseur, durée, capacité, statut de lancement, paiement ou texte contractuel sans validation Matt et preuve que l'API, le contrat fournisseur, le mécanisme de consentement, la facturation et les limites appliquées correspondent. Pour la parité FR/EN, choisir d'abord un statut de lancement vérifié; ne pas remplacer une version par une autre à l'aveugle.

Les tests automatiques de canoniques/hreflang et de claims IA sont sur la branche `agent/mimt-finalization-20261210`, PR #2 ouverte; CI #48655394241 réussie. La PR n'est pas fusionnée. Aucune mise en production n'est autorisée par ces tests; vérifier d'abord l'état actuel des gates CD.

2026-12-18 — Taktak. La section du 10 décembre ci-dessus est historique. PR #2 actualisée sur a5238f10, 11 tests locaux réussis. Vérifier la nouvelle CI avant fusion. Déploiement non confirmé.
