<div align="center">

# 💊 GSB — Génération d'Ordonnances

**Application de bureau permettant à un médecin de gérer ses patients et de rédiger des ordonnances.**

![.NET](https://img.shields.io/badge/.NET-8.0-512BD4?logo=dotnet&logoColor=white)
![C#](https://img.shields.io/badge/C%23-WinForms-239120?logo=csharp&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![BTS SIO](https://img.shields.io/badge/BTS%20SIO-SLAM-orange)

<img src="Documentation/captures/03-page-medecin.png" alt="Page d'accueil du médecin" width="600">

</div>

---

## 📑 Sommaire

- [Présentation](#-présentation)
- [Technologies](#-technologies)
- [Architecture](#-architecture)
- [Installation](#-installation)
- [Fonctionnalités](#-fonctionnalités)
- [Base de données](#-base-de-données)
- [Sécurité](#-sécurité)
- [Évolutions prévues](#-évolutions-prévues)
- [Auteur](#-auteur)

---

## 🩺 Présentation

Projet réalisé dans le cadre du **BTS SIO option SLAM**, pour le contexte du laboratoire **Galaxy Swiss Bourdin (GSB)**.

L'application permet à un médecin de :

- se connecter avec son numéro **RPPS** et son mot de passe ;
- consulter, rechercher, créer et modifier des **patients** ;
- afficher la **fiche détaillée** d'un patient (âge, poids, taille, pathologies, allergies) ;
- préparer une **ordonnance** en choisissant des médicaments, une posologie et une durée.

---

## 🛠 Technologies

| Domaine | Outil |
|---|---|
| Langage | C# |
| Framework | .NET 8 — Windows Forms |
| Base de données | MySQL 8.0 |
| Accès aux données | MySql.Data (requêtes paramétrées) |
| Conteneurisation | Docker Compose (MySQL + phpMyAdmin) |
| IDE | Visual Studio 2022 |

---

## 🏗 Architecture

Le projet suit une organisation de type **MVC** :

```
Project Ordonnances/
├── WinFormsApp1/
│   ├── Views/          → Formulaires Windows Forms (interface)
│   ├── Controlleurs/   → Logique métier et requêtes SQL
│   ├── Models/         → Classes métier (Person, Medecin, Patient, Medicament, Molecule…)
│   ├── DataAccess/     → DbConnexion : connexion à MySQL
│   └── Program.cs      → Point d'entrée
├── gsb-bdd/
│   ├── docker-compose.yml
│   └── gsb_ordonnances.sql   → Script de création + jeu de données
└── Documentation/
    └── captures/       → Captures d'écran
```

```mermaid
flowchart LR
    V[Views<br/>Formulaires] -->|événements| C[Controlleurs]
    C -->|objets métier| M[Models]
    C -->|requêtes SQL| D[DataAccess<br/>DbConnexion]
    D --> DB[(MySQL<br/>gsb_ordonnances)]
```

Les classes `Medecin` et `Patient` héritent de la classe `Person`, qui fournit les attributs communs (nom, prénom, date de naissance) et la méthode `CalculerAge()`.

---

## 🚀 Installation

### Prérequis

- Windows 10/11
- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- Visual Studio 2022 (recommandé)

### 1. Lancer la base de données

```bash
cd gsb-bdd
docker compose up -d
```

| Service | Adresse |
|---|---|
| MySQL | `localhost:3306` |
| phpMyAdmin | http://localhost:8080 |

La base `gsb_ordonnances` est créée et remplie automatiquement au premier démarrage.

### 2. Lancer l'application

Ouvrir `WinFormsApp1/App Génération Ordonnances.slnx` dans Visual Studio puis lancer (**F5**), ou en ligne de commande :

```bash
cd WinFormsApp1
dotnet run
```

---

## ✨ Fonctionnalités

### 1. Connexion

<img src="Documentation/captures/01-connexion.png" alt="Connexion" width="450">

Le médecin saisit son **numéro RPPS** (11 chiffres) et son **mot de passe**. Le mot de passe est comparé à son empreinte **SHA-256** stockée en base. Si l'identification réussit, la page d'accueil du médecin s'ouvre.

### 2. Inscription

<img src="Documentation/captures/02-inscription.png" alt="Inscription" width="450">

Formulaire de création d'un compte médecin : nom, prénom, date de naissance, RPPS, spécialité, e-mail et mot de passe (avec confirmation).

### 3. Page d'accueil du médecin

<img src="Documentation/captures/03-page-medecin.png" alt="Page médecin" width="550">

Écran central de l'application. Il contient un formulaire patient (nom, prénom, n° de sécurité sociale, date de naissance, sexe, poids, taille, pathologies) et quatre boutons :

- **Nouveau Patient** ouvre le formulaire de création ;
- **Liste des Patients** ouvre la liste des patients ;
- **Modifier** enregistre en base (`UPDATE`) les modifications du patient chargé depuis la liste ;
- **Page Ordonnances** ouvre l'écran de création d'ordonnance.

### 4. Création d'un patient

<img src="Documentation/captures/04-creation-patient.png" alt="Création patient" width="500">

Saisie d'un nouveau patient : identité, numéro de sécurité sociale, sexe, poids, taille et pathologies. Le patient est enregistré dans la table `PATIENT`.

### 5. Liste et recherche des patients

<img src="Documentation/captures/05-liste-patients.png" alt="Liste patients" width="550">

Tableau de tous les patients. Un **double-clic** sur un patient ouvre une boîte de choix :

- **Oui** charge le patient dans la page médecin pour le modifier ;
- **Non** ouvre la fiche détaillée du patient ;
- **Annuler** revient à la liste.

<img src="Documentation/captures/05b-recherche-patients.png" alt="Recherche patients" width="550">

Le champ **Recherche** et le bouton **Valider** filtrent la liste. **Tout Afficher** réaffiche tous les patients.

### 6. Fiche patient

<img src="Documentation/captures/06-fiche-patient.png" alt="Fiche patient" width="550">

Affiche toutes les informations du patient : âge calculé, poids, taille, pathologies et **allergies** (issues de la table `ETRE_ALLERGIQUE`).

### 7. Création d'une ordonnance

<img src="Documentation/captures/07-ordonnance.png" alt="Ordonnance" width="550">

Le médecin choisit un patient et ajoute des médicaments, chacun avec sa **posologie** et sa **durée en jours**. Le bouton **Supprimer** retire une ligne. Le bouton **Molécules** affiche les molécules qui composent le médicament sélectionné (table `COMPOSER`).

---

## 🗄 Base de données

La base `gsb_ordonnances` contient **9 tables** : 6 entités et 3 tables d'association.

```mermaid
erDiagram
    MEDECIN ||--o{ ORDONNANCE : "rédige"
    PATIENT ||--o{ ORDONNANCE : "reçoit"
    ORDONNANCE ||--|{ CONTENIR : "contient"
    MEDICAMENT ||--o{ CONTENIR : "est prescrit"
    MEDICAMENT ||--o{ COMPOSER : "est composé de"
    MOLECULE ||--o{ COMPOSER : "compose"
    PATIENT ||--o{ ETRE_ALLERGIQUE : "a"
    ALLERGIE ||--o{ ETRE_ALLERGIQUE : "concerne"

    MEDECIN {
        int numMedecin PK
        varchar nom
        varchar prenom
        date dateNaissance
        char numeroRPPS
        varchar specialite
        varchar motDePasse
        varchar Email
    }
    PATIENT {
        int numPatient PK
        varchar nom
        varchar prenom
        date dateNaissance
        char numeroSecu
        tinyint Sex
        int poids
        int taille
        varchar patho
    }
    ORDONNANCE {
        int numOrdonnance PK
        datetime dateEmission
        int numMedecin FK
        int numPatient FK
    }
    CONTENIR {
        int numOrdonnance PK,FK
        int codeMedicament PK,FK
        varchar posologie
        smallint dureeJours
    }
    MEDICAMENT {
        int codeMedicament PK
        varchar nom
        varchar dosage
    }
    MOLECULE {
        int codeMolecule PK
        varchar nom
    }
    COMPOSER {
        int codeMedicament PK,FK
        int codeMolecule PK,FK
    }
    ALLERGIE {
        int codeAllergie PK
        varchar libelle
    }
    ETRE_ALLERGIQUE {
        int numPatient PK,FK
        int codeAllergie PK,FK
    }
```

**Jeu de données fourni :** 2 médecins, 22 patients, 8 médicaments, 4 molécules, 1 allergie.

---

## 🔒 Sécurité

- **Requêtes paramétrées** (`@parametre`) pour toutes les requêtes SQL, ce qui protège contre l'injection SQL.
- **Mots de passe hachés** en SHA-256 dans la base, jamais stockés en clair.
- **Identifiant RPPS** à 11 chiffres pour l'authentification des médecins.
- **Clés étrangères** avec `ON DELETE RESTRICT` / `CASCADE` pour garantir l'intégrité des données.

---

## 🔭 Évolutions prévues

| Évolution | Description |
|---|---|
| Enregistrement de l'inscription | Insérer le nouveau médecin dans la table `MEDECIN` |
| Enregistrement des ordonnances | Écrire dans les tables `ORDONNANCE` et `CONTENIR` |
| Historique des ordonnances | Afficher les ordonnances passées sur la fiche patient |
| Taille du patient | Augmenter la valeur maximale du champ (actuellement 100) |
| Alerte allergies | Prévenir le médecin si un médicament contient une molécule à laquelle le patient est allergique |
| Export PDF | Générer l'ordonnance au format PDF pour l'imprimer |
| Configuration | Déplacer la chaîne de connexion dans un fichier de configuration |

---

## 👤 Auteur

**Sebastian MORA** — BTS SIO option SLAM

Projet réalisé dans le cadre de l'épreuve E6.
