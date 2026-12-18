# MIMT — Runbook de publication

## 15 décembre 2026 UTC — Sécurité du verrou et contrats SQL

Ce dépôt n’est pas la source des révisions publiques mesurées le 15 décembre 2026 à 05 h 42 UTC. Les deux manifestes correspondent à [takatakca/mimtcaapp à 31d97be6](https://github.com/takatakca/mimtcaapp/commit/31d97be625747a37a0e8b5f159f791a1f22f57d9) et la disponibilité API indique le même préfixe. [Incident #128](https://github.com/takatakca/mimtcaapp/issues/128) ouvert. La CI de ce dépôt utilise uniquement des bases éphémères. Ne pas activer de publication concurrente. Vérifier séparément les déclencheurs et la parité avant toute décision de transfert.

## Reprise MIMT — 14 décembre 2026 — CD, preuve publique et HTTP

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


### État des garde-fous

- CI #49304244433 = success sur main SHA #b2afd6f. Web #49304492916 et API #49304492817 = skipped sur le même SHA.
- Web workflow exige les deux flags `MIMT_WEB_DEPLOY_ENABLED` et `MIMT_WEB_PARITY_REVIEWED`, CI successful, target SSH and secure secrets; API exige `MIMT_API_DEPLOY_ENABLED` et webhook/token Coolify; les secrets ne sont ni lus ni modifiés.
- Aucun appel Coolify, aucun SSH, aucun webhook, aucun deploy, restart, backup/restore production ou changement DB/DNS dans cette reprise.
- Le fait qu'un workflow soit skipped ne prouve ni l'état du service public ni la conformité du runtime. Le site public lisible par Web reader ne révèle pas de SHA. Les probes raw ne retournent pas de headers à cause du DNS de cette session.
- **Pas de 503 Coolify observé dans ce cycle**; ne pas assimiler curl code 6/28 à HTTP 503.

### Séquence permise après décision propriétaire

Staging → revue FR/EN → confirmer docroot/marker → backup + rollback dry-run → audit base MIMT Canada/migrations/RLS → readiness et E2E explicitement autorisés → autorisation formelle des gates → déploiement seulement à la demande distincte → vérification indépendante du SHA servi et des endpoints/headers/SEO. Toujours NON FINALISÉ jusqu'à ces preuves.


### Addendum — seconde re-vérification après commit de notes — 14 décembre 2026, 09:03 EST

- **HEAD final de cette passe :** `main` = `3d5707aa10835376cf292328cdba516543ed3bd7`; les six fichiers documentaires modifiés (PROJECT_STATUS, TASK_QUEUE, DEPLOYMENT, DECISIONS, AGENT_HANDOFF, WORKLOG) sont relus après le push et contiennent le statut successor.
- **CI note commit #3d5707a :** [#49303833945](https://github.com/takatakca/mimt/actions/runs/49303833945) = `completed / success`. Ses workflows Web [#49303838936](https://github.com/takatakca/mimt/actions/runs/49303838936) et API [#49304039662](https://github.com/takatakca/mimt/actions/runs/49304039662) sont `completed / skipped`.
- **Correction du snapshot claim :** la CI du commit de claim WORKLOG `814429cc8d741fa95caedac354819340d7b651a6`, qui était encore `in_progress` au relevé initial, s'est terminée `completed / success` ([#49303129736](https://github.com/takatakca/mimt/actions/runs/49303129736)). Il s'agit d'une validation de documentation seulement, pas d'une preuve de déploiement.
- **PRs revalidées :** PR #2 reste open/unmerged/mergeable false, CI #48655783242 success; PR #3 reste open/unmerged, head `2823f453570071df498c4a7e0c3e9c81298656d3`, CI #49271886022 success. L'indicateur mergeability de PR #3 a alterné false/true/false/true selon les lectures indépendantes; le statut est donc **instable** et ne doit pas servir de feu vert. Aucune revue humaine n'est enregistrée. Issue ouverte : zéro.
- **Relecture publique seconde passe :** accueil FR/EN, forfaits FR, IA FR, App Web FR, accessibilité FR et comparateur anglais ont renvoyé les mêmes revendications et les mêmes divergences. Le comparateur anglais demeure un crawl âgé de deux mois; l'App Web `app.mimt.ca` ne livre aucune ligne lisible. Cette lecture ne vérifie toujours pas la fonctionnalité réelle de l'App Web ou l'API.
- **Aucun changement autre que les notes** : aucun code, merge PR, secret, gate, DB, DNS, Coolify, SSH, deployment, restart, suppression, courriel, achat, paiement ou transaction.
- **Verdict maintenu : NON FINALISÉ.**


## Reprise MIMT — 14 décembre 2026 — CI/CD, sécurité de livraison et limites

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


### Garde-fous de release connus
- Web workflow `.github/workflows/deploy-web.yml`: exige vars `MIMT_WEB_DEPLOY_ENABLED=true` et `MIMT_WEB_PARITY_REVIEWED=true`, CI push-success sur main du même dépôt, SSH vars/secrets ciblés, refuse SHA superseded, vérifie marqueur distant `.mimt-web-managed=mimt.ca`, sauvegarde intégrale avant transfert, rsync sans `--delete`, vérifie routes FR/EN et `deploy-version.txt` égal au SHA attendu.
- API workflow `.github/workflows/deploy-api.yml`: exige `MIMT_API_DEPLOY_ENABLED=true`, CI push-success main, webhook/token Coolify; vérifie exact commit et /readyz `.ok=true`, `.db=up`, `.twilio=true`, `.stripe=true`. Les variables/secrets ne sont pas lisibles via cette intégration; aucune valeur n'a été consultée ou modifiée.
- Les exécutions du source SHA `0f4973b...` ont toutes deux été skipped. `skipped` n'est ni un succès de déploiement, ni une preuve d'échec du service public.
- Le dépôt `main` n'est pas branch-protected d'après l'objet GitHub (`protected:false`). L'endpoint protection séparé retourne 403 `Resource not accessible by integration`; faire vérifier les règles par l'owner/admin.
- Le présent audit n'effectue aucun appel Coolify. Pas de 503 observé dans cette reprise et aucun texte 503 exact trouvé dans les notes MIMT; la dépendance reste parkée et ne doit pas être déduite d'un timeout réseau DNS.

**Séquence permise après les décisions :** revue staging FR/EN → confirmer cible/marker → backup/restore dry-run → audit DB Canada/migrations/RLS → readiness/e2e de test autorisés → owner approuve explicitement les gates → release contrôlée → confirmer le même SHA par deploy-version/Coolify commit et l'API /readyz → tests publics sans données réelles. Rien de cela n'a été exécuté dans cette reprise.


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

## Suivi — 10 décembre 2026, 20:06 EST — CI et CD de `cf43d4a`

- CI #48672478079 **success**; toutes les étapes de build/typecheck/tests/exports/liens/artifact sont vertes.
- CD Web #48672645328 et API #48672645418 **skipped**. Aucun SSH/rsync ni webhook Coolify déclenché. Les workflows restent actifs et conditionnés par les gates/approbations/secrets.
- Endpoints `deploy-version.txt`, `/healthz`, `/readyz`, App Web et EN non accessibles via le lecteur Web; SHA live et readiness non attestés.
- Ne pas activer les gates ni inventer des secrets. Attendre les accès et l'autorisation propriétaire; staging, backup/rollback, DB/RLS, vérification puis publication contrôlée.

---
## Suivi — 10 décembre 2026, 18:24 EST — résultat exact

- SHA source contrôlé : 39423b5f0efcb1ad4760d020afa8d9220f91ec17. CI #48665829759 et #48666121804 **success** (build, typecheck, tests PostgreSQL isolés, export FR/EN, contrôle des liens).
- CD Web #48667121011 et API #48667121036 : **skipped**. Aucun SSH/rsync ni webhook Coolify n'a été exécuté pour ce SHA.
- Web: https://mimt.ca/deploy-version.txt non récupérable par le lecteur; curl de l'environnement échoue à résoudre mimt.ca. API: /healthz et /readyz non récupérables; curl ne résout pas api.mimt.ca. App: app.mimt.ca non récupérable; curl ne résout pas l'hôte. Ces erreurs sont les limites du réseau/DNS de la session, pas des diagnostics de panne.
- Les workflows actifs sont correctement conditionnés : Web exige MIMT_WEB_DEPLOY_ENABLED + MIMT_WEB_PARITY_REVIEWED, target SSH fiable, marqueur exact et backup hors public avant rsync sans delete, puis vérification du SHA servi. API exige MIMT_API_DEPLOY_ENABLED, webhook/token Coolify, déploiement au commit exact, puis /readyz = ok/db up/Twilio/Stripe. Les gates restent fermés; les variables/secrets ne sont pas accessibles ici et ne doivent pas être inventés ou activés.
- Aucun changement hébergeur, base, secret, paiement, achat ou déploiement. Prochaine étape : accès et autorisation propriétaire, environnement staging + backup, vérification migrations/RLS puis release contrôlée.

---
## Re-vérification LIVE — 10 décembre 2026

- Dernier SHA contrôlé avant cette reprise : `91e2028ef473ca73c936c70e04a867e58542324a`; CI #48660165432 **success**.
- CD Web #48660396177 et API #48660396273 : **skipped**. Pas de déploiement de ce SHA.
- Vérification Web : `mimt.ca/` et `mimt.ca/comparer/` retournent du texte FR via crawl actuel; `app.mimt.ca` retourne seulement le titre, sans contenu. `mimt.ca/en/`, `mimt.ca/deploy-version.txt`, `api.mimt.ca/healthz`, `api.mimt.ca/readyz` ne sont pas récupérables par le lecteur Web.
- Vérification HTTPS directe depuis le runtime : `curl: (6) Could not resolve host` pour `mimt.ca`, `api.mimt.ca`, `app.mimt.ca`. Il s'agit d'une limite DNS/réseau de cet environnement; aucune conclusion de panne publique n'en découle.
- Le site FR public présente Free 120 minutes app↔app, Essentiel 12,99 $, Premium 29,99 $ et activation au paiement. Le code versionné main affiche encore Free 30 min/50 SMS et Premium 19,99 $, et maintient le site en pré-lancement. Les affirmations publiques relatives au fournisseur IA et à l'état de l'App Web diffèrent également des sources du dépôt. **Ne pas publier le build main pour écraser le site public avant décision produit écrite et revue de parité visuelle FR/EN.**
- `MIMT_WEB_DEPLOY_ENABLED`, `MIMT_WEB_PARITY_REVIEWED` et `MIMT_API_DEPLOY_ENABLED` doivent rester inactifs jusqu'à vérification autorisée du bon docroot, du marqueur, de la sauvegarde/restauration, du projet DB MIMT, des secrets, du statut contractuel et des validations télécom/légales.
- CI de la réclamation `f7d269f5c4a32fea7f7ec799c4c40fec0366a6c4` : #48665126584 **success**; API/Web CD #48665746119/#48665746096 **skipped**. CI du commit documentaire `6e2fc353da822c6c0d155b9b297d2a3ef8a944bc` : #48665829759 **queued** au dernier contrôle. PR #2 CI #48655783242 success, non fusionnée; ne pas déployer son artéfact.

**Dernière révision :** 2026-10-14 · Actuellement, **aucun déploiement du dernier SHA n'est démontré**.

## Vérification d'exploitation — 10 décembre 2026, 17:08 EST

- Contrôle final des notes : SHA documentaire `bdaa5c4e94e24fc1ab275c637ca585c3eabee983`; CI #48659784958 **success**, comprenant typecheck, tests/PostgreSQL isolé, build/export Web et liens.
- Les CD Web #48660000920 et API #48660001117 sont **skipped** sur ce SHA; relances #48659993659 et #48659993821 également **skipped**. Il n'existe toujours aucune preuve du SHA servi en production.
- SHA `main` contrôlé : `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`; CI #38942679092 **success**.
- API CD #48655971113 et Web CD #48655971149 : jobs terminés avec conclusion **skipped** sur ce SHA. Ne pas déclarer ce commit livré.
- Les pages marketing FR/EN sont lisibles; le lecteur disponible ne confirme pas `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz`, `https://api.mimt.ca/readyz` ni `https://app.mimt.ca/`. Cela ne permet de conclure ni à une panne ni à une disponibilité fonctionnelle.
- PR #2 CI #48655783242 success (head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`), PR non fusionnée et artefact de publication sauté sur événement pull_request. Ne pas déployer cette branche ni toucher à son périmètre.
- **Gates à garder fermés :** absence de preuve d'un docroot/serveur MIMT autorisé, d'une base Supabase/PostgreSQL MIMT indépendante en région Canada, des migrations et politiques RLS réelles, de la sauvegarde/restauration, des secrets Coolify/Twilio/Stripe au coffre, des validations CRTC/CCTS/Loi 25 et du fournisseur 9-1-1. Aucun autre projet client ne peut servir de base de substitution.
- Prochaine étape : Matt confirme l'offre et fournit, via systèmes approuvés, les accès/identifiants nécessaires; ensuite seulement établir backup + rollback, appliquer et vérifier les migrations, puis faire un déploiement contrôlé et vérifier le SHA servi. Ne jamais appeler le 9-1-1 pour un test. Aucun achat ni paiement.

## A. Site Web statique : GitHub → CI → artéfact → hébergement

- Source : `apps/web/`, Node 22, pnpm 10, Next.js export statique.
- CI : `.github/workflows/ci.yml` compile et teste, vérifie **28 routes** et publie `mimt-web-static` après push `main`.
- CD : `.github/workflows/deploy-web.yml` accepte seulement une CI réussie du dernier SHA `main`.
- Hébergeur : **inconnu tant que DNS, racine de document et compte de contrôle ne sont pas vérifiés**. Ne pas déduire que le compte MochaHost d'un autre site est automatiquement celui de MIMT.
- Sécurité : pas de `force-push`; CD désactivé sauf variable `MIMT_WEB_DEPLOY_ENABLED=true`; marqueur distant `.mimt-web-managed` obligatoire; répertoire dédié `/home/<user>/...`.

### Paramètres GitHub Actions nécessaires

Variables : `MIMT_WEB_FORMS_ENDPOINT` (seulement après vérification de l'API), `MIMT_WEB_DEPLOY_ENABLED`, `MIMT_WEB_PARITY_REVIEWED`, `MIMT_WEB_HOST`, `MIMT_WEB_PORT`, `MIMT_WEB_USER`, `MIMT_WEB_REMOTE_DIR`. Secrets : `MIMT_WEB_SSH_PRIVATE_KEY`, `MIMT_WEB_KNOWN_HOSTS`.

1. Inspecter dans l'hébergement réel de `mimt.ca` le chemin exact de la racine documentaire et son contenu. Sauvegarder le site en place.
2. Comparer les pages du site actif aux 28 routes GitHub (spécialement IA, comparateur, App Web) et préserver les fonctionnalités non encore réintégrées.
3. Vérifier la clé publique SSH de l'hôte par un canal fiable, configurer secrets et variables GitHub; placer le fichier `.mimt-web-managed` dont le contenu doit être **`mimt.ca`** dans **la bonne racine**.
4. Configurer le service de formulaires seulement si l'API et sa DB sont validées; `NEXT_PUBLIC_FORMS_ENDPOINT` doit être une URL HTTPS publique, sans jeton. Sinon repli `mailto:`.
5. Activer le drapeau une fois la cible vérifiée. Un push `main` déclenchera CI et, si vert, la publication de l'artéfact.
6. Vérifier `https://mimt.ca/deploy-version.txt` == SHA de la CI; parcourir `/en/`, `/ia/`, `/comparer/`, `/app-web/` et les formulaires.

**Rollback :** conserver une archive datée complète de la racine existante avant la première bascule. Pour une révision ultérieure, re-déployer un artéfact du commit antérieur **après revue et publication d'un nouveau commit de retour arrière**. Ne pas mettre à jour `main` avec un `force-push`.

## B. API : Coolify ou serveur vérifié

- Source : `apps/api/Dockerfile`, contexte racine, port interne 8080, TLS sur `https://api.mimt.ca`.
- Préparer Supabase MIMT dédié, région Canada; créer les rôles/buckets requis. Appliquer les migrations `0001`, `0002`, `0003`, `0004` dans l'ordre et effectuer une lecture de la structure/RLS.
- Injecter les variables documentées dans `apps/api/.env.example` via coffre-fort de l'hébergeur. La validation en `NODE_ENV=production` doit refuser les secrets manquants.
- Protéger Twilio Voice et Stripe par signatures, configurer plafonds d'opérateur et permissions géographiques.
- Vérifier `GET /healthz`, `GET /readyz` puis tester des messages/numéros bêta contrôlés. Pour le public, `POST /v1/public/leads` exige l'en-tête `Origin: https://mimt.ca`; aucun accès anonyme à la table en SQL/API Supabase.
- **Ne pas tester le vrai 911 pour une validation technique.** Utiliser uniquement la méthode de test fournisseur validée.
- Configurer les variables publiques du build Web pour poster vers `https://api.mimt.ca/v1/public/leads` seulement après la disponibilité réelle du service.

## C. Gate production

Lancement interdit sans : backup/restore, CI verte, migrations validées, tests auth et consentement, monitoring, revue juridique de l'avis 9-1-1, validation chez transporteur, preuve du SHA servi et procédure d'incident. Les tests avancés peuvent suivre, jamais les contrôles de sécurité critiques.

## D. Déploiement automatisé de l'API (désactivé par défaut)

Le workflow `.github/workflows/deploy-api.yml` déclenche un **déploiement Coolify de la seule ressource API MIMT** après une CI verte sur `main`, puis attend le statut de fin, vérifie le commit déployé et interroge `https://api.mimt.ca/readyz` (base, Twilio, Stripe). Il reste ignoré tant que `MIMT_API_DEPLOY_ENABLED` n'est pas `true`.

Paramètres : variable GitHub `MIMT_API_DEPLOY_ENABLED`; secrets `MIMT_COOLIFY_DEPLOY_WEBHOOK` (URL exacte de la ressource MIMT) et `MIMT_COOLIFY_DEPLOY_TOKEN` (jeton limité à la permission `deploy`). Ne configurer qu'après avoir créé l'application Coolify pour `main`, avec `apps/api/Dockerfile` et le port interne `8080`, les migrations et les secrets API. Un déclenchement du webhook n'est jamais considéré comme une publication réussie sans contrôle de révision et de santé.

Références : documentation officielle Coolify Deploy Webhooks et Get Deployment by UUID.

**État des accès (2026-10-14) :** la connexion Supabase accessible ne contient pas de projet nommé MIMT. Il est interdit d'appliquer les migrations MIMT à TAKATAK STAGING ou à un projet d'un autre produit. Il faut d'abord créer/identifier le projet Supabase dédié à MIMT et vérifier qu'il appartient à la bonne organisation.

### Sécurité de publication WEB-01

Le drapeau `MIMT_WEB_PARITY_REVIEWED` ne peut passer à `true` qu'après revue de la parité du site public (voir [WEB_PARITY_AUDIT.md](WEB_PARITY_AUDIT.md)), y compris l'anglais, et confirmation des exclusions intentionnelles des promesses IA. Le marqueur `.mimt-web-managed` doit contenir **exactement** le texte `mimt.ca`; un fichier vide n'est plus accepté.

Chaque déploiement conserve un snapshot distant sous `/home/<SSH USER>/.mimt-web-backups/<SHA>/`, puis copie l'artéfact avec `--backup` **sans `--delete`**. Les fichiers uniquement présents en production restent en place. L'absence d'espace disque suffisant ou un échec de sauvegarde doit faire échouer la publication, pas contourner le contrôle. Après déploiement, comparer le SHA réellement servi et surveiller les erreurs HTTP.

### Vérification CI avant publication (WEB-01)

Le script `node apps/web/scripts/check-export.mjs` valide toutes les 28 routes statiques et leurs alternances de langue, le sitemap, la page 404, les éléments exportés et les avis de pré-lancement et 9-1-1 des pages publiques critiques. Il a réussi dans GitHub Actions au SHA `aaa8b629` (run 38624276434). **Cela ne valide pas une installation de téléphonie réelle ni un déploiement live.**

## Contrôles ajoutés à cette reprise

- Le pipeline CI vérifie désormais les liens internes et les ancres de toutes les pages HTML via `node apps/web/scripts/check-links.mjs` après l'export (avec tests isolés : `node --test apps/web/scripts/check-links.test.mjs`). Preuve : GitHub Actions `38625918929`, succès.
- **Reverse proxy API :** `TRUSTED_PROXY_CIDRS` est vide par défaut : `X-Forwarded-For` n'est pas pris en compte comme adresse client. Après avoir identifié l'IP réelle du proxy immédiatement devant l'API, configurer **uniquement** son IP/CIDR dans le coffre-fort Coolify. Le programme refuse les entrées non valides et les CIDR tous réseaux `0.0.0.0/0`, `::/0`; ne pas deviner un réseau Docker partagé. Test CI `38626239265`, succès.
- Les limites de requêtes par IP ne sont pas distribuées entre plusieurs instances Fastify; prévoir un magasin central ou maintenir une seule instance surveillée. Les routes Twilio/Stripe requièrent toujours la vérification de signature.
- Les workflows Web et API du dernier commit technique `319e8794` sont ignorés (`skipped`). Cette modification ne constitue ni lancement commercial, ni validation de routage du 9-1-1.

## WEB-04 — vérificateur de liens (2026-10-14)

Le validateur HTML doit distinguer les vrais attributs `href` et `id` de `data-href` et `data-id`. Trois tests supplémentaires passent localement (7/7), **sans preuve de CI complète ou de publication**. `main` `c95f1cde` : [CI 38632496153](https://github.com/takatakca/mimt/actions/runs/38632496153) réussie; CD Web et API `skipped`. Maintenir les drapeaux, secrets, serveur, sauvegardes, SHA servi, base MIMT indépendante et obligations 9-1-1 comme prérequis absolus.

## Gate anti-abus — 15 octobre 2026

La nouvelle implémentation `InMemoryRateLimiter` impose un plafond de 50 000 clés actives par processus et refuse les clés supplémentaires lorsque cette capacité est atteinte, sans remettre à zéro les limites existantes. La CI `38734095766` est réussie sur le commit `4d0f81c6`.

**Important :** les limites demeurent indépendantes entre les réplicas Fastify. Ne pas configurer la production MIMT en plusieurs réplicas, autoscaling ou plusieurs instances d'API tant qu'un limiter atomique **partagé** n'est pas implémenté, testé sous concurrence et surveillé. Une saturation peut refuser les demandes non urgentes; monitorer les taux 429 et les volumes de clés distinctes. Ce contrôle ne doit jamais être appelé dans le chemin prioritaire du 9-1-1.

Les gates Web `MIMT_WEB_DEPLOY_ENABLED` et `MIMT_WEB_PARITY_REVIEWED` ainsi que la ressource API `MIMT_API_DEPLOY_ENABLED` demeurent fermés en l'absence d'infrastructure MIMT confirmée, d'approbations et de preuve SHA live.

## Déploiement conditionnel de SECURITY-03B — 15 octobre 2026

**Aucun déploiement MIMT confirmé.** Le code `PostgresRateLimiter` utilise maintenant la connexion directe au projet Postgres MIMT. À toute première activation de l'API mise à jour, **appliquer au préalable** `supabase/migrations/20261015173000_shared_rate_limit_buckets.sql` dans la base MIMT dédiée, en plus des migrations `0001`–`0004` et du contrôle de RLS. Cette migration n'a été testée que sur un conteneur PostgreSQL 16 isolé dans GitHub Actions.

**Secret nécessaire :** `RATE_LIMIT_HMAC_KEY` = 32 octets aléatoires en base64 (générer dans le coffre-fort : `openssl rand -base64 32`). Le serveur refuse la configuration avec `DATABASE_URL` si ce secret est absent/invalide. Garder la même valeur sur tous les réplicas; sa rotation réinitialise les clés de quota et nécessite une procédure de migration. Ne l'ajouter jamais dans un fichier public ou un message.

**Tests exécutés :** `pnpm test` contre PostgreSQL 16 dans GitHub Actions, avec `MIMT_RATE_LIMIT_TEST_DATABASE_URL` réservé au conteneur CI; succès du commit `e5079982` via `38775431115`. Vérification DB live, restauration et contrôle de charge réelle : non exécutés.

**Entretien :** après configuration de l'API réelle et autorisation des tâches planifiées Coolify, exécuter par exemple une fois par jour `node apps/api/dist/jobs/pruneRateBuckets.js` (ou `pnpm --filter @mimt/api job:prune-rate-limits` depuis le dépôt avec build). La purge ne supprime que les clés inactives depuis leur fenêtre entière plus une heure; ne pas ouvrir d'accès public à la table.

**Interdiction d'autoscaling :** les limites métier sont partagées, mais le plugin HTTP `@fastify/rate-limit` et l'outbox/pollers restent locaux. Ne pas mettre plusieurs réplicas en production sans tests et synchronisation globale. Le 9-1-1 est hors quotas anti-abus ordinaires et reste une obligation de vérification opérateur.

## Protection `/readyz` avant bascule (15 octobre 2026)

L'API liée à PostgreSQL n'indique désormais `db: up` qu'avec **24 tables MIMT** reconnues et la RLS activée pour chacune; absence de migration ou RLS désactivée => réponse `503`. Cela couvre `0001`–`0004` et `20261015173000_shared_rate_limit_buckets.sql`. La CI [38776170530](https://github.com/takatakca/mimt/actions/runs/38776170530) prouve le comportement sur une base **isolée** mais n'exécute pas les migrations commerciales. Vérifier également les vraies politiques RLS au moyen des rôles d'essai avant d'activer un hébergement réel; `readyz` seul ne démontre pas leur correction.

Les URL publiques `https://mimt.ca/deploy-version.txt`, `https://api.mimt.ca/healthz` et `https://api.mimt.ca/readyz` n'étaient pas récupérables dans la vérification web de cette session. Ne jamais présumer que le SHA GitHub est déployé.

## Contrôles supplémentaires API — 15 octobre 2026

**Global HTTP :** `SECURITY-03C` appelle le magasin de token-buckets `deps.rateLimiter` pour un quota partagé de 300 requêtes/minute/IP lorsque `DATABASE_URL` et `RATE_LIMIT_HMAC_KEY` sont réellement configurés. Les routes de santé, les parcours `/v1/e911/` et les callbacks fournisseurs **connus et signés** sont exemptés du quota global; la vérification de signature du callback reste obligatoire. Les limites Fastify spécifiques à certaines routes restent locales (à faire évoluer si nécessaire). GitHub CI `38791371698` réussie, pas de publication.

**Outbox TAKATAK :** les travailleurs réclament au maximum cinq événements à la fois en écrivant atomiquement une échéance `next_attempt_at` de +120 s, grâce au verrouillage `FOR UPDATE SKIP LOCKED`. L'envoi utilise des IDs stables et une temporisation HTTP de 10 s/événement. Après crash, les événements redeviennent admissibles lorsque le bail expire. Cela évite les prises concurrentes ordinaires, mais **n'offre pas l'exactement-une-fois** ; le consommateur TAKATAK doit dédupliquer les effets métiers sur l'ID d'événement. CI Postgres `38792255274` verte. **Aucune migration additionnelle** pour ce mécanisme, car `next_attempt_at` existait déjà.

Ne pas activer Coolify ni le CD sans schéma MIMT en place et test des webhooks de bout en bout. Aucun projet Supabase MIMT connecté n'a été identifié. Ne pas utiliser les projets des autres produits.

## Maintenance intégrée de la base MIMT — 16 octobre 2026

L'API exécute automatiquement le nettoyage de `fraud_rate_buckets` après le démarrage HTTPS et ensuite toutes les **5 minutes**. Elle supprime uniquement les lignes HMAC dont l'expiration dépasse plus d'une heure, par transaction plafonnée à **1 000** lignes, et par passage plafonné à **10** transactions; les sélections utilisent `FOR UPDATE SKIP LOCKED` pour éviter de bloquer la prise de jetons en cours ou les autres réplicas. Le nettoyage ne s'exécute jamais dans les requêtes d'urgence. Les incidents DB sont journalisés sans données personnelles ni SQL brut; aucun fallback qui accorde automatiquement un quota.
- Test CI vérifié : `38882774176` (première version). Version optimisée `9305b270` : run `38882978609`, état final à confirmer.
- Vérifier métriques de taille de `fraud_rate_buckets`, volumes de refus HTTP 429, coût de nettoyage et sauvegardes après création autorisée d'une base MIMT indépendante; ne pas effectuer de SQL sur TAKATAK STAGING ou les autres projets.
- Les déploiements GitHub vers Web et Coolify restent inactifs; configuration de l'hébergeur, des secrets et validation légale/9-1-1 requises.

**Confirmation complémentaire — 16 octobre 2026 :** CI du code optimisé `9305b270` : [#38882978609](https://github.com/takatakca/mimt/actions/runs/38882978609) **réussie**. CI de la relève `16aee1b5` : [#38883162397](https://github.com/takatakca/mimt/actions/runs/38883162397) **réussie**. La tâche horaire autorisée « MIMT — Reprise GitHub » a été réactivée, sans permission supplémentaire de déployer. Cette confirmation produit un nouveau commit documentaire, dont il faut revérifier le SHA/CI après push. API/Web toujours `skipped`; aucune mise en production confirmée.

## Condition de sûreté de la file TAKATAK — 16 octobre 2026

Depuis `2f4e8c5a`, chaque acquittement d'une sortie `takatak_outbox` exige l'échéance exacte (`next_attempt_at`) retournée par la prise atomique du bail. En cas de bail remplacé, l'écriture SQL ne modifie aucune ligne; les workers ignorent les retours périmés. Aucun changement de schéma ni variable supplémentaire nécessaire. **La sémantique est toujours at-least-once : le receveur TAKATAK doit traiter `id` de manière idempotente**. Un webhook accepté par TAKATAK puis perdu pendant l'acquittement peut être renvoyé.

- CI code [#38942191701](https://github.com/takatakca/mimt/actions/runs/38942191701) réussie.
- API CD [#38942429824](https://github.com/takatakca/mimt/actions/runs/38942429824), Web CD [#38942429951](https://github.com/takatakca/mimt/actions/runs/38942429951) : **skipped**.
- Garder les secrets de signature dans l'environnement et les garde-fous E911/copie Web intactes; exécuter le test de déduplication réel uniquement avec une instance MIMT et un receveur TAKATAK autorisés.

## État de publication revérifié — 10 décembre 2026 (America/Toronto)

- HEAD `main` observé : `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`.
- CI [#38942679092](https://github.com/takatakca/mimt/actions/runs/38942679092) : `success`.
- Web [#38942819041](https://github.com/takatakca/mimt/actions/runs/38942819041) et API [#38942818999](https://github.com/takatakca/mimt/actions/runs/38942818999) : `skipped`.
- Aucun release SHA live vérifié par `https://mimt.ca/deploy-version.txt`. `https://api.mimt.ca/healthz` et `/readyz` non confirmés; l'outil de consultation/réseau disponible n'a pas fourni de réponse HTTP vérifiable. Ne pas inférer que l'hôte est arrêté.
- `MIMT_WEB_DEPLOY_ENABLED`, `MIMT_WEB_PARITY_REVIEWED`, variables/secret SSH, `MIMT_API_DEPLOY_ENABLED` et secrets Coolify ne sont pas établis comme prêts. Les deux workflows restent gated/skipped.
- Ne pas déployer le contenu actuel du dépôt vers le site live sans décision explicite sur la divergence tarifaire/marketing indiquée dans [FINALIZATION_AUDIT_2026-12-10.md](FINALIZATION_AUDIT_2026-12-10.md). Le site public décrit des plans/applications différents de la source de vérité actuelle du dépôt.
- PR d'audit [#2](https://github.com/takatakca/mimt/pull/2) : CI [#48655394241](https://github.com/takatakca/mimt/actions/runs/48655394241) verte sur SHA `329d87604eed227085babed30b91194861437210`; pas encore fusionnée. Le connecteur GitHub ne permet pas de lire les variables Actions/environnements actuels (endpoints de configuration refusés); l'état présent des gates ne peut donc pas être prouvé. Ne pas fusionner cette PR tant que ce point et le processus de déploiement n'ont pas été vérifiés.
- Environnement d'exécution : résolution DNS vers mimt.ca, app.mimt.ca, api.mimt.ca et pagespeedonline.googleapis.com non disponible lors de la sonde directe. Les pages marketing restent consultables via l'index web; cela ne prouve ni l'état de l'API ni l'hébergement.

**Séquence obligatoire avant tout deploy :** Matt confirme plans/état d'offre; session Coolify/SSH autorisée identifie exactement la ressource et docroot MIMT; marqueur `.mimt-web-managed` vérifié; sauvegarde complète hors docroot puis restauration testée; vérifier host key/secret manager; Supabase MIMT distinct avec migrations/RLS/backup; vérifier /readyz; confirmer les revues 9-1-1/légales et les tests; seulement ensuite activer les flags requis par workflow, vérifier SHA et rollback par ce runbook. Aucun déploiement réalisé le 10 décembre.

2026-12-18 — Taktak. La section du 10 décembre ci-dessus est historique. PR #2 actualisée sur a5238f10, 11 tests locaux réussis. Vérifier la nouvelle CI avant fusion. Déploiement non confirmé.
