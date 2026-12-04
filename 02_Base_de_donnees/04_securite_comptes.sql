-- MySQL 8.0+. Les mots de passe sont générés par MySQL et affichés une seule
-- fois à l'administrateur lors de la création. Ne pas enregistrer la sortie
-- contenant les mots de passe dans Git. Transmettre chaque compte à son acteur
-- par un canal sûr, puis imposer la rotation selon la politique locale.
USE africa_business;
CREATE USER IF NOT EXISTS 'direction'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER IF NOT EXISTS 'commercial'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER IF NOT EXISTS 'achats'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER IF NOT EXISTS 'magasin'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER IF NOT EXISTS 'comptabilite'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
CREATE USER IF NOT EXISTS 'rh'@'localhost' IDENTIFIED BY RANDOM PASSWORD;

GRANT SELECT ON africa_business.* TO 'direction'@'localhost';
GRANT SELECT ON africa_business.Client TO 'commercial'@'localhost';
GRANT INSERT,UPDATE ON africa_business.Client TO 'commercial'@'localhost';
GRANT SELECT ON africa_business.Produit TO 'commercial'@'localhost';
GRANT SELECT ON africa_business.V_FactureStatut TO 'commercial'@'localhost';
GRANT SELECT ON africa_business.Vente TO 'commercial'@'localhost';
GRANT SELECT ON africa_business.LigneVente TO 'commercial'@'localhost';
GRANT SELECT ON africa_business.Fournisseur TO 'achats'@'localhost';
GRANT SELECT,INSERT,UPDATE ON africa_business.CommandeFournisseur TO 'achats'@'localhost';
GRANT SELECT,INSERT,UPDATE ON africa_business.LigneCommandeFournisseur TO 'achats'@'localhost';
GRANT SELECT ON africa_business.Produit TO 'achats'@'localhost';
GRANT SELECT,INSERT ON africa_business.Produit TO 'magasin'@'localhost';
GRANT UPDATE (reference,designation,prix_unitaire,seuil_alerte)
  ON africa_business.Produit TO 'magasin'@'localhost';
GRANT SELECT ON africa_business.LigneVente TO 'magasin'@'localhost';
GRANT SELECT ON africa_business.LigneCommandeFournisseur TO 'magasin'@'localhost';
GRANT SELECT ON africa_business.Vente TO 'comptabilite'@'localhost';
GRANT SELECT ON africa_business.LigneVente TO 'comptabilite'@'localhost';
GRANT SELECT ON africa_business.Facture TO 'comptabilite'@'localhost';
GRANT SELECT ON africa_business.Paiement TO 'comptabilite'@'localhost';
GRANT SELECT ON africa_business.V_FactureStatut TO 'comptabilite'@'localhost';
GRANT SELECT,INSERT,UPDATE ON africa_business.Employe TO 'rh'@'localhost';
GRANT SELECT ON africa_business.Service TO 'rh'@'localhost';

-- Les procédures valident elles-mêmes les règles métier et effectuent leurs
-- écritures de façon atomique. L'appel des procédures reste une proposition
-- d'exploitation (droits EXECUTE à activer si retenue en production).
GRANT EXECUTE ON PROCEDURE africa_business.sp_enregistrer_vente TO 'commercial'@'localhost';
GRANT EXECUTE ON PROCEDURE africa_business.sp_enregistrer_paiement TO 'comptabilite'@'localhost';
GRANT EXECUTE ON PROCEDURE africa_business.sp_receptionner_commande TO 'magasin'@'localhost';

SHOW GRANTS FOR 'direction'@'localhost';
SHOW GRANTS FOR 'commercial'@'localhost';
SHOW GRANTS FOR 'achats'@'localhost';
SHOW GRANTS FOR 'magasin'@'localhost';
SHOW GRANTS FOR 'comptabilite'@'localhost';
SHOW GRANTS FOR 'rh'@'localhost';

