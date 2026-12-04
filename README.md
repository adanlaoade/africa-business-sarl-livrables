# AFRICA BUSINESS SARL — dispositif de gestion

AFRICA BUSINESS SARL vend du matériel informatique et des fournitures de bureau.  
Ce dépôt rassemble l’analyse, les modèles, une base MySQL et des simulations rejouables.  
Les données de démonstration sont toutes fictives ; aucun produit logiciel n’est développé.

## Arbre du dépôt

```text
README.md                         Guide de lecture et de rejouabilité
01_Rapport/                       Rapport final PDF et page de garde source
02_Base_de_donnees/               Schéma, données, requêtes, administration et preuves
03_Simulations/                   S1 à S4 et sorties réelles MySQL
04_Illustrations_mobile/          Six maquettes PNG/SVG et pictogrammes produits originaux
05_Kit_Lucidchart/                Sources SVG et guide d’import des neuf diagrammes
docs/CHARTE_GRAPHIQUE.md          Règles visuelles reprises de la page de garde
docs/DECISIONS.md                 Décisions de modélisation et propositions explicites
```

## Ordre de lecture (5 minutes)

1. Ouvrir `01_Rapport/Rapport_final.pdf` : la page de garde d’origine est sa première page.
2. Lire l’analyse fonctionnelle, puis la modélisation UML et les modèles MCD/MLD/MPD.
3. Consulter les dix requêtes et les simulations S1–S4, dont les sorties sont capturées dans `resultats/`.
4. Parcourir `04_Illustrations_mobile/` pour les maquettes ; ce sont des illustrations de perspective, sans code d’application.
5. Les diagrammes sont préparés dans `05_Kit_Lucidchart/`. Le document Lucidchart unique attend une connexion Lucidchart dans Codex ; aucun lien n’est inventé dans le rapport.

## Rejouer MySQL depuis zéro

Pré-requis : MySQL 8.0 ou plus récent, client `mysql`, `mysqldump` et un compte local d’administration. Ouvrir un terminal à la racine du dépôt. **La remise à zéro détruit uniquement la base `africa_business` indiquée dans le script ; ne pas la lancer sur une base de production.**

Dans PowerShell :

```powershell
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --execute="source 02_Base_de_donnees/00_reinitialiser_demo.sql"
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --execute="source 02_Base_de_donnees/02_operations_crud.sql"
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --execute="source 02_Base_de_donnees/03_requetes_gestion.sql"
```

La remise à zéro charge le schéma `00_schema.sql` et le jeu fictif `01_donnees_essai.sql`. Les résultats observés lors de l’exécution de ce dossier sont dans `02_Base_de_donnees/preuves/`.

### Rejouer chaque simulation indépendamment

Chaque scénario repart de la même base de référence. Lancer la remise à zéro avant chaque scénario, puis sa commande :

```powershell
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --execute="source 02_Base_de_donnees/00_reinitialiser_demo.sql"
mysql --protocol=tcp --host=127.0.0.1 --port=3306 --user=root --execute="source 03_Simulations/S1_vente_ordinateurs_souris.sql"
```

Remplacer le nom du fichier par `S2_cas_limites.sql`, `S3_reapprovisionnement.sql` ou `S4_etats_activite.sql` pour rejouer les autres simulations. S1 fixe à trois le nombre de souris pour la démonstration **[PROPOSITION]**.

### Comptes de base et sauvegarde

Après remise à zéro, un administrateur peut exécuter `02_Base_de_donnees/04_securite_comptes.sql`. MySQL génère un mot de passe aléatoire par service ; sa sortie doit être remise à chaque acteur via un canal sûr, puis ne doit pas être commitée. Le script de privilèges correspond au principe du moindre privilège. Voir `02_Base_de_donnees/05_sauvegarde_restauration.md` pour les commandes de sauvegarde complète et restauration dans une base de test.

## Accès aux diagrammes

Un document Lucidchart, une page par figure, était prévu. La connexion Lucidchart du connecteur Codex n’est pas active ; le document n’a donc pas encore de lien. Les neuf fichiers SVG importables et l’ordre des pages sont dans `05_Kit_Lucidchart/`. Le rapport ne contient qu’un seul emplacement réservé pour le futur lien Lucidchart.

## Illustrations

Les six écrans sont dans `04_Illustrations_mobile/` avec leurs fichiers SVG sources et PNG. Les pictogrammes ordinateur, souris, imprimante et papier sont dessinés spécialement pour ce dossier. `CREDITS.md` précise leur origine.

## Qui a fait quoi

- L’énoncé et la page de garde ont été fournis par l’utilisateur ; l’énoncé reste la source des exigences métier.
- Analyse, modèles, requêtes, scripts, données d’essai, illustrations et documentation ont été préparés pour ce livrable.
- Les noms, coordonnées, références, transactions et fournisseurs du jeu d’essai sont fictifs.

