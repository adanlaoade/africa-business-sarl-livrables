-- Exemples CRUD simples sur les données de démonstration.
USE africa_business;

-- CREATE : ajouter un client fictif temporaire.
INSERT INTO Client (nom, telephone)
VALUES ('Client temporaire de démonstration', '+225 00 00 00 99');

-- READ : consulter le client ajouté.
SELECT * FROM Client WHERE telephone = '+225 00 00 00 99';

-- UPDATE : modifier son téléphone.
UPDATE Client
SET telephone = '+225 00 00 00 98'
WHERE telephone = '+225 00 00 00 99';

-- DELETE : supprimer seulement ce client temporaire.
DELETE FROM Client WHERE telephone = '+225 00 00 00 98';

-- Consultation du stock actuel.
SELECT reference, designation, quantite_stock
FROM Produit ORDER BY designation;
