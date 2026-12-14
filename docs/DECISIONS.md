## Successeur MIMT — 14 décembre 2026 — vérification lecture seule (slot 14/15)

- **Périmètre et claim :** reprise limitée à `takatakca/mimt`. Branche documentaire `agent/mimt-successor-14-readonly-20261214`, créée depuis `main` au SHA `0f4973bf21e7cecde7c9a7c55733e6804b7236f1`. Aucun changement sur `main`, aucun PR créé, aucun déploiement ou appel Coolify. Le claim initial a été inscrit dans `WORKLOG.md` puis clôturé ci-dessous.
- **14 cycles indépendants terminés :** (1) découverte du dépôt via la recherche de dépôts installés; (2) métadonnées du dépôt, visibilité, branche par défaut et permissions; (3) lecture de `AGENTS.md`, `WORKLOG.md` et des cinq notes de continuité; (4) inventaire du README, arbre racine, dossiers docs/workflows; (5) HEAD, historique récent et comparaison ancestry; (6) branches actives/inventaire; (7) PR ouvertes et issues ouvertes; (8) PR #2, HEAD, fichiers et état exact; (9) CI PR #2 sur son HEAD; (10) PR #3, HEAD, diff sécurité et gates propriétaire; (11) CI PR #3 sur son HEAD et étapes du job; (12) CI `main` et ses jobs exacts; (13) runs CD Web/API du même SHA et conditions de workflow; (14) routes publiques FR/EN et disponibilité du lecteur pour version/health/readiness/App Web/robots/sitemap. Contrôle transversal supplémentaire : parité des notes, SEO, accessibilité et mesures de performance du build déjà enregistrées dans la file.
- **État Git confirmé :** `main` = `0f4973bf21e7cecde7c9a7c55733e6804b7236f1`; le dernier HEAD noté avant ce successeur était `1ce948d2592965613d5204aa7912b281bbbce03d`. Trois commits documentaires sont intervenus entre les deux, sans changement applicatif : `df95d5d0df853f8db2241dd7827e5fec5b6bc7d5`, `9cda473ce0fd3c0467a004c850f5a7f7c7233049`, `0f4973bf21e7cecde7c9a7c55733e6804b7236f1`. Le commit le plus récent est `docs(mimt): add public audit performance and parity evidence`.
- **CI/CD du HEAD exact :** CI [#49299831369](https://github.com/takatakca/mimt/actions/runs/49299831369) = completed/success, job `check` success. Web CD [#49300068433](https://github.com/takatakca/mimt/actions/runs/49300068433) et API CD [#49300068354](https://github.com/takatakca/mimt/actions/runs/49300068354) = completed/skipped. Aucun déploiement ne s'est produit.
- **PR #2 :** [test(web): enforce bilingual SEO and AI claim guardrails](https://github.com/takatakca/mimt/pull/2), ouverte/non fusionnée, head `b7a1916765f71a6ca1bcb37e90d61fe043a1c834`, CI exacte #48655783242 success, dernière lecture mergeable=false. Lot de 15 fichiers; ne pas considérer la mergeabilité résolue ou fusionner sans revue.
- **PR #3 :** [fix(auth): validate TAKATAK OIDC discovery and endpoint trust](https://github.com/takatakca/mimt/pull/3), ouverte/non fusionnée, head `2823f453570071df498c4a7e0c3e9c81298656d3`, CI exacte #49271886022 success (job check et étapes réussis), dernière lecture mergeable=true. Correctif candidat : issuer discovery exact, endpoints HTTPS/origines permises, refus de redirections discovery/token, JWKS cache/timeout/no-store. `main` ne contient pas encore ces garde-fous. Owner gates écrits dans la PR : public Auth KIDs, handoff KID, publisher/URL du merged JWKS, client IDs, redirects enregistrés, politique nonce/phone-scope et origines externes explicitement approuvées. La PR précise un miroir indépendant; rien n'a été modifié dans ce dépôt miroir.
- **Branches/issues :** 9 branches vues, dont les deux branches des PR ci-dessus; aucune issue ouverte trouvée via la liste API et la recherche GitHub à ce passage.
- **LIVE et contenu public :** accueil FR `https://mimt.ca/` et EN `https://mimt.ca/en/` lisibles par le lecteur Web; ils affichent Free 120 min app↔app, Essentiel 12,99 $ et Premium 29,99 $. Divergence de source déjà documentée : `main` conserve Free 30 min PSTN sortantes/50 SMS et Premium 19,99 $, plus les statuts waitlist/Coming soon pour App Web/IA. Cela prouve une divergence de contenu/release, pas le SHA LIVE ni l'offre canoniquement approuvée. `/deploy-version.txt`, `api.mimt.ca/healthz`, `api.mimt.ca/readyz`, `app.mimt.ca`, `robots.txt` et `sitemap.xml` n'ont pas été lisibles par le lecteur dans cette vérification. Les notes précédentes rapportent exactement `curl: (6) Could not resolve host` et zéro adresse `getent`; cette limite DNS/réseau ne prouve pas une panne publique. Pas de SHA servi, HTTP headers, readiness ou parcours App Web certifié.
- **SEO/accessibilité/performance :** audits déjà présents dans `docs/TASK_QUEUE.md`; artifact `main` #49299263346 : 1 310 640 octets, digest `sha256:efa4861099f167aea0a72b7a4a691f2f3411bdc5c5b0d029b1acc7140c4ddb7b`. Canonical/hreflang et robots/sitemap sont vérifiés côté export, pas certifiés LIVE. Performance enregistrée = proxy de build seulement (JS référencé ≈569–575 kB brut, 174–177 kB gzip; CSS ≈23,2 kB; quatre WOFF2 préchargées ≈236,8 kB), sans CWV LIVE. L'audit public relève des difficultés lecteur d'écran sur le sélecteur de numéros et la démo IA; test clavier/lecteur réel reste à faire. Parité éditoriale FR/EN = NO-GO.
- **Accès notes/Drive :** cinq notes historiques avaient leur HEAD au SHA `1ce948d...`, maintenant dépassé. Aucune note MIMT retrouvée dans la Library Files search. Aucun connecteur Google Drive n'est exposé; notes antérieures signalent `DISABLED_BY_ADMIN / NOT_AVAILABLE`. Pas de synchronisation Drive revendiquée.
- **Gates et sécurité d'exploitation :** le workflow Web exige `MIMT_WEB_DEPLOY_ENABLED=true` et `MIMT_WEB_PARITY_REVIEWED=true`, CI push réussie sur `main`, cible SSH et sauvegarde avant transfert; API exige `MIMT_API_DEPLOY_ENABLED=true` et secrets webhook/token Coolify puis vérifie le SHA et `/readyz`. Seules les définitions de workflow ont été lues; aucune valeur de variable/secret consultée, aucun appel Coolify fait, aucun gate changé. Aucun 503 Coolify observé ou diagnostiqué.
- **Décision et queue suivante — aucune hypothèse à la place de Matt :** P0 produit : obtenir la décision écrite « validation écrite du propriétaire de l'offre/prix/claims, du fournisseur/traitement IA et du statut de disponibilité App Web ». P0 infra : accès SSH/docroot ou Coolify fournis via coffre, autorisation explicite, staging, DB MIMT Canada, backup/rollback, migrations/RLS. P0 opérateur/conformité : carrier, méthode 9-1-1, CRTC/CCTS/Loi 25 et comptes/appareils E2E validés. Après réception seulement : staging/backup, revue FR/EN, audit migrations/RLS, tests readiness/E2E autorisés, puis toute publication éventuelle après décision explicite. P0 vérification publique indépendante : lire SHA servi et réponses HTTP brutes depuis un réseau qui résout les hôtes; ensuite Lighthouse mobile/desktop et headers; P1 test responsive/clavier/lecteur d'écran.
- **Périmètre négatif :** aucun email, achat, paiement, commande, formulaire, compte, code SMS, appel, PII, secret, base de données, DNS, gate, Coolify, restart, delete, merge ou production write. PR #2 et #3 laissées intactes. Aucun PR créé depuis cette branche documentaire.
- **Statut : BLOQUÉ / NON FINALISÉ.** La branche de notes contient cette relève; `main` n'a pas été modifié. Fresh re-check requis après les mises à jour documentaires de cette branche.

---
# MIMT — Journal des décisions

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

