-- Insérer au moins 4 clients.

INSERT INTO client (nom, prenom, email) VALUES
('Dupont', 'Jean', 'jean.dupont@email.com'),
('Martin', 'Sophie', 'sophie.martin@email.com'),
('Durand', 'Pierre', 'pierre.durand@email.com'),
('Lefevre', 'Marie', 'marie.lefevre@email.com');

-- Insérer au moins 3 cartes de fidélité.

INSERT INTO carte_fidelite (client_id, numero_carte, date_creation) VALUES
(1, 'CARTE001', '2026-01-01'),
(2, 'CARTE002', '2026-05-02'),
(3, 'CARTE003', '2026-08-03');

-- Insérer au moins 6 commandes.

INSERT INTO commande (client_id, date_commande, montant) VALUES
(1, '2023-01-01', 100.50),
(1, '2024-01-02', 75.00),
(2, '2025-01-03', 65.00),
(2, '2026-03-04', 150.25),
(4, '2026-08-05', 380.75),
(2, '2026-11-06', 90.00);
