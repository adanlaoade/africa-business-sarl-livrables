-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: africa_business
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `client_id` int unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(160) NOT NULL,
  `telephone` varchar(30) NOT NULL,
  PRIMARY KEY (`client_id`),
  KEY `ix_client_nom` (`nom`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (1,'Soci├®t├® ├ëb├¿ne (fictif)','+225 01 00 00 01'),(2,'Cabinet Lagune (fictif)','+225 01 00 00 02'),(3,'Atelier Baobab (fictif)','+225 01 00 00 03'),(4,'├ëcole des Palmiers (fictif)','+225 01 00 00 04'),(5,'Institut Nimba (fictif)','+225 01 00 00 05');
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commandefournisseur`
--

DROP TABLE IF EXISTS `commandefournisseur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commandefournisseur` (
  `commande_id` int unsigned NOT NULL AUTO_INCREMENT,
  `fournisseur_id` int unsigned NOT NULL,
  `employe_id` int unsigned NOT NULL,
  `date_commande` datetime NOT NULL,
  `statut` enum('EN_COURS','RECUE') NOT NULL DEFAULT 'EN_COURS',
  PRIMARY KEY (`commande_id`),
  KEY `ix_commande_date` (`date_commande`),
  KEY `fk_commande_fournisseur` (`fournisseur_id`),
  KEY `fk_commande_employe` (`employe_id`),
  CONSTRAINT `fk_commande_employe` FOREIGN KEY (`employe_id`) REFERENCES `employe` (`employe_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_commande_fournisseur` FOREIGN KEY (`fournisseur_id`) REFERENCES `fournisseur` (`fournisseur_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commandefournisseur`
--

LOCK TABLES `commandefournisseur` WRITE;
/*!40000 ALTER TABLE `commandefournisseur` DISABLE KEYS */;
/*!40000 ALTER TABLE `commandefournisseur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employe`
--

DROP TABLE IF EXISTS `employe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employe` (
  `employe_id` int unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(80) NOT NULL,
  `prenoms` varchar(120) NOT NULL,
  `identifiant` varchar(40) NOT NULL,
  `adresse` varchar(255) NOT NULL,
  `telephone` varchar(30) NOT NULL,
  `fonction` varchar(80) NOT NULL,
  `service_id` smallint unsigned NOT NULL,
  PRIMARY KEY (`employe_id`),
  UNIQUE KEY `uq_employe_identifiant` (`identifiant`),
  KEY `ix_employe_service` (`service_id`),
  CONSTRAINT `fk_employe_service` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employe`
--

LOCK TABLES `employe` WRITE;
/*!40000 ALTER TABLE `employe` DISABLE KEYS */;
INSERT INTO `employe` VALUES (1,'Diallo','Awa','EMP-COM-01','Adresse fictive 1','+225 00 00 00 01','Commerciale',2),(2,'Traor├®','Ibrahim','EMP-COM-02','Adresse fictive 2','+225 00 00 00 02','Commercial',2),(3,'Kon├®','Kadiatou','EMP-ACH-01','Adresse fictive 3','+225 00 00 00 03','Acheteuse',3),(4,'Bamba','Salimata','EMP-MAG-01','Adresse fictive 4','+225 00 00 00 04','Magasini├¿re',4),(5,'Ouattara','Moussa','EMP-CPT-01','Adresse fictive 5','+225 00 00 00 05','Comptable',5),(6,'Yao','Fanta','EMP-RH-01','Adresse fictive 6','+225 00 00 00 06','Responsable RH',6),(7,'Kouam├®','Brou','EMP-DIR-01','Adresse fictive 7','+225 00 00 00 07','Directeur',1);
/*!40000 ALTER TABLE `employe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facture`
--

DROP TABLE IF EXISTS `facture`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facture` (
  `facture_id` int unsigned NOT NULL AUTO_INCREMENT,
  `vente_id` int unsigned NOT NULL,
  `date_emission` datetime NOT NULL,
  `montant_total` decimal(14,2) NOT NULL,
  PRIMARY KEY (`facture_id`),
  UNIQUE KEY `uq_facture_vente` (`vente_id`),
  CONSTRAINT `fk_facture_vente` FOREIGN KEY (`vente_id`) REFERENCES `vente` (`vente_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_facture_montant` CHECK ((`montant_total` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=1007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facture`
--

LOCK TABLES `facture` WRITE;
/*!40000 ALTER TABLE `facture` DISABLE KEYS */;
INSERT INTO `facture` VALUES (1001,1001,'2026-12-01 09:10:00',900500.00),(1002,1002,'2026-12-02 10:25:00',535000.00),(1003,1003,'2026-12-03 14:05:00',222000.00),(1004,1004,'2026-11-20 11:40:00',102500.00),(1005,1005,'2026-12-04 08:55:00',479000.00),(1006,1006,'2026-11-30 16:20:00',12500.00);
/*!40000 ALTER TABLE `facture` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fournisseur`
--

DROP TABLE IF EXISTS `fournisseur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fournisseur` (
  `fournisseur_id` int unsigned NOT NULL AUTO_INCREMENT,
  `raison_sociale` varchar(160) NOT NULL,
  `contact` varchar(120) NOT NULL,
  `telephone` varchar(30) NOT NULL,
  PRIMARY KEY (`fournisseur_id`),
  KEY `ix_fournisseur_nom` (`raison_sociale`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fournisseur`
--

LOCK TABLES `fournisseur` WRITE;
/*!40000 ALTER TABLE `fournisseur` DISABLE KEYS */;
INSERT INTO `fournisseur` VALUES (1,'TechImport D├®mo SARL','Nadia (contact fictif)','+225 02 00 00 01'),(2,'BureauPro D├®mo','Yann (contact fictif)','+225 02 00 00 02');
/*!40000 ALTER TABLE `fournisseur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lignecommandefournisseur`
--

DROP TABLE IF EXISTS `lignecommandefournisseur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lignecommandefournisseur` (
  `commande_id` int unsigned NOT NULL,
  `produit_id` int unsigned NOT NULL,
  `quantite_commandee` int unsigned NOT NULL,
  `quantite_recue` int unsigned NOT NULL DEFAULT '0',
  `prix_achat_unitaire` decimal(14,2) DEFAULT NULL,
  PRIMARY KEY (`commande_id`,`produit_id`),
  KEY `ix_ligne_commande_produit` (`produit_id`),
  CONSTRAINT `fk_ligne_commande_commande` FOREIGN KEY (`commande_id`) REFERENCES `commandefournisseur` (`commande_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ligne_commande_produit` FOREIGN KEY (`produit_id`) REFERENCES `produit` (`produit_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_commande_quantites` CHECK (((`quantite_commandee` > 0) and (`quantite_recue` <= `quantite_commandee`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lignecommandefournisseur`
--

LOCK TABLES `lignecommandefournisseur` WRITE;
/*!40000 ALTER TABLE `lignecommandefournisseur` DISABLE KEYS */;
/*!40000 ALTER TABLE `lignecommandefournisseur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lignevente`
--

DROP TABLE IF EXISTS `lignevente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lignevente` (
  `vente_id` int unsigned NOT NULL,
  `produit_id` int unsigned NOT NULL,
  `quantite` int unsigned NOT NULL,
  `prix_unitaire_vente` decimal(14,2) NOT NULL,
  PRIMARY KEY (`vente_id`,`produit_id`),
  KEY `ix_ligne_vente_produit` (`produit_id`),
  CONSTRAINT `fk_ligne_vente_produit` FOREIGN KEY (`produit_id`) REFERENCES `produit` (`produit_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ligne_vente_vente` FOREIGN KEY (`vente_id`) REFERENCES `vente` (`vente_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_ligne_vente_prix` CHECK ((`prix_unitaire_vente` >= 0)),
  CONSTRAINT `ck_ligne_vente_quantite` CHECK ((`quantite` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lignevente`
--

LOCK TABLES `lignevente` WRITE;
/*!40000 ALTER TABLE `lignevente` DISABLE KEYS */;
INSERT INTO `lignevente` VALUES (1001,1,2,400000.00),(1001,2,4,10000.00),(1001,4,5,2500.00),(1001,5,2,8000.00),(1002,1,1,400000.00),(1002,2,4,10000.00),(1002,3,1,95000.00),(1003,5,4,8000.00),(1003,6,2,90000.00),(1003,7,2,5000.00),(1004,3,1,95000.00),(1004,4,3,2500.00),(1005,1,1,400000.00),(1005,2,4,10000.00),(1005,5,3,8000.00),(1005,7,3,5000.00),(1006,2,1,10000.00),(1006,4,1,2500.00);
/*!40000 ALTER TABLE `lignevente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paiement`
--

DROP TABLE IF EXISTS `paiement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paiement` (
  `paiement_id` int unsigned NOT NULL AUTO_INCREMENT,
  `facture_id` int unsigned NOT NULL,
  `date_paiement` datetime NOT NULL,
  `montant` decimal(14,2) NOT NULL,
  PRIMARY KEY (`paiement_id`),
  KEY `ix_paiement_facture_date` (`facture_id`,`date_paiement`),
  CONSTRAINT `fk_paiement_facture` FOREIGN KEY (`facture_id`) REFERENCES `facture` (`facture_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_paiement_montant` CHECK ((`montant` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paiement`
--

LOCK TABLES `paiement` WRITE;
/*!40000 ALTER TABLE `paiement` DISABLE KEYS */;
INSERT INTO `paiement` VALUES (1,1001,'2026-12-01 09:30:00',900500.00),(2,1002,'2026-12-02 10:40:00',200000.00),(3,1004,'2026-11-20 12:00:00',102500.00),(4,1006,'2026-11-30 16:30:00',5000.00),(5,1005,'2026-12-04 09:05:00',50000.00);
/*!40000 ALTER TABLE `paiement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produit`
--

DROP TABLE IF EXISTS `produit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produit` (
  `produit_id` int unsigned NOT NULL AUTO_INCREMENT,
  `reference` varchar(40) NOT NULL,
  `designation` varchar(160) NOT NULL,
  `prix_unitaire` decimal(14,2) NOT NULL,
  `quantite_stock` int unsigned NOT NULL DEFAULT '0',
  `seuil_alerte` int unsigned DEFAULT NULL,
  PRIMARY KEY (`produit_id`),
  UNIQUE KEY `uq_produit_reference` (`reference`),
  KEY `ix_produit_designation` (`designation`),
  CONSTRAINT `ck_produit_prix` CHECK ((`prix_unitaire` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produit`
--

LOCK TABLES `produit` WRITE;
/*!40000 ALTER TABLE `produit` DISABLE KEYS */;
INSERT INTO `produit` VALUES (1,'INFO-001','Ordinateur portable 14 pouces',400000.00,16,5),(2,'INFO-002','Souris optique USB',10000.00,88,20),(3,'INFO-003','Imprimante multifonction',95000.00,8,2),(4,'BUR-001','Rame de papier A4',2500.00,91,15),(5,'INFO-004','Clavier USB',8000.00,41,10),(6,'INFO-005','├ëcran 24 pouces',90000.00,13,3),(7,'INFO-006','Cl├® USB 64 Go',5000.00,75,10),(8,'INFO-007','Projecteur portable ÔÇö jamais vendu',250000.00,4,1);
/*!40000 ALTER TABLE `produit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `service_id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(80) NOT NULL,
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `uq_service_nom` (`nom`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (3,'Achats'),(2,'Commercial'),(5,'Comptabilit├®'),(1,'Direction G├®n├®rale'),(4,'Magasin'),(6,'Ressources humaines (RH)');
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_facturestatut`
--

DROP TABLE IF EXISTS `v_facturestatut`;
/*!50001 DROP VIEW IF EXISTS `v_facturestatut`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_facturestatut` AS SELECT 
 1 AS `facture_id`,
 1 AS `vente_id`,
 1 AS `date_emission`,
 1 AS `montant_total`,
 1 AS `montant_regle`,
 1 AS `solde`,
 1 AS `statut`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vente`
--

DROP TABLE IF EXISTS `vente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vente` (
  `vente_id` int unsigned NOT NULL AUTO_INCREMENT,
  `date_vente` datetime NOT NULL,
  `client_id` int unsigned NOT NULL,
  `employe_id` int unsigned NOT NULL,
  PRIMARY KEY (`vente_id`),
  KEY `ix_vente_date` (`date_vente`),
  KEY `ix_vente_client` (`client_id`),
  KEY `ix_vente_employe` (`employe_id`),
  CONSTRAINT `fk_vente_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_vente_employe` FOREIGN KEY (`employe_id`) REFERENCES `employe` (`employe_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vente`
--

LOCK TABLES `vente` WRITE;
/*!40000 ALTER TABLE `vente` DISABLE KEYS */;
INSERT INTO `vente` VALUES (1001,'2026-12-01 09:10:00',1,1),(1002,'2026-12-02 10:25:00',2,2),(1003,'2026-12-03 14:05:00',1,1),(1004,'2026-11-20 11:40:00',3,2),(1005,'2026-12-04 08:55:00',4,2),(1006,'2026-11-30 16:20:00',1,1);
/*!40000 ALTER TABLE `vente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'africa_business'
--

--
-- Dumping routines for database 'africa_business'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_enregistrer_paiement` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_enregistrer_paiement`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_enregistrer_vente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_enregistrer_vente`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_receptionner_commande` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_receptionner_commande`(IN p_commande_id INT UNSIGNED)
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_facturestatut`
--

/*!50001 DROP VIEW IF EXISTS `v_facturestatut`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_facturestatut` AS select `x`.`facture_id` AS `facture_id`,`x`.`vente_id` AS `vente_id`,`x`.`date_emission` AS `date_emission`,`x`.`montant_total` AS `montant_total`,`x`.`montant_regle` AS `montant_regle`,greatest((`x`.`montant_total` - `x`.`montant_regle`),0) AS `solde`,(case when (`x`.`montant_regle` = 0) then 'IMPAYEE' when (`x`.`montant_regle` < `x`.`montant_total`) then 'PARTIELLEMENT PAYEE' else 'PAYEE' end) AS `statut` from (select `f`.`facture_id` AS `facture_id`,`f`.`vente_id` AS `vente_id`,`f`.`date_emission` AS `date_emission`,`f`.`montant_total` AS `montant_total`,coalesce(sum(`p`.`montant`),0) AS `montant_regle` from (`facture` `f` left join `paiement` `p` on((`p`.`facture_id` = `f`.`facture_id`))) group by `f`.`facture_id`,`f`.`vente_id`,`f`.`date_emission`,`f`.`montant_total`) `x` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 14:50:37
