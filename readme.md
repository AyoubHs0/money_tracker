# Money Tracker

## 1. Présentation du projet

Money Tracker est un projet de gestion des finances personnelles réalisé dans le cadre du Sprint 4 de la formation YouCode.

L'objectif est de concevoir une base de données permettant de gérer les revenus et les dépenses, de suivre les transactions et d'effectuer des analyses financières à l'aide du langage SQL.

## 2. Technologies utilisées

- MySQL
- SQL
- Docker
- phpMyAdmin

## 3. Structure du projet


database/
├── database.sql
├── data.sql
└── queries.sql


- `database.sql` : création de la base de données et des tables.
- `data.sql` : insertion, modification et suppression des données.
- `queries.sql` : requêtes SQL pour consulter et analyser les données.

## 4. Structure de la base de données

La base de données `money_tracker` contient deux tables principales.

### Table categories

Cette table permet de gérer les différentes catégories des transactions.

- `id` : identifiant unique de la catégorie.
- `name` : nom de la catégorie.
- `description` : description de la catégorie.

### Table transactions

Cette table permet d'enregistrer les opérations financières.

- `id` : identifiant unique de la transaction.
- `amount` : montant de la transaction.
- `description` : description de l'opération.
- `type` : type de transaction (income ou expense).
- `transaction_date` : date de la transaction.
- `category_id` : identifiant de la catégorie associée.

### Relation entre les tables

La relation entre les deux tables est de type One-to-Many (1:N).

Une catégorie peut être associée à plusieurs transactions, tandis qu'une transaction appartient à une seule catégorie.

## 5. Données insérées

Le fichier `data.sql` contient :

- 6 catégories.
- 30 transactions.
- Des revenus et des dépenses.
- Des transactions réparties entre octobre, novembre et décembre 2026.

Il contient également des exemples de modification avec UPDATE et de suppression avec DELETE.

## 6. Requêtes SQL réalisées

Le fichier `queries.sql` contient plusieurs types de requêtes :

### Sélection et filtrage
- SELECT
- WHERE
- LIKE

### Tri et limitation
- ORDER BY ASC
- ORDER BY DESC
- LIMIT

### Fonctions d'agrégation
- SUM()
- COUNT()
- AVG()
- MAX()
- MIN()

### Gestion des dates
- BETWEEN
- MONTH()

### Jointures
- INNER JOIN
- LEFT JOIN

### Regroupement et analyses
- GROUP BY
- Calcul du total des revenus par catégorie.
- Calcul du total des dépenses par catégorie.
- Calcul du solde actuel.
- Identification du mois ayant le montant total des dépenses le plus élevé.

## 7. Installation et exécution

### Prérequis

- Docker Desktop.
- MySQL 8.0 ou supérieur.
- Visual Studio Code.

### Étapes d'exécution

1. Démarrer Docker Desktop.
2. Ouvrir le terminal dans le dossier du projet.
3. Exécuter la commande suivante :


docker compose up -d --build


4. Ouvrir phpMyAdmin dans le navigateur :

http://localhost:8081

5. Exécuter les fichiers SQL dans l'ordre suivant :

- `database/database.sql`
- `database/data.sql`
- `database/queries.sql`

## 8. Objectifs pédagogiques

Ce projet permet de pratiquer les notions suivantes :

- Création d'une base de données relationnelle.
- Création des tables et des relations.
- Utilisation des clés primaires et étrangères.
- Manipulation des données avec INSERT, UPDATE et DELETE.
- Recherche et filtrage avec SELECT et WHERE.
- Utilisation des fonctions d'agrégation.
- Réalisation de jointures entre les tables.
- Analyse des données avec GROUP BY.

