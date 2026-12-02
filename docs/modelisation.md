# Modélisation des données — AlphaFitness

[Retour au README](../README.md) · [Règles métier](regles-metier.md)

## Périmètre et état du modèle

Le modèle cible couvre le catalogue, les comptes clients, les paniers, les favoris, les commandes et les paiements. Il comporte six tables principales et cinq tables d'association.

La conception et la normalisation ont été étudiées dans la documentation du projet. Les notes de tests locaux indiquent que les onze tables ont été créées et que les principales contraintes ont été testées. L'API publiée sur GitHub exploite encore la table simplifiée `products` : son adaptation au modèle ci-dessous est en cours.

Le champ `commande.statut_cmd` correspond à une évolution prévue dont la migration reste à appliquer. Le modèle de suppression définitive des produits déjà commandés doit également être adapté avant son implémentation.

## Diagramme entité-relation (ERD)

Le [diagramme SVG du README](../README.md#diagramme-entité-relation-erd), dont la [source Mermaid](erd.mmd) est conservée, présente les onze tables, les attributs, les clés et leurs relations. Il constitue la représentation graphique du modèle relationnel cible.

## Relations et cardinalités métier

| Relation | Cardinalités | Signification |
| --- | --- | --- |
| Client — Commande | 0,N — 1,1 | Un client peut passer plusieurs commandes ; chaque commande appartient à un seul client. |
| Commande — Produit | 1,N — 0,N | Une commande contient au moins un produit ; un produit peut figurer dans plusieurs commandes ou aucune. |
| Produit — Catégorie | 1,N — 1,N | Un produit appartient à au moins une catégorie ; une catégorie contient au moins un produit. |
| Produit — Photo | 1,N — 1,N | Un produit possède au moins une photo ; une photo peut être associée à plusieurs produits. |
| Commande — Paiement | 0,1 — 1,1 | Une commande peut avoir zéro ou un paiement ; chaque paiement appartient à une commande. |
| Client — Produit (Panier) | 0,N — 0,N | Chaque client peut ajouter plusieurs produits à son panier ; un produit peut figurer dans plusieurs paniers. |
| Client — Produit (Favoris) | 0,N — 0,N | Un client peut avoir plusieurs favoris ; un produit peut être favori de plusieurs clients. |

Les relations plusieurs-à-plusieurs sont représentées par des tables d'association. Les cardinalités minimales métier, notamment celles des catégories, des photos et des lignes de commande, ne sont pas toutes garanties par les seules clés étrangères du modèle relationnel. Le diagramme du README représente les liens relationnels ; ces obligations métier restent à faire respecter lors de l'intégration.

## Modèle relationnel

**Légende :** PK = clé primaire ; FK = clé étrangère ; UNIQUE = contrainte d'unicité ; IDENTITY = identifiant généré automatiquement.

### Client

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_client | INTEGER | PK, IDENTITY |
| nom | VARCHAR(100) | NOT NULL |
| mail | VARCHAR(255) | UNIQUE, NOT NULL |
| numero | VARCHAR(30) | NOT NULL |
| mdp_hash | TEXT | NOT NULL |
| statut_compte | VARCHAR(20) | NOT NULL, DEFAULT 'actif', CHECK (actif, suspendu, supprime) |

### Produit

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_produit | VARCHAR(20) | PK |
| nom_produit | VARCHAR(150) | NOT NULL |
| stock | INTEGER | NOT NULL, CHECK (stock >= 0) |
| prix_unitaire | NUMERIC(10,2) | NOT NULL, CHECK (prix_unitaire >= 0) |
| description | TEXT | NOT NULL |
| actif | BOOLEAN | NOT NULL, DEFAULT TRUE |

### Categorie

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_categorie | INTEGER | PK, IDENTITY |
| nom_categorie | VARCHAR(100) | UNIQUE, NOT NULL |

### Photo

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_photo | INTEGER | PK, IDENTITY |
| url | TEXT | NOT NULL |

### Commande

| Attribut | Type | Contraintes |
| --- | --- | --- |
| num_cmd | INTEGER | PK, IDENTITY |
| date_cmd | TIMESTAMPTZ | NOT NULL |
| id_client | INTEGER | NOT NULL, FK → Client(id_client) |
| statut_cmd | VARCHAR(20) | NOT NULL, DEFAULT 'en_attente', CHECK (en_attente, payee, expediee, livree, annulee) — migration prévue |

Le total de la commande est calculé à partir de ses lignes : somme des quantités multipliées par les prix au moment de la commande.

### Paiement

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_paiement | INTEGER | PK, IDENTITY |
| methode | VARCHAR(50) | NOT NULL |
| statut | VARCHAR(30) | NOT NULL |
| date_paiement | TIMESTAMPTZ | NOT NULL |
| montant | NUMERIC(10,2) | NOT NULL, CHECK (montant > 0) |
| num_cmd | INTEGER | NOT NULL, FK → Commande(num_cmd), UNIQUE |

Le montant du paiement est conservé pour représenter ce qui a effectivement été payé.

### commande_produit

Clé primaire composée : (num_cmd, id_produit).

| Attribut | Type | Contraintes |
| --- | --- | --- |
| num_cmd | INTEGER | PK, FK → Commande(num_cmd) |
| id_produit | VARCHAR(20) | PK, FK → Produit(id_produit), ON DELETE NO ACTION |
| quantite | INTEGER | NOT NULL, CHECK (quantite > 0) |
| prix_au_moment_commande | NUMERIC(10,2) | NOT NULL, CHECK (prix_au_moment_commande >= 0) |

### produit_categorie

Clé primaire composée : (id_produit, id_categorie).

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_produit | VARCHAR(20) | PK, FK → Produit(id_produit), ON DELETE CASCADE |
| id_categorie | INTEGER | PK, FK → Categorie(id_categorie) |

### produit_photo

Clé primaire composée : (id_produit, id_photo).

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_produit | VARCHAR(20) | PK, FK → Produit(id_produit), ON DELETE CASCADE |
| id_photo | INTEGER | PK, FK → Photo(id_photo) |

### Panier

Clé primaire composée : (id_client, id_produit).

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_client | INTEGER | PK, FK → Client(id_client), ON DELETE CASCADE |
| id_produit | VARCHAR(20) | PK, FK → Produit(id_produit), ON DELETE CASCADE |
| quantite | INTEGER | NOT NULL, CHECK (quantite > 0) |

### Favori

Clé primaire composée : (id_client, id_produit).

| Attribut | Type | Contraintes |
| --- | --- | --- |
| id_client | INTEGER | PK, FK → Client(id_client), ON DELETE CASCADE |
| id_produit | VARCHAR(20) | PK, FK → Produit(id_produit), ON DELETE CASCADE |

## Normalisation

L'étude de conception a validé les onze tables jusqu'à la troisième forme normale (3NF), pour les dépendances fonctionnelles retenues dans le modèle.

- 1NF : les attributs contiennent une seule valeur métier.
- 2NF : les attributs hors clé ne dépendent pas d'une partie seulement d'une clé candidate.
- 3NF : les dépendances transitives problématiques entre attributs ont été évitées.

| Table | Justification principale |
| --- | --- |
| Client | Les attributs dépendent de l'identifiant client ; le mail est une clé candidate. |
| Produit | Nom, stock, prix, description et état dépendent de l'identifiant produit. |
| Categorie | Le nom dépend de l'identifiant ; il est également unique. |
| Photo | L'URL dépend de l'identifiant photo. |
| Commande | Date, client et statut dépendent du numéro de commande ; le total est calculé. |
| Paiement | Les attributs dépendent de l'identifiant paiement ; le numéro de commande est unique. |
| commande_produit | Quantité et prix historique dépendent du couple commande-produit. |
| produit_categorie | La table ne contient que les deux attributs de sa clé composée. |
| produit_photo | La table ne contient que les deux attributs de sa clé composée. |
| Panier | La quantité dépend du couple client-produit. |
| Favori | La table ne contient que les deux attributs de sa clé composée. |

Le prix historique d'une ligne de commande est distinct du prix actuel du catalogue.

## Tests d'intégrité PostgreSQL

Résultats consignés lors des tests locaux de conception (non rejoués dans le cadre de cette documentation) :

| Cas testé | Résultat consigné |
| --- | --- |
| Stock négatif / stock nul | Refusé / accepté |
| Adresse mail en double | Refusée |
| Commande liée à un client inexistant | Refusée |
| Statut de compte non autorisé | Refusé |
| Quantité commandée nulle | Refusée |
| Prix historique négatif | Refusé |
| Même produit ajouté deux fois à une commande | Refusé par la clé primaire composée |
| Suppression physique d'un produit déjà commandé | Refusée par la clé étrangère |
| Suppression d'un produit jamais commandé, présent dans le panier | Ligne du panier supprimée en cascade |
| Suppression physique d'un client ayant des commandes | Refusée par la clé étrangère |
| Suppression logique de ce client | Validée |
| Suppression d'un client sans commande | Panier et favoris supprimés en cascade |

La création du schéma et les scripts de migration restent à publier dans le dépôt. Les résultats ci-dessus décrivent les tests locaux consignés, et non une suite de tests automatisés fournie par le dépôt.

## Évolutions prévues

- Intégrer le modèle à l'API Express.
- Appliquer la migration du statut de commande.
- Concevoir la conservation de l'historique en cas de suppression physique d'un produit déjà commandé, en adaptant les clés et les relations de commande_produit.
- Garantir les cardinalités minimales et les règles métier non couvertes par les contraintes SQL seules.
