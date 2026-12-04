-- Dix états demandés par l'énoncé. Jeu de données fictif.
USE africa_business;
SET @date_debut = '2026-12-01';
SET @date_fin = '2026-12-31';

-- 1. Cinq produits les plus vendus, classés sur les quantités cumulées.
SELECT p.produit_id,p.reference,p.designation,SUM(l.quantite) AS quantite_vendue
FROM Produit p JOIN LigneVente l ON l.produit_id=p.produit_id
GROUP BY p.produit_id,p.reference,p.designation
ORDER BY quantite_vendue DESC,p.reference LIMIT 5;

-- 2. Clients ayant moins de trois achats (zéro achat compris).
SELECT c.client_id,c.nom,COUNT(v.vente_id) AS nombre_achats
FROM Client c LEFT JOIN Vente v ON v.client_id=c.client_id
GROUP BY c.client_id,c.nom HAVING COUNT(v.vente_id)<3
ORDER BY nombre_achats,c.nom;

-- 3. Montant total historique des ventes par commercial.
SELECT e.employe_id,CONCAT(e.prenoms,' ',e.nom) AS commercial,
       COALESCE(SUM(f.montant_total),0) AS montant_total_ventes
FROM Employe e JOIN Service s ON s.service_id=e.service_id AND s.nom='Commercial'
LEFT JOIN Vente v ON v.employe_id=e.employe_id
LEFT JOIN Facture f ON f.vente_id=v.vente_id
GROUP BY e.employe_id,e.prenoms,e.nom ORDER BY montant_total_ventes DESC;

-- 4. Fournisseurs référencés dans l'entreprise.
SELECT fournisseur_id,raison_sociale,contact,telephone
FROM Fournisseur ORDER BY raison_sociale;

-- 5. Produits n'ayant aucune ligne de vente.
SELECT p.produit_id,p.reference,p.designation,p.quantite_stock
FROM Produit p LEFT JOIN LigneVente l ON l.produit_id=p.produit_id
WHERE l.produit_id IS NULL ORDER BY p.reference;

-- 6. Factures impayées ou partiellement payées.
SELECT facture_id,vente_id,montant_total,montant_regle,solde,statut
FROM V_FactureStatut WHERE statut IN ('IMPAYEE','PARTIELLEMENT PAYEE')
ORDER BY date_emission,facture_id;

-- 7. Montant total des paiements effectivement reçus.
SELECT COALESCE(SUM(montant),0) AS total_paiements_recus FROM Paiement;

-- 8. Ventes entre deux dates incluses.
SELECT vente_id,date_vente,client_id,employe_id
FROM Vente WHERE date_vente >= @date_debut
  AND date_vente < DATE_ADD(@date_fin,INTERVAL 1 DAY)
ORDER BY date_vente,vente_id;

-- 9. Meilleur client selon le montant cumulé de ses achats.
SELECT c.client_id,c.nom,SUM(f.montant_total) AS montant_achats
FROM Client c JOIN Vente v ON v.client_id=c.client_id
JOIN Facture f ON f.vente_id=v.vente_id
GROUP BY c.client_id,c.nom ORDER BY montant_achats DESC,c.client_id LIMIT 1;

-- 10. Chiffre d'affaires par commercial sur la période sélectionnée.
SELECT e.employe_id,CONCAT(e.prenoms,' ',e.nom) AS commercial,
       COALESCE(SUM(f.montant_total),0) AS chiffre_affaires_periode
FROM Employe e JOIN Service s ON s.service_id=e.service_id AND s.nom='Commercial'
LEFT JOIN Vente v ON v.employe_id=e.employe_id
  AND v.date_vente >= @date_debut AND v.date_vente < DATE_ADD(@date_fin,INTERVAL 1 DAY)
LEFT JOIN Facture f ON f.vente_id=v.vente_id
GROUP BY e.employe_id,e.prenoms,e.nom ORDER BY chiffre_affaires_periode DESC;

