## Objectif : 
Identifier les anomalies et normaliser.

## Cas : 
Avant la création de la base `ecommerce`, la boutique notait ses commandes dans un seul tableau (extrait) :

| commande_id | date_commande | client_nom | client_email | produits | categories | total |
|---|---|---|---|---|---|---|
| 1 | 2025-11-01 | Alice Dupont | alice.dupont@example.com | Macbook pro 2025 x1 (1899.99), Bose QuietComfort x2 (179.99) | Informatique, Son | 2259.97 |
| 2 | 2025-11-01 | Bob Martin | | Samsung Galaxy S25 x1 (999.99) | Téléphonie | 999.99 |
| 3 | 2025-11-03 | Alice Dupont | alice.dupont@example.com | Roccat Vulkan 120 x1 (129.99) | Informatique | 129.99 |
| 4 | 2025-11-04 | David Moreau | | Dell XPS 15 x1 (1599.99), Roccat Vulkan 120 x1 (129.99) | Informatique, Informatique | 1729.98 |

## Tâches :
 - Repérer les anomalies : que se passe-t-il si Alice change d'adresse e-mail ? Si on veut enregistrer un produit qui n'a encore jamais été commandé ? Si on supprime la commande 2 ?
 - Identifier les dépendances fonctionnelles.
 - Appliquer 1NF, 2NF, 3NF.
 - Justifier chaque transformation.
 - Comparer le résultat obtenu avec les tables de `schema/ecommerce_schema.sql`.
