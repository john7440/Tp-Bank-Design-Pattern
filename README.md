# Tp-Bank-Design-Pattern

Application Java en mode console pour la gestion d'opérations bancaires, implémentant plusieurs design patterns et une architecture en couches

## Table des Matières
- [Aperçu](#aperçu)
- [Fonctionnalités](#fonctionnalités)
- [Architecture](#architecture)
- [Design Patterns](#design-patterns)
- [Technologies](#technologies)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Configuration de la Base de Données](#configuration-de-la-base-de-données)
- [Configuration](#configuration)
- [Utilisation](#utilisation)
- [Diagrammes UML](#diagrammes-uml)

## Aperçu

TP Bank est un système bancaire de base en Java. L'application gère les clients, les comptes (Courant et Épargne), et les opérations bancaires (dépôts et retraits) tout en appliquant des règles métier strictes telles que la validation du solde et les limites de découvert

## Fonctionnalités

### Gestion des Clients
- Affichage de tous les clients avec leurs informations
- Consultation des détails d'un client (nom, email, téléphone)

### Gestion des Comptes
- Support de plusieurs types de comptes :
  - **Compte Courant** : Avec découvert
  - **Compte Épargne** : Avec calcul du taux d'intérêt
- Affichage de tous les comptes d'un client spécifique
- Consultation du solde d'un compte en temps réel

### Opérations Bancaires
- **Dépôt d'argent** : Ajout de fonds sur n'importe quel compte
- **Retrait d'argent** : Retrait de fonds avec validation
  - Vérification du solde pour les comptes épargne
  - Support du découvert pour les comptes courants
- **Historique des transactions** : Journal complet des opérations avec horodatage
- Enregistrement automatique de toutes les opérations en base de données

### Règles Metier Appliquées
- Montants positifs uniquement
- Vérification de l'existence du compte
- Détection de solde insuffisant
- Applicatio de la limite de decouvert pour les comptes courants
- Toutes les opérations enregistrées dans l'historique
- Mise à jour du solde en temps réel

## Architecture

L'application suit une **architecture multi-couches** :
- Interface Console (Couche View): pour gérer les interactions utilisateur
- Logique metier (couche Service): les règles metier
- Accès aux Données (Couche Dao): les opérations de base de données
- Base de Données (MySQL): pour la persistance des données

### Responsabilités par Couche

**Couche View**
- Gestion des interactions utilisateur
- Navigation dans les menus
- Formatage de l'affichage
- Validation de saisies

**Couche Service**
- Implementation de la logique métier
- Gestion des transactions
- Application des règles métier
- Gestion des exceptions

**Couche DAO**
- Construction des requêtes SQL avec un Pattern Builder
- Opérations sur la base de données
- Mapping ResultSet vers objets
- Gestion de la connexion avec Singleton

**Couche Model**
- Les entités
- Structures de données
- Relations entre les entités

## Design Patterns

Ce projet implémente **5 design patterns** :

### 1. Pattern Singleton
**Classe** : `DatabaseConnection`
- **Objectif** : garantir une instance unique de connexion à la BDD
- **Avantage** : éviter la surcharge de connexions et le gaspillage de ressources
```java
DatabaseConnection.getInstance().getConnection();
```
### 2. Pattern Factory
**Classe** : `AccountFactory`
- **Objectif** : centralise la logique de création des comptes
- **Avantage** : facilite l'ajout de nouveaux types de comptes (Pro, étudiant,...)

### 3. Pattern DAO
**Classes** : `ClientDao`, `AccountDao`, `OperationDao`
- **Objectif** : separer l'accès aux données de la logique métier
- **Avantage** : la techno de la bdd peut être changée sans affecter le code métier

### 4. Pattern Builder
**Classe** : `QueryBuilder`
- **Objectif** : construire des requêtes SQL facilement lisiblent
- **Avantage** : code lisible et moins sujet aux erreurs

### 5. Pattern Helper/Utility
**Classes** : `MapResultSetHelper`, `InputHelper`
- **Objectif** : centraliser les operations communes
- **Avantage** : le code peut etre réutilisé 

## Technologies

- **Langage** : Java 21
- **Outil de Build** : Maven
- **Base de Données** : MySQL 8.x ou MariaDB 10.x
- **JDBC** : MySQL Connector/J 8.x
- **Contrôle de Version** : Git

## Prérequis

- JDK 21
- Maven 3.6+
- MySQL 8.x ou MariaDB 10.x
- Git

## Installation

### 1. Cloner le dépôt

```bash
git clone https://github.com/john7440/Tp-Bank-Design-Pattern.git
cd Tp-Bank-Design-Pattern
```
### 2. Build avec Maven

```bash
mvn clean install
```
### 3. Ouvrir dans IntelliJ IDEA

1. File → Open → sélectionner le dossier du projet
2. Attendre que Maven télécharge les dependances
3. Intellij configerera automatiquement le projet

## Configuration de la Base de Données

Importer [`docs/sql/tpbank_database.sql`](docs/sql/tpbank_database.sql) avec un compte habilité à créer la base et ses tables, par exemple depuis Bash :

```bash
mysql -u administrateur_local -p < docs/sql/tpbank_database.sql
```

Remplacer `administrateur_local` par son compte d’administration et, avec MariaDB, utiliser la commande `mariadb`. Le script crée `tpbank` et les tables manquantes, sans supprimer ni modifier les tables existantes. Il ne crée ni compte MySQL ni données de démonstration. Ce n’est pas une migration d’une base existante.

Configurer séparément un compte applicatif avec les droits nécessaires sur `tpbank` : lecture de `clients`, `accounts` et `operations`, mise à jour de `accounts` et insertion dans `operations`. Pour essayer les menus, préparer des clients et comptes fictifs dans une base de développement.

## Configuration

Renseigner ces variables dans l’environnement qui lance Java, par exemple dans la configuration d’exécution d’IntelliJ :

| Variable | Valeur |
| --- | --- |
| `TPBANK_DB_URL` | URL JDBC, par exemple `jdbc:mysql://localhost:3306/tpbank`, sans identifiants dans l’URL |
| `TPBANK_DB_USER` | Nom du compte applicatif |
| `TPBANK_DB_PASSWORD` | Mot de passe du compte applicatif, défini localement |

L’application refuse de démarrer si une valeur est absente ou vide. Ne pas mettre les identifiants dans le code ou les commiter. Si les anciens identifiants d’exemple ont déjà été utilisés, les remplacer dans la base avant de réutiliser ce compte.

MySQL Connector/J 8.3.0 est déjà déclaré dans `pom.xml`.

## Utilisation

### Lancer l'application depuis Intellij 

1. Naviguer vers `ConsoleApp.java` dans src/main/java
2. Clic droit sur le fichier
3. Sélectionner **Run 'ConsoleApp.main()'**

## Diagrammes UML

### Diagramme de Classes

Le diagramme de classes complet est disponible dans le dossier `docs/` :
- **Source PlantUML** : `ClassDiagram.puml`
- **Image PNG** : `TP_Bank_v3.png`

#### Relations Clés

**Couche Model :**
- Client 1 ─ * Account
- Account 1 ─ * Operation
- CurrentAccount ─|> Account
- SavingsAccount ─|> Account

**Design Patterns :**
- DatabaseConection (Singleton)
- AccountFactory (Factory)
- QueryBuilder (Builder)
- Tous les DAOs (Pattern DAO)

**Couches de l'Architzcture :**
- ConsoleApp → MenuView → Views
- Views → Services
- Services → DAOs
- DAOs → DatabaseConnection

## Licence

Ce projet est à but éducatif dans le cadre d'une formation sur les design patterns et l'architecture logicielle
