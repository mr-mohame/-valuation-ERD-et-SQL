-- 1. Lister tous les clients.
SELECT * FROM clients;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT montant_total FROM commandes
WHERE montant_total < 100
ORDER BY montant_total ASC;

-- 3. Lister les clients qui ont une carte de fidélité.
SELECT clients.nom, clients.prenom, carte_fidalite.numero_carte
FROM clients
INNER JOIN carte_fidalite ON clients.id = carte_fidalite.id_client;


-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
SELECT clients.nom, clients.prenom, COUNT(id_commandes) AS number_commande
FROM clients
LEFT JOIN commandes ON clients.id_clients = commandes.id_client
GROUP BY clients.id, clients.nom, clients.prenom;

-- 5. Calculer le montant total des commandes.
SELECT SUM(montant_total) AS total 
FROM commandes;


-- 6. Trouver le montant de la commande la plus chère.
SELECT MAX(montant_total) AS max
FROM commandes;

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.



-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO commandes (montant_total, id_clients)
VALUES (120.0, 1);


-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE commandes
SET montant_total = 150
WHERE id_commandes = 1

-- 8c. Supprimer cette même commande.
DELETE FROM commandes
WHERE id_commandes = 1;