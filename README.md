# Bourgogne Explorer — V1 en développement

Guide touristique public (**Bourgogne Explorer**) et espace connecté pour les professionnels (**Bourgogne Pro**), avec un espace personnel pour les particuliers. Le projet s'appelait auparavant Morvan Hub ; le dépôt `voisinexpert58/morvan-hub` a été renommé `voisinexpert58/Bourgogne-explorer`. Certains identifiants techniques (paquets npm `morvan-hub-*`, modules `@morvan/*`, migrations) gardent l'ancien nom.

**État :** le projet Supabase est créé et les sept migrations sont appliquées. **Aucun site n'est déployé.** Détail et éléments restant à faire : [ETAT-PROJET-V1.md](ETAT-PROJET-V1.md).

## Pages

L'application est un site Vite multipage dont la racine est `demo/`.

| Page | Public | Rôle |
|---|---|---|
| `index.html` | Tout le monde, sans compte | Bourgogne Explorer : catégories, recherche, fiches publiées, carte, favoris locaux |
| `pro.html` | Professionnels connectés | Bourgogne Pro : propositions de lieux, photos, validation, publication, accès aux livrets |
| `particulier.html` | Particuliers connectés | Espace personnel : demandes de réservation et leur suivi |
| `reservations.html` | Professionnels connectés | Boîte de réception des demandes de réservation des établissements gérés |
| `livrets.html` | Hébergeurs vérifiés | Éditeur des livrets d'accueil |
| `livret.html?place=…` | Tout le monde | Version publique d'un livret d'accueil |

## Démarrer en local

Prérequis : Node.js 22 et npm.

```sh
npm ci
cp .env.example .env.local   # puis renseigner l'URL Supabase et la clé publique
npm run dev
```

Ouvrir http://127.0.0.1:5173/index.html (Explorer) ou http://127.0.0.1:5173/pro.html (Pro). Sous Windows, `demo/DEMARRER_DEMO_WINDOWS.bat` lance le même serveur une fois `npm ci` exécuté.

`.env.local` ne contient que des valeurs publiques :

```dotenv
VITE_SUPABASE_URL=https://VOTRE-PROJET.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=VOTRE_CLE_PUBLIQUE
VITE_DEMO_MODE=false
```

Sans configuration, les pages indiquent que la connexion est indisponible. `VITE_DEMO_MODE=true` (avec les deux valeurs Supabase vides) affiche l'ancien catalogue fictif d'Explorer. **Ne jamais mettre de clé `service_role` ou `sb_secret_*` dans une variable `VITE_*`** : la compilation les refuse.

Compilation : `npm run build` (sortie dans `dist/`).

## Tests

```sh
npm test                          # tests Node : démonstrateur + règles PostgreSQL (PGlite)
npm run build
npx playwright install chromium
npm run test:browser              # parcours navigateur Playwright
```

Tests pgTAP dans une pile Supabase locale (Docker requis) :

```sh
supabase start --workdir platform
supabase db reset --workdir platform
supabase test db --workdir platform
supabase stop --workdir platform
```

La CI GitHub Actions (`.github/workflows/ci.yml`) exécute ces vérifications sur chaque PR et chaque push sur `main`, en quatre jobs : démonstrateur et registre, client et parcours navigateur, socle Pro, migrations et pgTAP.

## Structure

```text
demo/               site multipage (Explorer, Pro, particulier, réservations, livrets)
platform/           socle React/TypeScript optionnel, module Accueil, projet Supabase
  supabase/         migrations, tests pgTAP et documentation des fonctions
tests/              tests Node (PGlite) et tests navigateur Playwright
docs/archive/       documents historiques
```

## Documentation

- [ETAT-PROJET-V1.md](ETAT-PROJET-V1.md) : état du projet et conditions de fin de V1.
- [SUPABASE-INTEGRATION.md](SUPABASE-INTEGRATION.md) : rôles, droits, parcours de publication, configuration, mise en place d'un environnement Supabase.
- Fonctions ajoutées depuis la V1 Supabase, dans `platform/supabase/` : [photos des propositions](platform/supabase/PHOTOS.md), [mises à jour des établissements vérifiés](platform/supabase/VERIFIED-PLACE-UPDATES.md), [demandes de réservation](platform/supabase/RESERVATIONS.md), [livrets d'accueil](platform/supabase/WELCOME-BOOKS.md).
- [GITHUB-PUBLICATION.md](GITHUB-PUBLICATION.md) : contribuer au dépôt (branches, PR, CI, migrations, secrets).
- Historique : [backlog du 20 octobre 2026](Bourgogne-Explorer-Backlog-2026-10-20.md) et [ancien README du starter](docs/archive/README-starter-2026-10-20.md).

## Positionnement

Bourgogne Explorer reste un guide indépendant, éditorial et participatif : les contributions sont vérifiées avant publication. Bourgogne Pro peut proposer des outils professionnels sans vendre les classements ni les coups de cœur du guide.
