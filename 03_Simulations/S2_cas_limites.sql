-- S2 — exécuter avec mysql --force pour poursuivre après les deux erreurs
-- attendues (vente refusée, paiement supérieur au solde refusé).
USE africa_business;
SELECT 'AVANT STOCK' AS etape,quantite_stock FROM Produit WHERE produit_id=2;
SELECT COUNT(*) AS ventes_avant FROM Vente;
DELIMITER $$
CREATE PROCEDURE s2_tenter_vente_stock_insuffisant()
BEGIN
  DECLARE v_refuse TINYINT DEFAULT 0;
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SET v_refuse=1;
  CALL sp_enregistrer_vente(
    5,1,'2026-12-04 10:30:00',
    JSON_ARRAY(JSON_OBJECT('produit_id',2,'quantite',9999))
  );
  IF v_refuse=1 THEN SELECT 'REFUS ATTENDU : stock insuffisant, transaction annulee.' AS resultat; END IF;
END$$
CREATE PROCEDURE s2_tenter_paiement_excessif()
BEGIN
  DECLARE v_refuse TINYINT DEFAULT 0;
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SET v_refuse=1;
  CALL sp_enregistrer_paiement(1003,999999,'2026-12-04 10:35:00');
  IF v_refuse=1 THEN SELECT 'REFUS ATTENDU : paiement superieur au solde, transaction annulee.' AS resultat; END IF;
END$$
DELIMITER ;
CALL s2_tenter_vente_stock_insuffisant();
SELECT 'APRES REFUS' AS etape,quantite_stock FROM Produit WHERE produit_id=2;
SELECT COUNT(*) AS ventes_apres FROM Vente;

SELECT facture_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut WHERE facture_id=1003;
CALL s2_tenter_paiement_excessif();
SELECT facture_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut WHERE facture_id=1003;

SELECT c.client_id,c.nom,COUNT(v.vente_id) AS achats
FROM Client c LEFT JOIN Vente v USING(client_id)
WHERE c.client_id=5 GROUP BY c.client_id,c.nom;
SELECT p.produit_id,p.reference,p.designation
FROM Produit p LEFT JOIN LigneVente l USING(produit_id)
WHERE p.produit_id=8 AND l.produit_id IS NULL;
DROP PROCEDURE s2_tenter_vente_stock_insuffisant;
DROP PROCEDURE s2_tenter_paiement_excessif;

