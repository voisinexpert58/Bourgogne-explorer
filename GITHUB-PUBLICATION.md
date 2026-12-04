# Contribuer au dépôt Bourgogne Explorer

Ce guide remplace les instructions de publication initiale du 20 octobre 2026 (création du dépôt `morvan-hub` et premier envoi), consultables dans l'historique Git de ce fichier.

## Le dépôt

- Adresse : https://github.com/voisinexpert58/Bourgogne-explorer (ancien nom `morvan-hub` ; GitHub redirige les anciennes URL).
- Visibilité : **public** au 4 décembre 2026. La publication initiale prévoyait un dépôt privé ; la visibilité définitive reste à décider. Tant que le dépôt est public, tout ce qui est poussé, y compris dans une branche ou une PR fermée, doit être considéré comme visible par tous.
- Branche de référence : `main`. Rien n'est poussé directement sur `main` : tout passe par une PR.

## Récupérer le projet

```sh
git clone https://github.com/voisinexpert58/Bourgogne-explorer.git
cd Bourgogne-explorer
npm ci
```

Un clone fait avant le renommage fonctionne encore ; pour mettre l'adresse à jour :

```sh
git remote set-url origin https://github.com/voisinexpert58/Bourgogne-explorer.git
```

Une archive ZIP téléchargée depuis GitHub est figée à la date du téléchargement : la retélécharger plutôt que de travailler sur une ancienne copie.

## Proposer une modification

1. Partir d'un `main` à jour : `git switch main && git pull`.
2. Créer une branche dont le préfixe indique la nature du travail :
   - `feat/…` ou `codex/…` pour une fonction (préfixe utilisé par les PR n° 7 à 15) ;
   - `docs/…` pour la documentation ;
   - `ci/…` pour l'intégration continue ;
   - `fix/…` pour une correction.
3. Faire des commits courts et descriptifs, en français.
4. Pousser la branche et ouvrir une PR vers `main`. La description indique : le problème, les changements, ce qui a été vérifié et ce qui reste à vérifier (par exemple sur le projet Supabase distant).
5. Attendre que **les quatre jobs de la CI** soient verts (voir plus bas).
6. Fusionner avec **« Create a merge commit »**, comme pour les PR précédentes.
7. Supprimer la branche après fusion (bouton « Delete branch » de la PR). Elle reste restaurable depuis la PR.

Quand plusieurs PR dépendent les unes des autres, les fusionner dans l'ordre et recibler chaque PR suivante sur `main` avant de la fusionner.

## Intégration continue

Le workflow « Vérifications Bourgogne Explorer V1 » (`.github/workflows/ci.yml`) se lance sur chaque PR et chaque push sur `main` :

| Job | Contenu |
|---|---|
| Tests de démonstration et registre | `node --test demo/tests/*.test.mjs`, validation du catalogue de modules |
| Client, RLS embarquée et parcours navigateur | `npm test`, `npm run build`, tests Playwright |
| Socle Pro et module Accueil | typecheck et compilation de `platform/` |
| Migrations et pgTAP dans Supabase local | `supabase db reset` puis `supabase test db` |

Les jobs tournent sur `ubuntu-24.04` et non sur `ubuntu-latest` : `ubuntu-latest` pointe vers Ubuntu 26.04, que Playwright 1.56.1 ne prend pas en charge (PR n° 17). Pour revenir à `ubuntu-latest`, mettre d'abord à jour `@playwright/test` dans une PR dédiée.

Avant de pousser, lancer au minimum `npm test` et `npm run build` en local. Les commandes complètes sont dans le [README](README.md#tests).

## Migrations Supabase

- Une nouvelle migration est **un nouveau fichier** dans `platform/supabase/migrations/`, nommé `AAAAMMJJHHMMSS_description.sql`. Ne jamais modifier ni renommer une migration déjà appliquée au projet distant : l'historique Supabase la reconnaît par son identifiant (voir la PR n° 8).
- La tester en local (`supabase db reset` et `supabase test db --workdir platform`) et ajouter les tests correspondants.
- L'appliquer au projet distant seulement après fusion, avec `supabase db push --workdir platform --dry-run` puis `supabase db push --workdir platform`, et l'indiquer dans la PR ou dans [ETAT-PROJET-V1.md](ETAT-PROJET-V1.md).
- Documenter une nouvelle fonction dans `platform/supabase/` (un fichier par fonction, comme `RESERVATIONS.md`).

## Sécurité

- Ne jamais pousser de fichier `.env` ou `.env.local`, de mot de passe, de jeton, de clé `service_role` ou `sb_secret_*`. `.gitignore` exclut les fichiers `.env.*` sauf `.env.example`, qui ne contient que des modèles.
- Seules l'URL Supabase et la clé publique (publishable) vont dans le navigateur.
- Aucune donnée personnelle réelle (clients, voyageurs, codes d'accès) dans le dépôt, les tests ou les captures jointes aux PR.
- En cas de secret poussé par erreur : le révoquer immédiatement dans le service concerné. Le supprimer du dépôt ne suffit pas, car il reste dans l'historique et a pu être lu.

## Documentation à tenir à jour

À chaque PR qui change un comportement visible, une commande ou une migration, mettre à jour le [README](README.md), [ETAT-PROJET-V1.md](ETAT-PROJET-V1.md) ou le fichier concerné de `platform/supabase/`. Les documents de `docs/archive/` et le backlog du 20 octobre sont historiques et ne sont pas modifiés.
