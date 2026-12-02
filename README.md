# AlphaFitness — Backend

API REST en cours de développement pour AlphaFitness, une boutique en ligne d'équipements sportifs. Ce projet vise à gérer les données et la logique métier de l'application avec une architecture backend organisée en couches.

## Frontend

- [Dépôt GitHub du frontend](https://github.com/Matoky18/Alpha-fitness-boutique-finale)
- [Démonstration frontend](https://alpha-fitness-boutique-finale.vercel.app/)

## Prérequis et installation

- Git
- Node.js et npm
- PostgreSQL
- Postman ou un autre client HTTP pour tester l'API

```bash
git clone https://github.com/Matoky18/alphafitness-backend.git
cd alphafitness-backend
npm ci
```

Créer un fichier `.env` à la racine du projet avec les paramètres de connexion à PostgreSQL :

```dotenv
DB_HOST=localhost
DB_USER=your_user
DB_PASSWORD=your_password
DB_NAME=alphafitness_db
DB_PORT=5432
```

Remplacer les valeurs d'exemple par celles de l'environnement local. Le fichier `.env` ne doit pas être publié sur GitHub.

Créer la base PostgreSQL et la table `products` avec les colonnes attendues par les requêtes : `id` (identifiant généré automatiquement), `name` (texte), `price` (numérique) et `stock` (entier). Aucun script de création du schéma ou de migration n'est actuellement fourni dans le dépôt.

Démarrer le serveur :

```bash
node index.js
```

L'API est accessible localement à l'adresse `http://localhost:3000`.

## Utilisation de l'API

| Méthode | Route | Action |
| --- | --- | --- |
| POST | /products | Créer un produit |
| GET | /products/:id | Récupérer un produit |
| PUT | /products/:id | Modifier un produit |
| DELETE | /products/:id | Supprimer un produit |

Exemple de test dans Postman : envoyer une requête POST vers `http://localhost:3000/products` avec un corps JSON et l'en-tête `Content-Type: application/json`.

```json
{
  "name": "Haltère",
  "price": 25,
  "stock": 10
}
```

Une création réussie renvoie le statut HTTP 201 et le produit créé. Utiliser ensuite son identifiant pour tester les autres routes. Pour la modification (PUT), fournir les trois champs name, price et stock.

## Technologies utilisées

- Node.js — environnement d'exécution JavaScript.
- Express 5 — API HTTP et routage.
- PostgreSQL — base de données relationnelle.
- pg — connexion à PostgreSQL et exécution des requêtes SQL.
- dotenv — configuration par variables d'environnement.

## Architecture

Flux d'une requête produit :

```text
Client HTTP
    -> Routes
    -> Controllers
    -> Services
    -> Repositories
    -> PostgreSQL
```

| Fichier ou dossier | Responsabilité |
| --- | --- |
| `index.js` | Configuration et démarrage du serveur Express |
| `routes/` | Définition des routes HTTP |
| `controllers/` | Traitement des requêtes et réponses HTTP |
| `services/` | Logique métier et validation à la création |
| `repositories/` | Accès aux données et requêtes SQL |
| `middlewares/` | Gestion centralisée des erreurs |
| `db.js` | Configuration du pool de connexions PostgreSQL |

## Modélisation des données — modèle cible

Le modèle relationnel d'AlphaFitness comprend 11 tables : clients, produits, catégories, photos, commandes, paiements et cinq tables d'association. Il représente la conception du futur système e-commerce.

### Documentation détaillée

- [Modélisation des données](docs/modelisation.md) — entités, cardinalités, schéma relationnel, normalisation et tests d'intégrité.
- [Règles métier](docs/regles-metier.md) — besoins, contraintes, comportements et évolutions prévues.

### Diagramme entité-relation (ERD)

```mermaid
erDiagram
    CLIENT ||--o{ COMMANDE : passe
    COMMANDE ||--|{ COMMANDE_PRODUIT : contient
    PRODUIT ||--o{ COMMANDE_PRODUIT : "apparaît dans"

    COMMANDE ||--o| PAIEMENT : avoir

    PRODUIT ||--o{ PRODUIT_CATEGORIE : "appartient à"
    CATEGORIE ||--o{ PRODUIT_CATEGORIE : contient

    PRODUIT ||--o{ PRODUIT_PHOTO : possède
    PHOTO ||--o{ PRODUIT_PHOTO : "est associée à"

    CLIENT ||--o{ PANIER : ajoute
    PRODUIT ||--o{ PANIER : "est ajouté au panier"

    CLIENT ||--o{ FAVORI : ajoute
    PRODUIT ||--o{ FAVORI : "est ajouté aux favoris"

    CLIENT {
        int id_client PK
        varchar(100) nom
        varchar(255) mail UK
        varchar(30) numero
        text mdp_hash
        varchar(20) statut_compte
    }

    PRODUIT {
        varchar(20) id_produit PK
        varchar(150) nom_produit
        int stock
        numeric prix_unitaire
        text description
        boolean actif
    }

    CATEGORIE {
        int id_categorie PK
        varchar(100) nom_categorie UK
    }

    PHOTO {
        int id_photo PK
        text url
    }

    COMMANDE {
        int num_cmd PK
        timestamptz date_cmd
        int id_client FK
        varchar(20) statut_cmd
    }

    COMMANDE_PRODUIT {
        int num_cmd PK, FK
        varchar(20) id_produit PK, FK
        int quantite
        numeric prix_au_moment_commande
    }

    PAIEMENT {
        int id_paiement PK
        varchar(50) methode
        varchar(30) statut
        timestamptz date_paiement
        numeric montant
        int num_cmd FK, UK
    }

    PRODUIT_CATEGORIE {
        varchar(20) id_produit PK, FK
        int id_categorie PK, FK
    }

    PRODUIT_PHOTO {
        varchar(20) id_produit PK, FK
        int id_photo PK, FK
    }

    PANIER {
        int id_client PK, FK
        varchar(20) id_produit PK, FK
        int quantite
    }

    FAVORI {
        int id_client PK, FK
        varchar(20) id_produit PK, FK
    }
```

**Légende :** PK = clé primaire ; FK = clé étrangère ; UK = contrainte d'unicité. Les types `numeric` du diagramme correspondent à `NUMERIC(10,2)` dans le modèle relationnel.

### État d'intégration

Ce diagramme reprend le modèle documenté pendant la conception d'AlphaFitness. L'API actuellement publiée utilise encore la table simplifiée `products`. L'adaptation de l'API au modèle cible reste en cours ; la migration de `statut_cmd` et l'évolution des règles de suppression des produits restent à finaliser.

Les cardinalités du diagramme décrivent les liens du modèle relationnel ; certaines contraintes métier minimales, notamment la présence d'au moins une catégorie et une photo par produit, devront être garanties lors de l'intégration.

## Statut et limites actuelles

Le backend est en cours de développement. La version actuellement publiée contient les opérations CRUD sur les produits individuels, des requêtes SQL paramétrées, une validation à la création, la journalisation des requêtes et la gestion des erreurs HTTP.

Les fonctionnalités suivantes restent à développer ou à compléter :

- Route de récupération de l'ensemble des produits.
- Validation des modifications et des identifiants.
- Authentification, autorisation et gestion des sessions.
- Gestion des commandes et des paiements.
- Scripts de création du schéma et tests automatisés.
- Intégration avec le frontend.

Cette version est destinée au développement local et n'est pas prête pour une mise en production. Les routes de modification et de suppression ne disposent pas encore de contrôle d'accès.

## Licence

Le fichier `package.json` indique ISC, mais aucun fichier LICENSE n'est présent dans le dépôt.
