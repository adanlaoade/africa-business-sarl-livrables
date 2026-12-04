-- AFRICA BUSINESS SARL — MySQL 8.0+
-- Schéma relationnel normalisé. La base démo se crée via 00_reinitialiser_demo.sql.
CREATE DATABASE IF NOT EXISTS africa_business
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE africa_business;

CREATE TABLE IF NOT EXISTS Service (
  service_id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  nom VARCHAR(80) NOT NULL,
  PRIMARY KEY (service_id),
  UNIQUE KEY uq_service_nom (nom)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Employe (
  employe_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nom VARCHAR(80) NOT NULL,
  prenoms VARCHAR(120) NOT NULL,
  identifiant VARCHAR(40) NOT NULL,
  adresse VARCHAR(255) NOT NULL,
  telephone VARCHAR(30) NOT NULL,
  fonction VARCHAR(80) NOT NULL,
  service_id SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (employe_id),
  UNIQUE KEY uq_employe_identifiant (identifiant),
  KEY ix_employe_service (service_id),
  CONSTRAINT fk_employe_service FOREIGN KEY (service_id)
    REFERENCES Service (service_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Client (
  client_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nom VARCHAR(160) NOT NULL,
  telephone VARCHAR(30) NOT NULL,
  PRIMARY KEY (client_id),
  KEY ix_client_nom (nom)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Fournisseur (
  fournisseur_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  raison_sociale VARCHAR(160) NOT NULL,
  contact VARCHAR(120) NOT NULL,
  telephone VARCHAR(30) NOT NULL,
  PRIMARY KEY (fournisseur_id),
  KEY ix_fournisseur_nom (raison_sociale)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Produit (
  produit_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  reference VARCHAR(40) NOT NULL,
  designation VARCHAR(160) NOT NULL,
  prix_unitaire DECIMAL(14,2) NOT NULL,
  quantite_stock INT UNSIGNED NOT NULL DEFAULT 0,
  seuil_alerte INT UNSIGNED NULL,
  PRIMARY KEY (produit_id),
  UNIQUE KEY uq_produit_reference (reference),
  KEY ix_produit_designation (designation),
  CONSTRAINT ck_produit_prix CHECK (prix_unitaire >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Vente (
  vente_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  date_vente DATETIME NOT NULL,
  client_id INT UNSIGNED NOT NULL,
  employe_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (vente_id),
  KEY ix_vente_date (date_vente),
  KEY ix_vente_client (client_id),
  KEY ix_vente_employe (employe_id),
  CONSTRAINT fk_vente_client FOREIGN KEY (client_id)
    REFERENCES Client (client_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_vente_employe FOREIGN KEY (employe_id)
    REFERENCES Employe (employe_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS LigneVente (
  vente_id INT UNSIGNED NOT NULL,
  produit_id INT UNSIGNED NOT NULL,
  quantite INT UNSIGNED NOT NULL,
  prix_unitaire_vente DECIMAL(14,2) NOT NULL,
  PRIMARY KEY (vente_id, produit_id),
  KEY ix_ligne_vente_produit (produit_id),
  CONSTRAINT ck_ligne_vente_quantite CHECK (quantite > 0),
  CONSTRAINT ck_ligne_vente_prix CHECK (prix_unitaire_vente >= 0),
  CONSTRAINT fk_ligne_vente_vente FOREIGN KEY (vente_id)
    REFERENCES Vente (vente_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_ligne_vente_produit FOREIGN KEY (produit_id)
    REFERENCES Produit (produit_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Facture (
  facture_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  vente_id INT UNSIGNED NOT NULL,
  date_emission DATETIME NOT NULL,
  montant_total DECIMAL(14,2) NOT NULL,
  PRIMARY KEY (facture_id),
  UNIQUE KEY uq_facture_vente (vente_id),
  CONSTRAINT ck_facture_montant CHECK (montant_total >= 0),
  CONSTRAINT fk_facture_vente FOREIGN KEY (vente_id)
    REFERENCES Vente (vente_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Paiement (
  paiement_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  facture_id INT UNSIGNED NOT NULL,
  date_paiement DATETIME NOT NULL,
  montant DECIMAL(14,2) NOT NULL,
  PRIMARY KEY (paiement_id),
  KEY ix_paiement_facture_date (facture_id, date_paiement),
  CONSTRAINT ck_paiement_montant CHECK (montant > 0),
  CONSTRAINT fk_paiement_facture FOREIGN KEY (facture_id)
    REFERENCES Facture (facture_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS CommandeFournisseur (
  commande_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  fournisseur_id INT UNSIGNED NOT NULL,
  employe_id INT UNSIGNED NOT NULL,
  date_commande DATETIME NOT NULL,
  statut ENUM('EN_COURS','RECUE') NOT NULL DEFAULT 'EN_COURS',
  PRIMARY KEY (commande_id),
  KEY ix_commande_date (date_commande),
  CONSTRAINT fk_commande_fournisseur FOREIGN KEY (fournisseur_id)
    REFERENCES Fournisseur (fournisseur_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_commande_employe FOREIGN KEY (employe_id)
    REFERENCES Employe (employe_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS LigneCommandeFournisseur (
  commande_id INT UNSIGNED NOT NULL,
  produit_id INT UNSIGNED NOT NULL,
  quantite_commandee INT UNSIGNED NOT NULL,
  quantite_recue INT UNSIGNED NOT NULL DEFAULT 0,
  prix_achat_unitaire DECIMAL(14,2) NULL,
  PRIMARY KEY (commande_id, produit_id),
  KEY ix_ligne_commande_produit (produit_id),
  CONSTRAINT ck_commande_quantites CHECK (
    quantite_commandee > 0 AND quantite_recue <= quantite_commandee
  ),
  CONSTRAINT fk_ligne_commande_commande FOREIGN KEY (commande_id)
    REFERENCES CommandeFournisseur (commande_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_ligne_commande_produit FOREIGN KEY (produit_id)
    REFERENCES Produit (produit_id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE OR REPLACE VIEW V_FactureStatut AS
SELECT x.facture_id, x.vente_id, x.date_emission, x.montant_total,
       x.montant_regle,
       GREATEST(x.montant_total - x.montant_regle, 0) AS solde,
       CASE
         WHEN x.montant_regle = 0 THEN 'IMPAYEE'
         WHEN x.montant_regle < x.montant_total THEN 'PARTIELLEMENT PAYEE'
         ELSE 'PAYEE'
       END AS statut
FROM (
  SELECT f.facture_id, f.vente_id, f.date_emission, f.montant_total,
         COALESCE(SUM(p.montant), 0) AS montant_regle
  FROM Facture f LEFT JOIN Paiement p ON p.facture_id = f.facture_id
  GROUP BY f.facture_id, f.vente_id, f.date_emission, f.montant_total
) AS x;

DELIMITER $$
CREATE PROCEDURE sp_enregistrer_vente(
  IN p_client_id INT UNSIGNED,
  IN p_employe_id INT UNSIGNED,
  IN p_date_vente DATETIME,
  IN p_lignes JSON
)
BEGIN
  DECLARE v_vente_id INT UNSIGNED;
  DECLARE v_total DECIMAL(14,2);
  DECLARE v_nb_lignes INT UNSIGNED DEFAULT 0;
  DECLARE v_nb_modifie INT UNSIGNED DEFAULT 0;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    DROP TEMPORARY TABLE IF EXISTS tmp_lignes_vente;
    RESIGNAL;
  END;

  IF p_lignes IS NULL OR JSON_TYPE(p_lignes) <> 'ARRAY' OR JSON_LENGTH(p_lignes) = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La vente doit contenir au moins une ligne.';
  END IF;
  START TRANSACTION;
  DROP TEMPORARY TABLE IF EXISTS tmp_lignes_vente;
  CREATE TEMPORARY TABLE tmp_lignes_vente (
    produit_id INT UNSIGNED NOT NULL,
    quantite INT NOT NULL
  ) ENGINE=MEMORY;
  INSERT INTO tmp_lignes_vente (produit_id, quantite)
  SELECT j.produit_id, SUM(j.quantite)
  FROM JSON_TABLE(p_lignes, '$[*]' COLUMNS (
    produit_id INT PATH '$.produit_id' ERROR ON EMPTY ERROR ON ERROR,
    quantite INT PATH '$.quantite' ERROR ON EMPTY ERROR ON ERROR
  )) AS j
  GROUP BY j.produit_id;
  SELECT COUNT(*) INTO v_nb_lignes FROM tmp_lignes_vente;
  IF v_nb_lignes = 0 OR EXISTS (SELECT 1 FROM tmp_lignes_vente WHERE quantite <= 0) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Les quantites doivent etre strictement positives.';
  END IF;
  IF EXISTS (
    SELECT 1 FROM tmp_lignes_vente t LEFT JOIN Produit p ON p.produit_id = t.produit_id
    WHERE p.produit_id IS NULL
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Un produit demande est introuvable.';
  END IF;
  UPDATE Produit p JOIN tmp_lignes_vente t ON t.produit_id = p.produit_id
  SET p.quantite_stock = p.quantite_stock - t.quantite
  WHERE p.quantite_stock >= t.quantite;
  SET v_nb_modifie = ROW_COUNT();
  IF v_nb_modifie <> v_nb_lignes THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuffisant : vente annulee, aucun changement conserve.';
  END IF;
  INSERT INTO Vente (date_vente, client_id, employe_id)
  VALUES (p_date_vente, p_client_id, p_employe_id);
  SET v_vente_id = LAST_INSERT_ID();
  INSERT INTO LigneVente (vente_id, produit_id, quantite, prix_unitaire_vente)
  SELECT v_vente_id, p.produit_id, t.quantite, p.prix_unitaire
  FROM tmp_lignes_vente t JOIN Produit p ON p.produit_id = t.produit_id;
  SELECT SUM(l.quantite * l.prix_unitaire_vente) INTO v_total
  FROM LigneVente l WHERE l.vente_id = v_vente_id;
  INSERT INTO Facture (vente_id, date_emission, montant_total)
  VALUES (v_vente_id, p_date_vente, v_total);
  COMMIT;
  DROP TEMPORARY TABLE IF EXISTS tmp_lignes_vente;
  SELECT v_vente_id AS vente_id, LAST_INSERT_ID() AS facture_id, v_total AS montant_total;
END$$

CREATE PROCEDURE sp_enregistrer_paiement(
  IN p_facture_id INT UNSIGNED,
  IN p_montant DECIMAL(14,2),
  IN p_date_paiement DATETIME
)
BEGIN
  DECLARE v_total DECIMAL(14,2) DEFAULT NULL;
  DECLARE v_regle DECIMAL(14,2) DEFAULT 0;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT montant_total INTO v_total FROM Facture
    WHERE facture_id = p_facture_id FOR UPDATE;
  IF v_total IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Facture introuvable.';
  END IF;
  IF p_montant IS NULL OR p_montant <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le paiement doit etre strictement positif.';
  END IF;
  SELECT COALESCE(SUM(montant), 0) INTO v_regle FROM Paiement
    WHERE facture_id = p_facture_id;
  IF p_montant > v_total - v_regle THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Paiement superieur au solde : operation refusee.';
  END IF;
  INSERT INTO Paiement (facture_id, date_paiement, montant)
  VALUES (p_facture_id, p_date_paiement, p_montant);
  COMMIT;
  SELECT facture_id, montant_total, montant_regle, solde, statut
  FROM V_FactureStatut WHERE facture_id = p_facture_id;
END$$

CREATE PROCEDURE sp_receptionner_commande(IN p_commande_id INT UNSIGNED)
BEGIN
  DECLARE v_commande INT UNSIGNED DEFAULT NULL;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT commande_id INTO v_commande FROM CommandeFournisseur
    WHERE commande_id = p_commande_id AND statut = 'EN_COURS' FOR UPDATE;
  IF v_commande IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Commande introuvable ou deja recue.';
  END IF;
  UPDATE Produit p
  JOIN LigneCommandeFournisseur l ON l.produit_id = p.produit_id
  SET p.quantite_stock = p.quantite_stock + (l.quantite_commandee - l.quantite_recue)
  WHERE l.commande_id = p_commande_id;
  UPDATE LigneCommandeFournisseur
  SET quantite_recue = quantite_commandee
  WHERE commande_id = p_commande_id;
  UPDATE CommandeFournisseur SET statut = 'RECUE'
  WHERE commande_id = p_commande_id;
  COMMIT;
  SELECT commande_id, statut FROM CommandeFournisseur WHERE commande_id = p_commande_id;
END$$
DELIMITER ;

