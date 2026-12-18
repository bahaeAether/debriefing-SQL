-- Créer la base de données.

CREATE DATABASE IF NOT EXISTS boutique;

-- Créer la table des clients.

CREATE TABLE IF NOT EXISTS client (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Créer la table des cartes de fidélité.

CREATE TABLE IF NOT EXISTS carte_fidelite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL UNIQUE,
    numero_carte VARCHAR(30) NOT NULL,
    date_creation DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (client_id) REFERENCES client(id)
);

-- Créer la table des commandes.

CREATE TABLE IF NOT EXISTS commande (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    date_commande DATE DEFAULT (CURRENT_DATE),
    montant DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (client_id) REFERENCES client(id)
);
