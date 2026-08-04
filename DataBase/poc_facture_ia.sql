-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : ven. 10 juil. 2026 à 15:24
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `poc_facture_ia`
--

-- --------------------------------------------------------

--
-- Structure de la table `commercial_partner`
--

DROP TABLE IF EXISTS `commercial_partner`;
CREATE TABLE IF NOT EXISTS `commercial_partner` (
  `Id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `reference` varchar(45) DEFAULT NULL,
  `supplier` tinyint(1) DEFAULT '1',
  `vat_code` varchar(45) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `postal_code` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `commercial_partner`
--

INSERT INTO `commercial_partner` (`Id`, `name`, `reference`, `supplier`, `vat_code`, `phone`, `email`, `street`, `city`, `postal_code`) VALUES
(1, 'Dupont Matériaux', 'F001', 1, 'FR12345678901', NULL, NULL, '1 rue de Paris', 'Paris', '75001'),
(2, 'TechSupply', 'F002', 1, 'FR98765432109', NULL, NULL, '5 avenue des Logiciels', 'Lyon', '69000'),
(3, 'Bureau Plus', 'F003', 1, 'FR45678901234', NULL, NULL, '12 rue de la Papeterie', 'Bordeaux', '33000'),
(4, 'Microsoft Tunisia', 'FOUR001', 1, 'MF001', '70000001', 'contact@microsoft.tn', NULL, 'Tunis', NULL),
(5, 'Google Services', 'FOUR002', 1, 'MF002', '70000002', 'contact@google.tn', NULL, 'Tunis', NULL),
(6, 'Dell Distribution', 'FOUR003', 1, 'MF003', '70000003', 'contact@dell.tn', NULL, 'Sousse', NULL),
(7, 'Apple Business', 'FOUR004', 1, 'MF004', '70000004', 'contact@apple.tn', NULL, 'Sfax', NULL),
(8, 'Oracle Tunisia', 'FOUR005', 1, 'MF005', '70000005', 'contact@oracle.tn', NULL, 'Tunis', NULL),
(9, 'IBM Solutions', 'FOUR006', 1, 'MF006', '70000006', 'contact@ibm.tn', NULL, 'Nabeul', NULL),
(10, 'Huawei Technologies', 'FOUR007', 1, 'MF007', '70000007', 'contact@huawei.tn', NULL, 'Tunis', NULL),
(11, 'Samsung Electronics', 'FOUR008', 1, 'MF008', '70000008', 'contact@samsung.tn', NULL, 'Monastir', NULL),
(12, 'EuroOffice Supplies SARL', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'Papeterie Centrale du Nord', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'Tesla', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `commercial_product`
--

DROP TABLE IF EXISTS `commercial_product`;
CREATE TABLE IF NOT EXISTS `commercial_product` (
  `Id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `reference` varchar(45) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `price_purchase` decimal(15,5) DEFAULT '0.00000',
  `vat` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `fk_product_vat` (`vat`)
) ENGINE=MyISAM AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `commercial_product`
--

INSERT INTO `commercial_product` (`Id`, `name`, `reference`, `barcode`, `price_purchase`, `vat`) VALUES
(1, 'Vis à bois 5x30', 'VIS-001', NULL, 0.15000, 1),
(2, 'Cheville 8mm', 'CHE-001', NULL, 0.22000, 1),
(3, 'Câble USB-C 1m', 'USB-001', NULL, 4.99000, 1),
(4, 'Chargeur 20W', 'CHG-001', NULL, 12.50000, 1),
(5, 'Ramette A4 80g', 'RAM-001', NULL, 5.50000, 2),
(6, 'Stylo bille noir', 'STY-001', NULL, 0.85000, 2),
(7, 'Licence Office 365', 'PROD001', '100001', 100.00000, 4),
(8, 'Laptop Dell Latitude', 'PROD002', '100002', 1200.00000, 4),
(9, 'Ecran Samsung 24 pouces', 'PROD003', '100003', 450.00000, 4),
(10, 'Serveur HP ProLiant', 'PROD004', '100004', 3500.00000, 4),
(11, 'Clavier Logitech', 'PROD005', '100005', 80.00000, 4),
(12, 'Souris Logitech', 'PROD006', '100006', 45.00000, 4),
(13, 'Disque SSD 1To', 'PROD007', '100007', 300.00000, 4),
(14, 'Switch Cisco 24 Ports', 'PROD008', '100008', 950.00000, 4),
(15, 'Routeur Cisco', 'PROD009', '100009', 780.00000, 4),
(16, 'Imprimante Laser HP', 'PROD010', '100010', 650.00000, 4),
(17, 'Licence Office 365', 'PROD001', '100001', 100.00000, 4),
(18, 'Laptop Dell Latitude', 'PROD002', '100002', 1200.00000, 4),
(19, 'Ecran Samsung 24 pouces', 'PROD003', '100003', 450.00000, 4),
(20, 'Serveur HP ProLiant', 'PROD004', '100004', 3500.00000, 4),
(21, 'Clavier Logitech', 'PROD005', '100005', 80.00000, 4),
(22, 'Souris Logitech', 'PROD006', '100006', 45.00000, 4),
(23, 'Disque SSD 1To', 'PROD007', '100007', 300.00000, 4),
(24, 'Switch Cisco 24 Ports', 'PROD008', '100008', 950.00000, 4),
(25, 'Routeur Cisco', 'PROD009', '100009', 780.00000, 4),
(26, 'Imprimante Laser HP', 'PROD010', '100010', 650.00000, 4),
(27, 'Lot de surligneurs fluo (x4)', NULL, NULL, 3.45000, NULL),
(28, 'Range-courrier 3 tiroirs', NULL, NULL, 18.90000, NULL),
(29, 'Cahier 96 pages grands carreaux', NULL, NULL, 14.50000, NULL),
(30, 'Livret pédagogique offert (don école)', NULL, NULL, 25.00000, NULL),
(31, NULL, NULL, NULL, NULL, NULL),
(32, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `commercial_vat`
--

DROP TABLE IF EXISTS `commercial_vat`;
CREATE TABLE IF NOT EXISTS `commercial_vat` (
  `Id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `value` decimal(10,3) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `commercial_vat`
--

INSERT INTO `commercial_vat` (`Id`, `name`, `value`) VALUES
(1, 'TVA 20%', 20.000),
(2, 'TVA 10%', 10.000),
(3, 'TVA 0%', 0.000),
(4, 'TVA 0%', 0.000),
(5, 'TVA 7%', 7.000),
(6, 'TVA 13%', 13.000),
(7, 'TVA 19%', 19.000);

-- --------------------------------------------------------

--
-- Structure de la table `purchase_invoice`
--

DROP TABLE IF EXISTS `purchase_invoice`;
CREATE TABLE IF NOT EXISTS `purchase_invoice` (
  `Id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(45) DEFAULT NULL,
  `reference` varchar(45) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `create_date` datetime DEFAULT NULL,
  `partner` int UNSIGNED DEFAULT NULL,
  `total_amount` decimal(15,5) DEFAULT '0.00000',
  `validated` tinyint(1) DEFAULT '0',
  `memo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `fk_invoice_partner` (`partner`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `purchase_invoice`
--

INSERT INTO `purchase_invoice` (`Id`, `code`, `reference`, `date`, `create_date`, `partner`, `total_amount`, `validated`, `memo`) VALUES
(1, 'EO-2026-09871', 'EO-2026-09871', '2026-03-21 00:00:00', '2026-07-08 08:34:20', 12, 318.12000, 0, 'Import automatique IA'),
(2, 'PCN-0915', 'PCN-0915', '2026-03-13 00:00:00', '2026-07-08 13:59:57', 13, 262.86500, 0, 'Import automatique IA'),
(3, 'FAC006', 'FAC006', '2025-06-15 00:00:00', '2026-07-09 10:56:31', 8, 1594.60000, 0, 'Import automatique IA'),
(4, 'FAC010', 'FAC010', '2025-06-19 00:00:00', '2026-07-09 10:58:16', 14, 2975.00000, 0, 'Import automatique IA'),
(5, 'PCN-0915', 'PCN-0915', '2026-03-13 00:00:00', '2026-07-09 13:43:08', 13, 262865.00000, 0, 'Import automatique IA'),
(6, 'EO-2026-09871', 'EO-2026-09871', '2026-03-21 00:00:00', '2026-07-10 10:50:08', 12, 318.12000, 0, 'Import automatique IA');

-- --------------------------------------------------------

--
-- Structure de la table `purchase_invoice_line`
--

DROP TABLE IF EXISTS `purchase_invoice_line`;
CREATE TABLE IF NOT EXISTS `purchase_invoice_line` (
  `Id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `piece` int UNSIGNED NOT NULL,
  `product` int UNSIGNED NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `quantity` decimal(15,5) NOT NULL,
  `price` decimal(15,5) DEFAULT NULL,
  `discount` decimal(6,5) DEFAULT NULL,
  `vat` int UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `fk_line_invoice` (`piece`),
  KEY `fk_line_product` (`product`),
  KEY `fk_line_vat` (`vat`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `purchase_invoice_line`
--

INSERT INTO `purchase_invoice_line` (`Id`, `piece`, `product`, `description`, `quantity`, `price`, `discount`, `vat`) VALUES
(1, 1, 5, 'Rame papier recyclé A4 80g', 25.00000, 6.20000, 0.00000, 2),
(2, 1, 27, 'Lot de surligneurs fluo (x4)', 10.00000, 3.45000, 0.00000, NULL),
(3, 1, 28, 'Range-courrier 3 tiroirs', 4.00000, 18.90000, 0.00000, NULL),
(4, 2, 1, 'Marqueur effaçable à sec lot de 4', 15.00000, 6.30000, 0.00000, 1),
(5, 2, 29, 'Cahier 96 pages grands carreaux', 80.00000, 14.50000, 0.00000, NULL),
(6, 2, 30, 'Livret pédagogique offert (don école)', 1.00000, 25.00000, 0.00000, NULL),
(7, 5, 1, 'Marqueur effaçable à sec lot de 4', 15.00000, 6300.00000, 0.00000, 1),
(8, 5, 29, 'Cahier 96 pages grands carreaux', 80.00000, 1450.00000, 0.00000, NULL),
(9, 5, 30, 'Livret pédagogique offert (don école)', 1.00000, 25000.00000, 0.00000, NULL),
(10, 6, 5, 'Rame papier recyclé A4 80g', 25.00000, 6.20000, 0.00000, 2),
(11, 6, 27, 'Lot de surligneurs fluo (x4)', 10.00000, 3.45000, 0.00000, NULL),
(12, 6, 28, 'Range-courrier 3 tiroirs', 4.00000, 18.90000, 0.00000, NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
