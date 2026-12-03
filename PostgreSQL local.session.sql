/*___Tests___*/
--Nombre de commandes par statut. 
SELECT statut, count(*) AS nb
FROM commandes
GROUP BY statut
;

--Afficher la table clients. 
SELECT * FROM commandes
;

--Afficher la table commande. 
SELECT * FROM produits
;

--Clients (nom) et leur nombre de commande. 
SELECT nom, count(commandes.commande_id) AS nb_commandes
FROM clients, commandes
WHERE clients.client_id = commandes.client_id
GROUP BY nom
ORDER BY nb_commandes DESC
;


/*___Partie 2 : Jointures___*/
-- Clients qui ont passé au moins une commande. 
SELECT c.nom, c.email, co.commande_id, co.date_commande
FROM clients c
INNER JOIN commandes co 
    ON c.client_id = co.client_id
;

--Affiche les clients qui n’ont jamais passé de commande.
SELECT nom
FROM clients
LEFT JOIN commandes
    ON clients.client_id = commandes.client_id
WHERE commandes.client_id IS NULL
;

--Affiche les clients qui ont commandé au moins deux produits différents.
SELECT clients.nom
FROM clients
LEFT JOIN commandes
    ON commandes.client_id = clients.client_id
LEFT JOIN lignes_commandes
    ON commandes.commande_id = lignes_commandes.commande_id
LEFT JOIN produits
    ON lignes_commandes.produit_id = produits.produit_id
GROUP BY clients.nom
HAVING COUNT(DISTINCT produits.produit_id) >=2
;


/*___Partie 3 : Agrégations___*/
--Afficher le prix moyen des produits par catégorie (GROUP BY categorie).
-- + Afficher l’écart-type des prix des produits pour analyser la dispersion.
SELECT categorie, ROUND(AVG(prix),2) AS Prix_moyen, ROUND(STDDEV(prix),2) AS ecart_type, COUNT(categorie) AS nb
FROM produits
GROUP BY categorie
ORDER BY Prix_moyen DESC
;

--Calculer le montant total de chaque commande (somme des quantite * prix_unitaire).
/*SELECT co.commande_id, SUM(quantite*prix_unitaire) AS Total
FROM commandes co
LEFT JOIN lignes_commandes lc
    ON co.commande_id = lc.commande_id
*/


/*___Partie 4 : Sous-requêtes___*/
-- Afficher les clients qui ont passé au moins deux commandes (sous‑requête avec COUNT).
WITH comptage AS (
    SELECT client_id, COUNT(*) AS nb_commandes
    FROM commandes
    GROUP BY client_id
)

SELECT c.nom, nb_commandes
FROM clients c
INNER JOIN comptage com
    ON c.client_id = com.client_id
WHERE nb_commandes > 1
;

-- Afficher les commandes avec une colonne supplémentaire indiquant si elles sont "récentes" (après 2025‑01‑01) ou "anciennes" (avant).
SELECT *,
    CASE
        WHEN date_commande >= '2025-01-01' THEN 'récente'
        ELSE 'ancienne'
    END AS timming
FROM commandes
;

-- Afficher les produits commandés et ajouter une colonne "stock critique" si le stock est inférieur à 5.
SELECT p.nom, p.stock, 
    CASE
        WHEN p.stock < 5 THEN 'stock critique'
        ELSE 'stock ok'
    END AS Etat_stock
FROM lignes_commandes lc
INNER JOIN produits p
    ON lc.produit_id = p.produit_id
ORDER BY P.nom
;

-- Utiliser une sous‑requête pour afficher le produit le plus cher commandé par chaque client.
WITH prod_par_cli AS (
    SELECT 
        clients.client_id, 
        clients.nom AS nom_client, 
        produits.produit_id, 
        produits.nom AS nom_produit, 
        produits.prix AS prix
    FROM produits
    INNER JOIN lignes_commandes
        ON produits.produit_id = lignes_commandes.produit_id
    INNER JOIN commandes
        ON lignes_commandes.commande_id = commandes.commande_id
    INNER JOIN clients
        ON commandes.client_id = clients.client_id
)

SELECT client_id, nom_client, MAX(prix) AS prix_max
FROM prod_par_cli
GROUP BY nom_client
ORDER BY prix_max DESC, nom_client
;

-- Même requète precédente mais avec le nom du (ou des) produit(s) le(s) plus cher(s) (si ils ont le même prix max).
WITH p_max_cli AS (
    SELECT 
        clients.client_id, 
        MAX(produits.prix) AS prix_max
    FROM produits
    INNER JOIN lignes_commandes
        ON produits.produit_id = lignes_commandes.produit_id
    INNER JOIN commandes
        ON lignes_commandes.commande_id = commandes.commande_id
    INNER JOIN clients
        ON commandes.client_id = clients.client_id
    GROUP BY clients.client_id
)

SELECT 
    clients.nom AS nom_client, 
    produits.nom AS nom_produit, -- Regrouper les nom dans une liste
    produits.prix
FROM produits
INNER JOIN lignes_commandes
    ON produits.produit_id = lignes_commandes.produit_id
INNER JOIN commandes
    ON lignes_commandes.commande_id = commandes.commande_id
INNER JOIN clients
    ON commandes.client_id = clients.client_id
INNER JOIN p_max_cli
    ON clients.client_id = p_max_cli.client_id
    AND produits.prix = p_max_cli.prix_max
ORDER BY prix DESC, nom_produit, nom_client
;

