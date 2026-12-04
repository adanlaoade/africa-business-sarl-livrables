-- S4 — états sur la journée et le mois de décembre 2026 (jeu fictif).
USE africa_business;
SET @jour='2026-12-04';
SET @debut_mois='2026-12-01';
SET @fin_mois='2026-12-31';
SELECT @jour AS jour,
  COALESCE(SUM(p.montant),0) AS recettes_du_jour
FROM Paiement p WHERE p.date_paiement>=@jour
  AND p.date_paiement<DATE_ADD(@jour,INTERVAL 1 DAY);
SELECT @debut_mois AS debut,@fin_mois AS fin,
  COALESCE(SUM(p.montant),0) AS recettes_du_mois
FROM Paiement p WHERE p.date_paiement>=@debut_mois
  AND p.date_paiement<DATE_ADD(@fin_mois,INTERVAL 1 DAY);
SELECT facture_id,vente_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut WHERE statut IN ('IMPAYEE','PARTIELLEMENT PAYEE')
ORDER BY date_emission,facture_id;

