-- Créer la base de données.
-- Créer la table des clients.
CREATE TABLE clients (
    id_clients SERIAL  PRIMARY KEY,
    nom VARCHAR(100) UNIQUE NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Créer la table des cartes de fidélité.
CREATE TABLE carte_fidalite (
    id_carte_fidalite SERIAL  PRIMARY KEY,
    numero_carte INT UNIQUE,
    date_creation DATE,
    id_clients INTEGER REFERENCES clients(id_clients) ON DELETE RESTRICT 
);

-- Créer la table des commandes.
CREATE TABLE commandes (
    id_commandes SERIAL PRIMARY KEY,
    montant_total DECIMAL(10, 2),
    id_clients INTEGER REFERENCES clients(id_clients) ON DELETE RESTRICT 
);

