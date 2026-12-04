# Bourgogne Explorer (ex-Morvan Hub) — état du 30 novembre 2026

> **4 décembre 2026 :** le dépôt GitHub `voisinexpert58/morvan-hub` a été renommé `voisinexpert58/Bourgogne-explorer` ; son historique est inchangé. La documentation a été réorganisée : nouveau [README](README.md), guide de contribution dans [GITHUB-PUBLICATION.md](GITHUB-PUBLICATION.md), ancien README du starter dans [docs/archive/](docs/archive/README-starter-2026-10-20.md). La CI est épinglée sur Ubuntu 24.04 (PR n° 17).

Le projet Supabase est créé et relié au dépôt. Les sept migrations de `platform/supabase/migrations` y sont appliquées, d'après les PR qui les ont introduites (n° 7 à 15) : noyau, lieux et contributions, photos des propositions, mises à jour des établissements vérifiés, demandes de réservation, livrets d'accueil et photos des livrets.

Fonctions intégrées à `main` le 27 novembre 2026 (PR n° 8 à 15) :

- identifiants de migrations alignés sur l'historique Supabase (#8) ;
- photos des propositions de lieux, stockées dans un bucket privé — [PHOTOS.md](platform/supabase/PHOTOS.md) (#9) ;
- mises à jour directes des établissements vérifiés — [VERIFIED-PLACE-UPDATES.md](platform/supabase/VERIFIED-PLACE-UPDATES.md) (#10) ;
- demandes de réservation de table et de séjour — [RESERVATIONS.md](platform/supabase/RESERVATIONS.md) (#11) ;
- espace particulier distinct de la réception Pro (#12) ;
- identité visible Bourgogne Explorer, Bourgogne Pro et Bourgogne Hub ; les identifiants techniques gardent le nom Morvan (#13) ;
- livrets d'accueil modifiables et leur version publique — [WELCOME-BOOKS.md](platform/supabase/WELCOME-BOOKS.md) (#14) ;
- photos des livrets et lien « Consulter le livret d'accueil » depuis les fiches d'hébergement (#15).

**Aucun frontend hébergé n'est déployé.** La prévisualisation PageShare protégée reste inchangée. Restent notamment à réaliser : la recette avec des comptes réels distincts (contributeur, réviseur, gestionnaire), une interface pour la vérification administrative des établissements, et les conditions de fin de V1 listées plus bas. Voir [SUPABASE-INTEGRATION.md](SUPABASE-INTEGRATION.md) pour la configuration et les tests.

L'état historique ci-dessous décrit la démonstration du 20 octobre, avant l'intégration Supabase.

---

# Archive — état du 20 octobre 2026

**Date de référence : 20 octobre 2026**  
**Statut produit : V1 EN COURS DE CONSTRUCTION**

## Décision actée

Morvan Hub demeure en **V1**. Les étiquettes techniques telles que « starter 0.1 » servent uniquement au suivi des prototypes et des travaux internes. Elles ne désignent pas une V2, ni des versions commerciales successives.

## Les deux espaces qui composent la V1

### 1. Morvan Explorer — Site touristique public

- Accueil immersif sur le Morvan, consultation gratuite et sans compte.
- Huit catégories touristiques, moteur de recherche et filtres.
- Catalogue et fiches d'adresses, carte interactive et agenda.
- Contributions ouvertes avec vérification avant publication.
- Démarrage sur Mhère puis extension progressive au Parc du Morvan.
- Sélection éditoriale indépendante de tout abonnement professionnel.

**État : démonstration publique autonome intégrée au dossier `demo/`.** L’accueil, les huit catégories, le catalogue fictif, les fiches, les favoris et la contribution simulée sont visibles. La V1 de production (données vérifiées, modération serveur, carte des adresses réelles, backend et publication) reste à développer.

### 2. Morvan Pro — Espace connecté et outils professionnels

- Comptes utilisateurs, organisations/établissements, rôles et permissions.
- Catalogue d'extensions indépendantes activables par établissement.
- Modules Accueil, Agenda, Producteurs puis modules complémentaires.
- Services mutualisés (API, données touristiques vérifiées, gestion des abonnements).

**État : démonstrateur disponible, non prêt pour production.** Les trois modules fictifs et leur activation locale peuvent être testés ; authentification, Supabase, règles RLS déployées et facturation restent à réaliser.

## Correctif du démonstrateur — 20 octobre 2026

- **`demo/index.html` : accueil autonome Morvan Explorer**, affiché au démarrage du serveur local.
- **`demo/pro.html` : administration Morvan Pro** avec les trois modules inchangés dans leurs fichiers source.
- Catalogue fictif de douze adresses dans huit catégories ; recherche et filtres, pages détaillées, favoris locaux, aperçu d'agenda, proposition simulée et carte du territoire OpenStreetMap (sans marqueurs d'adresses fictives).
- Les propositions sont enregistrées exclusivement dans le navigateur, sans transmission ni véritable modération ; les données d'établissements sont fictives.
- Tests unitaires et syntaxiques exécutés. **Le test automatisé en navigateur Chromium a été bloqué par les restrictions de l'environnement** et doit encore être réalisé sur un poste utilisateur.

**MH-074 : correctif de démonstration codé et validé par tests Node ; test navigateur manuel restant.** Cela ne signifie pas que Morvan Explorer soit prêt à publier en production.

## Conditions pour déclarer la V1 terminée

- [ ] Morvan Explorer est accessible publiquement avec un parcours visiteur complet.
- [ ] Morvan Pro nécessite une authentification et applique les permissions côté serveur.
- [ ] Les deux espaces utilisent les données communes selon des accès sécurisés.
- [ ] Les modules peuvent être ajoutés sans changer le code du noyau, selon les contrats d'extension.
- [ ] Les fiches touristiques sont vérifiées, les contributions sont modérées.
- [ ] La sécurité, l'accessibilité, le RGPD, les sauvegardes et le déploiement sont validés.

## Documents de référence

- `Bourgogne-Explorer-Backlog-2026-10-20.md` (anciennement `Morvan-Hub-Backlog-2026-10-20.md`) : tâches, priorités et critères de validation.
- `docs/archive/README-starter-2026-10-20.md` (anciennement dans `README.md`) : installation du starter de démonstration.
- `COMMENCER-ICI.txt` : point d'entrée du dossier.

**Cette fiche décrit le correctif du démonstrateur.** Les fonctionnalités de production sont suivies séparément dans le backlog.


