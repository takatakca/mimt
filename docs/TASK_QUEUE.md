# MIMT — File de travail priorisée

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
