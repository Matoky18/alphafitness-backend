# Règles métier — AlphaFitness

[Retour au README](../README.md) · [Modélisation des données](modelisation.md)

Ce document décrit les besoins et les règles du modèle cible. Il ne constitue pas une liste de fonctionnalités déjà opérationnelles dans l'API publiée.

## Acteurs et besoins métier

| Acteur | Besoins |
| --- | --- |
| Client | Consulter les détails des produits, créer un compte, se connecter, supprimer son compte, ajouter et retirer des produits du panier et des favoris, passer une commande, choisir un moyen de paiement et vérifier le récapitulatif avant paiement. |
| Gérant | Ajouter et retirer des produits du catalogue, modifier leur nom, description, stock, prix, catégories et photos. |
| Administrateur | Suspendre et réactiver les comptes clients. |

## Comptes clients

- L'adresse mail doit être unique.
- Le statut du compte est `actif`, `suspendu` ou `supprime`.
- Une suspension empêche l'utilisation du compte mais conserve le client, son panier, ses favoris et ses commandes.
- Une réactivation remet le statut à `actif`.
- Si un client supprime son compte sans avoir passé de commande, sa ligne peut être supprimée physiquement ; ses lignes de panier et de favoris sont supprimées en cascade.
- Si le client possède un historique de commandes, sa ligne est conservée avec le statut `supprime`. L'application supprime ses lignes de panier et de favoris ; les commandes restent liées au même identifiant client.

## Catalogue et produits

- Le stock et le prix d'un produit ne peuvent pas être négatifs.
- Pour modifier le stock, le prix ou la catégorie, le produit doit exister.
- La nouvelle catégorie doit exister.
- Une photo doit être associée au bon produit.
- Le retrait logique d'un produit du catalogue conserve sa ligne et son historique. `actif = FALSE` signifie qu'il n'est plus disponible à la vente.

### Évolution prévue — retrait et suppression définitive

Décision de conception du 27 novembre 2026, non encore implémentée :

| Situation | Actions proposées au gérant |
| --- | --- |
| Produit jamais commandé | Désactiver ou supprimer définitivement. |
| Produit déjà commandé, sans commande en cours | Avertir le gérant de l'existence d'un historique ; proposer la désactivation ou la suppression définitive après confirmation. |
| Produit avec une commande en cours | Désactiver ou attendre la fin des commandes ; interdire temporairement la suppression définitive. |

La désactivation empêche de nouvelles commandes sans bloquer le traitement des commandes existantes. La suppression définitive est irréversible : le backend devra vérifier les conditions et les permissions au moment de l'action et préserver l'historique.

**Prérequis avant implémentation :** ajouter le statut des commandes et concevoir un instantané des informations nécessaires du produit dans les lignes de commande. Adapter les clés et les relations de `commande_produit` : sa clé primaire composée et sa clé étrangère actuelle `ON DELETE NO ACTION` empêchent la suppression physique d'un produit déjà commandé.

Tant que ces adaptations ne sont pas conçues et appliquées, le retrait logique reste la règle pour les produits déjà commandés.

## Panier et favoris

- Un client peut ajouter des produits au panier ou aux favoris.
- Un produit ne peut être retiré du panier ou des favoris que s'il y est présent.
- La quantité dans le panier doit être strictement positive.
- Les clés composées empêchent la duplication d'une même association client-produit.

## Commandes et paiements

- Une commande appartient à un seul client et contient au moins un produit.
- Les quantités commandées doivent être strictement positives et ne pas dépasser le stock disponible.
- Une méthode de paiement valide doit être choisie.
- Le client doit pouvoir vérifier le récapitulatif avant le paiement.
- Le prix au moment de la commande est conservé sur chaque ligne afin de préserver l'historique.
- Le total de la commande est calculé à partir des quantités et des prix historiques.
- Une commande peut avoir zéro ou un paiement ; un paiement appartient à une seule commande.
- Le montant effectivement payé est conservé.

### Cycle de vie prévu des commandes

| Statut | Signification |
| --- | --- |
| en_attente | En attente de traitement ou de paiement |
| payee | Commande payée |
| expediee | Commande expédiée |
| livree | Commande livrée |
| annulee | Commande annulée |

Une commande est considérée en cours tant qu'elle n'est ni livrée ni annulée. Le statut initial prévu est `en_attente`. Avant la migration, les statuts des commandes existantes devront être vérifiés et validés par le gérant.

### CRUD des commandes — étude métier en cours

Les opérations suivantes sont des propositions à étudier et à valider, et non des routes déjà implémentées.

| Opération | Rôle métier | Acteur envisagé |
| --- | --- | --- |
| CREATE | Passer une commande contenant un ou plusieurs produits. | Client |
| READ | Consulter le détail et l'historique des commandes. | Client (ses commandes), gérant (gestion) |
| UPDATE | Faire évoluer le statut selon le cycle de vie. | Gérant ou système selon l'événement |
| DELETE / annulation | Annuler une commande lorsque cela est autorisé, sans effacer l'historique. | Acteurs et conditions à définir |

Pour la création d'une commande, le backend devra recevoir les produits, quantités et méthode de paiement. L'identité du client devra provenir de son authentification. Il devra vérifier les produits, leur disponibilité et leur stock, enregistrer les lignes avec leurs prix historiques, puis retourner le numéro de commande, les lignes, le total et le statut initial.

La création de la commande et de ses lignes doit être atomique : l'utilisation d'une transaction est un principe à étudier pour éviter un enregistrement partiel.

### Décisions restant à valider

- Moment de réservation ou de diminution du stock et gestion du paiement.
- Droits de consultation des commandes.
- Transitions autorisées entre les statuts.
- Acteurs, conditions et conséquences d'une annulation sur le stock et le paiement.
- Évolution du schéma pour préserver l'historique après suppression définitive d'un produit.

## État d'implémentation

Ces règles guident le développement du futur backend. L'API publiée utilise encore une table simplifiée `products` et expose des opérations CRUD de produits individuels. L'application des règles métier complètes, des permissions et du cycle de vie des commandes reste en cours de développement.
