-- =========================================================
-- AlphaFitness : schéma PostgreSQL
-- Ordre de création :
--   1. client, produit, categorie, photo
--   2. commande
--   3. paiement, commande_produit, produit_categorie,
--      produit_photo, panier, favori
-- =========================================================

-- 1. Tables sans clé étrangère

-- statut_compte :
--   'actif'    : compte utilisable normalement
--   'suspendu' : compte temporairement bloqué par l'admin
--   'supprime' : compte supprimé côté application, ligne conservée pour l'historique
CREATE TABLE client (
    id_client      INTEGER       GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom            VARCHAR(100)  NOT NULL,
    mail           VARCHAR(255)  NOT NULL UNIQUE,
    numero         VARCHAR(30)   NOT NULL,
    mdp_hash       TEXT          NOT NULL,
    statut_compte  VARCHAR(20)   NOT NULL DEFAULT 'actif'
                   CHECK (statut_compte IN ('actif', 'suspendu', 'supprime'))
);

-- actif = TRUE  : produit disponible dans le catalogue
-- actif = FALSE : produit retiré du catalogue, conservé dans la base
CREATE TABLE produit (
    id_produit     VARCHAR(20)    PRIMARY KEY,
    nom_produit    VARCHAR(150)   NOT NULL,
    stock          INTEGER        NOT NULL CHECK (stock >= 0),
    prix_unitaire  NUMERIC(10,2)  NOT NULL CHECK (prix_unitaire >= 0),
    description    TEXT           NOT NULL,
    actif          BOOLEAN        NOT NULL DEFAULT TRUE
);

CREATE TABLE categorie (
    id_categorie   INTEGER       GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_categorie  VARCHAR(100)  NOT NULL UNIQUE
);

CREATE TABLE photo (
    id_photo  INTEGER  GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    url       TEXT     NOT NULL
);

-- 2. Dépend de client
-- Aucun ON DELETE : PostgreSQL bloque la suppression physique
-- d'un client qui possède au moins une commande
CREATE TABLE commande (
    num_cmd    INTEGER      GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date_cmd   TIMESTAMPTZ  NOT NULL,
    id_client  INTEGER      NOT NULL REFERENCES client(id_client)
);

-- 3. Tables dépendantes
CREATE TABLE paiement (
    id_paiement    INTEGER        GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    methode        VARCHAR(50)    NOT NULL,
    statut         VARCHAR(30)    NOT NULL,
    date_paiement  TIMESTAMPTZ    NOT NULL,
    montant        NUMERIC(10,2)  NOT NULL CHECK (montant > 0),
    num_cmd        INTEGER        NOT NULL UNIQUE REFERENCES commande(num_cmd)
);

-- Aucun ON DELETE vers produit : PostgreSQL bloque la suppression physique
-- d'un produit référencé par une commande (historique conservé)
CREATE TABLE commande_produit (
    num_cmd                  INTEGER        REFERENCES commande(num_cmd),
    id_produit               VARCHAR(20)    REFERENCES produit(id_produit),
    quantite                 INTEGER        NOT NULL CHECK (quantite > 0),
    prix_au_moment_commande  NUMERIC(10,2)  NOT NULL CHECK (prix_au_moment_commande >= 0),
    PRIMARY KEY (num_cmd, id_produit)
);

CREATE TABLE produit_categorie (
    id_produit    VARCHAR(20)  REFERENCES produit(id_produit) ON DELETE CASCADE,
    id_categorie  INTEGER      REFERENCES categorie(id_categorie),
    PRIMARY KEY (id_produit, id_categorie)
);

CREATE TABLE produit_photo (
    id_produit  VARCHAR(20)  REFERENCES produit(id_produit) ON DELETE CASCADE,
    id_photo    INTEGER      REFERENCES photo(id_photo),
    PRIMARY KEY (id_produit, id_photo)
);

-- Cas B (client avec commandes) : panier et favoris supprimés
-- explicitement par le backend, car la ligne client est conservée
CREATE TABLE panier (
    id_client   INTEGER      REFERENCES client(id_client)   ON DELETE CASCADE,
    id_produit  VARCHAR(20)  REFERENCES produit(id_produit) ON DELETE CASCADE,
    quantite    INTEGER      NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (id_client, id_produit)
);

CREATE TABLE favori (
    id_client   INTEGER      REFERENCES client(id_client)   ON DELETE CASCADE,
    id_produit  VARCHAR(20)  REFERENCES produit(id_produit) ON DELETE CASCADE,
    PRIMARY KEY (id_client, id_produit)
);

