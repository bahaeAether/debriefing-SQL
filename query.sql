-- 1. Lister tous les clients.

SELECT nom, prenom, email FROM client;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.

SELECT date_commande, montant
FROM commande
WHERE
    montant >= 100
ORDER BY montant DESC;

-- 3. Lister les clients qui ont une carte de fidélité.

SELECT client.nom, client.prenom, carte_fidelite.numero_carte
FROM client
    INNER JOIN carte_fidelite ON client.id = carte_fidelite.client_id;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.

SELECT client.nom, client.prenom, COUNT(commande.id) AS nombre_commandes
FROM client
    LEFT JOIN commande ON client.id = commande.client_id
GROUP BY
    client.id;

-- 5. Calculer le montant total des commandes.

SELECT SUM(montant) AS montant_total FROM commande;

-- 6. Trouver le montant de la commande la plus chère.

SELECT MAX(montant) AS montant_max FROM commande;

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.

SELECT client.nom, client.prenom, COUNT(commande.id) AS nombre_commandes
FROM client
    LEFT JOIN commande ON client.id = commande.client_id
GROUP BY
    client.id
HAVING
    COUNT(commande.id) >= 2
ORDER BY nombre_commandes DESC;

-- 8a. Insérer une commande de 120 MAD pour un client existant.

INSERT INTO
    commande (
        client_id,
        date_commande,
        montant
    )
VALUES (1, '2026-12-01', 120.00);

-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE commande
SET
    montant = 150.00
WHERE
    id = (
        SELECT id
        FROM commande
        WHERE
            client_id = 1
            AND date_commande = '2026-12-01'
            AND montant = 120.00
    );
-- 8c. Supprimer cette même commande.
DELETE FROM commande
WHERE
    id = (
        SELECT id
        FROM commande
        WHERE
            client_id = 1
            AND date_commande = '2026-12-01'
            AND montant = 150.00
    );
