/*___Tests___*/
/*Nombre de commandes par statut. 
SELECT statut, count(*) AS nb
FROM commandes
GROUP BY statut
;
*/

/*Afficher la table clients. 
SELECT * FROM clients
;
*/

/*Afficher la table commande. 
SELECT * FROM produits
;
*/

/*Clients (nom) et leur nombre de commande. 
SELECT nom, count(commandes.commande_id) AS nb_commandes
FROM clients, commandes
WHERE clients.client_id = commandes.client_id
GROUP BY nom
ORDER BY nb_commandes DESC
;
*/


/*___Partie 2 : Jointures___*/
/*# Clients qui ont passé au moins une commande. 
SELECT c.nom, c.email, co.commande_id, co.date_commande
FROM clients c
INNER JOIN commandes co 
    ON c.client_id = co.client_id
;
*/

/*Affiche les clients qui n’ont jamais passé de commande.
SELECT nom
FROM clients
LEFT JOIN commandes
    ON clients.client_id = commandes.client_id
WHERE commandes.client_id IS NULL
;
*/

/*Affiche les clients qui ont commandé au moins deux produits différents.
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
*/


/*___Partie 3 : Agrégations___*/
/*Afficher le prix moyen des produits par catégorie (GROUP BY categorie).
+ Afficher l’écart-type des prix des produits pour analyser la dispersion.
SELECT categorie, ROUND(AVG(prix),2) AS Prix_moyen, ROUND(STDDEV(prix),2) AS ecart_type, COUNT(categorie) AS nb
FROM produits
GROUP BY categorie
ORDER BY Prix_moyen DESC
;
*/

/*Calculer le montant total de chaque commande (somme des quantite * prix_unitaire).*/
SELECT co.commande_id, SUM(quantite*prix_unitaire) AS Total
FROM commandes co
LEFT JOIN lignes_commandes lc
    ON co.commande_id = lc.commande_id
