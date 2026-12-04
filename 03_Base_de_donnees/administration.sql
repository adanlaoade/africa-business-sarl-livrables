-- Comptes distincts pour les six services.
-- AVANT exécution : remplacer CHAQUE mot de passe fictif ci-dessous.
-- Ne jamais mettre de vrai mot de passe dans un dépôt public.

CREATE USER 'direction'@'localhost' IDENTIFIED BY 'A_REMPLACER';
CREATE USER 'commercial'@'localhost' IDENTIFIED BY 'A_REMPLACER';
CREATE USER 'achats'@'localhost' IDENTIFIED BY 'A_REMPLACER';
CREATE USER 'magasin'@'localhost' IDENTIFIED BY 'A_REMPLACER';
CREATE USER 'comptabilite'@'localhost' IDENTIFIED BY 'A_REMPLACER';
CREATE USER 'rh'@'localhost' IDENTIFIED BY 'A_REMPLACER';

-- Direction : lecture des états et des données.
GRANT SELECT ON africa_business.* TO 'direction'@'localhost';

-- Commercial : clients, produits, ventes et lignes de vente.
GRANT SELECT, INSERT, UPDATE ON africa_business.Client TO 'commercial'@'localhost';
GRANT SELECT ON africa_business.Produit TO 'commercial'@'localhost';
GRANT SELECT, INSERT ON africa_business.Vente TO 'commercial'@'localhost';
GRANT SELECT, INSERT ON africa_business.LigneVente TO 'commercial'@'localhost';
GRANT UPDATE (quantite_stock) ON africa_business.Produit TO 'commercial'@'localhost';

-- Achats : fournisseurs et commandes.
GRANT SELECT ON africa_business.Fournisseur TO 'achats'@'localhost';
GRANT SELECT ON africa_business.Produit TO 'achats'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.CommandeFournisseur TO 'achats'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.LigneCommandeFournisseur TO 'achats'@'localhost';

-- Magasin : stock et réception des commandes.
GRANT SELECT ON africa_business.Produit TO 'magasin'@'localhost';
GRANT UPDATE (quantite_stock) ON africa_business.Produit TO 'magasin'@'localhost';
GRANT SELECT ON africa_business.CommandeFournisseur TO 'magasin'@'localhost';
GRANT SELECT, UPDATE ON africa_business.LigneCommandeFournisseur TO 'magasin'@'localhost';

-- Comptabilité : factures et règlements.
GRANT SELECT ON africa_business.Facture TO 'comptabilite'@'localhost';
GRANT SELECT, INSERT ON africa_business.Paiement TO 'comptabilite'@'localhost';

-- RH : employés et services.
GRANT SELECT ON africa_business.Service TO 'rh'@'localhost';
GRANT SELECT, INSERT, UPDATE ON africa_business.Employe TO 'rh'@'localhost';

SHOW GRANTS FOR 'direction'@'localhost';
SHOW GRANTS FOR 'commercial'@'localhost';
SHOW GRANTS FOR 'achats'@'localhost';
SHOW GRANTS FOR 'magasin'@'localhost';
SHOW GRANTS FOR 'comptabilite'@'localhost';
SHOW GRANTS FOR 'rh'@'localhost';
