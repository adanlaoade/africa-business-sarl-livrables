-- Dix requêtes demandées dans l'énoncé.
USE africa_business;

-- 1. Les cinq produits les plus vendus (par quantité).
SELECT p.reference, p.designation, SUM(l.quantite) AS quantite_vendue
FROM Produit p JOIN LigneVente l ON l.produit_id = p.produit_id
GROUP BY p.produit_id, p.reference, p.designation
ORDER BY quantite_vendue DESC LIMIT 5;

-- 2. Les clients ayant effectué moins de trois achats, y compris zéro.
SELECT c.nom, COUNT(v.vente_id) AS nombre_achats
FROM Client c LEFT JOIN Vente v ON v.client_id = c.client_id
GROUP BY c.client_id, c.nom
HAVING COUNT(v.vente_id) < 3
ORDER BY nombre_achats, c.nom;

-- 3. Montant total des ventes par commercial (historique).
SELECT CONCAT(e.prenoms, ' ', e.nom) AS commercial,
       COALESCE(SUM(f.montant_total), 0) AS montant_total_ventes
FROM Employe e JOIN Service s ON s.service_id = e.service_id AND s.nom = 'Commercial'
LEFT JOIN Vente v ON v.employe_id = e.employe_id
LEFT JOIN Facture f ON f.vente_id = v.vente_id
GROUP BY e.employe_id, e.prenoms, e.nom
ORDER BY montant_total_ventes DESC;

-- 4. Les fournisseurs de l'entreprise.
SELECT raison_sociale, contact, telephone
FROM Fournisseur ORDER BY raison_sociale;

-- 5. Les produits qui n'ont jamais été vendus.
SELECT p.reference, p.designation, p.quantite_stock
FROM Produit p LEFT JOIN LigneVente l ON l.produit_id = p.produit_id
WHERE l.produit_id IS NULL ORDER BY p.reference;

-- 6. Les factures impayées ou partiellement payées.
SELECT f.facture_id, f.montant_total,
       COALESCE(SUM(p.montant), 0) AS montant_regle,
       f.montant_total - COALESCE(SUM(p.montant), 0) AS solde,
       CASE WHEN COALESCE(SUM(p.montant), 0) = 0 THEN 'IMPAYEE'
            WHEN SUM(p.montant) < f.montant_total THEN 'PARTIELLEMENT PAYEE'
            ELSE 'PAYEE' END AS statut
FROM Facture f LEFT JOIN Paiement p ON p.facture_id = f.facture_id
GROUP BY f.facture_id, f.montant_total
HAVING COALESCE(SUM(p.montant), 0) < f.montant_total
ORDER BY f.facture_id;

-- 7. Le montant total des paiements reçus.
SELECT COALESCE(SUM(montant), 0) AS total_paiements_recus FROM Paiement;

-- 8. Les ventes entre deux dates (bornes incluses).
SELECT vente_id, date_vente, client_id, employe_id
FROM Vente
WHERE date_vente >= '2026-12-01 00:00:00'
  AND date_vente < '2027-01-01 00:00:00'
ORDER BY date_vente;

-- 9. Le meilleur client selon le montant total de ses achats.
SELECT c.nom, SUM(f.montant_total) AS montant_total_achats
FROM Client c JOIN Vente v ON v.client_id = c.client_id
JOIN Facture f ON f.vente_id = v.vente_id
GROUP BY c.client_id, c.nom
ORDER BY montant_total_achats DESC LIMIT 1;

-- 10. Chiffre d'affaires de chaque commercial pour le mois de décembre 2026.
SELECT CONCAT(e.prenoms, ' ', e.nom) AS commercial,
       COALESCE(SUM(f.montant_total), 0) AS chiffre_affaires_periode
FROM Employe e JOIN Service s ON s.service_id = e.service_id AND s.nom = 'Commercial'
LEFT JOIN Vente v ON v.employe_id = e.employe_id
  AND v.date_vente >= '2026-12-01 00:00:00'
  AND v.date_vente < '2027-01-01 00:00:00'
LEFT JOIN Facture f ON f.vente_id = v.vente_id
GROUP BY e.employe_id, e.prenoms, e.nom
ORDER BY chiffre_affaires_periode DESC;
