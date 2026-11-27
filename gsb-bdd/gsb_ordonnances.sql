-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : mysql:3306
-- Généré le : jeu. 25 juin 2026 à 08:36
-- Version du serveur : 8.0.46
-- Version de PHP : 8.3.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gsb_ordonnances`
--

-- --------------------------------------------------------

--
-- Structure de la table `ALLERGIE`
--

CREATE TABLE `ALLERGIE` (
  `codeAllergie` int NOT NULL,
  `libelle` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `ALLERGIE`
--

INSERT INTO `ALLERGIE` (`codeAllergie`, `libelle`) VALUES
(1, 'Pénicilline');

-- --------------------------------------------------------

--
-- Structure de la table `COMPOSER`
--

CREATE TABLE `COMPOSER` (
  `codeMedicament` int NOT NULL,
  `codeMolecule` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `COMPOSER`
--

INSERT INTO `COMPOSER` (`codeMedicament`, `codeMolecule`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

-- --------------------------------------------------------

--
-- Structure de la table `CONTENIR`
--

CREATE TABLE `CONTENIR` (
  `numOrdonnance` int NOT NULL,
  `codeMedicament` int NOT NULL,
  `posologie` varchar(255) NOT NULL,
  `dureeJours` smallint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `ETRE_ALLERGIQUE`
--

CREATE TABLE `ETRE_ALLERGIQUE` (
  `numPatient` int NOT NULL,
  `codeAllergie` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `ETRE_ALLERGIQUE`
--

INSERT INTO `ETRE_ALLERGIQUE` (`numPatient`, `codeAllergie`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Structure de la table `MEDECIN`
--

CREATE TABLE `MEDECIN` (
  `numMedecin` int NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `dateNaissance` date NOT NULL,
  `numeroRPPS` char(11) NOT NULL,
  `specialite` varchar(100) NOT NULL,
  `motDePasse` varchar(255) NOT NULL,
  `Email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `MEDECIN`
--

INSERT INTO `MEDECIN` (`numMedecin`, `nom`, `prenom`, `dateNaissance`, `numeroRPPS`, `specialite`, `motDePasse`, `Email`) VALUES
(6, 'DURAND', 'Paul', '1970-01-15', '10101010101', 'Généraliste', '2bb80d537b1da3e38bd30361aa855686bde0eacd7162fef6a25fe97bf527a25b', ''),
(7, 'MARTIN', 'Claire', '1982-06-20', '20202020202', 'Cardiologue', '2bb80d537b1da3e38bd30361aa855686bde0eacd7162fef6a25fe97bf527a25b', '');

-- --------------------------------------------------------

--
-- Structure de la table `MEDICAMENT`
--

CREATE TABLE `MEDICAMENT` (
  `codeMedicament` int NOT NULL,
  `nom` varchar(100) NOT NULL,
  `dosage` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `MEDICAMENT`
--

INSERT INTO `MEDICAMENT` (`codeMedicament`, `nom`, `dosage`) VALUES
(1, 'Paracétamol', '500mg'),
(2, 'Ibuprofène', '400mg'),
(3, 'Amoxicilline', '1g'),
(4, 'Doliprane', '1000mg'),
(5, 'Cetirizine', '10mg'),
(6, 'Spasfon', '80mg'),
(7, 'Tramadol', '50mg'),
(8, 'Augmentin', '1g/125mg');

-- --------------------------------------------------------

--
-- Structure de la table `MOLECULE`
--

CREATE TABLE `MOLECULE` (
  `codeMolecule` int NOT NULL,
  `nom` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `MOLECULE`
--

INSERT INTO `MOLECULE` (`codeMolecule`, `nom`) VALUES
(1, 'Paracetamol'),
(2, 'Ibuprofene'),
(3, 'Amoxicilline'),
(4, 'Acide acetylsalicylique');

-- --------------------------------------------------------

--
-- Structure de la table `ORDONNANCE`
--

CREATE TABLE `ORDONNANCE` (
  `numOrdonnance` int NOT NULL,
  `dateEmission` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `numMedecin` int NOT NULL,
  `numPatient` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `PATIENT`
--

CREATE TABLE `PATIENT` (
  `numPatient` int NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `dateNaissance` date NOT NULL,
  `numeroSecu` char(13) NOT NULL,
  `Sex` tinyint(1) DEFAULT NULL,
  `poids` int NOT NULL,
  `taille` int NOT NULL,
  `patho` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `PATIENT`
--

INSERT INTO `PATIENT` (`numPatient`, `nom`, `prenom`, `dateNaissance`, `numeroSecu`, `Sex`, `poids`, `taille`, `patho`) VALUES
(1, 'Dupont', 'Marie', '1990-04-12', '1234567890123', NULL, 60, 175, ''),
(2, 'Dupont', 'Lucas', '1998-03-12', '1980323456701', 1, 0, 0, ''),
(3, 'Dupont', 'Emma', '2001-11-25', '2011123456702', 0, 0, 0, ''),
(4, 'Martin', 'Hugo', '1987-07-04', '1870723456703', 1, 0, 0, ''),
(5, 'Bernard', 'Chloé', '1995-01-19', '1950123456704', 0, 0, 0, ''),
(6, 'Petit', 'Louis', '1979-09-30', '1790923456705', 1, 0, 0, ''),
(7, 'Laurent', 'Léa', '2003-05-14', '2030523456706', 0, 0, 0, ''),
(8, 'Roux', 'Gabriel', '1992-02-08', '1920223456707', 1, 0, 0, ''),
(9, 'Fournier', 'Manon', '1984-12-03', '1841223456708', 0, 0, 0, ''),
(10, 'Girard', 'Nathan', '1999-06-27', '1990623456709', 1, 0, 0, ''),
(11, 'Blanc', 'Sarah', '1990-10-10', '1901023456710', 0, 0, 0, ''),
(12, 'Meyer', 'Paul', '1988-02-11', '1880223456711', 1, 0, 0, ''),
(13, 'Chevalier', 'Julie', '1993-09-05', '1930923456712', 0, 0, 0, ''),
(14, 'Gauthier', 'Maxime', '2000-01-22', '2000123456713', 1, 0, 0, ''),
(15, 'Mercier', 'Sophie', '1986-04-18', '1860423456714', 0, 0, 0, ''),
(16, 'Andre', 'Alexandre', '1999-12-09', '1991223456715', 1, 0, 0, ''),
(17, 'Barbier', 'Camille', '2004-07-30', '2040723456716', 0, 0, 0, ''),
(18, 'Lemoine', 'Romain', '1991-03-14', '1910323456717', 1, 0, 0, ''),
(19, 'Renard', 'Anaïs', '1997-08-21', '1970823456718', 0, 0, 0, ''),
(20, 'Collet', 'Thomas', '1983-06-02', '1830623456719', 1, 0, 0, ''),
(21, 'Perrot', 'Elise', '2002-11-17', '2021123456720', 0, 0, 0, ''),
(23, 'JOJO', 'Latinas <3', '1994-11-27', '12345687954', 0, 85, 100, '');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `ALLERGIE`
--
ALTER TABLE `ALLERGIE`
  ADD PRIMARY KEY (`codeAllergie`),
  ADD UNIQUE KEY `libelle` (`libelle`);

--
-- Index pour la table `COMPOSER`
--
ALTER TABLE `COMPOSER`
  ADD PRIMARY KEY (`codeMedicament`,`codeMolecule`),
  ADD KEY `fk_composer_molecule` (`codeMolecule`);

--
-- Index pour la table `CONTENIR`
--
ALTER TABLE `CONTENIR`
  ADD PRIMARY KEY (`numOrdonnance`,`codeMedicament`),
  ADD KEY `fk_contenir_medicament` (`codeMedicament`);

--
-- Index pour la table `ETRE_ALLERGIQUE`
--
ALTER TABLE `ETRE_ALLERGIQUE`
  ADD PRIMARY KEY (`numPatient`,`codeAllergie`),
  ADD KEY `fk_allergique_allergie` (`codeAllergie`);

--
-- Index pour la table `MEDECIN`
--
ALTER TABLE `MEDECIN`
  ADD PRIMARY KEY (`numMedecin`),
  ADD UNIQUE KEY `numeroRPPS` (`numeroRPPS`);

--
-- Index pour la table `MEDICAMENT`
--
ALTER TABLE `MEDICAMENT`
  ADD PRIMARY KEY (`codeMedicament`);

--
-- Index pour la table `MOLECULE`
--
ALTER TABLE `MOLECULE`
  ADD PRIMARY KEY (`codeMolecule`);

--
-- Index pour la table `ORDONNANCE`
--
ALTER TABLE `ORDONNANCE`
  ADD PRIMARY KEY (`numOrdonnance`),
  ADD KEY `fk_ordonnance_medecin` (`numMedecin`),
  ADD KEY `fk_ordonnance_patient` (`numPatient`);

--
-- Index pour la table `PATIENT`
--
ALTER TABLE `PATIENT`
  ADD PRIMARY KEY (`numPatient`),
  ADD UNIQUE KEY `numeroSecu` (`numeroSecu`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `ALLERGIE`
--
ALTER TABLE `ALLERGIE`
  MODIFY `codeAllergie` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `MEDECIN`
--
ALTER TABLE `MEDECIN`
  MODIFY `numMedecin` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `MEDICAMENT`
--
ALTER TABLE `MEDICAMENT`
  MODIFY `codeMedicament` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `MOLECULE`
--
ALTER TABLE `MOLECULE`
  MODIFY `codeMolecule` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `ORDONNANCE`
--
ALTER TABLE `ORDONNANCE`
  MODIFY `numOrdonnance` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `PATIENT`
--
ALTER TABLE `PATIENT`
  MODIFY `numPatient` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `COMPOSER`
--
ALTER TABLE `COMPOSER`
  ADD CONSTRAINT `fk_composer_medicament` FOREIGN KEY (`codeMedicament`) REFERENCES `MEDICAMENT` (`codeMedicament`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_composer_molecule` FOREIGN KEY (`codeMolecule`) REFERENCES `MOLECULE` (`codeMolecule`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `CONTENIR`
--
ALTER TABLE `CONTENIR`
  ADD CONSTRAINT `fk_contenir_medicament` FOREIGN KEY (`codeMedicament`) REFERENCES `MEDICAMENT` (`codeMedicament`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_contenir_ordonnance` FOREIGN KEY (`numOrdonnance`) REFERENCES `ORDONNANCE` (`numOrdonnance`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `ETRE_ALLERGIQUE`
--
ALTER TABLE `ETRE_ALLERGIQUE`
  ADD CONSTRAINT `fk_allergique_allergie` FOREIGN KEY (`codeAllergie`) REFERENCES `ALLERGIE` (`codeAllergie`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_allergique_patient` FOREIGN KEY (`numPatient`) REFERENCES `PATIENT` (`numPatient`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `ORDONNANCE`
--
ALTER TABLE `ORDONNANCE`
  ADD CONSTRAINT `fk_ordonnance_medecin` FOREIGN KEY (`numMedecin`) REFERENCES `MEDECIN` (`numMedecin`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ordonnance_patient` FOREIGN KEY (`numPatient`) REFERENCES `PATIENT` (`numPatient`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
