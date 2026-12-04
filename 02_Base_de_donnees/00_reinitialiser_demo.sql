-- DÉTRUIT ET RECRÉE UNIQUEMENT la base d'essai africa_business.
-- Ne jamais lancer sur une base de production.
DROP DATABASE IF EXISTS africa_business;
SOURCE 00_schema.sql;
SOURCE 01_donnees_essai.sql;

