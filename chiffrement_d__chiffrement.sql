-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : sam. 28 mars 2026 à 09:59
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `chiffrement_déchiffrement`
--

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_aes`
--

CREATE TABLE `algorithme_aes` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle` varchar(255) NOT NULL,
  `mode_aes` enum('ECB','CBC','CFB','OFB') DEFAULT 'CBC',
  `taille_cle` enum('128','192','256') DEFAULT '256',
  `vecteur_initialisation` varchar(255) DEFAULT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_affine`
--

CREATE TABLE `algorithme_affine` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle_a` int(11) NOT NULL,
  `cle_b` int(11) NOT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_cesar`
--

CREATE TABLE `algorithme_cesar` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle_decalage` int(11) NOT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_des`
--

CREATE TABLE `algorithme_des` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle` varchar(16) NOT NULL,
  `mode_des` enum('ECB','CBC','CFB','OFB') DEFAULT 'CBC',
  `vecteur_initialisation` varchar(16) DEFAULT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_hill`
--

CREATE TABLE `algorithme_hill` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `matrice_cle` varchar(255) NOT NULL,
  `dimension_matrice` int(11) NOT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_rail_fence`
--

CREATE TABLE `algorithme_rail_fence` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `nb_rails` int(11) NOT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_triple_des`
--

CREATE TABLE `algorithme_triple_des` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle1` varchar(16) NOT NULL,
  `cle2` varchar(16) NOT NULL,
  `cle3` varchar(16) NOT NULL,
  `mode_tripledes` enum('ECB','CBC','CFB','OFB') DEFAULT 'CBC',
  `vecteur_initialisation` varchar(16) DEFAULT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_vernam`
--

CREATE TABLE `algorithme_vernam` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle_aleatoire` text NOT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `algorithme_vigenere`
--

CREATE TABLE `algorithme_vigenere` (
  `id` int(11) NOT NULL,
  `texte_clair` text NOT NULL,
  `texte_chiffre` text NOT NULL,
  `cle` varchar(255) NOT NULL,
  `date_operation` timestamp NOT NULL DEFAULT current_timestamp(),
  `mode` enum('chiffrement','dechiffrement') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `algorithme_aes`
--
ALTER TABLE `algorithme_aes`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_affine`
--
ALTER TABLE `algorithme_affine`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_cesar`
--
ALTER TABLE `algorithme_cesar`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_des`
--
ALTER TABLE `algorithme_des`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_hill`
--
ALTER TABLE `algorithme_hill`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_rail_fence`
--
ALTER TABLE `algorithme_rail_fence`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_triple_des`
--
ALTER TABLE `algorithme_triple_des`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `algorithme_vernam`
--
ALTER TABLE `algorithme_vernam`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_cle` (`cle_aleatoire`(100));

--
-- Index pour la table `algorithme_vigenere`
--
ALTER TABLE `algorithme_vigenere`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `algorithme_aes`
--
ALTER TABLE `algorithme_aes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_affine`
--
ALTER TABLE `algorithme_affine`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_cesar`
--
ALTER TABLE `algorithme_cesar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_des`
--
ALTER TABLE `algorithme_des`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_hill`
--
ALTER TABLE `algorithme_hill`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_rail_fence`
--
ALTER TABLE `algorithme_rail_fence`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_triple_des`
--
ALTER TABLE `algorithme_triple_des`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_vernam`
--
ALTER TABLE `algorithme_vernam`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `algorithme_vigenere`
--
ALTER TABLE `algorithme_vigenere`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
