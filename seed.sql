-- Insérer au moins 4 clients.
INSERT INTO clients (nom, prenom, email)
VALUES
('Mohamed', 'Amine', 'mohamed.amine@gmail.com'),
('Ahmed', 'Alami', 'ahmed.alami@gmail.com'),
('Hamza', 'Idrissi', 'hamza.idrissi@gmail.com'),
('Amine', 'Ahmadi', 'amin.ahmadi@gmail.com');

-- Insérer au moins 3 cartes de fidélité.
INSERT INTO carte_fidalite (numero_carte, date_creation, id_clients)
VALUES
(2, '2026-03-01', 1),
(4, '2026-05-14', 3),
(5, '2026-04-13', 2);

-- Insérer au moins 6 commandes.
INSERT INTO commandes (montant_total, id_clients)
VALUES
(19.03, 2),
(29.03, 4),
(40.33, 2),
(20.00, 1),
(89.04, 3),
(109.3, 1);
