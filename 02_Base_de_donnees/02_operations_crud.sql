-- Exemples transactionnels CRUD, à lancer sur la base de démonstration.
USE africa_business;
START TRANSACTION;
INSERT INTO Client (nom,telephone) VALUES ('Client CRUD temporaire (fictif)','+225 09 99 99 01');
SET @client_crud = LAST_INSERT_ID();
UPDATE Client SET telephone = '+225 09 99 99 02' WHERE client_id = @client_crud;
SELECT client_id,nom,telephone FROM Client WHERE client_id = @client_crud;
DELETE FROM Client WHERE client_id = @client_crud;
COMMIT;
SELECT produit_id,reference,designation,quantite_stock FROM Produit ORDER BY produit_id;

