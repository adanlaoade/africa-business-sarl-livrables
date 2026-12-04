-- S1 — scénario de l'énoncé. Trois ordinateurs et trois souris (quantité de
-- souris fixée pour la démonstration [PROPOSITION]). Institut Nimba est fictif.
USE africa_business;
SELECT 'AVANT' AS etape, produit_id,designation,quantite_stock
FROM Produit WHERE produit_id IN (1,2) ORDER BY produit_id;
SELECT 'CLIENT' AS type,client_id,nom FROM Client WHERE client_id=5;
CALL sp_enregistrer_vente(
  5,1,'2026-12-04 09:00:00',
  JSON_ARRAY(JSON_OBJECT('produit_id',1,'quantite',3),
             JSON_OBJECT('produit_id',2,'quantite',3))
);
SELECT 'APRES VENTE' AS etape,produit_id,designation,quantite_stock
FROM Produit WHERE produit_id IN (1,2) ORDER BY produit_id;
SELECT facture_id,vente_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut ORDER BY facture_id DESC LIMIT 1;
CALL sp_enregistrer_paiement(LAST_INSERT_ID(),800000,'2026-12-04 09:10:00');
SELECT facture_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut ORDER BY facture_id DESC LIMIT 1;
CALL sp_enregistrer_paiement((SELECT MAX(facture_id) FROM Facture),430000,'2026-12-04 10:00:00');
SELECT facture_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut ORDER BY facture_id DESC LIMIT 1;

