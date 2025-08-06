-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 03 juin 2022 à 16:04
-- Version du serveur : 10.4.22-MariaDB
-- Version de PHP : 8.1.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `monoshop`
--

-- --------------------------------------------------------

--
-- Structure de la table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `pseudo` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `motdepasse` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `admin`
--

INSERT INTO `admin` (`id`, `pseudo`, `email`, `motdepasse`) VALUES
(33, 'azza', 'azza@admin.com', 'azza12');

-- --------------------------------------------------------

--
-- Structure de la table `commende`
--

CREATE TABLE `commende` (
  `idC` int(11) NOT NULL,
  `nom` varchar(40) NOT NULL,
  `prenom` varchar(40) NOT NULL,
  `adress` varchar(100) NOT NULL,
  `tel` int(8) NOT NULL,
  `idp` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `commende`
--

INSERT INTO `commende` (`idC`, `nom`, `prenom`, `adress`, `tel`, `idp`) VALUES
(1, 'Ben Salah', 'Ali', 'Kairouan', 24913764, 10),
(2, 'Tilouche', 'Azza', 'Ksar Hellal', 25697435, 20),
(3, 'hadil', 'derouche', 'Sousse', 25445356, 10),
(4, 'Lassoued', 'Karim', 'Nabeul', 23532324, 10);

-- --------------------------------------------------------

--
-- Structure de la table `produits`
--

CREATE TABLE `produits` (
  `id` int(11) NOT NULL,
  `image` text NOT NULL,
  `nom` varchar(30) NOT NULL,
  `prix` int(11) NOT NULL,
  `description` text NOT NULL,
  `nom_img` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `produits`
--

INSERT INTO `produits` (`id`, `image`, `nom`, `prix`, `description`, `nom_img`) VALUES
(10, 'image/blurred-clothing-store-in-shopping-mall.jpg', 'chaussure', 360, 'taille 40--44', 'blurred-clothing-store-in-shopping-mall.jpg'),
(20, 'image/a341a1c74463b9a085b1540adf8d1991.jpg', 'chaussure', 90, 'taille 40---44', 'a341a1c74463b9a085b1540adf8d1991.jpg'),
(23, 'image/depositphotos_95509366-stock-photo-stylish-business-clothing-for-businessman.jpg', 'vêtements homme', 580, 'tout le taille S---XXL\r\nchaussure 40--45', 'depositphotos_95509366-stock-photo-stylish-business-clothing-for-businessman.jpg'),
(25, 'image/design-site-ecommerce-4.png', 'chaussure', 555, 'taille 40---45', 'design-site-ecommerce-4.png'),
(26, 'image/exemples-design-ecommerce-le-coq-sportif.png', 'chaussure', 450, 'taille 40---45', 'exemples-design-ecommerce-le-coq-sportif.png'),
(27, 'image/deab1e12677eaa1cdc398a599302c8b4.jpg', 'pull', 70, 'taille S---XXL', 'deab1e12677eaa1cdc398a599302c8b4.jpg'),
(28, 'image/pontalon.jpg', 'pantalon', 105, 'taille 35---47', 'pontalon.jpg');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `commende`
--
ALTER TABLE `commende`
  ADD PRIMARY KEY (`idC`),
  ADD KEY `idp` (`idp`);

--
-- Index pour la table `produits`
--
ALTER TABLE `produits`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT pour la table `commende`
--
ALTER TABLE `commende`
  MODIFY `idC` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `produits`
--
ALTER TABLE `produits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commende`
--
ALTER TABLE `commende`
  ADD CONSTRAINT `commende_ibfk_1` FOREIGN KEY (`idp`) REFERENCES `produits` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
