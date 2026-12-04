# Sauvegarde complète et restauration de contrôle

La sauvegarde contient les tables, données fictives, vues, procédures et déclencheurs. Les comptes MySQL et leurs mots de passe sont des objets serveur séparés ; le script de sécurité doit donc être conservé et réappliqué selon la politique locale, sans inclure les secrets dans le dump.

Depuis la racine du dépôt, avec un compte administrateur MySQL :

```powershell
mysqldump --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --single-transaction --routines --triggers --events --no-tablespaces --set-gtid-purged=OFF --result-file=02_Base_de_donnees/backup_complet_demo.sql africa_business
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --execute="DROP DATABASE IF EXISTS africa_business_test; CREATE DATABASE africa_business_test CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;"
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --database=africa_business_test --execute="source 02_Base_de_donnees/backup_complet_demo.sql"
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --database=africa_business_test --execute="SHOW TABLES; SELECT COUNT(*) AS produits FROM Produit; SELECT COUNT(*) AS factures FROM Facture; SELECT COUNT(*) AS paiements FROM Paiement;"
```

Sortie réellement observée pour ce dossier : 11 tables métier, 8 produits, 6 factures, 5 paiements, 3 procédures et 4 factures impayées ou partiellement payées dans `preuves/restauration_sortie.txt`. Le fichier `backup_complet_demo.sql` est un dump d’essai généré à partir de MySQL 8.4.3, et non une base de production.

