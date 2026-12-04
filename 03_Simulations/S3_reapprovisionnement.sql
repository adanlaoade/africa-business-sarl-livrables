-- S3 — création d'une commande fictive, puis réception réelle des quantités.
USE africa_business;
SELECT 'AVANT' AS etape,produit_id,designation,quantite_stock
FROM Produit WHERE produit_id IN (2,4) ORDER BY produit_id;
INSERT INTO CommandeFournisseur (fournisseur_id,employe_id,date_commande,statut)
VALUES (1,3,'2026-12-04 11:00:00','EN_COURS');
SET @commande_demo=LAST_INSERT_ID();
INSERT INTO LigneCommandeFournisseur
  (commande_id,produit_id,quantite_commandee,quantite_recue,prix_achat_unitaire)
VALUES (@commande_demo,2,30,0,6000),(@commande_demo,4,20,0,1500);
SELECT commande_id,fournisseur_id,statut FROM CommandeFournisseur WHERE commande_id=@commande_demo;
CALL sp_receptionner_commande(@commande_demo);
SELECT 'APRES RECEPTION' AS etape,produit_id,designation,quantite_stock
FROM Produit WHERE produit_id IN (2,4) ORDER BY produit_id;
SELECT commande_id,produit_id,quantite_commandee,quantite_recue
FROM LigneCommandeFournisseur WHERE commande_id=@commande_demo ORDER BY produit_id;

