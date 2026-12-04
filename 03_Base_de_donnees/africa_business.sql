-- AFRICA BUSINESS SARL - Base de démonstration
-- Compatible avec XAMPP / phpMyAdmin (MySQL ou MariaDB).
-- Toutes les personnes, références, ventes et sommes sont fictives.
-- Importer ce fichier une seule fois dans phpMyAdmin sur une base vierge.

CREATE DATABASE IF NOT EXISTS africa_business
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE africa_business;

CREATE TABLE Service (
  service_id INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(80) NOT NULL,
  PRIMARY KEY (service_id),
  UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE Employe (
  employe_id INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(80) NOT NULL,
  prenoms VARCHAR(120) NOT NULL,
  identifiant VARCHAR(40) NOT NULL,
  adresse VARCHAR(255) NOT NULL,
  telephone VARCHAR(30) NOT NULL,
  fonction VARCHAR(80) NOT NULL,
  service_id INT NOT NULL,
  PRIMARY KEY (employe_id),
  UNIQUE (identifiant),
  FOREIGN KEY (service_id) REFERENCES Service(service_id)
) ENGINE=InnoDB;

CREATE TABLE Client (
  client_id INT NOT NULL AUTO_INCREMENT,
  nom VARCHAR(160) NOT NULL,
  telephone VARCHAR(30) NOT NULL,
  PRIMARY KEY (client_id)
) ENGINE=InnoDB;

CREATE TABLE Fournisseur (
  fournisseur_id INT NOT NULL AUTO_INCREMENT,
  raison_sociale VARCHAR(160) NOT NULL,
  contact VARCHAR(120) NOT NULL,
  telephone VARCHAR(30) NOT NULL,
  PRIMARY KEY (fournisseur_id)
) ENGINE=InnoDB;

CREATE TABLE Produit (
  produit_id INT NOT NULL AUTO_INCREMENT,
  reference VARCHAR(40) NOT NULL,
  designation VARCHAR(160) NOT NULL,
  prix_unitaire DECIMAL(12,2) NOT NULL,
  quantite_stock INT NOT NULL DEFAULT 0,
  seuil_alerte INT NULL, -- [PROPOSITION] seuil à valider avec l'entreprise
  PRIMARY KEY (produit_id),
  UNIQUE (reference)
) ENGINE=InnoDB;

CREATE TABLE Vente (
  vente_id INT NOT NULL AUTO_INCREMENT,
  date_vente DATETIME NOT NULL,
  client_id INT NOT NULL,
  employe_id INT NOT NULL,
  PRIMARY KEY (vente_id),
  FOREIGN KEY (client_id) REFERENCES Client(client_id),
  FOREIGN KEY (employe_id) REFERENCES Employe(employe_id)
) ENGINE=InnoDB;

CREATE TABLE LigneVente (
  vente_id INT NOT NULL,
  produit_id INT NOT NULL,
  quantite INT NOT NULL,
  prix_unitaire_vente DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (vente_id, produit_id),
  FOREIGN KEY (vente_id) REFERENCES Vente(vente_id),
  FOREIGN KEY (produit_id) REFERENCES Produit(produit_id)
) ENGINE=InnoDB;

CREATE TABLE Facture (
  facture_id INT NOT NULL AUTO_INCREMENT,
  vente_id INT NOT NULL,
  date_emission DATETIME NOT NULL,
  montant_total DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (facture_id),
  UNIQUE (vente_id),
  FOREIGN KEY (vente_id) REFERENCES Vente(vente_id)
) ENGINE=InnoDB;

CREATE TABLE Paiement (
  paiement_id INT NOT NULL AUTO_INCREMENT,
  facture_id INT NOT NULL,
  date_paiement DATETIME NOT NULL,
  montant DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (paiement_id),
  FOREIGN KEY (facture_id) REFERENCES Facture(facture_id)
) ENGINE=InnoDB;

CREATE TABLE CommandeFournisseur (
  commande_id INT NOT NULL AUTO_INCREMENT,
  fournisseur_id INT NOT NULL,
  employe_id INT NOT NULL,
  date_commande DATETIME NOT NULL,
  statut VARCHAR(20) NOT NULL DEFAULT 'EN_COURS',
  PRIMARY KEY (commande_id),
  FOREIGN KEY (fournisseur_id) REFERENCES Fournisseur(fournisseur_id),
  FOREIGN KEY (employe_id) REFERENCES Employe(employe_id)
) ENGINE=InnoDB;

CREATE TABLE LigneCommandeFournisseur (
  commande_id INT NOT NULL,
  produit_id INT NOT NULL,
  quantite_commandee INT NOT NULL,
  quantite_recue INT NOT NULL DEFAULT 0,
  prix_achat_unitaire DECIMAL(12,2) NULL,
  PRIMARY KEY (commande_id, produit_id),
  FOREIGN KEY (commande_id) REFERENCES CommandeFournisseur(commande_id),
  FOREIGN KEY (produit_id) REFERENCES Produit(produit_id)
) ENGINE=InnoDB;

-- Six services de l'énoncé ; tous les dossiers d'essai sont fictifs.
INSERT INTO Service (service_id, nom) VALUES
(1,'Direction Générale'),(2,'Commercial'),(3,'Achats'),
(4,'Magasin'),(5,'Comptabilité'),(6,'Ressources humaines (RH)');

INSERT INTO Employe (employe_id,nom,prenoms,identifiant,adresse,telephone,fonction,service_id) VALUES
(1,'Diallo','Awa','EMP-COM-01','Adresse fictive 1','+225 00 00 00 01','Commerciale',2),
(2,'Traoré','Ibrahim','EMP-COM-02','Adresse fictive 2','+225 00 00 00 02','Commercial',2),
(3,'Koné','Kadiatou','EMP-ACH-01','Adresse fictive 3','+225 00 00 00 03','Acheteuse',3),
(4,'Bamba','Salimata','EMP-MAG-01','Adresse fictive 4','+225 00 00 00 04','Magasinière',4),
(5,'Ouattara','Moussa','EMP-CPT-01','Adresse fictive 5','+225 00 00 00 05','Comptable',5),
(6,'Yao','Fanta','EMP-RH-01','Adresse fictive 6','+225 00 00 00 06','Responsable RH',6),
(7,'Kouamé','Brou','EMP-DIR-01','Adresse fictive 7','+225 00 00 00 07','Directeur',1);

INSERT INTO Client (client_id,nom,telephone) VALUES
(1,'Société Ébène (fictif)','+225 01 00 00 01'),
(2,'Cabinet Lagune (fictif)','+225 01 00 00 02'),
(3,'Atelier Baobab (fictif)','+225 01 00 00 03'),
(4,'École des Palmiers (fictif)','+225 01 00 00 04'),
(5,'Institut Nimba (fictif)','+225 01 00 00 05');

INSERT INTO Fournisseur (fournisseur_id,raison_sociale,contact,telephone) VALUES
(1,'TechImport Démo SARL','Contact fictif A','+225 02 00 00 01'),
(2,'BureauPro Démo','Contact fictif B','+225 02 00 00 02');

INSERT INTO Produit (produit_id,reference,designation,prix_unitaire,quantite_stock,seuil_alerte) VALUES
(1,'INFO-001','Ordinateur portable 14 pouces',400000,16,5),
(2,'INFO-002','Souris optique USB',10000,88,20),
(3,'INFO-003','Imprimante multifonction',95000,8,2),
(4,'BUR-001','Rame de papier A4',2500,91,15),
(5,'INFO-004','Clavier USB',8000,41,10),
(6,'INFO-005','Écran 24 pouces',90000,13,3),
(7,'INFO-006','Clé USB 64 Go',5000,75,10),
(8,'INFO-007','Projecteur portable (jamais vendu)',250000,4,1);

INSERT INTO Vente (vente_id,date_vente,client_id,employe_id) VALUES
(1001,'2026-12-01 09:10:00',1,1),(1002,'2026-12-02 10:25:00',2,2),
(1003,'2026-12-03 14:05:00',1,1),(1004,'2026-11-20 11:40:00',3,2),
(1005,'2026-12-04 08:55:00',4,2),(1006,'2026-11-30 16:20:00',1,1);

INSERT INTO LigneVente (vente_id,produit_id,quantite,prix_unitaire_vente) VALUES
(1001,1,2,400000),(1001,2,4,10000),(1001,5,2,8000),(1001,4,5,2500),
(1002,1,1,400000),(1002,2,4,10000),(1002,3,1,95000),
(1003,6,2,90000),(1003,5,4,8000),(1003,7,2,5000),
(1004,3,1,95000),(1004,4,3,2500),
(1005,1,1,400000),(1005,2,4,10000),(1005,5,3,8000),(1005,7,3,5000),
(1006,2,1,10000),(1006,4,1,2500);

INSERT INTO Facture (facture_id,vente_id,date_emission,montant_total) VALUES
(1001,1001,'2026-12-01 09:10:00',900500),(1002,1002,'2026-12-02 10:25:00',535000),
(1003,1003,'2026-12-03 14:05:00',222000),(1004,1004,'2026-11-20 11:40:00',102500),
(1005,1005,'2026-12-04 08:55:00',479000),(1006,1006,'2026-11-30 16:20:00',12500);

INSERT INTO Paiement (paiement_id,facture_id,date_paiement,montant) VALUES
(1,1001,'2026-12-01 09:30:00',900500),(2,1002,'2026-12-02 10:40:00',200000),
(3,1004,'2026-11-20 12:00:00',102500),(4,1006,'2026-11-30 16:30:00',5000),
(5,1005,'2026-12-04 09:05:00',50000);

INSERT INTO CommandeFournisseur (commande_id,fournisseur_id,employe_id,date_commande,statut) VALUES
(1,1,3,'2026-12-04 09:00:00','EN_COURS');
INSERT INTO LigneCommandeFournisseur (commande_id,produit_id,quantite_commandee,quantite_recue,prix_achat_unitaire) VALUES
(1,2,30,0,NULL),(1,4,20,0,NULL);
