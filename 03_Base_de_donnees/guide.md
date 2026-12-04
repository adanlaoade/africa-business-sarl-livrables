# XAMPP et phpMyAdmin

1. Démarrer **Apache** et **MySQL** dans XAMPP.
2. Ouvrir `http://localhost/phpmyadmin`.
3. Choisir l’onglet **Importer**, sélectionner `africa_business.sql`, puis lancer l’import.
4. Ouvrir `requetes_gestion.sql` et exécuter les requêtes dans l’onglet **SQL**.
5. Les commandes de `operations_CRUD.sql` illustrent l’ajout, la consultation, la modification et la suppression d’un client fictif.

## Sauvegarde et restauration

Dans phpMyAdmin, sélectionner `africa_business`, choisir **Exporter** puis le format SQL pour créer une sauvegarde. Pour restaurer, créer une base vide de test, la sélectionner, choisir **Importer** et charger le fichier exporté. Vérifier ensuite les tables et les données.

## Comptes par service

Un exemple de création et de droits est fourni dans `administration.sql`. Remplacer chaque mot de passe fictif avant exécution ; ne jamais publier un mot de passe réel dans ce dépôt. Les droits sont séparés par service et évitent les suppressions directes.

Les prix, coordonnées et opérations du jeu d’essai sont fictifs. La devise et la TVA restent à déterminer par l’entreprise.

