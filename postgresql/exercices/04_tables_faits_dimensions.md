## Objectif : 
Comprendre les modèles en étoile.

## Tables :
lignes_commandes comme table de faits : une ligne = un produit dans une commande, avec ses mesures (quantite, prix_unitaire).
clients, produits, dates comme dimensions.

La dimension dates n'existe pas encore dans `schema/ecommerce_schema.sql` : elle est à concevoir à partir de `commandes.date_commande` (jour, mois, trimestre, année, jour de la semaine...).

## Questions :
 - Pourquoi séparer les dimensions ?
 - Pourquoi la table de faits est-elle lignes_commandes plutôt que commandes ? Que devient la table commandes dans un modèle en étoile ?
 - Comment gérer l'historique des prix ? (Indice : compare `produits.prix` et `lignes_commandes.prix_unitaire` pour la commande 31.)
