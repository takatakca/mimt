
## 15 décembre 2026 UTC — Sécurité du verrou et contrats SQL

Vérifier la CI et son rapport API sur la nouvelle tête. Revoir les deux avis hauts du graphe mobile, `GHSA-qr28-fpjm-wq7f` (decode-uri-component) et `GHSA-mrhx-c7xc-m3w5` (Zod de la CLI Expo), puis uuid, glob, minimatch et le second avis de décodage. Vérifier les versions de Metro et des types React. Tester la navigation et la génération native avant toute mise à jour majeure. Maintenir les revues #2 et #3 distinctes et synchroniser l’identité avec le dépôt de production.

## Complément audit indépendant — 14 décembre 2026 — 08:41 EST

## Reprise MIMT — 14 décembre 2026 — file successorale / 41 contrôles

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


### File priorisée

- **P0 — Matt produit :** publier une décision canonique signée (ou une note GitHub confirmée) pour les prix, les caps PSTN/app-app, SMS/MMS, plan Essentiel vs lock, Business/Pro, portage, voicemail-to-email, IA et App Web. Ne pas modifier les valeurs sur un crawl seul.
- **P0 — preuves LIVE :** obtenir d'un réseau public autorisé qui résout les trois hôtes le SHA servi `deploy-version.txt`, headers HTTP bruts, JSON `/healthz` et `/readyz`, `robots.txt`, `sitemap.xml`, head metadata canonical/hreflang et parcours app avant authentification. Réessayer sans compte, OTP ni transaction.
- **P0 — sécurité OIDC :** revoir PR #3 au SHA exact, vérifier issuer/KIDs/merged JWKS/clients/redirects/origins/nonce/scope par approbation explicite; garder la PR non fusionnée jusqu'à validation humaine.
- **P0 — release infrastructure :** staging MIMT dédié, DB Canada, backups/rollback/migrations/RLS; cible SSH ou Coolify autorisée avec secret store; garder gates fermés tant que parity + owner decision ne sont pas documentés.
- **P0 — opérateur / conformité :** confirmation carrier, méthode 9-1-1, CRTC/CCTS, Loi 25, transferts de données, appareils et comptes natifs d'essai.
- **P1 — parité bilingue :** comparer simultanément FR/EN; distinguer le crawl anglais vieux de 2 mois de la page Plans anglaise 3 jours; corriger les divergences transfer et voicemail uniquement après décision owner.
- **P1 — accessibilité / expérience :** audit clavier/lecteur d'écran du sélecteur de numéro et de la démo vocale; tester responsive et App Web sur appareils de test autorisés.
- **P2 — re-certification :** refaire les contrôles CI/CD/PR/notes après tout changement; ne pas interpréter CI verte ou page marketing lisible comme release LIVE.

NON FINALISÉ — BLOQUÉ.


### Addendum — seconde re-vérification après commit de notes — 14 décembre 2026, 09:03 EST

- **HEAD final de cette passe :** `main` = `3d5707aa10835376cf292328cdba516543ed3bd7`; les six fichiers documentaires modifiés (PROJECT_STATUS, TASK_QUEUE, DEPLOYMENT, DECISIONS, AGENT_HANDOFF, WORKLOG) sont relus après le push et contiennent le statut successor.
- **CI note commit #3d5707a :** [#49303833945](https://github.com/takatakca/mimt/actions/runs/49303833945) = `completed / success`. Ses workflows Web [#49303838936](https://github.com/takatakca/mimt/actions/runs/49303838936) et API [#49304039662](https://github.com/takatakca/mimt/actions/runs/49304039662) sont `completed / skipped`.
- **Correction du snapshot claim :** la CI du commit de claim WORKLOG `814429cc8d741fa95caedac354819340d7b651a6`, qui était encore `in_progress` au relevé initial, s'est terminée `completed / success` ([#49303129736](https://github.com/takatakca/mimt/actions/runs/49303129736)). Il s'agit d'une validation de documentation seulement, pas d'une preuve de déploiement.
- **PRs revalidées :** PR #2 reste open/unmerged/mergeable false, CI #48655783242 success; PR #3 reste open/unmerged, head `2823f453570071df498c4a7e0c3e9c81298656d3`, CI #49271886022 success. L'indicateur mergeability de PR #3 a alterné false/true/false/true selon les lectures indépendantes; le statut est donc **instable** et ne doit pas servir de feu vert. Aucune revue humaine n'est enregistrée. Issue ouverte : zéro.
- **Relecture publique seconde passe :** accueil FR/EN, forfaits FR, IA FR, App Web FR, accessibilité FR et comparateur anglais ont renvoyé les mêmes revendications et les mêmes divergences. Le comparateur anglais demeure un crawl âgé de deux mois; l'App Web `app.mimt.ca` ne livre aucune ligne lisible. Cette lecture ne vérifie toujours pas la fonctionnalité réelle de l'App Web ou l'API.
- **Aucun changement autre que les notes** : aucun code, merge PR, secret, gate, DB, DNS, Coolify, SSH, deployment, restart, suppression, courriel, achat, paiement ou transaction.
- **Verdict maintenu : NON FINALISÉ.**


## Successeur MIMT — 14 décembre 2026 — contrôles et file de décision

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


### File priorisée (décisions non prises)
- **P0 — décision produit (owner/Matt) :** choisir par écrit la source canonique pour minutes gratuites, minutes PSTN, SMS, prix, Caps par forfait, portage, voicemail-to-email, IA, plafond IA, App Web, onboarding et disponibilité réelle. Résoudre la différence entre public FR/EN et `main`; aucun changement de contenu avant cet arbitrage.
- **P0 — sécurité identité (owner TAKATAK/MIMT) :** confirmer issuer, KID Auth, KID handoff, URL/publication merged-JWKS, origins autorisées, client IDs, redirects, nonce et scope téléphone. Réviser PR #3 sur son SHA exact et garder PR ouverte jusqu'à revue humaine indépendante; aucun merge/deploy dans cette reprise.
- **P0 — preuve LIVE :** utiliser un runner/réseau avec DNS public fonctionnel pour obtenir le SHA public via `deploy-version.txt`, les raw HTTP headers et /healthz + /readyz; vérifier hôte app et parcours pré-inscription sans code réel ni transaction.
- **P0 — sécurité/exploitation :** l'owner infra fournit autorisation, staging, DB dédiée Canada, migration/RLS audit, backup et rollback; SSH ciblé ou webhook/token Coolify uniquement via coffre, sans transmettre les valeurs dans les notes. Garder les deux deploy gates fermés tant que parity approval / release decision non confirmés.
- **P0 — télécom / conformité :** faire confirmer par l'owner le carrier, modèle 9-1-1, CRTC/CCTS, obligations Loi 25/LPRPDE, fournisseurs/transferts de données, contrat AI et conditions de portage; obtenir des comptes et appareils de test explicitement autorisés.
- **P1 — SEO / indexation :** obtenir raw head, canonical/hreflang pour les 28 URLs, robots.txt/sitemap.xml, puis réconcilier index stale et demander recrawl uniquement après la décision canonique; aucune action Search Console dans cette reprise.
- **P1 — accessibilité :** audit clavier/lecteur d'écran pour sélecteur de numéro et démo vocale; contrôler focus, labels, erreurs, zoom/contrast et parcours mobile 360/390/430/768/1440 px sur env de test.
- **P1 — performance :** Lighthouse mobile/desktop cinq URLs et CWV réels (LCP/INP/CLS/TTFB) depuis runner public; profiler le nouvel artifact exact si les résultats sont accessibles; traiter les tailles build historiques comme estimations, pas comme résultats LIVE.
- **P1 — sécurité HTTP :** contrôler HSTS, CSP, cache, cookies, CORS et redirections avec headers bruts; aujourd'hui aucun verdict ne doit être fait faute de réponse brute.
- **P2 — revue finale :** re-read notes, exact SHA, CI/CD, PRs/issues, routes publiques, release fingerprint et décision queue après toute correction autorisée. **NON FINALISÉ** jusqu'à preuves et autorisations.


- **CI de la note précédente :** run #49299263346 sur `9cda473ce0fd3c0467a004c850f5a7f7c7233049` = completed/success. Artifact `mimt-web-static` = 1 310 640 octets, digest `sha256:efa4861099f167aea0a72b7a4a691f2f3411bdc5c5b0d029b1acc7140c4ddb7b`.
- **Proxy performance du build main, pas du LIVE :** sur accueil/forfaits/affaires/contact/app-web, HTML brut ≈ 25,8–76,2 kB; JS référencé ≈ 569–575 kB brut (≈174–177 kB gzip); CSS 23,2 kB brut (≈5,5 kB gzip); quatre fontes WOFF2 préchargées ≈236,8 kB; minimum 13–14 requêtes locales HTML+assets avant toute ressource/runtime. Ces chiffres décrivent l'artifact du `main`, pas les Core Web Vitals ni le transfert réel de production.
- **Artifact SEO main vérifié :** `robots.txt` = `User-Agent: * / Allow: /` + sitemap `https://mimt.ca/sitemap.xml`; sitemap contient les paires FR/EN; les cinq HTML demandés contiennent `lang=fr-CA`, title, meta description, canonical exact et alternates fr-CA/en-CA/x-default. Aucun bloc JSON-LD `application/ld+json` détecté dans l'accueil de cet artifact. LIVE raw/head reste non certifié.
- **Nouvelle preuve de divergence LIVE↔main :** l'artifact courant a l'accueil « MIMT | Votre numéro canadien, partout » et une meta-description de liste d'attente; le LIVE public aujourd'hui a « MIMT | Numéro de téléphone virtuel canadien » et annonce un service/app déjà utilisable. L'artifact courant ne contient pas les images marketing observées sur le LIVE. Cela renforce le diagnostic de release/copy différente sans fournir le SHA LIVE exact.
- **Parité FR/EN : NO-GO éditorial.** FR Forfaits marque les messages vocaux par courriel et le transfert comme « en préparation / pas encore ouvert »; EN Plans les présente respectivement comme inclus et comme transfert gratuit « opens at launch ». EN Business dit à un endroit que le transfert est gratuit et possible, puis plus bas `Planned, date to be confirmed`. Priorité P0 : aligner disponibilité, prix et wording FR/EN avant recrawl.
- **Indexation : dérive observée.** Un résultat de recherche crawlé la semaine dernière conserve encore « Activé dès le paiement » et « Transfert de numéro gratuit », alors que le live FR actuel dit que le transfert n'est pas encore ouvert. Après correction canonique, demander recrawl/indexation via le canal propriétaire approprié; aucune action Search Console effectuée ici.
- **Confiance/légal :** politique de confidentialité, conditions, accessibilité et 9-1-1 sont publiées et identifient Quadro Holdings Ltée; elles nomment Claude/Anthropic et Twilio et présentent la base Canada comme `prévue`. Ces déclarations doivent être rapprochées de la source produit `main` qui garde fournisseur/conditions/availability non confirmés. Aucun avis juridique de conformité n'est affirmé.
- **Accessibilité :** le site public déclare WCAG 2.1 AA comme objectif et reconnaît explicitement des difficultés lecteur d'écran sur le sélecteur de numéros et la démo IA. Priorité P1 : test clavier/lecteur d'écran réel quand un navigateur de test autorisé est disponible; aucun formulaire envoyé.
- **Blocages exacts restants :** (1) DNS du runtime empêche curl/Lighthouse/headers; (2) lecteur public n'expose pas les headers ni le head brut et refuse robots/sitemap raw; (3) app.mimt.ca est client-rendered et ne fournit aucun contenu textuel au lecteur, donc écran pré-inscription non certifié sans navigateur navigable; (4) décisions produit/infra/opérateur déjà consignées restent propriétaires.
- **Statut :** tous les volets indépendants accessibles dans cette passe ont été épuisés; **NO-GO 100 % LIVE** maintenu. Prochaine action unique inchangée : preuve read-only SHA + HTTP brut depuis réseau résolvant MIMT, puis Lighthouse mobile/desktop sur les cinq URLs.

---

## Audit public technique — 14 décembre 2026 — 08:37 EST — reprise priorité 4

- **Périmètre respecté :** lecture publique uniquement sur `mimt.ca` / `app.mimt.ca`; aucun formulaire soumis, aucun compte créé, aucun code SMS demandé, aucun paiement, aucun courriel, aucun appel, aucun reset/logout, aucun déploiement ni changement de production.
- **HEAD source relu avant cette note :** `df95d5d0df853f8db2241dd7827e5fec5b6bc7d5` (`main`, commit documentaire de clôture du 14 décembre). Les pages publiques demandées `/`, `/forfaits/`, `/affaires/`, `/contact/`, `/app-web/` sont lisibles aujourd'hui par le lecteur public; `https://app.mimt.ca/` expose le titre « MIMT Web » mais aucun contenu textuel lisible dans ce lecteur.
- **Parité LIVE ↔ main : NO-GO.** Le LIVE affiche notamment Gratuit 120 min app↔app, Essentiel 12,99 $, Premium 29,99 $, App Web présentée comme utilisable et, sur Affaires, une démo nommant Claude/Anthropic. Le `main` relu garde d'autres valeurs/statuts (dont Premium 19,99 $, App Web non encore publique et IA planifiée/non confirmée) et `apps/web/scripts/check-export.mjs` exige encore les disclaimers « Bientôt / pas encore disponibles / En préparation » et refuse les fournisseurs/caps IA non approuvés sur la page IA. Sans SHA LIVE lisible, le fingerprint de contenu suffit à prouver une divergence de release/copy, pas à identifier le SHA servi.
- **Mobile / responsive côté source :** `apps/web/lib/root-layout.tsx` fixe `width=device-width`, `initialScale=1`; `globals.css` utilise des breakpoints progressifs (560/640/720/900/960 px), navigation mobile et grilles qui passent de 1 colonne à plusieurs colonnes. Cela prouve l'intention responsive du `main`, pas le rendu visuel LIVE à 360–430 px.
- **SEO technique côté source :** `apps/web/lib/site.ts` définit 14 paires FR/EN et génère canonical + hreflang `fr-CA`/`en-CA`/`x-default`; `robots.ts` autorise `/` et référence `/sitemap.xml`; `sitemap.ts` génère les routes FR/EN; `check-export.mjs` exige `robots.txt`, `sitemap.xml` et les 28 pages localisées. Le lecteur public ne peut pas ouvrir directement `/robots.txt` ni `/sitemap.xml`, et n'expose pas les balises `<head>`; canonical/robots/sitemap restent donc **non certifiés LIVE** malgré leur présence vérifiée dans la source/export.
- **Lighthouse / Core Web Vitals : BLOQUÉ pour mesure LIVE.** Le runtime local de cette session ne résout pas `mimt.ca` / `app.mimt.ca` / `api.mimt.ca` (`curl: (6) Could not resolve host`), aucun rapport PageSpeed/CrUX MIMT public indexé n'a été trouvé et le lecteur Web ne fournit pas les métriques de terrain. Aucun score LCP/INP/CLS/TTFB n'est inventé.
- **En-têtes HTTP : BLOQUÉ pour certification LIVE.** Même limite DNS/runtime; le lecteur HTML ne fournit pas le jeu brut d'en-têtes. Aucune affirmation HSTS/CSP/cache/cookies n'est faite sans preuve.
- **Parcours conversion sans soumission :** l'accueil et Forfaits mènent vers `app.mimt.ca`; Affaires décrit choix du numéro → compte/adresse 9-1-1 → Stripe; Contact explique explicitement que le bouton prépare un courriel local avant envoi. La frontière autorisée a été respectée : aucun clic nécessitant inscription/code/paiement et aucun formulaire n'a été soumis. L'App Web elle-même est client-rendered/inaccessible textuellement au-delà du titre dans le lecteur utilisé.
- **Plan prêt dès autorisation, impact/effort :** P0/faible-moyen = décider la source canonique produit et aligner prix/disponibilités/claims LIVE↔main avant réindexation; P0/faible = certifier le SHA réellement servi et la provenance du déploiement; P0/faible = exposer/valider en LIVE canonical, hreflang, robots et sitemap; P1/moyen = exécuter Lighthouse mobile+desktop sur les cinq URLs depuis un runner avec DNS public puis corriger LCP/INP/CLS; P1/faible-moyen = vérifier HSTS/CSP/cache/cookies sur réponses brutes; P1/moyen = tester visuellement 360/390/430/768/1440 px et l'App Web jusqu'à l'écran pré-inscription, sans demander de code.
- **GO / NO-GO :** GO pour le site marketing accessible et la préparation des correctifs; **NO-GO pour certification 100 % LIVE** tant que la divergence de contenu/release n'est pas résolue et que SHA, headers, canonical/robots/sitemap, rendu viewport et CWV ne sont pas observables par un chemin public autorisé.
- **Prochaine action unique :** obtenir une preuve publique lecture seule du release SHA + réponses HTTP brutes depuis un runner/réseau qui résout MIMT, puis lancer Lighthouse mobile/desktop sur les cinq URLs exactes; aucune activation de gate ni déploiement requis pour cette étape.

---

# MIMT — File de travail priorisée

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

- CI #48672478079 **success** sur `cf43d4a`; CD Web #48672645328 et API #48672645418 **skipped** après cette CI.
- Endpoints version/health/readiness/App Web/EN non confirmés; aucune preuve LIVE. Drive `DISABLED_BY_ADMIN / NOT_AVAILABLE`.
- Prochaine action : Matt confirme offre/claims et fournit accès autorisés hébergement/Coolify/secrets + DB MIMT Canada + validations télécom/légales et appareils. Puis staging/backup/migrations/RLS/tests, déploiement gated, preuve SHA servi et `/readyz`.

---
## Suivi — 10 décembre 2026, 18:24 EST

- Re-vérification terminée : CI #48665829759 et #48666121804 **success** sur les commits 6e2fc353 et 39423b5; les jobs CD API #48667121036 et Web #48667121011 sont **skipped** sur 39423b5.
- /deploy-version.txt, /healthz, /readyz et l'App Web n'ont pas été confirmés; runtime curl ne résout pas les trois hôtes. Ne pas traduire cette limite réseau en panne publique ni en preuve LIVE.
- Les tâches de release restent owner/access-blocked : décision commerciale/claims, accès serveur + Coolify/secrets, DB MIMT Canada + migrations/RLS/backup, validation télécom et légale, comptes/appareils natifs. PR #2 et WEB-02 restent dans leur fil dédié. Drive absent (admin).
- Prochaine action exacte : obtenir la décision écrite et les accès autorisés; ensuite staging/backup/rollback, migrations/RLS, test /readyz et tests opérateur autorisés; ouvrir CD uniquement après revue parité + autorisations.

---
## Reprise de finalisation — état réel au 10 décembre 2026

| ID | Priorité | État courant | Prochain critère observable |
| --- | --- | --- | --- |
| LIVE-01 — source de vérité produit | P0 | **Bloqué Matt** | Confirmer l'offre officielle : gratuit 120 min app↔app ou 30 min PSTN/50 SMS; prix Essentiel/Premium/Affaires; statut « disponible » vs pré-lancement; conditions de paiement et transfert. Le site FR et main divergent. |
| WEB-01 — parité FR/EN live ↔ main | P0 | **Audit FR actualisé; EN non vérifié; approbation propriétaire requise** | Une fois LIVE-01 approuvé, harmoniser homepage/forfaits/comparer/IA/App Web/FAQ en FR+EN, revoir les claims d'activation, taxes, stockage Canada et fournisseur. Préserver une sauvegarde et staging avant publication. |
| WEB-02 — collecte de leads/consentement | P0 | **Réservé à l'autre agent** | Ne pas modifier les fichiers WEB-02 ni les preuves de consentement. |
| WEB-03 / TEL-00 — publication Web/API | P0 | **Bloqué accès/owner** | Hébergement/docroot MIMT vérifié, marqueur, secrets SSH/Coolify dans coffre, backup/rollback, base MIMT dédiée Canada et readiness; gates CD restent fermés. |
| TEL-01 / SECURITY-01 — DB/RLS | P0 | **Bloqué accès** | Projet PostgreSQL/Supabase MIMT indépendant, migrations complètes, tests multi-rôles, backup/restore, `/readyz` réel. Ne pas réutiliser TAKATAK. |
| TEL-02 / 9-1-1 / légal | P0 | **Bloqué Matt/prestataire/juriste** | Prestataire, avis, tests autorisés (933 uniquement suivant méthode opérateur), conformité CRTC/CCTS/Loi 25/taxes. Ne jamais composer 9-1-1 pour tester. |
| AI-CLAIMS-01 / WEB-SEO-01 | P1 | **PR #2 ouverte, CI #48655783242 success** | Revue/merge par le propriétaire du travail parallèle; ne pas modifier sa branche ni dupliquer ses tests. |
| MOBILE-BETA | P1 | **Bloqué appareils/comptes** | Build natif signé et test sur appareils réels, comptes Apple/Google et VoIP/Push; pas de signing/store upload effectué. |
| OPS-03B | P1 | **Autre dépôt** | Vérifier déduplication idempotente côté TAKATAK avec l'équipe propriétaire; ne pas modifier le dépôt TAKATAK. |
| PERF-01 | P2 | **Non mesuré** | Lighthouse/PageSpeed/CrUX avec navigateur autorisé et URLs/accès valides; ne pas inventer un score. |

- Branches anciennes vérifiées : E911 exact-bypass et web04 sont derrière main sans commits uniques; rate-limiter est 44 commits behind avec politique ancienne plus faible; branches web01/AI guard duplicatives du travail porté par PR #2. Aucune branche ancienne fusionnée/cherry-pick.
- CI de la réclamation `f7d269f5c4a32fea7f7ec799c4c40fec0366a6c4` (#48665126584) **success**; CD Web/API #48665746096/#48665746119 **skipped**. La CI du commit de notes `6e2fc353da822c6c0d155b9b297d2a3ef8a944bc` (#48665829759) était encore queued.
- Les routes santé/version n'ont pas été confirmées. Erreur DNS du runtime = limite de l'environnement, pas diagnostic de panne.

Mise à jour : 2026-10-14. Marquer une tâche terminée seulement après preuve dans le dépôt ou l'environnement cible. **Continuer les tâches indépendantes lorsqu'un accès extérieur bloque une autre tâche.**

| Priorité | ID | Tâche | Critère observable | Bloqué par |
| --- | --- | --- | --- | --- |
| P0 | WEB-01 | Réconcilier site GitHub et production | **Audit FR effectué, code IA/comparateur enrichi, déploiement non destructif en place**; il reste parité anglaise + revue éditoriale/juridique des écarts avant approbation | Revue des pages EN, validation du propriétaire |
| P0 | WEB-02 | Achever collecte de leads de bout en bout | Migration `0004` appliquée, endpoint `/v1/public/leads` opérationnel avec erreur et limitation, formulaire `NEXT_PUBLIC_FORMS_ENDPOINT` configuré; tests POST réels contrôlés | Nouveau projet Supabase MIMT absent de la connexion actuelle; API hébergée non confirmée |
| P0 | WEB-03 | Vérifier hébergement mimt.ca et activer CD si approprié | Cible SSH vérifiée, fichier `.mimt-web-managed` placé, variables/secrets configurés, CI verte et `deploy-version.txt` = SHA publié | Accès au serveur et GitHub secrets |
| P0 | TEL-00 | Automatiser API après CI avec Coolify | `deploy-api.yml` activé seulement sur ressource API de `main`, SHA et /readyz vérifiés | Accès Coolify et secrets GitHub |
| P0 | TEL-01 | Environnement API et base MIMT | Coolify/API HTTPS, sauvegardes, migrations 0001–0004, `/readyz` réel DB up | Accès Coolify + Supabase séparé |
| P0 | TEL-02 | Valider téléphonie et obligations | Sous-compte Twilio payant, numéros/adresses 9-1-1, geo permissions CA/US, essais 933 chez opérateur, revue CRTC/CCTS/conditions | Fournisseur + responsable juridique |
| P0 | SECURITY-01 | Vérifier absence de secrets et RLS en environnement réel | Contrôle RLS, tests anonymes refusés, pas de clés service navigateur, logs sans PII, audit auth | Projet Supabase |
| P1 | TEL-03 | App mobile bêta vérifiée | Builds natifs signés, appels et SMS, notifications de vrais appareils, tests d'erreur et gestion de suspension | Twilio + Apple/Google |
| P1 | PBX-01 | Fonctionnalités Affaires réelles | IVR, groupes, horaires, extensions, admin tenant-scoped et journalisation validés avec 3 pilotes | Backend TEL-01, fournisseur |
| P1 | AI-01 | Réconcilier promesses IA et implémentation | Consentement distinct désactivé par défaut, plafond, fournisseurs conformes, signalement automatisé et retrait du consentement testés | Architecture/contrat fournisseur et Loi 25 |
| P1 | OPS-01 | Exploitation | Monitoring, alertes de dépenses, sauvegardes et restauration, rotation des clés, incident/runbook | Hébergement opérationnel |
| P2 | WEB-04 | QA approfondie | Parcours FR/EN, clavier, contraste, SEO, formulaire, mobile, régressions légales et E2E | Production/staging disponibles |
| P2 | LAUNCH-01 | Mise en service et validation finale | Vérification externe, légal, 9-1-1, CI, API, appels, transactions, preuves archivées | Tous les P0 et P1 |

## Vérification d'exploitation — 10 décembre 2026, 17:08 EST

- Vérification finale de ce lot de notes : commit documentaire `bdaa5c4e94e24fc1ab275c637ca585c3eabee983`, CI #48659784958 **success** (typecheck, tests, PostgreSQL isolé, Web build/export et liens).
- API/Web CD sur ce SHA : #48660001117 / #48660000920 **skipped**; relances #48659993821 / #48659993659 **skipped**. La CI est verte, mais aucune publication n'a eu lieu.
- Contrôle de `main` : SHA `dc75a3921bb9483752ab1f2f3aa189822c5a44ff`, CI #38942679092 **success**.
- API CD #48655971113 et Web CD #48655971149 : **skipped** sur le SHA contrôlé; pas de preuve de SHA en production.
- Pages marketing FR/EN accessibles à la lecture; version servie, API `/healthz`/`/readyz` et App Web non confirmées. Ne pas interpréter l'indisponibilité du lecteur comme une panne.
- PR parallèle #2 : head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, CI #48655783242 success, PR ouverte/non fusionnée. Cette tâche est réservée à l'autre fil. WEB-02 et les fichiers de consentement sont également hors périmètre.
- **Reste exécutable sans accès externe :** contrôles statiques et revue de code indépendante uniquement; ne pas modifier les fichiers appartenant aux tâches parallèles. La synchronisation/déploiement est interdite tant que la source de vérité commerciale, le docroot, la base MIMT Canada, les secrets, les sauvegardes/restaurations et validations télécom/légales ne sont pas confirmés.
- **Prochaine action bloquée :** obtenir la décision Matt et les accès autorisés; aucun projet Supabase d'un autre produit, aucun secret à transmettre dans le chat, aucun test d'appel 9-1-1.

## Réalisé côté dépôt

- 2026-10-14 : `WEB-BASE` — 28 routes FR/EN, validation de l'export et artéfact GitHub CI.
- 2026-10-14 : `WEB-DEPLOY-CODE` — Workflow SSH protégé par drapeau et marqueur ; **non activé**.
- 2026-10-14 : `WEB-02-CODE` — nouvelle route d'API, tests et migration, **pas encore de preuve de déploiement**.

## Prochain travail sans accès additionnel

1. Observer les résultats CI du SHA `629c4c7` et corriger toute erreur.
2. Corriger la documentation des formulaires et renseigner l'endpoint publiquement configurable en CI.
3. Exécuter une revue de parité site déployé ↔ site GitHub pour éviter l'écrasement des contenus existants.
4. Valider les flux sûrs et préparer le contrôle de release sans requérir de secrets.

**Ne jamais afficher « 100 % terminé » si les étapes de production et du 9-1-1 n'ont pas été vérifiées.**

- 2026-10-14 : `WEB-01-PARTIAL` — audit différentiel FR dans `docs/WEB_PARITY_AUDIT.md`, correctifs contenus IA/comparateur et protection du déploiement. **Pas d'approbation de la parité live, pas de publication.**

- 2026-10-14 : `WEB-04-PARTIAL` — CI de l'export renforcée : pages FR/EN critiques, mention de pré-lancement et liens 9-1-1. Vérification réussie au SHA `aaa8b629`; tests E2E, appareil réel et validation du site en production restent à réaliser.

## Actualisation CI/sécurité — 14 octobre 2026

- **WEB-04 : vérification des liens internes et sections, réalisée côté dépôt** : `apps/web/scripts/check-links.mjs`, `check-links.test.mjs` exécutés dans CI `38625918929` (succès). Ne remplace pas des tests E2E clavier/appareils.
- **SECURITY-02 : confiance des proxys corrigée dans le code** : `TRUSTED_PROXY_CIDRS` validé, trustProxy désactivé par défaut; CI `38626239265` verte. Pour la mise en production, déterminer et configurer uniquement l'adresse du proxy Coolify effectif.
- **SECURITY-03 : à faire** : vérifier la limitation d'abus en environnement multi-instance; le jeton-bucket mémoire n'est pas distribué entre réplicas. Ne pas faire tourner plusieurs réplicas télécom sans limite centralisée.
- **WEB-01 : partiellement bloqué** : pages EN en ligne non récupérées par l'outil de consultation; obtenir une validation par navigateur de staging et revoir les engagements IA/commerciaux.
- Les déploiements Web et API sont restés **skipped**. Priorité de suite : intégrations vérifiées et parité avant activation des flags.

- 2026-10-14 — `WEB-04-LINK-ATTRS` (branche isolée) : correctif des faux positifs `data-href` et `data-id`; trois tests de régression, suite Node locale 7/7. **CI complète de PR à vérifier** avant intégration. Ne pas toucher au consentement WEB-02 actif. Parité visuelle EN et projet/API MIMT restent bloqués par validations et accès.

## Avancement du 15 octobre 2026

- **SECURITY-03A — fait côté code, CI réussie** : token-bucket mémoire borné à 50 000 clés, purge des seules clés inactives, refus de nouvelles clés en cas de saturation, tests de refus/recul d'horloge/règles invalides. Commit `4d0f81c6`, CI `38734095766` verte.
- **SECURITY-03B — À FAIRE** : limitation atomique partagée et stockage fiable MIMT pour les règles anti-abus (OTP, SMS, appels ordinaires et leads) en contexte multi-instance, tests de simultanéité et de panne de base. Ne pas bloquer les appels d'urgence, même si le magasin partagé est indisponible. Ne pas déclarer multi-instance sécurisé sans preuves.
- **WEB-02 — autre agent actif** selon `WORKLOG.md` : ne pas modifier les fichiers de consentement en parallèle. Ne pas activer le formulaire en production avant que l'API et la base dédiée soient vérifiées.

## SECURITY-03B — progression technique du 15 octobre 2026

- **Code et CI : faits** — nouveau backend de limitation SQL atomique (OTP, SMS, appels ordinaires, leads), HMAC côté serveur, migration RLS privée, refus sur erreur DB, purge conditionnelle; tests concurrents réels PostgreSQL 16 réussis ([CI #38775431115](https://github.com/takatakca/mimt/actions/runs/38775431115)) au commit `e5079982`.
- **SECURITY-03B-PROD : bloqué** — créer/identifier la base Supabase MIMT distincte, revoir puis appliquer la migration privée après les migrations historiques, fournir `RATE_LIMIT_HMAC_KEY` en coffre-fort, vérifier santé et comportement de refus. **Pas de preuve de production**.
- **SECURITY-03C : à faire** — le rate-limit global Fastify par IP (`@fastify/rate-limit`) et l'outbox/pollers sont encore par processus. Intégration distribuée et tests de concurrence supplémentaires requis avant autoscaling.
- **WEB-02 : ne pas modifier en doublon** — une ligne du WORKLOG reste `active` pour un autre agent; la séparation TAKATAK/MIMT, LCAP, données privées et l'obligation 9-1-1 demeurent applicables.

- **TEL-01-SCHEMA — fait dans le dépôt, pas en production (15 octobre 2026)** : `/readyz` refuse une base partiellement migrée ou avec RLS désactivé; 24 tables requises, tests SQL isolés et CI `38776170530` verte. **TEL-01 déploiement** reste bloqué par base MIMT indépendante, migration appliquée, secrets et vérification de la santé réelle.
- **SECURITY-01 — reste à effectuer en environnement MIMT réel** : tests des permissions `anon` / `authenticated`, restrictions de service et RLS par entreprise, pas seulement la présence du drapeau RLS.

## Progression supplémentaire — 15 octobre 2026

- **SECURITY-03C — code terminé, CI verte :** quota HTTP transversal par IP partagé entre instances utilisant PostgreSQL, exceptions de priorité aux 9-1-1/monitoring et aux callbacks signés; URL `/webhooks/` inconnues n'ont plus d'exemption. Quatre tests de régression. SHA `356e5312`, CI `38791371698`. **Reste :** quotas spécifiques Fastify locaux à évaluer pour les déploiements multiples.
- **OPS-01A — code terminé, CI verte :** prise de bail atomique des événements `takatak_outbox` avec récupération après interruption, concurrence vérifiée dans PostgreSQL 16 isolé. SHA `35b693ac`, CI `38792255274`. **Reste :** validation du traitement idempotent à destination côté TAKATAK pour garantir l'absence de double effet métier malgré les reprises.
- **OPS-01B — à faire en coordination :** vérifier idempotence du receveur TAKATAK et observabilité des baux/reprises. Ne pas modifier TAKATAK depuis le repository MIMT.
- **Déploiements** : API et Web `skipped`. Aucune validation de l'hébergeur ou de la DB dédiée; tâches de publication conservées bloquées.

## Exécution OPS-02 du 16 octobre 2026

- **OPS-02 — implémenté et tests SQL ajoutés :** purge périodique des clés expirées PostgreSQL; protection contre le verrouillage d'une clé consommée, limite de 1 000 suppressions/transaction, 10 transactions max par passage, cadence de 5 minutes; fonctionne après démarrage sans Cron Coolify supplémentaire. Premier contrôle CI `38882774176` réussi; optimisation `9305b270` dans CI `38882978609`.
- **OPS-02-B — à faire en exploitation :** surveiller le nombre de buckets et les erreurs de nettoyage, vérifier le comportement avec un projet MIMT dédié, les sauvegardes et la restauration. Ne pas extrapoler le test Postgres CI à une production Supabase absente.
- Les tâches bloquées `WEB-01/WEB-02/TEL-00/TEL-01/TEL-02/SECURITY-01` restent ouvertes; ne pas activer des drapeaux de publication sans preuve.

**Confirmation complémentaire — 16 octobre 2026 :** CI du code optimisé `9305b270` : [#38882978609](https://github.com/takatakca/mimt/actions/runs/38882978609) **réussie**. CI de la relève `16aee1b5` : [#38883162397](https://github.com/takatakca/mimt/actions/runs/38883162397) **réussie**. La tâche horaire autorisée « MIMT — Reprise GitHub » a été réactivée, sans permission supplémentaire de déployer. Cette confirmation produit un nouveau commit documentaire, dont il faut revérifier le SHA/CI après push. API/Web toujours `skipped`; aucune mise en production confirmée.

## Avancement du 16 octobre 2026 — OPS-03

- **OPS-03A — fait côté code / CI :** contrôle d'appartenance au bail au moment des acquittements des événements sortants TAKATAK, SQL `UPDATE ... WHERE next_attempt_at = expectedLeaseUntil RETURNING id`, équivalent en mémoire. Les vieux travailleurs ne peuvent plus écraser les résultats du nouveau bail. Tests de reprise et concurrence en PostgreSQL 16 + contrat commun; commit `2f4e8c5a`, CI `38942191701` verte.
- **OPS-03B — pas encore homologué :** vérifier l'idempotence du consommateur webhook TAKATAK par `id`, y compris succès réseau suivi d'un crash et rejeu; se coordonner avec l'équipe du dépôt maître, sans modifier ses règles d'identité.
- **Infra/CD :** `MIMT_WEB_DEPLOY_ENABLED`, `MIMT_API_DEPLOY_ENABLED` et revues obligatoires restent non activés; aucune preuve de publication de ce SHA ni de projet DB MIMT indépendant.

## File de travail actualisée — 10 décembre 2026

La page [audit complet 2026-12-10](FINALIZATION_AUDIT_2026-12-10.md) fait foi pour les observations web et le benchmark. Les priorités restantes sont :

| ID | Priorité | État | Travail / critère de sortie |
| --- | --- | --- | --- |
| LIVE-01 — source de vérité commerciale | P0 | Bloqué Matt | Confirmer plans/prix/caps, Free (numéro ou app-à-app), disponibilité mobile/Web/Affaires, fournisseur IA, caps IA et calendrier; vérifier contrats/API/billing avant de modifier copie ou plans. |
| LIVE-02 — parité publique FR/EN | P0 | Bloqué après LIVE-01 | Harmoniser /forfaits, /comparer, /ia, /app-web et pages /en correspondantes; vérifier parcours de demande/réservation, mais ne pas pousser de publicité de service non prouvé. |
| TEL-01-PROD / DB | P0 | Bloqué accès | Projet Supabase MIMT distinct en région Canada, migrations en ordre, tests réels RLS/rôles, sauvegarde et restauration, secrets au coffre, /readyz. Jamais la base TAKATAK. |
| WEB-03 / API-DEPLOY | P0 | Bloqué accès | Vérifier hébergeur et document root MIMT, marqueur, clés SSH host pinning, backup et rollback; confirmer SHA déployé et santé avant activation du workflow gated. |
| TEL-02 / 9-1-1 | P0 | Bloqué Matt/prestataire/juriste | Prestataire de 9-1-1/NG9-1-1, avis et consentement, CRTC/CCTS/taxes et tests autorisés; aucun appel réel 9-1-1. |
| WEB-SEO-01 | P2 | PR #2 ouverte, CI verte (#48655394241), non fusionnée | Tests canoniques, hreflang réciproques et x-default sur les 28 pages; fusion seulement après vérification que les gates de production restent fermés; revue SEO live ensuite. |
| AI-CLAIMS-01 | P1 | PR #2 ouverte, CI verte (#48655394241), non fusionnée | Bloquer les promesses Claude/Anthropic, caps d'usage et délai 5 min tant que contrat et enforcement API non prouvés. |
| MOBILE-BETA | P1 | Bloqué appareils/comptes | Développement iOS/Android, PushKit/FCM/CallKit/audio, billing natif, AdMob SSV, MMS et tests sur appareils réels; aucun signing/store upload autorisé. |
| OPS-03B | P1 | Bloqué autre dépôt | Prouver l'idempotence du consommateur TAKATAK avec l'équipe du dépôt maître; aucune modification du dépôt TAKATAK depuis MIMT. |
| PERF-01 | P2 | Non mesuré | Obtenir Lighthouse/PageSpeed/CrUX avec une session de navigation et des mesures reproductibles avant de déclarer performance ou CWV. |

Le travail WEB-02 marqué `active` dans WORKLOG reste réservé à l'autre agent; ne pas éditer ses fichiers de consentement ni ses preuves. Aucune mise en production ne doit être activée par simple green CI.

2026-12-18 — Taktak. La section du 10 décembre ci-dessus est historique. PR #2 actualisée sur a5238f10, 11 tests locaux réussis. Vérifier la nouvelle CI avant fusion. Déploiement non confirmé.
