-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 17, 2024 at 12:31 PM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 7.3.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wavetoken`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `balance` double(20,2) NOT NULL DEFAULT '0.00',
  `name` varchar(255) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `balance`, `name`, `photo`, `email`, `email_verified_at`, `password`, `type`, `phone`, `address`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 31906.59, 'Admin', '/admin/assets/images/profile/user.png', 'admin@gmail.com', '2022-08-30 07:44:48', '$2y$10$ta//ibZdQLmiHFjBJC3NCeNeV6qlJxxNz0wqRMydSwYNBT3pZWhsC', 'admin', '01300205214', 'Dhaka, Bangladesh', 'g0H3ZLHM63cYX7gH9RWWkxodoHFSMgtXgeSvcr8GtSOeSk3modMIUNCZCSIZ', '2021-12-26 07:37:05', '2024-09-17 10:34:31');

-- --------------------------------------------------------

--
-- Table structure for table `admin_ledgers`
--

CREATE TABLE `admin_ledgers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `reason` varchar(255) NOT NULL,
  `perticulation` varchar(255) DEFAULT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `debit` double NOT NULL DEFAULT '0',
  `credit` double NOT NULL DEFAULT '0',
  `status` enum('pending','approved','rejected','default') NOT NULL DEFAULT 'default',
  `date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `bank`
--

CREATE TABLE `bank` (
  `id` int(11) NOT NULL,
  `full_name` text,
  `phone_number` text,
  `bank_account` text,
  `bank_name` text,
  `bank_code` varchar(255) DEFAULT NULL,
  `ifsc` text,
  `user_id` int(11) NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `bank_lists`
--

CREATE TABLE `bank_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bank_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gtr_bank_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_lists`
--

INSERT INTO `bank_lists` (`id`, `bank_code`, `gtr_bank_code`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, '044', 'NG0009', 'Access Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(2, '023', 'NG0057', 'Citi Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(3, '050', 'NG0073', 'EcoBank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(4, '011', 'NG0101', 'First Bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(5, '214', 'NG0102', 'First City Monument Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(6, '070', 'NG0095', 'Fidelity Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(7, '058', 'NG0126', 'Guaranty Trust Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(8, '076', 'NG0220', 'Polaris bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(9, '221', 'NG0243', 'Stanbic IBTC Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(10, '068', 'NG0245', 'Standard Chaterted bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(11, '232', 'NG0248', 'Sterling Bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(12, '033', 'NG0268', 'United Bank for Africa', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(13, '032', 'NG0267', 'Union Bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(14, '035', 'NG0277', 'Wema Bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(15, '057', 'NG0283', 'Zenith bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(16, '215', 'NG0269', 'Unity Bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(17, '101', 'NG0223', 'Providus Bank PLC', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(18, '082', 'NG0154', 'Keystone Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(19, '301', 'NG0148', 'Jaiz Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(20, '030', 'NG0133', 'Heritage Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(21, '100', NULL, 'Suntrust Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(22, '608', NULL, 'FINATRUST MICROFINANCE BANK', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(23, '090175', NULL, 'Rubies Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(24, '090267', 'NG0156', 'Kuda', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(25, '090115', NULL, 'TCF MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(26, '400001', NULL, 'FSDH Merchant Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(27, '502', NULL, 'Rand merchant Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(28, '103', NULL, 'Globus Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(29, '327', NULL, 'Paga', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(30, '000026', NULL, 'Taj Bank Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(31, '100022', NULL, 'GoMoney', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(32, '090180', NULL, 'AMJU Unique Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(33, '090393', NULL, 'BRIDGEWAY MICROFINANCE BANK', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(34, '090328', NULL, 'Eyowo MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(35, '090281', NULL, 'Mint-Finex MICROFINANCE BANK', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(36, '070006', NULL, 'Covenant Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(37, '090110', 'NG0272', 'VFD Micro Finance Bank', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(38, '090317', NULL, 'PatrickGold Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(39, '090325', NULL, 'Sparkle', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(40, '305', NULL, 'Paycom', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(41, '070001', NULL, 'NPF MicroFinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(42, '110001', NULL, 'PayAttitude Online', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(43, '100027', NULL, 'Intellifin', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(44, '100032', NULL, 'Contec Global Infotech Limited (NowNow)', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(45, '100031', NULL, 'FCMB Easy Account', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(46, '100030', NULL, 'EcoMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(47, '100029', NULL, 'Innovectives Kesh', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(48, '100026', NULL, 'One Finance', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(49, '100025', NULL, 'Zinternet Nigera Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(50, '100023', NULL, 'TagPay', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(51, '100021', NULL, 'Eartholeum', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(52, '100020', NULL, 'MoneyBox', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(53, '100019', NULL, 'Fidelity Mobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(54, '000019', NULL, 'Enterprise Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(55, '060001', NULL, 'Coronation Merchant Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(56, '060002', NULL, 'FBNQUEST Merchant Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(57, '060003', NULL, 'Nova Merchant Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(58, '070007', NULL, 'Omoluabi savings and loans', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(59, '090001', NULL, 'ASOSavings & Loans', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(60, '090005', NULL, 'Trustbond Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(61, '090006', NULL, 'SafeTrust ', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(62, '090107', NULL, 'FBN Mortgages Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(63, '100024', NULL, 'Imperial Homes Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(64, '100028', NULL, 'AG Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(65, '070009', NULL, 'Gateway Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(66, '070010', NULL, 'Abbey Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(67, '070011', NULL, 'Refuge Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(68, '070012', NULL, 'Lagos Building Investment Company', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(69, '070013', NULL, 'Platinum Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(70, '070014', NULL, 'First Generation Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(71, '070015', NULL, 'Brent Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(72, '070016', NULL, 'Infinity Trust Mortgage Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(73, '090003', NULL, 'Jubilee-Life Mortgage  Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(74, '070017', NULL, 'Haggai Mortgage Bank Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(75, '090108', NULL, 'New Prudential Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(76, '070002', NULL, 'Fortis Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(77, '070008', NULL, 'Page Financials', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(78, '090004', NULL, 'Parralex Microfinance bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(79, '090097', NULL, 'Ekondo MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(80, '090112', NULL, 'Seed Capital Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(81, '090114', NULL, 'Empire trust MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(82, '090116', NULL, 'AMML MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(83, '090117', NULL, 'Boctrust Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(84, '090118', NULL, 'IBILE Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(85, '090119', NULL, 'Ohafia Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(86, '090120', NULL, 'Wetland Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(87, '090121', NULL, 'Hasal Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(88, '090122', NULL, 'Gowans Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(89, '090123', NULL, 'Verite Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(90, '090124', NULL, 'Xslnce Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(91, '090125', NULL, 'Regent Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(92, '090126', NULL, 'Fidfund Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(93, '090127', NULL, 'BC Kash Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(94, '090128', NULL, 'Ndiorah Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(95, '090129', NULL, 'Money Trust Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(96, '090130', NULL, 'Consumer Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(97, '090131', NULL, 'Allworkers Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(98, '090132', NULL, 'Richway Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(99, '090133', NULL, ' AL-Barakah Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(100, '090134', NULL, 'Accion Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(101, '090135', NULL, 'Personal Trust Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(102, '090136', NULL, 'Baobab Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(103, '090137', NULL, 'PecanTrust Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(104, '090138', NULL, 'Royal Exchange Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(105, '090139', NULL, 'Visa Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(106, '090140', NULL, 'Sagamu Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(107, '090141', NULL, 'Chikum Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(108, '090142', NULL, 'Yes Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(109, '090143', NULL, 'Apeks Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(110, '090144', NULL, 'CIT Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(111, '090145', NULL, 'Fullrange Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(112, '090146', NULL, 'Trident Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(113, '090147', NULL, 'Hackman Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(114, '090148', NULL, 'Bowen Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(115, '090149', NULL, 'IRL Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(116, '090150', NULL, 'Virtue Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(117, '090151', NULL, 'Mutual Trust Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(118, '090152', NULL, 'Nagarta Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(119, '090153', NULL, 'FFS Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(120, '090154', NULL, 'CEMCS Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(121, '090155', NULL, 'La  Fayette Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(122, '090156', NULL, 'e-Barcs Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(123, '090157', NULL, 'Infinity Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(124, '090158', NULL, 'Futo Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(125, '090159', NULL, 'Credit Afrique Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(126, '090160', NULL, 'Addosser Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(127, '090161', NULL, 'Okpoga Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(128, '090162', NULL, 'Stanford Microfinance Bak', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(129, '090164', NULL, 'First Royal Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(130, '090165', NULL, 'Petra Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(131, '090166', NULL, 'Eso-E Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(132, '090167', NULL, 'Daylight Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(133, '090168', NULL, 'Gashua Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(134, '090169', NULL, 'Alpha Kapital Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(135, '090171', NULL, 'Mainstreet Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(136, '090172', NULL, 'Astrapolaris Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(137, '090173', NULL, 'Reliance Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(138, '090174', NULL, 'Malachy Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(139, '090175', NULL, 'HighStreet Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(140, '090176', NULL, 'Bosak Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(141, '090177', NULL, 'Lapo Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(142, '090178', NULL, 'GreenBank Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(143, '090179', NULL, 'FAST Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(144, '090188', NULL, 'Baines Credit Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(145, '090189', NULL, 'Esan Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(146, '090190', NULL, 'Mutual Benefits Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(147, '090191', NULL, 'KCMB Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(148, '090192', NULL, 'Midland Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(149, '090193', NULL, 'Unical Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(150, '090194', NULL, 'NIRSAL Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(151, '090195', NULL, 'Grooming Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(152, '090196', NULL, 'Pennywise Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(153, '090197', NULL, 'ABU Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(154, '090198', NULL, 'RenMoney Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(155, '090205', NULL, 'New Dawn Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(156, '090251', NULL, 'UNN MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(157, '090258', NULL, 'Imo State Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(158, '090259', NULL, 'Alekun Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(159, '090260', NULL, 'Above Only Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(160, '090261', NULL, 'Quickfund Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(161, '090262', NULL, 'Stellas Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(162, '090263', NULL, 'Navy Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(163, '090264', NULL, 'Auchi Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(164, '090265', NULL, 'Lovonus Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(165, '090266', NULL, 'Uniben Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(166, '090268', NULL, 'Adeyemi College Staff Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(167, '090269', NULL, 'Greenville Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(168, '090270', NULL, 'AB Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(169, '090271', NULL, 'Lavender Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(170, '090272', NULL, 'Olabisi Onabanjo University Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(171, '090273', NULL, 'Emeralds Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(172, '090276', NULL, 'Trustfund Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(173, '090277', NULL, 'Al-Hayat Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(174, '100001', NULL, 'FET', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(175, '100003', NULL, 'Parkway-ReadyCash', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(176, '100005', NULL, 'Cellulant', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(177, '100006', NULL, 'eTranzact', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(178, '100007', NULL, 'Stanbic IBTC @ease wallet', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(179, '100008', NULL, 'Ecobank Xpress Account', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(180, '100009', NULL, 'GTMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(181, '100010', NULL, 'TeasyMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(182, '100011', NULL, 'Mkudi', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(183, '100012', NULL, 'VTNetworks', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(184, '100013', NULL, 'AccessMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(185, '100014', NULL, 'FBNMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(186, '100015', NULL, 'Kegow', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(187, '100016', NULL, 'FortisMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(188, '100017', NULL, 'Hedonmark', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(189, '100018', NULL, 'ZenithMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(190, '110002', NULL, 'Flutterwave Technology Solutions Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(191, '999999', NULL, 'NIP Virtual Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(192, '000025', NULL, 'Titan Trust Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(193, '303', NULL, 'ChamsMobile', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(194, '090423', NULL, 'MAUTECH Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(195, '060004', NULL, 'Greenwich Merchant Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(196, '000030', NULL, 'Parallex Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(197, '090366', NULL, 'Firmus MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(198, '100033', 'NG0208', 'PALMPAY', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(199, '090383', NULL, 'Manny Microfinance bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(200, '090420', NULL, 'Letshego MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(201, '100035', NULL, 'M36', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(202, '090286', NULL, 'Safe Haven MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(203, '120001', NULL, '9 Payment Service Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(204, '090426', NULL, 'Tangerine Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(205, '090482', NULL, 'FEDETH MICROFINANCE BANK', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(206, '100026', NULL, 'Carbon', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(207, '090470', NULL, 'DOT MICROFINANCE BANK', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(208, '000031', NULL, 'PremiumTrust Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(209, '090435', NULL, 'Links Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(210, '110007', NULL, 'TeamApt', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(211, '000033', NULL, 'ENaira', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(212, '090560', NULL, 'TANADI MFB (CRUST)', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(213, '090495', NULL, 'GOODNEWS MFB', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(214, '120005', NULL, 'Money Master Psb', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(215, '120004', NULL, 'Smartcash Payment Service Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(216, '120003', NULL, 'Momo Psb', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(217, '120002', NULL, 'Hopepsb', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(218, '110029', NULL, 'Woven Finance', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(219, '110028', NULL, 'Nomba Financial Services Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(220, '110027', NULL, 'Yello Digital Financial Services', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(221, '110026', NULL, 'Spay Business', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(222, '110025', NULL, 'Netapps Technology Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(223, '110024', NULL, 'Resident Fintech Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(224, '110023', NULL, 'Capricorn Digital', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(225, '110022', NULL, 'Koraypay', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(226, '110021', NULL, 'Bud Infrastructure Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(227, '110019', NULL, 'Nibssussd Payments', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(228, '110018', NULL, 'Microsystems Investment And Development Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(229, '110017', NULL, 'Crowdforce', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(230, '110015', NULL, 'Vas2Nets Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(231, '110013', NULL, 'Qr Payments', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(232, '110012', NULL, 'Cellulant Pssp', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(233, '110011', NULL, 'Arca Payments', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(234, '110010', NULL, 'Interswitch Financial Inclusion Services (Ifis)', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(235, '110008', NULL, 'Kadick Integration Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(236, '110006', NULL, 'Paystack Payments Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(237, '110005', NULL, '3Line Card Management Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(238, '110003', NULL, 'Interswitch Limited', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(239, '100052', NULL, 'Beta-Access Yello', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(240, '100039', NULL, 'Titan-Paystack', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(241, '100036', NULL, 'Kegow(Chamsmobile)', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(242, '100034', NULL, 'Zwallet', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(243, '100004', 'NG0204', 'Opay (Paycom)', 1, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(244, '090580', NULL, 'Otech Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(245, '090579', NULL, 'Gbede Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(246, '090578', NULL, 'Iwade Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(247, '090576', NULL, 'Octopus Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(248, '090575', NULL, 'Firstmidas Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(249, '090573', NULL, 'Snow Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(250, '090572', NULL, 'Ewt Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(251, '090571', NULL, 'Ilaro Poly Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(252, '090570', NULL, 'Iyamoye Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(253, '090569', NULL, 'Qube Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(254, '090568', NULL, 'Broadview Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(255, '090567', NULL, 'Orokam Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(256, '090566', NULL, 'Okuku Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(257, '090565', NULL, 'Oke-Aro Oredegbe Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(258, '090564', NULL, 'Supreme Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(259, '090563', NULL, 'Balera Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(260, '090562', NULL, 'Cedar Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(261, '090561', NULL, 'Akuchukwu Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(262, '090559', NULL, 'Shield Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(263, '090558', NULL, 'Shongom Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(264, '090557', NULL, 'Lifegate Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(265, '090556', NULL, 'Egwafin Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(266, '090555', NULL, 'Bishopgate Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(267, '090554', NULL, 'Kayvee Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(268, '090553', NULL, 'Consistent Trust Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(269, '090552', NULL, 'Ekimogun Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(270, '090551', NULL, 'Fairmoney Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(271, '090550', NULL, 'Green Energy Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(272, '090549', NULL, 'Kc Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(273, '090548', NULL, 'Ally Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(274, '090547', NULL, 'Rockshield Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(275, '090546', NULL, 'Ijebu-Ife Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(276, '090545', NULL, 'Abulesoro Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(277, '090544', NULL, 'Aspire Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(278, '090543', NULL, 'Iwoama Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(279, '090542', NULL, 'Otuo Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(280, '090541', NULL, 'Excellent Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(281, '090540', NULL, 'Aztec Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(282, '090539', NULL, 'Enrich Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(283, '090538', NULL, 'Blue Investments Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(284, '090537', NULL, 'Lobrem Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(285, '090536', NULL, 'Ikoyi-Osun Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(286, '090535', NULL, 'Nkpolu-Ust Microfinance', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(287, '090534', NULL, 'Polyibadan Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(288, '090532', NULL, 'Ibolo Micorfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(289, '090531', NULL, 'Aku Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(290, '090530', NULL, 'Confidence Microfinance Bank Ltd', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(291, '090529', NULL, 'Ampersand Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(292, '090528', NULL, 'Mgbidi Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(293, '090527', NULL, 'Ojokoro Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(294, '090526', NULL, 'Crescent Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(295, '090525', NULL, 'Triple A Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(296, '090524', NULL, 'Solidrock Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(297, '090523', NULL, 'Chase Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(298, '090521', NULL, 'Foresight Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(299, '090520', NULL, 'Ic Globalmicrofinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(300, '090519', NULL, 'Ibom Fadama Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(301, '090518', NULL, 'Afemai Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(302, '090517', NULL, 'Uhuru Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(303, '090516', NULL, 'Numo Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(304, '090515', NULL, 'Rima Growth Pathway Microfinance Bank ', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(305, '090514', NULL, 'Umuchinemere Procredit Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(306, '090513', NULL, 'Seap Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(307, '090512', NULL, 'Bubayero Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(308, '090511', NULL, 'Cloverleaf  Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(309, '090510', NULL, 'Umunnachi Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(310, '090509', NULL, 'Capitalmetriq Swift Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(311, '090508', NULL, 'Borno Renaissance Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(312, '090507', NULL, 'Fims Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(313, '090506', NULL, 'Solid Allianze Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(314, '090505', NULL, 'Nigeria Prisonsmicrofinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(315, '090504', NULL, 'Zikora Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(316, '090503', NULL, 'Projects Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(317, '090502', NULL, 'Shalom Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(318, '090501', NULL, 'Boromu Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(319, '090500', NULL, 'Gwong Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(320, '090499', NULL, 'Pristine Divitis Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(321, '090498', NULL, 'Catland Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(323, '090496', NULL, 'Radalpha Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(324, '090494', NULL, 'Boji Boji Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(325, '090493', NULL, 'Iperu Microfinance Bank', 0, '2023-01-25 07:35:27', '2023-01-25 07:35:27'),
(326, '090492', NULL, 'Oraukwu  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(327, '090491', NULL, 'Nsuk  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(328, '090490', NULL, 'Chukwunenye  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(329, '090489', NULL, 'Alvana Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(330, '090488', NULL, 'Ibu-Aje Microfinance', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(331, '090487', NULL, 'Kingdom College  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(332, '090486', NULL, 'Fortress Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(333, '090485', NULL, 'Safegate Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(334, '090484', NULL, 'Garki Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(335, '090483', NULL, 'Ada Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(336, '090481', NULL, 'Prisco  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(337, '090480', NULL, 'Cintrust Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(338, '090479', NULL, 'First Heritage Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(339, '090478', NULL, 'Avuenegbe Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(340, '090477', NULL, 'Light Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(341, '090476', NULL, 'Anchorage Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(342, '090475', NULL, 'Giant Stride Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(343, '090474', NULL, 'Verdant Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(344, '090473', NULL, 'Assets Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(345, '090472', NULL, 'Caretaker Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(346, '090471', NULL, 'Oluchukwu Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(347, '090469', NULL, 'Aniocha Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(348, '090468', NULL, 'Olofin Owena Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(349, '090467', NULL, 'Good Neighbours Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(350, '090466', NULL, 'Yct Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(351, '090465', NULL, 'Maintrust Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(352, '090464', NULL, 'Unimaid Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(353, '090463', NULL, 'Rehoboth Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(354, '090462', NULL, 'Monarch Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(355, '090461', NULL, 'Uniibadan Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(356, '090460', NULL, 'Oluyole Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(357, '090459', NULL, 'Nice Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(358, '090456', NULL, 'Ospoly Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(359, '090454', NULL, 'Borstal Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(360, '090453', NULL, 'Uzondu Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(361, '090452', NULL, 'Unilag  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(362, '090451', NULL, 'Atbu  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(363, '090450', NULL, 'Kwasu Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(364, '090449', NULL, 'Sls  Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(365, '090448', NULL, 'Moyofade Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(366, '090446', NULL, 'Support Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(367, '090445', NULL, 'Capstone Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(368, '090444', NULL, 'Boi Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(369, '090443', NULL, 'Rima Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(370, '090441', NULL, 'Giwa Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(371, '090440', NULL, 'Cherish Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(372, '090439', NULL, 'Ibeto  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(373, '090438', NULL, 'Futminna Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(374, '090437', NULL, 'Oakland Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(375, '090436', NULL, 'Spectrum Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(376, '090434', NULL, 'Insight Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(377, '090433', NULL, 'Rigo Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(378, '090432', NULL, 'Memphis Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(379, '090431', NULL, 'Bluewhales  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(380, '090430', NULL, 'Ilora Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(381, '090429', NULL, 'Crossriver  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(382, '090428', NULL, 'Ishie  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(383, '090427', NULL, 'Ebsu Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(384, '090425', NULL, 'Banex Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(385, '090424', NULL, 'Abucoop  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(386, '090422', NULL, 'Landgold  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(387, '090421', NULL, 'Izon Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(388, '090419', NULL, 'Winview Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(389, '090418', NULL, 'Highland Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(390, '090417', NULL, 'Imowo Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(391, '090416', NULL, 'Chibueze Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(392, '090415', NULL, 'Calabar Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(393, '090414', NULL, 'Crutech  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(394, '090413', NULL, 'Benysta Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(395, '090412', NULL, 'Preeminent Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(396, '090411', NULL, 'Giginya Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(397, '090410', NULL, 'Maritime Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(398, '090409', NULL, 'Fcmb Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(399, '090408', NULL, 'Gmb Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(400, '090406', NULL, 'Business Support Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(401, '090405', 'NG0292', 'Moniepoint Microfinance Bank', 1, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(402, '090404', NULL, 'Olowolagba Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(403, '090403', NULL, 'Uda Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(404, '090402', NULL, 'Peace Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(405, '090401', NULL, 'Shepherd Trust Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(406, '090400', NULL, 'Finca Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(407, '090399', NULL, 'Nwannegadi Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(408, '090398', NULL, 'Federal Polytechnic Nekede Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(409, '090397', NULL, 'Chanelle Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(410, '090396', NULL, 'Oscotech Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(411, '090395', NULL, 'Borgu Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(412, '090394', NULL, 'Amac Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(413, '090392', NULL, 'Mozfin Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(414, '090391', NULL, 'Davodani  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(415, '090390', NULL, 'Parkway Mf Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(416, '090389', NULL, 'Ek-Reliable Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(417, '090386', NULL, 'Interland Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(418, '090385', NULL, 'Gti  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(419, '090380', NULL, 'Kredi Money Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(420, '090379', NULL, 'Peniel Micorfinance Bank Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(421, '090378', NULL, 'New Golden Pastures Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(422, '090377', NULL, 'Isaleoyo Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(423, '090376', NULL, 'Apple  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(424, '090374', NULL, 'Coastline Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(425, '090373', NULL, 'Tf Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(426, '090372', NULL, 'Legend Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(427, '090371', NULL, 'Agosasa Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(428, '090370', NULL, 'Ilasan Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(429, '090369', NULL, 'Seedvest Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(430, '090365', NULL, 'Corestep Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(431, '090364', NULL, 'Nuture Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(432, '090363', NULL, 'Headway Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(433, '090362', NULL, 'Molusi Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(434, '090360', NULL, 'Cashconnect   Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(435, '090353', NULL, 'Isuofia Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(436, '090352', NULL, 'Jessefield Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(437, '090350', NULL, 'Illorin Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(438, '090349', NULL, 'Nasarawa Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(439, '090345', NULL, 'Oau Microfinance Bank Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(440, '090343', NULL, 'Citizen Trust Microfinance Bank Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(441, '090341', NULL, 'Unilorin Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(442, '090340', NULL, 'Stockcorp  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(443, '090338', NULL, 'Uniuyo Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(444, '090337', NULL, 'Iyeru Okin Microfinance Bank Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(445, '090336', NULL, 'Bipc Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(446, '090333', NULL, 'Oche Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(447, '090332', NULL, 'Evergreen Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(448, '090331', NULL, 'Unaab Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(449, '090330', NULL, 'Fame Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(450, '090329', NULL, 'Neptune Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(451, '090327', NULL, 'Trust Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(452, '090326', NULL, 'Balogun Gambari Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(453, '090324', NULL, 'Ikenne Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(454, '090323', NULL, 'Mainland Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(455, '090322', NULL, 'Rephidim Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(456, '090321', NULL, 'Mayfair  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(457, '090320', NULL, 'Kadpoly Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(458, '090319', NULL, 'Bonghe Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(459, '090318', NULL, 'Federal University Dutse  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(460, '090316', NULL, 'Bayero Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(461, '090315', NULL, 'U And C Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(462, '090310', NULL, 'Edfin Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(463, '090308', NULL, 'Brightway Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(464, '090307', NULL, 'Aramoko Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(465, '090305', NULL, 'Sulsap Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(466, '090304', NULL, 'Evangel Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(467, '090303', NULL, 'Purplemoney Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(468, '090302', NULL, 'Sunbeam Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(469, '090299', NULL, 'Kontagora Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(470, '090298', NULL, 'Federalpoly Nasarawamfb', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(471, '090297', NULL, 'Alert Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(472, '090296', NULL, 'Polyuwanna Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(473, '090295', NULL, 'Omiye Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(474, '090294', NULL, 'Eagle Flight Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(475, '090293', NULL, 'Brethren Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(476, '090292', NULL, 'Afekhafe Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(477, '090291', NULL, 'Halacredit Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(478, '090290', NULL, 'Fct Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(479, '090289', NULL, 'Pillar Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(480, '090287', NULL, 'Assets Matrix Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(481, '090285', NULL, 'First Option Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(482, '090283', NULL, 'Thrive Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(483, '090282', NULL, 'Arise Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(484, '090280', NULL, 'Megapraise Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(485, '090279', NULL, 'Ikire Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(486, '090278', NULL, 'Glory Microfinance Bank ', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(487, '090275', NULL, 'Meridian Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(488, '090274', NULL, 'Prestige Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(489, '090254', NULL, 'Coalcamp Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(490, '090252', NULL, 'Yobe Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(491, '090211', NULL, 'Itex Integrated Services Limited', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(492, '090202', NULL, 'Accelerex Network', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(493, '090201', NULL, 'Xpress Payments', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(494, '090186', NULL, 'Girei Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(495, '090182', NULL, 'Standard Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(496, '090181', NULL, 'Balogun Fulani  Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(497, '090170', NULL, 'Rahama Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(498, '090163', NULL, 'First Multiple Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(499, '090113', NULL, 'Microvis Microfinance Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(500, '080002', NULL, 'Tajwallet', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(501, '070026', NULL, 'Fha Mortgage Bank Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(502, '070025', NULL, 'Akwa Savings & Loans Limited', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(503, '070024', NULL, 'Homebase Mortgage', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(504, '070023', NULL, 'Delta Trust Mortgage Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(505, '070022', NULL, 'Stb Mortgage Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(506, '070021', NULL, 'Coop Mortgage Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(507, '070019', NULL, 'Mayfresh Mortgage Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(508, '050006', NULL, 'Branch International Financial Services', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(509, '050005', NULL, 'Aaa Finance', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(510, '050004', NULL, 'Newedge Finance Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(511, '050003', NULL, 'Sagegrey Finance Limited', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(512, '050002', NULL, 'Fewchore Finance Company Limited', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(513, '050001', NULL, 'County Finance Ltd', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(514, '000029', NULL, 'Lotus Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(515, '000028', NULL, 'Central Bank Of Nigeria', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28');
INSERT INTO `bank_lists` (`id`, `bank_code`, `gtr_bank_code`, `name`, `status`, `created_at`, `updated_at`) VALUES
(516, '000036', NULL, 'Optimus Bank', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(517, '090589', NULL, 'Mercury MFB', 0, '2023-01-25 07:35:28', '2023-01-25 07:35:28'),
(518, 'NR0110', NULL, 'ALERT MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(519, 'NR0231', NULL, 'ECOMOBILE', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(520, 'NR0111', NULL, 'BOSAK MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(521, 'NR0232', NULL, 'EK-RELIABLE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(522, 'NR0112', NULL, 'FSDH', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(523, 'NR0233', NULL, 'ENTERPRISE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(524, 'NR0113', NULL, 'FAST MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(525, 'NR0234', NULL, 'EVERGREEN MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(526, 'NR0230', NULL, 'Diamond bank', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(527, 'NR0118', NULL, 'ADDOSSER MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(528, 'NR0239', NULL, 'GTI MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(529, 'NR0119', NULL, 'MINT-FINEX MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(530, 'NR0114', NULL, 'IBILE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(531, 'NR0235', NULL, 'Eyowo', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(532, 'NR0115', NULL, 'MEGAPRAISE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(533, 'NR0236', NULL, 'FINCA MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(534, 'NR0237', NULL, 'FIRMUS MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(535, 'NR0117', NULL, 'NNEW WOMEN MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(536, 'NR0238', NULL, 'FIRST TRUST MORTGAGE BANK PLC', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(537, 'NR0220', NULL, 'FIDFUND MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(538, 'NR0100', NULL, 'MAINSTREET MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(541, 'NR0223', NULL, '9 PAYMENT SOLUTIONS BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(542, 'NR0107', NULL, 'KONTAGORA MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(543, 'NR0228', NULL, 'CORESTEP MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(544, 'NR0108', NULL, 'POLYUWANNA MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(545, 'NR0229', NULL, 'DAVODANI MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(546, 'NR0109', NULL, 'RUBIES MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(548, 'NR0224', NULL, 'BIPC MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(549, 'NR0104', NULL, 'FEDERALPOLY NASARAWAMFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(550, 'NR0225', NULL, 'CASHCONNECT MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(551, 'NR0105', NULL, 'LAPO MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(552, 'NR0226', NULL, 'CHAMS MOBILE', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(553, 'NR0106', NULL, 'GREENBANK MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(554, 'NR0227', NULL, 'COASTLINE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(555, 'NR0011', NULL, 'REFUGE MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(556, 'NR0132', NULL, 'ALPHAKAPITAL MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(557, 'NR0253', NULL, 'Moneymaster PSB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(558, 'NR0012', NULL, 'FBNQUEST MERCHANT BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(559, 'NR0133', NULL, 'MUTUAL TRUST MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(560, 'NR0254', NULL, 'MOZFIN MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(561, 'NR0013', NULL, 'INFINITY TRUST MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(562, 'NR0255', NULL, 'NEPTUNE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(563, 'NR0014', NULL, 'HAGGAI MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(564, 'NR0135', NULL, 'TAJ BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(565, 'NR0256', NULL, 'NEW GOLDEN PASTURES MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(566, 'NR0250', NULL, 'MAYFAIR MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(567, 'NR0251', NULL, 'MAYFRESH MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(568, 'NR0010', NULL, 'ABBEY MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(569, 'NR0131', NULL, 'PILLAR MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(570, 'NR0252', NULL, 'MOLUSI MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(571, 'NR0019', NULL, 'PLATINUM MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(572, 'NR0015', NULL, 'FIRST GENERATION MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(573, 'NR0257', NULL, 'NUTURE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(574, 'NR0016', NULL, 'CELLULANT', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(575, 'NR0137', NULL, 'JAIZ BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(576, 'NR0258', NULL, 'NWANNEGADI MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(577, 'NR0017', NULL, 'BRENT MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(578, 'NR0259', NULL, 'OCHE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(579, 'NR0018', NULL, 'LBIC MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(580, 'NR0139', NULL, 'GROOMING MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(581, 'NR0121', NULL, 'OKPOGA MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(582, 'NR0242', NULL, 'ILISAN MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(583, 'NR0001', NULL, 'GT BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(584, 'NR0122', NULL, 'SPARKLE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(585, 'NR0243', NULL, 'INTELLFIN', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(586, 'NR0123', NULL, 'ASSET MATRIX', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(587, 'NR0244', NULL, 'INTERLAND MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(588, 'NR0003', NULL, 'EVANGEL MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(589, 'NR0124', NULL, 'ESO-E MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(590, 'NR0245', NULL, 'ISALEOYO MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(591, 'NR0240', NULL, 'HEADWAY MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(592, 'NR0120', NULL, 'ARISE MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(593, 'NR0241', NULL, 'IKENNE MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(594, 'NR0008', NULL, 'NPF MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(595, 'NR0129', NULL, 'SAFE HAVEN MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(596, 'NR0009', NULL, 'GATEWAY MORTGAGE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(597, 'NR0004', NULL, 'SULSAP MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(598, 'NR0125', NULL, 'DAYLIGHT MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(599, 'NR0246', NULL, 'Lagos Building Investment Company Plc.', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(600, 'NR0005', NULL, 'BRIGHTWAY MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(601, 'NR0126', NULL, 'FIRST OPTION MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(602, 'NR0247', NULL, 'LEGEND MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(603, 'NR0006', NULL, 'HACKMAN MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(604, 'NR0248', NULL, 'Letshego MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(605, 'NR0007', NULL, 'CORONATION MERCHANT BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(606, 'NR0128', NULL, 'PETRA MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(607, 'NR0249', NULL, 'MANNY MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(608, 'NR0210', NULL, 'FCMB EASY ACCOUNT', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(609, 'NR0211', NULL, 'CONTEC GLOBAL', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(610, 'NR0212', NULL, 'NOVA MERCHANT BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(611, 'NR0217', NULL, 'CITI BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(612, 'NR0218', NULL, 'WETLAND MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(614, 'NR0214', NULL, 'ASO SAVINGS AND LOANS', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(615, 'NR0215', NULL, 'GOWANS MFB', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(616, 'NR0216', NULL, 'TRUSTBANC J6 MICROFINANCE BANK LIMITED', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(617, 'NR0200', NULL, 'PECAN TRUST MICROFINANCE BANK', 0, '2024-05-21 21:22:05', '2024-05-21 21:22:05'),
(618, 'NR0201', NULL, 'ALEKUN MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(619, 'NR0206', NULL, 'KEYSTONE BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(620, 'NR0207', NULL, 'VTNETWORK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(621, 'NR0209', NULL, 'STANDARD CHARTERED BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(622, 'NR0202', NULL, 'ROYAL EXCHANGE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(623, 'NR0203', NULL, 'PERSONAL TRUST MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(624, 'NR0204', NULL, 'MICROCRED MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(625, 'NR0205', NULL, 'VISA MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(626, 'NR0081', NULL, 'IRL MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(627, 'NR0082', NULL, 'TRIDENT MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(628, 'NR0083', NULL, 'ADEYEMI COLLEGE STAFF MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(629, 'NR0077', NULL, 'APEKS MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(630, 'NR0198', NULL, 'RICHWAY MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(631, 'NR0078', NULL, 'AUCHI MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(632, 'NR0199', NULL, 'IMO MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(633, 'NR0079', NULL, 'BOWEN MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(634, 'NR0073', NULL, 'FULL RANGE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(635, 'NR0195', NULL, 'AL-BARKAH MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(636, 'NR0075', NULL, 'NAVY MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(637, 'NR0196', NULL, 'ACCION MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(638, 'NR0076', NULL, 'YES MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(639, 'NR0197', NULL, 'ALLWORKERS MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(640, 'NR0190', NULL, 'CONSUMER MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(641, 'NR0191', NULL, 'UNN MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(642, 'NR0071', NULL, 'CIT MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(643, 'NR0192', NULL, 'EARTHOLEUM (QIK QIK)', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(644, 'NR0193', NULL, 'FIRST BANK OF NIGERIA PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(645, 'NR0066', NULL, 'CHIKUM MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(646, 'NR0067', NULL, 'STELLAS MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(647, 'NR0068', NULL, 'CONPRO MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(649, 'NR0069', NULL, 'ABOVE ONLY MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(650, 'NR0062', NULL, 'IKIRE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(651, 'NR0183', NULL, 'FIDELITY MOBILE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(652, 'NR0063', NULL, 'TITAN TRUST BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(653, 'NR0184', NULL, 'ZENITH MOBILE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(654, 'NR0064', NULL, 'SUNTRUST BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(655, 'NR0185', NULL, 'MONEYBOX', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(656, 'NR0065', NULL, 'QUICKFUND MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(657, 'NR0186', NULL, 'ZINTERNET - KONGAPAY', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(658, 'NR0099', NULL, 'AFEKHAFE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(659, 'NR0096', NULL, 'PAGA', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(660, 'NR0098', NULL, 'OMIYE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(661, 'NR0091', NULL, 'FCT MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(662, 'NR0092', NULL, 'HALA MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(663, 'NR0093', NULL, 'INFINITY MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(664, 'NR0094', NULL, 'EAGLE FLIGHT MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(665, 'NR0090', NULL, 'ZENITH BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(666, 'NR0088', NULL, 'E-TRANZACT', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(667, 'NR0084', NULL, 'GT MOBILE MONEY', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(668, 'NR0085', NULL, 'ECOBANK NIGERIA PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(669, 'NR0086', NULL, 'FETS (MY WALLET)', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(670, 'NR0087', NULL, 'PARKWAY (READY CASH)', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(671, 'NR0280', NULL, 'YOBE MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(672, 'NR0160', NULL, 'SEED CAPITAL MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(673, 'NR0154', NULL, 'OMOLUABI MORTGAGE BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(674, 'NR0275', NULL, 'Unical Microfinance Bank', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(675, 'NR0034', NULL, 'REGENT MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(676, 'NR0035', NULL, 'NDIORAH MICROFINANCE BANK LTD.', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(677, 'NR0156', NULL, 'FIRSTMONIE WALLET', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(679, 'NR0036', NULL, 'MONEYTRUST MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(680, 'NR0157', NULL, 'COVENANT MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(681, 'NR0278', NULL, 'VENTURE GARDEN NIGERIA LIMITED', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(682, 'NR0271', NULL, 'THINK FINANCE MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(683, 'NR0030', NULL, 'BC KASH MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(684, 'NR0151', NULL, 'ECOBANK XPRESS ACCOUNT', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(685, 'NR0272', NULL, 'TRUST MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(686, 'NR0031', NULL, 'SAFETRUST MORTGAGE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(687, 'NR0152', NULL, 'EKONDO MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(688, 'NR0273', NULL, 'U & C MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(689, 'NR0032', NULL, 'XSLNCE MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(690, 'NR0153', NULL, 'TEASY MOBILE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(691, 'NR0274', NULL, 'UNAAB MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(692, 'NR0037', NULL, 'FIDELITY BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(693, 'NR0158', NULL, 'ACCESSMONEY', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(695, 'NR0159', NULL, 'SAGAMU MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(696, 'NR0039', NULL, 'IMPERIAL HOMES MORTGAGE BANK (FORMERLY GTHOMES)', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(697, 'NR0270', NULL, 'TAGPAY', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(698, 'NR0143', NULL, 'NIRSAL NATIONAL MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(699, 'NR0264', NULL, 'Rehoboth Microfinance bank', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(700, 'NR0023', NULL, 'JUBILEE LIFE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(701, 'NR0144', NULL, 'ABU MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(702, 'NR0265', NULL, 'REPHIDIM MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(703, 'NR0024', NULL, 'PATRICK GOLD', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(704, 'NR0145', NULL, 'RENMONEY MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(705, 'NR0266', NULL, 'Rubies Micro-finance Bank', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(706, 'NR0267', NULL, 'SEEDVEST MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(707, 'NR0260', NULL, 'ONE FINANCE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(709, 'NR0020', NULL, 'STERLING BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(710, 'NR0141', NULL, 'PENNYWISE MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(711, 'NR0262', NULL, 'PAGE MFBank', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(712, 'NR0021', NULL, 'GLOBUS BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(713, 'NR0263', NULL, 'PARALLEX', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(714, 'NR0026', NULL, 'Stanbic IBTC Bank', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(715, 'NR0147', NULL, 'BETA-ACCESS YELLO', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(716, 'NR0268', NULL, 'STANBIC IBTC @Ease WALLET', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(718, 'NR0148', NULL, 'TCF', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(719, 'NR0269', NULL, 'STERLING MOBILE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(720, 'NR0028', NULL, 'FIRST CITY MONUMENT BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(721, 'NR0149', NULL, 'BAINES CREDIT MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(722, 'NR0029', NULL, 'PURPLEMONEY MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(723, 'NR0180', NULL, 'BOCTRUST MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(724, 'NR0060', NULL, 'GLORY MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(725, 'NR0181', NULL, 'HEDONMARK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(726, 'NR0061', NULL, 'FUTO MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(727, 'NR0182', NULL, 'FORTIS MOBILE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(728, 'NR0055', NULL, 'FFS MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(729, 'NR0176', NULL, 'AMML MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(730, 'NR0056', NULL, 'PRESTIGE MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(731, 'NR0177', NULL, 'MICROVIS MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(732, 'NR0057', NULL, 'CEMCS MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(733, 'NR0178', NULL, 'EMPIRE TRUST MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(734, 'NR0058', NULL, 'MERIDIAN MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(735, 'NR0179', NULL, 'OHAFIA MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(736, 'NR0052', NULL, 'TRUSTFUND MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(737, 'NR0173', NULL, 'PAYATTITUDE ONLINE', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(738, 'NR0174', NULL, 'FINATRUST MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(739, 'NR0054', NULL, 'E-BARCS MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(740, 'NR0175', NULL, 'FORTIS MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(741, 'NR0059', NULL, 'CREDIT AFRIQUE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(742, 'NR0050', NULL, 'VIRTUE MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(743, 'NR0171', NULL, 'FLUTTERWAVE TECHNOLOGY SOLUTIONS LIMITED', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(744, 'NR0044', NULL, 'RAND MERCHANT BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(745, 'NR0165', NULL, 'HERITAGE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(746, 'NR0045', NULL, 'OLABISI ONABANJO UNIVERSITY MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(748, 'NR0046', NULL, 'EMERALDS MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(749, 'NR0167', NULL, 'PAYSTACK PAYMENTS LIMITED', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(751, 'NR0161', NULL, 'ACCESS BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(752, 'NR0042', NULL, 'AG MORTGAGE BANK PLC', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(753, 'NR0163', NULL, 'BALOGUN GAMBARI MFB', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(754, 'NR0043', NULL, 'INNOVECTIVES KESH', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(755, 'NR0164', NULL, 'NEWDAWN MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(756, 'NR0048', NULL, 'AB MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(757, 'NR0049', NULL, 'LAVENDER MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(759, 'NR0290', NULL, 'LOMA MICROFINANCE BANK', 0, '2024-05-21 21:22:06', '2024-05-21 21:22:06'),
(760, 'NR0110', NULL, 'ALERT MFB', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(761, 'NR0231', NULL, 'ECOMOBILE', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(762, 'NR0111', NULL, 'BOSAK MFB', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(763, 'NR0232', NULL, 'EK-RELIABLE MICROFINANCE BANK', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(764, 'NR0112', NULL, 'FSDH', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(765, 'NR0233', NULL, 'ENTERPRISE BANK', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(766, 'NR0113', NULL, 'FAST MFB', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(767, 'NR0234', NULL, 'EVERGREEN MICROFINANCE BANK', 0, '2024-05-21 21:23:04', '2024-05-21 21:23:04'),
(768, 'NR0230', NULL, 'Diamond bank', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(769, 'NR0118', NULL, 'ADDOSSER MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(770, 'NR0239', NULL, 'GTI MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(771, 'NR0119', NULL, 'MINT-FINEX MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(772, 'NR0114', NULL, 'IBILE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(773, 'NR0235', NULL, 'Eyowo', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(774, 'NR0115', NULL, 'MEGAPRAISE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(775, 'NR0236', NULL, 'FINCA MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(776, 'NR0237', NULL, 'FIRMUS MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(777, 'NR0117', NULL, 'NNEW WOMEN MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(778, 'NR0238', NULL, 'FIRST TRUST MORTGAGE BANK PLC', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(779, 'NR0220', NULL, 'FIDFUND MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(780, 'NR0100', NULL, 'MAINSTREET MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(783, 'NR0223', NULL, '9 PAYMENT SOLUTIONS BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(784, 'NR0107', NULL, 'KONTAGORA MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(785, 'NR0228', NULL, 'CORESTEP MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(786, 'NR0108', NULL, 'POLYUWANNA MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(787, 'NR0229', NULL, 'DAVODANI MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(788, 'NR0109', NULL, 'RUBIES MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(790, 'NR0224', NULL, 'BIPC MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(791, 'NR0104', NULL, 'FEDERALPOLY NASARAWAMFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(792, 'NR0225', NULL, 'CASHCONNECT MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(793, 'NR0105', NULL, 'LAPO MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(794, 'NR0226', NULL, 'CHAMS MOBILE', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(795, 'NR0106', NULL, 'GREENBANK MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(796, 'NR0227', NULL, 'COASTLINE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(797, 'NR0011', NULL, 'REFUGE MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(798, 'NR0132', NULL, 'ALPHAKAPITAL MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(799, 'NR0253', NULL, 'Moneymaster PSB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(800, 'NR0012', NULL, 'FBNQUEST MERCHANT BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(801, 'NR0133', NULL, 'MUTUAL TRUST MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(802, 'NR0254', NULL, 'MOZFIN MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(803, 'NR0013', NULL, 'INFINITY TRUST MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(804, 'NR0255', NULL, 'NEPTUNE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(805, 'NR0014', NULL, 'HAGGAI MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(806, 'NR0135', NULL, 'TAJ BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(807, 'NR0256', NULL, 'NEW GOLDEN PASTURES MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(808, 'NR0250', NULL, 'MAYFAIR MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(809, 'NR0251', NULL, 'MAYFRESH MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(810, 'NR0010', NULL, 'ABBEY MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(811, 'NR0131', NULL, 'PILLAR MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(812, 'NR0252', NULL, 'MOLUSI MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(813, 'NR0019', NULL, 'PLATINUM MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(814, 'NR0015', NULL, 'FIRST GENERATION MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(815, 'NR0257', NULL, 'NUTURE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(816, 'NR0016', NULL, 'CELLULANT', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(817, 'NR0137', NULL, 'JAIZ BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(818, 'NR0258', NULL, 'NWANNEGADI MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(819, 'NR0017', NULL, 'BRENT MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(820, 'NR0259', NULL, 'OCHE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(821, 'NR0018', NULL, 'LBIC MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(822, 'NR0139', NULL, 'GROOMING MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(823, 'NR0121', NULL, 'OKPOGA MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(824, 'NR0242', NULL, 'ILISAN MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(825, 'NR0001', NULL, 'GT BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(826, 'NR0122', NULL, 'SPARKLE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(827, 'NR0243', NULL, 'INTELLFIN', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(828, 'NR0123', NULL, 'ASSET MATRIX', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(829, 'NR0244', NULL, 'INTERLAND MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(830, 'NR0003', NULL, 'EVANGEL MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(831, 'NR0124', NULL, 'ESO-E MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(832, 'NR0245', NULL, 'ISALEOYO MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(833, 'NR0240', NULL, 'HEADWAY MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(834, 'NR0120', NULL, 'ARISE MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(835, 'NR0241', NULL, 'IKENNE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(836, 'NR0008', NULL, 'NPF MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(837, 'NR0129', NULL, 'SAFE HAVEN MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(838, 'NR0009', NULL, 'GATEWAY MORTGAGE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(839, 'NR0004', NULL, 'SULSAP MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(840, 'NR0125', NULL, 'DAYLIGHT MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(841, 'NR0246', NULL, 'Lagos Building Investment Company Plc.', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(842, 'NR0005', NULL, 'BRIGHTWAY MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(843, 'NR0126', NULL, 'FIRST OPTION MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(844, 'NR0247', NULL, 'LEGEND MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(845, 'NR0006', NULL, 'HACKMAN MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(846, 'NR0248', NULL, 'Letshego MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(847, 'NR0007', NULL, 'CORONATION MERCHANT BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(848, 'NR0128', NULL, 'PETRA MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(849, 'NR0249', NULL, 'MANNY MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(850, 'NR0210', NULL, 'FCMB EASY ACCOUNT', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(851, 'NR0211', NULL, 'CONTEC GLOBAL', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(852, 'NR0212', NULL, 'NOVA MERCHANT BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(853, 'NR0217', NULL, 'CITI BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(854, 'NR0218', NULL, 'WETLAND MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(856, 'NR0214', NULL, 'ASO SAVINGS AND LOANS', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(857, 'NR0215', NULL, 'GOWANS MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(858, 'NR0216', NULL, 'TRUSTBANC J6 MICROFINANCE BANK LIMITED', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(859, 'NR0200', NULL, 'PECAN TRUST MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(860, 'NR0201', NULL, 'ALEKUN MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(861, 'NR0206', NULL, 'KEYSTONE BANK PLC', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(862, 'NR0207', NULL, 'VTNETWORK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(863, 'NR0209', NULL, 'STANDARD CHARTERED BANK PLC', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(864, 'NR0202', NULL, 'ROYAL EXCHANGE MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(865, 'NR0203', NULL, 'PERSONAL TRUST MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(866, 'NR0204', NULL, 'MICROCRED MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(867, 'NR0205', NULL, 'VISA MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(868, 'NR0081', NULL, 'IRL MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(869, 'NR0082', NULL, 'TRIDENT MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(870, 'NR0083', NULL, 'ADEYEMI COLLEGE STAFF MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(871, 'NR0077', NULL, 'APEKS MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(872, 'NR0198', NULL, 'RICHWAY MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(873, 'NR0078', NULL, 'AUCHI MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(874, 'NR0199', NULL, 'IMO MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(875, 'NR0079', NULL, 'BOWEN MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(876, 'NR0073', NULL, 'FULL RANGE MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(877, 'NR0195', NULL, 'AL-BARKAH MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(878, 'NR0075', NULL, 'NAVY MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(879, 'NR0196', NULL, 'ACCION MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(880, 'NR0076', NULL, 'YES MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(881, 'NR0197', NULL, 'ALLWORKERS MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(882, 'NR0190', NULL, 'CONSUMER MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(883, 'NR0191', NULL, 'UNN MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(884, 'NR0071', NULL, 'CIT MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(885, 'NR0192', NULL, 'EARTHOLEUM (QIK QIK)', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(886, 'NR0193', NULL, 'FIRST BANK OF NIGERIA PLC', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(887, 'NR0066', NULL, 'CHIKUM MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(888, 'NR0067', NULL, 'STELLAS MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(889, 'NR0068', NULL, 'CONPRO MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(891, 'NR0069', NULL, 'ABOVE ONLY MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(892, 'NR0062', NULL, 'IKIRE MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(893, 'NR0183', NULL, 'FIDELITY MOBILE', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(894, 'NR0063', NULL, 'TITAN TRUST BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(895, 'NR0184', NULL, 'ZENITH MOBILE', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(896, 'NR0064', NULL, 'SUNTRUST BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(897, 'NR0185', NULL, 'MONEYBOX', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(898, 'NR0065', NULL, 'QUICKFUND MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(899, 'NR0186', NULL, 'ZINTERNET - KONGAPAY', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(900, 'NR0099', NULL, 'AFEKHAFE MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(901, 'NR0096', NULL, 'PAGA', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(902, 'NR0098', NULL, 'OMIYE MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(903, 'NR0091', NULL, 'FCT MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(904, 'NR0092', NULL, 'HALA MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(905, 'NR0093', NULL, 'INFINITY MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(906, 'NR0094', NULL, 'EAGLE FLIGHT MFB', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(907, 'NR0090', NULL, 'ZENITH BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(908, 'NR0088', NULL, 'E-TRANZACT', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(909, 'NR0084', NULL, 'GT MOBILE MONEY', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(910, 'NR0085', NULL, 'ECOBANK NIGERIA PLC', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(911, 'NR0086', NULL, 'FETS (MY WALLET)', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(912, 'NR0087', NULL, 'PARKWAY (READY CASH)', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(913, 'NR0280', NULL, 'YOBE MICROFINANCE BANK', 0, '2024-05-21 21:23:05', '2024-05-21 21:23:05'),
(914, 'NR0160', NULL, 'SEED CAPITAL MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(915, 'NR0154', NULL, 'OMOLUABI MORTGAGE BANK PLC', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(916, 'NR0275', NULL, 'Unical Microfinance Bank', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(917, 'NR0034', NULL, 'REGENT MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(918, 'NR0035', NULL, 'NDIORAH MICROFINANCE BANK LTD.', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(921, 'NR0036', NULL, 'MONEYTRUST MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(922, 'NR0157', NULL, 'COVENANT MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(923, 'NR0278', NULL, 'VENTURE GARDEN NIGERIA LIMITED', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(924, 'NR0271', NULL, 'THINK FINANCE MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(925, 'NR0030', NULL, 'BC KASH MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(926, 'NR0151', NULL, 'ECOBANK XPRESS ACCOUNT', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(927, 'NR0272', NULL, 'TRUST MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(928, 'NR0031', NULL, 'SAFETRUST MORTGAGE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(929, 'NR0152', NULL, 'EKONDO MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(930, 'NR0273', NULL, 'U & C MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(931, 'NR0032', NULL, 'XSLNCE MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(932, 'NR0153', NULL, 'TEASY MOBILE', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(933, 'NR0274', NULL, 'UNAAB MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(934, 'NR0037', NULL, 'FIDELITY BANK PLC', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(935, 'NR0158', NULL, 'ACCESSMONEY', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(937, 'NR0159', NULL, 'SAGAMU MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(938, 'NR0039', NULL, 'IMPERIAL HOMES MORTGAGE BANK (FORMERLY GTHOMES)', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(939, 'NR0270', NULL, 'TAGPAY', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(940, 'NR0143', NULL, 'NIRSAL NATIONAL MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(941, 'NR0264', NULL, 'Rehoboth Microfinance bank', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(942, 'NR0023', NULL, 'JUBILEE LIFE', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(943, 'NR0144', NULL, 'ABU MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(944, 'NR0265', NULL, 'REPHIDIM MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(945, 'NR0024', NULL, 'PATRICK GOLD', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(946, 'NR0145', NULL, 'RENMONEY MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(947, 'NR0266', NULL, 'Rubies Micro-finance Bank', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(948, 'NR0267', NULL, 'SEEDVEST MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(949, 'NR0260', NULL, 'ONE FINANCE', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(952, 'NR0141', NULL, 'PENNYWISE MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(953, 'NR0262', NULL, 'PAGE MFBank', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(954, 'NR0021', NULL, 'GLOBUS BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(955, 'NR0263', NULL, 'PARALLEX', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(956, 'NR0026', NULL, 'Stanbic IBTC Bank', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(957, 'NR0147', NULL, 'BETA-ACCESS YELLO', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(958, 'NR0268', NULL, 'STANBIC IBTC @Ease WALLET', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(960, 'NR0148', NULL, 'TCF', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(962, 'NR0028', NULL, 'FIRST CITY MONUMENT BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(963, 'NR0149', NULL, 'BAINES CREDIT MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(964, 'NR0029', NULL, 'PURPLEMONEY MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(965, 'NR0180', NULL, 'BOCTRUST MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(966, 'NR0060', NULL, 'GLORY MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(967, 'NR0181', NULL, 'HEDONMARK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(968, 'NR0061', NULL, 'FUTO MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(969, 'NR0182', NULL, 'FORTIS MOBILE', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(970, 'NR0055', NULL, 'FFS MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(971, 'NR0176', NULL, 'AMML MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(972, 'NR0056', NULL, 'PRESTIGE MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(973, 'NR0177', NULL, 'MICROVIS MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(974, 'NR0057', NULL, 'CEMCS MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(975, 'NR0178', NULL, 'EMPIRE TRUST MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(976, 'NR0058', NULL, 'MERIDIAN MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(977, 'NR0179', NULL, 'OHAFIA MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(978, 'NR0052', NULL, 'TRUSTFUND MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(979, 'NR0173', NULL, 'PAYATTITUDE ONLINE', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(980, 'NR0174', NULL, 'FINATRUST MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(981, 'NR0054', NULL, 'E-BARCS MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(982, 'NR0175', NULL, 'FORTIS MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(983, 'NR0059', NULL, 'CREDIT AFRIQUE MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(984, 'NR0050', NULL, 'VIRTUE MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(985, 'NR0171', NULL, 'FLUTTERWAVE TECHNOLOGY SOLUTIONS LIMITED', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(986, 'NR0044', NULL, 'RAND MERCHANT BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(987, 'NR0165', NULL, 'HERITAGE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(988, 'NR0045', NULL, 'OLABISI ONABANJO UNIVERSITY MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(990, 'NR0046', NULL, 'EMERALDS MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(991, 'NR0167', NULL, 'PAYSTACK PAYMENTS LIMITED', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(993, 'NR0161', NULL, 'ACCESS BANK PLC', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(994, 'NR0042', NULL, 'AG MORTGAGE BANK PLC', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(995, 'NR0163', NULL, 'BALOGUN GAMBARI MFB', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(996, 'NR0043', NULL, 'INNOVECTIVES KESH', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(997, 'NR0164', NULL, 'NEWDAWN MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(998, 'NR0048', NULL, 'AB MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(999, 'NR0049', NULL, 'LAVENDER MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06'),
(1001, 'NR0290', NULL, 'LOMA MICROFINANCE BANK', 0, '2024-05-21 21:23:06', '2024-05-21 21:23:06');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` text,
  `image` text,
  `slug` text NOT NULL,
  `author` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `bonuses`
--

CREATE TABLE `bonuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bonus_name` varchar(255) NOT NULL,
  `counter` int(11) DEFAULT '0' COMMENT 'user get service count',
  `set_service_counter` int(11) NOT NULL,
  `code` varchar(255) NOT NULL,
  `amount` decimal(28,2) NOT NULL DEFAULT '0.00',
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `bonuses`
--

INSERT INTO `bonuses` (`id`, `bonus_name`, `counter`, `set_service_counter`, `code`, `amount`, `status`, `created_at`, `updated_at`) VALUES
(5, 'Super-Bonus', 101, 1000, '12345678', '30.00', 'inactive', '2023-05-14 13:21:55', '2024-08-09 01:40:22'),
(8, 'esso-birth', 12, 50, 'HHHHFF', '200.00', 'active', '2023-07-03 14:49:31', '2024-09-01 17:52:50'),
(9, 'Esso-gift', 50, 50, 'Tb-gift-191', '0.00', 'inactive', '2023-07-07 14:06:51', '2024-08-09 01:40:22'),
(11, 'vip user active', 1, 1, '4GX8Q8NB2', '1000.00', 'inactive', '2023-09-14 16:33:13', '2024-08-09 01:40:22'),
(13, 'vip user active', 195, 500, 'EHA88GA4P', '100.00', 'inactive', '2023-09-17 10:00:48', '2024-08-09 01:40:22'),
(15, 'Vip user', 337, 500, 'EHASFZT2460', '100.00', 'inactive', '2023-09-19 10:03:58', '2024-08-09 01:40:22'),
(16, 'Hello', 0, 1000, 'GETEFDSFS', '500.00', 'active', '2024-08-09 01:39:56', '2024-08-09 01:40:23'),
(17, 'OK', 0, 100, 'ffjfjfOOE', '700.00', 'active', '2024-08-09 01:43:24', '2024-08-09 01:43:24'),
(18, 'Test', 0, 5, '426770', '1000.00', 'active', '2024-08-27 19:56:53', '2024-08-27 19:56:53');

-- --------------------------------------------------------

--
-- Table structure for table `bonus_ledgers`
--

CREATE TABLE `bonus_ledgers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `bonus_id` bigint(20) UNSIGNED NOT NULL,
  `bonus_code` varchar(255) NOT NULL,
  `amount` decimal(28,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `tag` varchar(255) DEFAULT NULL,
  `photo` text,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `tag`, `photo`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Normal', 'bonds', '/img/icon/king-blue.png', 'active', '2024-08-08 21:00:00', '2024-08-08 21:00:00'),
(2, 'Welfare', '1725182509', '/img/icon/king-white.png', 'active', '2024-08-08 21:00:00', '2024-09-01 10:21:49'),
(3, 'Activities', '1725182576', '/upload/vip/category/1725182576ZcH.png', 'active', '2024-08-08 21:00:00', '2024-09-01 10:22:56');

-- --------------------------------------------------------

--
-- Table structure for table `checkins`
--

CREATE TABLE `checkins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `date` varchar(255) NOT NULL,
  `amount` double(20,2) NOT NULL DEFAULT '0.00',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `checkin_types`
--

CREATE TABLE `checkin_types` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `vip_id` int(11) DEFAULT NULL,
  `amount` decimal(28,2) NOT NULL DEFAULT '0.00',
  `text_desc` text CHARACTER SET utf8 COLLATE utf8_unicode_ci,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `checkin_types`
--

INSERT INTO `checkin_types` (`id`, `name`, `vip_id`, `amount`, `text_desc`, `status`, `created_at`, `updated_at`) VALUES
(1, 'VIP 0', 1, '50.00', 'Today Divided reward amount', 'active', '2024-08-09 21:00:00', '2024-09-01 09:23:56'),
(2, 'VIP 1', 2, '100.00', 'Today Divided reward amount', 'active', '2024-08-09 21:00:00', '2024-09-01 09:24:37'),
(3, 'VIP 2', 3, '150.00', 'Today Divided reward amount', 'active', '2024-08-09 21:00:00', '2024-09-01 09:25:36'),
(4, 'VIP 3', 4, '200.00', 'Today Divided reward amount', 'active', '2024-08-09 21:00:00', '2024-09-01 09:26:29');

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `method_name` varchar(255) NOT NULL,
  `method_number` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `number` varchar(255) DEFAULT NULL COMMENT 'User Number',
  `amount` varchar(255) DEFAULT NULL COMMENT 'User Deposit Amount',
  `charge_amount` double(20,2) NOT NULL DEFAULT '0.00',
  `final_amount` double(20,2) NOT NULL DEFAULT '0.00',
  `data` text,
  `detail` text,
  `pay_link` text,
  `date` varchar(255) DEFAULT NULL,
  `feedback` text,
  `status` enum('pending','rejected','approved') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_03_16_074227_create_admins_table', 1),
(6, '2023_03_17_123007_create_packages_table', 2),
(8, '2023_03_27_103153_create_payment_methods_table', 3),
(10, '2023_03_28_074201_create_deposits_table', 4),
(11, '2023_03_28_142734_create_user_ledgers_table', 5),
(12, '2023_03_28_142802_create_admin_ledgers_table', 6),
(13, '2023_03_30_071745_create_vip_sliders_table', 7),
(14, '2023_03_30_150139_create_settings_table', 8),
(15, '2023_04_01_185541_create_bonuses_table', 9),
(16, '2023_04_01_205009_create_bonus_ledgers_table', 10),
(17, '2023_04_05_203304_create_purchases_table', 11),
(18, '2023_04_09_200835_create_minings_table', 12),
(19, '2023_06_17_105403_create_usdts_table', 13);

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

CREATE TABLE `notices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `notice_type` varchar(255) NOT NULL,
  `notice_title` varchar(255) NOT NULL,
  `notice_desc` text NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `notices`
--

INSERT INTO `notices` (`id`, `notice_type`, `notice_title`, `notice_desc`, `status`, `created_at`, `updated_at`) VALUES
(1, 'WARNING', 'RNGPawer', 'RNGPawer', 'active', '2023-04-16 00:31:49', '2023-05-03 15:39:35'),
(2, 'INFORMATION', 'RNGPawer', 'RNGPawer', 'active', '2023-04-16 00:32:25', '2023-05-03 15:38:43');

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `for_vip` tinyint(1) NOT NULL DEFAULT '1',
  `vip_id` int(11) DEFAULT NULL,
  `earn_type` enum('daily','days') DEFAULT 'daily',
  `name` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `currency` varchar(255) DEFAULT NULL,
  `price` double NOT NULL,
  `code` char(36) NOT NULL,
  `validity` varchar(255) NOT NULL COMMENT 'count days',
  `hours` int(11) NOT NULL DEFAULT '0' COMMENT 'hours',
  `interest` double(20,2) NOT NULL DEFAULT '0.00',
  `has_limit` tinyint(1) NOT NULL DEFAULT '0',
  `buy_limit` int(11) NOT NULL DEFAULT '1',
  `p_status` varchar(255) DEFAULT 'in_stock',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `is_default` enum('1','0') NOT NULL DEFAULT '0',
  `desc` longtext,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `category_id`, `for_vip`, `vip_id`, `earn_type`, `name`, `title`, `photo`, `currency`, `price`, `code`, `validity`, `hours`, `interest`, `has_limit`, `buy_limit`, `p_status`, `status`, `is_default`, `desc`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 2, 'daily', '10KWH High Capacity Lithium', 'Buy a Product', '/upload/package/17251381949mI.jpeg', 'NGN', 2500, 'kvExJhO5VtN73iPRSYG10gKASXgLmS', '36', 72, 500.00, 1, 3, 'in_stock', 'active', '0', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia,\nmolestiae quas vel sint commodi repudiandae consequuntur voluptatum laborum\nnumquam blanditiis harum quisquam eius sed odit fugiat iusto fuga praesentium\noptio, eaque rerum! Provident similique accusantium nemo autem. Veritatis\nobcaecati tenetur iure eius earum ut molestias architecto voluptate aliquam\nnihil, eveniet aliquid culpa officia aut! Impedit sit sunt quaerat, odit,\ntenetur error, harum nesciunt ipsum debitis quas aliquid. Reprehenderit,', '2022-08-30 18:19:44', '2024-09-01 16:35:11'),
(2, 1, 0, 3, 'daily', '12KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725146995RV2.png', 'NGN', 6000, '5UuHAPeLt7Zy885RQw7GCS9Lswk0ct', '36', 480, 1500.00, 1, 3, 'in_stock', 'active', '0', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia,\nmolestiae quas vel sint commodi repudiandae consequuntur voluptatum laborum\nnumquam blanditiis harum quisquam eius sed odit fugiat iusto fuga praesentium\noptio, eaque rerum! Provident similique accusantium nemo autem. Veritatis\nobcaecati tenetur iure eius earum ut molestias architecto voluptate aliquam\nnihil, eveniet aliquid culpa officia aut! Impedit sit sunt quaerat, odit,\ntenetur error, harum nesciunt ipsum debitis quas aliquid. Reprehenderit,', '2023-03-17 09:53:32', '2024-09-01 02:09:38'),
(4, 1, 0, 4, 'daily', '14KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147028YCi.jpeg', 'NGN', 12000, '9Kbz8jksIBWSPqchEYfCTrtcFJuLMz', '36', 720, 3000.00, 1, 3, 'in_stock', 'active', '0', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia,\nmolestiae quas vel sint commodi repudiandae consequuntur voluptatum laborum\nnumquam blanditiis harum quisquam eius sed odit fugiat iusto fuga praesentium\noptio, eaque rerum! Provident similique accusantium nemo autem. Veritatis\nobcaecati tenetur iure eius earum ut molestias architecto voluptate aliquam\nnihil, eveniet aliquid culpa officia aut! Impedit sit sunt quaerat, odit,\ntenetur error, harum nesciunt ipsum debitis quas aliquid. Reprehenderit,', '2023-04-08 09:46:00', '2024-09-01 02:35:02'),
(5, 1, 0, 5, 'daily', '16KWH high Capacity Lithium', 'Buy a Product', '/upload/package/172514705825U.jpeg', 'NGN', 20000, 'xZulH5cvEnE3xezmUf3MtBKUTwrWQ8', '36', 1440, 5000.00, 1, 3, 'in_stock', 'active', '0', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Maxime mollitia,\nmolestiae quas vel sint commodi repudiandae consequuntur voluptatum laborum\nnumquam blanditiis harum quisquam eius sed odit fugiat iusto fuga praesentium\noptio, eaque rerum! Provident similique accusantium nemo autem. Veritatis\nobcaecati tenetur iure eius earum ut molestias architecto voluptate aliquam\nnihil, eveniet aliquid culpa officia aut! Impedit sit sunt quaerat, odit,\ntenetur error, harum nesciunt ipsum debitis quas aliquid. Reprehenderit,', '2023-04-18 10:41:22', '2024-09-01 02:36:13'),
(6, 1, 0, 6, 'daily', '18KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147083IYs.jpeg', 'NGN', 50000, '1TqvGUcHF84WA9mr6EGGeTiDv6cvNb', '36', 3600, 16600.00, 1, 3, 'in_stock', 'active', '0', NULL, '2023-04-29 08:06:47', '2024-09-01 02:36:51'),
(7, 1, 0, 7, 'daily', '20KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147119vqk.png', 'NGN', 85000, 'CyOO5Lin8fJep98vTRFD47NzvoaAbx', '36', 456, 28330.00, 1, 3, 'in_stock', 'active', '0', NULL, '2023-05-02 09:08:08', '2024-09-01 02:37:18'),
(8, 1, 0, 8, 'daily', '21KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147156K9I.png', 'NGN', 120000, '5aLv7uY03fO4L4ycs7k9Y6V5KoLEIa', '36', 4560, 40000.00, 1, 3, 'in_stock', 'active', '0', NULL, '2023-06-21 15:19:57', '2024-09-01 02:37:45'),
(9, 1, 0, 9, 'daily', '22KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147257Zke.png', 'NGN', 220000, '8c9iH1F5OEGi5G2PxYuBWaC7k4esto', '36', 4800, 70000.00, 1, 3, 'in_stock', 'active', '0', NULL, '2023-06-21 15:22:29', '2024-09-01 02:38:12'),
(10, 1, 0, 10, 'daily', '23KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147289Q5y.png', 'NGN', 450000, 'ZOrO54GT8yb5XWBNlWnGMz1dpuf2hk', '36', 4800, 160000.00, 1, 3, 'in_stock', 'active', '0', NULL, '2023-06-21 15:25:02', '2024-09-01 02:38:45'),
(12, 1, 0, 11, 'daily', '24KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147321I4w.png', 'NGN', 550000, 'X882a9npHApJaYSpeUn6TXyrR6OWWb', '36', 0, 200000.00, 1, 3, 'in_stock', 'active', '0', NULL, '2024-09-01 00:23:20', '2024-09-01 02:39:20'),
(13, 1, 0, 12, 'daily', '25KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147346j4D.jpeg', 'NGN', 700000, 'WSGUtYSLPyrkfsBUpoDJ7mQbAHxhjV', '36', 0, 250000.00, 1, 3, 'in_stock', 'active', '0', NULL, '2024-09-01 00:25:00', '2024-09-01 02:40:08'),
(14, 1, 0, 13, 'daily', '26KWH high Capacity Lithium', 'Buy a Product', '/upload/package/1725147374MgR.jpeg', 'NGN', 1000000, 'zsFKA40skWpRylhmhpI1miYLRbRF0C', '36', 0, 350000.00, 1, 3, 'in_stock', 'active', '0', NULL, '2024-09-01 00:27:33', '2024-09-01 02:40:38'),
(15, 2, 0, 2, 'days', '01KWH high Capacity Lithium', 'bbi', '/upload/package/17251810541op.webp', 'NGN', 1500, 'vP7t7yAY5gTt5qcDOVeHV7hXGXut2M', '4', 0, 700.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 01:46:53', '2024-09-02 16:58:06'),
(16, 2, 0, 3, 'days', '68KWH high Capacity Lithium', 'buy', '/upload/package/1725181472nb2.webp', 'NGN', 9000, 'gIPMXosRK6VrxpCZHAchcFIlGx8zgM', '4', 0, 4000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 01:54:05', '2024-09-02 16:58:36'),
(17, 2, 0, 4, 'days', '542KWH high Capacity Lithium', 'HV', '/upload/package/1725181303qHr.png', 'NGN', 15000, 'DdOoIpDJJaNwfmXsrydxvQlpabQUXW', '4', 0, 5000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 02:57:19', '2024-09-02 17:02:02'),
(18, 2, 0, 5, 'days', '197KWH high Capacity Lithium', 'VH', '/upload/package/1725181340vCW.webp', 'NGN', 30000, 'pkoh5SQclEtpDOcqjmQdDZSh8QfAhb', '4', 0, 10000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 02:59:14', '2024-09-02 17:02:37'),
(19, 2, 0, 6, 'days', '14QSKWH high Capacity Lithium', 'SFACF', '/upload/package/1725181372hFa.png', 'NGN', 80000, 'DZngO7FdZv8gYSPIWgombeqPnJZmP4', '4', 0, 26666.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 03:03:47', '2024-09-02 16:59:14'),
(20, 2, 0, 7, 'days', '14KWH high Capacity Lithium', 'SFACF', '/upload/package/1725172652xjb.webp', 'NGN', 150000, 'YiPa3ERCjVZRp7qqGjEBiZQ1xFgi3l', '4', 0, 50000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 03:03:50', '2024-09-02 16:59:46'),
(21, 2, 0, 8, 'days', '18SKWH high Capacity Lithium', 'SFACF', '/upload/package/1725181436SEN.webp', 'NGN', 250000, 'eXesPx7Zew8N5XgLYmVn74xbEb2QS3', '4', 0, 83333.00, 1, 1, 'sold_out', 'active', '0', NULL, '2024-09-01 03:03:51', '2024-09-02 17:00:35'),
(22, 2, 0, 9, 'days', '14YKW high Capacity Lithium', 'SFACF', '/upload/package/1725181402Fzy.webp', 'NGN', 350000, 'hPJFPS4NAZKku0eEH8a704bd0DpaFo', '4', 0, 166666.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 03:03:51', '2024-09-02 16:46:51'),
(23, 2, 0, 10, 'days', '96KwH high Capacity Lithium', 'Buy', '/upload/package/1725173265Z1H.webp', 'NGN', 600000, 'DMZsfULqKcRjLv01YhtsXrShgPIq0N', '4', 0, 200000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 07:47:45', '2024-09-02 16:47:41'),
(24, 2, 0, 11, 'days', '89KWT high Capacity Lithium', 'Buy', '/upload/package/1725173372ddy.webp', 'NGN', 800000, 'EAPayrq0pVodnGofstmLZ4v6iNYraV', '3', 0, 400000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 07:49:32', '2024-09-02 16:48:35'),
(25, 2, 0, 12, 'days', '24YKW high Capacity Lithium', 'Buy', '/upload/package/1725173518GTH.webp', 'NGN', 1000000, 'gEU1cRRoqiyFKfIQTdbjMky2FPyxus', '3', 0, 500000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 07:51:58', '2024-09-02 16:52:54'),
(26, 2, 0, 13, 'days', '9028KWH high Capacity Lithium', 'Buy', '/upload/package/1725173657wXd.png', 'NGN', 1500000, 'PYKnuPTCrxWBQZkSlEwbc22GzEdsek', '3', 0, 750000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 07:54:17', '2024-09-02 16:53:27'),
(27, 3, 1, 2, 'daily', 'high Capacity Lithium1', 'Buy', '/upload/package/1725185867pnO.jpg', 'NGN', 2000, 'kqrko6JY2wzhOlCkGRVvqKwWKI0G0q', '1', 0, 3000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 10:14:13', '2024-09-03 06:29:04'),
(28, 3, 1, 3, 'daily', 'high Capacity Lithium2', 'buy', '/upload/package/1725185349DVo.jpg', 'NGN', 10000, 'bflXu9GytktFJ5NbZSvoiSG1kY7mri', '2', 0, 6500.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 11:09:09', '2024-09-03 06:30:51'),
(29, 3, 1, 4, 'daily', 'high Capacity Lithium3', 'buy', '/upload/package/1725185497ROX.jpg', 'NGN', 50000, 'HubACnWa4XjzbDozgBPs9GrNVX0MDw', '2', 0, 30000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 11:11:37', '2024-09-03 06:31:18'),
(30, 3, 1, 5, 'daily', 'Capacity Lithium4', 'buy', '/upload/package/1725185626OPR.jpg', 'NGN', 150000, 'Re2H0NIQzXL5LddMxsBLpCT9kejhBA', '2', 0, 80000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 11:13:46', '2024-09-03 06:31:37'),
(31, 3, 1, 6, 'daily', 'high Capacity Lithium5', 'buy', '/upload/package/172518582532P.jpg', 'NGN', 400000, '6Gik2FggdYSgrAiGOYGxWKvwvVzrqf', '2', 0, 250000.00, 1, 1, 'in_stock', 'active', '0', NULL, '2024-09-01 11:17:05', '2024-09-03 06:31:54');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(32) NOT NULL,
  `tag` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `photo` varchar(255) NOT NULL,
  `number` varchar(15) NOT NULL,
  `minimum_recharge` double NOT NULL,
  `maximum_recharge` double NOT NULL,
  `recharge_charge` double NOT NULL,
  `minimum_withdraw` double NOT NULL,
  `maximum_withdraw` double NOT NULL,
  `withdraw_charge` double NOT NULL,
  `auto` tinyint(4) NOT NULL DEFAULT '0',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `tag`, `type`, `photo`, `number`, `minimum_recharge`, `maximum_recharge`, `recharge_charge`, `minimum_withdraw`, `maximum_withdraw`, `withdraw_charge`, `auto`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Shipay', 'gtr', 'bank', '/upload/method/1717975410TLz.png', '01832539630', 1500, 1000000000000, 0, 1000, 50000, 5, 1, 'active', '2023-09-15 10:48:03', '2024-09-01 22:46:59');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `earn_type` enum('daily','days') NOT NULL DEFAULT 'daily',
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `package_id` bigint(20) UNSIGNED NOT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `hours` varchar(255) DEFAULT '0',
  `days` int(11) NOT NULL DEFAULT '0',
  `interest` double(20,2) NOT NULL DEFAULT '0.00',
  `date` varchar(255) NOT NULL,
  `note` text,
  `status` enum('active','inactive','pending') NOT NULL DEFAULT 'pending',
  `validity` datetime DEFAULT NULL,
  `count_return` int(11) NOT NULL DEFAULT '0',
  `next_return_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `rebates`
--

CREATE TABLE `rebates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `interest_commission1` double NOT NULL,
  `interest_commission2` double NOT NULL,
  `interest_commission3` double NOT NULL,
  `earn_first_level` int(11) NOT NULL DEFAULT '0',
  `earn_second_level` int(11) NOT NULL DEFAULT '0',
  `earn_third_level` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `rebates`
--

INSERT INTO `rebates` (`id`, `interest_commission1`, `interest_commission2`, `interest_commission3`, `earn_first_level`, `earn_second_level`, `earn_third_level`, `created_at`, `updated_at`) VALUES
(1, 20, 5, 1, 3, 2, 1, NULL, '2024-09-02 08:18:05');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cur_text` varchar(255) DEFAULT NULL,
  `cur_sym` varchar(255) DEFAULT NULL,
  `logo` varchar(255) NOT NULL,
  `favicon` varchar(255) NOT NULL,
  `site_name` varchar(255) NOT NULL,
  `force_ssl` tinyint(1) NOT NULL DEFAULT '0',
  `minimum_deposit` double(20,2) NOT NULL DEFAULT '0.00',
  `site_title` varchar(255) NOT NULL,
  `welcome_bonus` double(20,2) NOT NULL DEFAULT '0.00',
  `minimum_withdraw` int(11) NOT NULL DEFAULT '0',
  `maximum_withdraw` int(11) NOT NULL DEFAULT '0',
  `withdraw_charge` int(11) NOT NULL DEFAULT '0',
  `telegram` varchar(255) DEFAULT NULL,
  `telegram_channel` varchar(255) NOT NULL,
  `company_dob` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `usdt_address` varchar(255) DEFAULT NULL,
  `checkin_bonus` double(20,2) NOT NULL DEFAULT '0.00',
  `rate` double(20,2) DEFAULT '0.00',
  `income_summery` longtext,
  `task_summery` longtext,
  `purchase_summery` longtext,
  `invite_summery` text,
  `invite_summery_2` text,
  `invite_summery_3` text,
  `w_one` varchar(255) DEFAULT NULL,
  `w_two` varchar(250) DEFAULT NULL,
  `w_three` varchar(255) DEFAULT NULL,
  `auto_deposit` tinyint(4) NOT NULL DEFAULT '0',
  `auto_transfer` tinyint(4) NOT NULL DEFAULT '0',
  `auto_transfer_default` varchar(255) DEFAULT NULL,
  `open_deposit` tinyint(1) NOT NULL DEFAULT '0',
  `open_payout` tinyint(1) NOT NULL DEFAULT '0',
  `shpay_mchtId` varchar(255) DEFAULT NULL,
  `shpay_appId` varchar(255) DEFAULT NULL,
  `shpay_secret_key` varchar(255) DEFAULT NULL,
  `gtr_mchtId` varchar(255) DEFAULT NULL,
  `gtr_appId` varchar(255) DEFAULT NULL,
  `gtr_secret_key` varchar(255) DEFAULT NULL,
  `minimum_withdraw_usdt` int(11) NOT NULL,
  `maximum_withdraw_usdt` int(11) NOT NULL,
  `withdraw_charge_usdt` int(11) NOT NULL,
  `recharge_notice` text,
  `withdraw_notice` text,
  `about` longtext,
  `popup_message` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `cur_text`, `cur_sym`, `logo`, `favicon`, `site_name`, `force_ssl`, `minimum_deposit`, `site_title`, `welcome_bonus`, `minimum_withdraw`, `maximum_withdraw`, `withdraw_charge`, `telegram`, `telegram_channel`, `company_dob`, `whatsapp`, `usdt_address`, `checkin_bonus`, `rate`, `income_summery`, `task_summery`, `purchase_summery`, `invite_summery`, `invite_summery_2`, `invite_summery_3`, `w_one`, `w_two`, `w_three`, `auto_deposit`, `auto_transfer`, `auto_transfer_default`, `open_deposit`, `open_payout`, `shpay_mchtId`, `shpay_appId`, `shpay_secret_key`, `gtr_mchtId`, `gtr_appId`, `gtr_secret_key`, `minimum_withdraw_usdt`, `maximum_withdraw_usdt`, `withdraw_charge_usdt`, `recharge_notice`, `withdraw_notice`, `about`, `popup_message`, `created_at`, `updated_at`) VALUES
(1, 'NGN', '₦', '/upload/setting/1695291599FdO.jpg', '/upload/setting/1695284808r37.jpeg', 'Sunwave Token', 1, 1000.00, 'income unlimited money', 200.00, 1000, 500000, 5, 'https://t.me/+zj_lzFqTb71mNzY8', 'https://demo.com', '2021-03-17 17:03:22', 'https://t.me/sunwavetokenchannel', NULL, 100.00, NULL, '<p> Daily income is available exactly after 24hours from your purchase time </p>', 'When you invite your friends and when your friend buys product, he will earn daily daily you can get daily profit from his daily earnings it is in first level, 10% you will get, in second level you will get 6%, in third level you will get 3%.', '<p>Earn seamlessly and withdraw instantly to your local bank account</p>', '<p>Promotion Commission ratio</p>\r\n            <p>Direct refferal (level 1):20%</p>\r\n            <p>Indirect refferal (level 2):5%</p>\r\n            <p>Indirect recommendation (level 3):1%</p>', '<p>If you invite A to invest successfully, you will get a reward of 20%of A’s total investment.</p>\r\n            <p>A invites B , you will get 5% of B’s total</p>', '<p>Rebate commission</p>\r\n            <p>Direct refferal (level 1):3%</p>\r\n            <p>Indirect refferal (level 2):2%</p>\r\n            <p>Indirect recommendation (level 3):1%</p>', 'Telegram Group', 'WhatsApp Group', 'https://t.me/ehaapp_official_group', 1, 1, 'gtr', 1, 1, 'ffgdgdg', 'fgdgdg', 'opoii', 'xxxxxxxx', '4i154692', 'xxxxx', 6, 1000, 0, '<p>&nbsp;Follow the steps below to recharge properly.</p><p><br></p><p>1. You can recharge a minimum of N1,500</p><p><br></p><p>2. In the next step, copy the transaction ID to ensure your recharge funds are processed correctly, and then submit your recharge order.</p><p><br></p><p>3. Please, wait 1-5 minutes after completing the recharge then you\'d have your deposit successful.&nbsp;</p>', '<p>1. Follow the below steps to make your withdrawal in the correct manner</p>\r\n                    <p>2. You fill your bank account information to withdraw correctly</p>\r\n                    <p>3.You can make minimum withdrawal of NGN 1000</p>\r\n                    <p>4. Withdrawals commission 5%</p>\r\n                    <p>5. When you withdraw, each member withdrawal is usually successful within 1- 30 minutes, may take an additional 1-2 hours.</p>', '<p>We are a prominent UK-based financial services group with over 25 years of history and a distinctive portfolio of well-known brands.</p>', 'This are test about us', '2022-01-18 11:03:22', '2024-09-17 11:02:45');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `type_id` int(11) DEFAULT NULL,
  `for_vip` tinyint(1) NOT NULL DEFAULT '0',
  `vip_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `number` int(11) DEFAULT NULL,
  `amount` decimal(28,2) NOT NULL DEFAULT '0.00',
  `text_desc` text CHARACTER SET utf8 COLLATE utf8_unicode_ci,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `type_id`, `for_vip`, `vip_id`, `name`, `number`, `amount`, `text_desc`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 2, 'Invitation Activation Task Reward', 50, '100.00', 'Invite 50 persons  to register within 24hrs and earn ₦100', 'active', '2024-08-09 21:00:00', '2024-09-02 10:10:41'),
(2, 1, 0, 3, 'Invitation Activation Task Reward', 100, '200.00', 'Invite 100 persons  to register within 24hrs and earn ₦200', 'active', '2024-08-09 21:00:00', '2024-09-02 10:11:44'),
(3, 1, 0, 4, 'Invitation Activation Task Reward', 150, '250.00', 'Invite 150 persons  to register within 24hrs and earn ₦250', 'active', '2024-08-09 21:00:00', '2024-09-02 11:50:48'),
(4, 1, 0, 5, 'Invitation Activation Task Reward', 200, '300.00', 'Invite 200 persons  to register within 24hrs and earn ₦300', 'active', '2024-09-01 00:54:19', '2024-09-02 10:15:47');

-- --------------------------------------------------------

--
-- Table structure for table `task_ledgers`
--

CREATE TABLE `task_ledgers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(28,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `task_types`
--

CREATE TABLE `task_types` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `tag` varchar(255) DEFAULT NULL,
  `photo` text,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `task_types`
--

INSERT INTO `task_types` (`id`, `name`, `tag`, `photo`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Invite', 'invite', '/img/icon/naira.png', 'active', '2024-08-08 21:00:00', '2024-08-08 21:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `usdts`
--

CREATE TABLE `usdts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `amount` double NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ref_by` varchar(255) DEFAULT NULL,
  `ref_id` varchar(255) NOT NULL,
  `phone` varchar(200) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `package_id` int(11) NOT NULL DEFAULT '1' COMMENT 'default when user registration',
  `balance` double(20,4) NOT NULL DEFAULT '0.0000',
  `income` double(20,2) NOT NULL DEFAULT '0.00',
  `receive_able_amount` double(20,4) NOT NULL DEFAULT '0.0000',
  `photo` varchar(255) DEFAULT NULL,
  `gateway_method` varchar(50) DEFAULT NULL,
  `gateway_number` varchar(50) DEFAULT NULL,
  `gateway_name` varchar(200) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `code` varchar(50) DEFAULT NULL,
  `bonus_code` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `usdt_name` varchar(255) DEFAULT NULL,
  `usdt_number` varchar(250) DEFAULT NULL,
  `usdt_password` varchar(255) DEFAULT NULL,
  `bdt_password` varchar(255) DEFAULT NULL,
  `open_deposit` tinyint(1) NOT NULL DEFAULT '1',
  `open_payout` tinyint(1) NOT NULL DEFAULT '1',
  `receive_daily_earn` tinyint(1) NOT NULL DEFAULT '1',
  `vip_id` int(11) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `user_ledgers`
--

CREATE TABLE `user_ledgers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `get_balance_from_user_id` bigint(20) DEFAULT NULL,
  `reason` varchar(255) NOT NULL,
  `perticulation` varchar(255) DEFAULT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `debit` double NOT NULL DEFAULT '0',
  `credit` double NOT NULL DEFAULT '0',
  `is_usdt` varchar(200) NOT NULL DEFAULT 'yes',
  `status` enum('pending','approved','rejected','default') NOT NULL DEFAULT 'default',
  `step` varchar(255) DEFAULT NULL,
  `date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `vip_sliders`
--

CREATE TABLE `vip_sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `photo` varchar(255) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `page_type` enum('home_page','vip_page') NOT NULL DEFAULT 'home_page',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `vip_sliders`
--

INSERT INTO `vip_sliders` (`id`, `photo`, `status`, `page_type`, `created_at`, `updated_at`) VALUES
(5, '/upload/slider/1725137564eRl.jpeg', 'active', 'home_page', '2024-08-31 21:52:44', '2024-08-31 21:52:44'),
(6, '/upload/slider/1725137585fA1.jpeg', 'active', 'home_page', '2024-08-31 21:53:05', '2024-08-31 21:53:05'),
(7, '/upload/slider/17251376313yt.jpeg', 'active', 'home_page', '2024-08-31 21:53:51', '2024-08-31 21:53:51');

-- --------------------------------------------------------

--
-- Table structure for table `vip_types`
--

CREATE TABLE `vip_types` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `level` varchar(255) DEFAULT NULL,
  `amount` decimal(28,2) NOT NULL DEFAULT '0.00',
  `text_desc` text CHARACTER SET utf8 COLLATE utf8_unicode_ci,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vip_types`
--

INSERT INTO `vip_types` (`id`, `name`, `level`, `amount`, `text_desc`, `status`, `created_at`, `updated_at`) VALUES
(1, 'VIP 0', '0', '0.00', 'Complete registration to become a member', 'active', '2024-08-09 21:00:00', '2024-08-09 21:00:00'),
(2, 'VIP 1', '1', '2500.00', 'When investment reaches NGN 1,500', 'active', '2024-08-09 21:00:00', '2024-09-01 16:46:53'),
(3, 'VIP 2', '2', '6000.00', 'When investment reaches NGN 6,000', 'active', '2024-08-09 21:00:00', '2024-09-01 02:21:46'),
(4, 'VIP 3', '3', '12000.00', 'When investment reaches NGN 12,000', 'active', '2024-08-09 21:00:00', '2024-09-01 02:24:42'),
(5, 'VIP 4', '4', '20000.00', 'When investment reaches NGN 20,000', 'active', '2024-09-01 00:01:49', '2024-09-01 02:25:40'),
(6, 'VIP 5', '5', '50000.00', 'When investment reaches NGN 50,000', 'active', '2024-09-01 02:05:29', '2024-09-01 02:26:30'),
(7, 'VIP 6', '6', '85000.00', 'When investment reaches NGN 85,000', 'active', '2024-09-01 02:27:19', '2024-09-01 02:27:19'),
(8, 'VIP 7', '7', '120000.00', 'When investment reaches NGN 120,000', 'active', '2024-09-01 02:28:35', '2024-09-01 02:28:35'),
(9, 'VIP 8', '8', '220000.00', 'When investment reaches NGN 220,000', 'active', '2024-09-01 02:29:36', '2024-09-01 02:29:36'),
(10, 'VIP 9', '9', '450000.00', 'When investment reaches NGN 450,000', 'active', '2024-09-01 02:30:50', '2024-09-01 02:30:50'),
(11, 'VIP 10', '10', '550000.00', 'When investment reaches NGN 550,000', 'active', '2024-09-01 02:31:33', '2024-09-01 02:31:56'),
(12, 'VIP 11', '11', '700000.00', 'When investment reaches NGN 700,000', 'active', '2024-09-01 02:32:44', '2024-09-01 02:32:44'),
(13, 'VIP 12', '12', '1000000.00', 'When investment reaches NGN 1,000,000', 'active', '2024-09-01 02:33:58', '2024-09-01 02:33:58');

-- --------------------------------------------------------

--
-- Table structure for table `withdrawals`
--

CREATE TABLE `withdrawals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_method_id` varchar(255) DEFAULT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `number` varchar(255) DEFAULT NULL,
  `amount` decimal(20,2) NOT NULL DEFAULT '0.00',
  `usdt` double(20,2) NOT NULL DEFAULT '0.00',
  `currency` varchar(40) NOT NULL,
  `rate` decimal(20,2) NOT NULL DEFAULT '0.00',
  `charge` decimal(20,2) NOT NULL DEFAULT '0.00',
  `trx` varchar(40) DEFAULT NULL,
  `final_amount` decimal(20,2) NOT NULL DEFAULT '0.00',
  `after_charge` decimal(20,2) NOT NULL DEFAULT '0.00',
  `withdraw_information` text,
  `account_info` text,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending' COMMENT '1=>success, 2=>pending, 3=>cancel,  ',
  `admin_feedback` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `withdrawals`
--

INSERT INTO `withdrawals` (`id`, `payment_method_id`, `user_id`, `number`, `amount`, `usdt`, `currency`, `rate`, `charge`, `trx`, `final_amount`, `after_charge`, `withdraw_information`, `account_info`, `status`, `admin_feedback`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, '8138317494', '1250.00', 0.00, 'NGN', '0.00', '62.50', '79048', '1187.50', '0.00', NULL, '{\"bank_account\":\"8138317494\",\"full_name\":\"200512\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-01 23:32:08', '2024-09-01 23:32:08'),
(2, NULL, 6, '8075904737', '30300.00', 0.00, 'NGN', '0.00', '1515.00', '6425', '28785.00', '0.00', NULL, '{\"bank_account\":\"8075904737\",\"full_name\":\"yusuf aminu\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 07:01:12', '2024-09-02 08:22:44'),
(3, NULL, 2, '8091557122', '30200.00', 0.00, 'NGN', '0.00', '1510.00', '44285', '28690.00', '0.00', NULL, '{\"bank_account\":\"8091557122\",\"full_name\":\"IBRAHIM ABDULLAHI\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 08:10:22', '2024-09-02 08:10:22'),
(4, NULL, 5, '7041220047', '30200.00', 0.00, 'NGN', '0.00', '1510.00', '65954', '28690.00', '0.00', NULL, '{\"bank_account\":\"7041220047\",\"full_name\":\"Abdullbasid abdullahi\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 08:10:30', '2024-09-02 08:10:30'),
(5, NULL, 4, '7062549905', '2700.00', 0.00, 'NGN', '0.00', '135.00', '35014', '2565.00', '0.00', NULL, '{\"bank_account\":\"7062549905\",\"full_name\":\"Abubakar Nuhu Muhammad\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 08:14:52', '2024-09-02 08:14:52'),
(6, NULL, 4, '7062549905', '7550.00', 0.00, 'NGN', '0.00', '377.50', '24834', '7172.50', '0.00', NULL, '{\"bank_account\":\"7062549905\",\"full_name\":\"Abubakar Nuhu Muhammad\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 08:22:02', '2024-09-02 08:22:02'),
(7, NULL, 4, '7062549905', '20000.00', 0.00, 'NGN', '0.00', '1000.00', '70020', '19000.00', '0.00', NULL, '{\"bank_account\":\"7062549905\",\"full_name\":\"Abubakar Nuhu Muhammad\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 08:46:52', '2024-09-02 08:46:52'),
(8, NULL, 86, '9039699764', '5200.00', 0.00, 'NGN', '0.00', '260.00', '81810', '4940.00', '0.00', NULL, '{\"bank_account\":\"9039699764\",\"full_name\":\"Ismail Ahmad\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'approved', NULL, '2024-09-02 09:47:16', '2024-09-02 09:47:16'),
(9, NULL, 1, '8138317494', '6050.00', 0.00, 'NGN', '0.00', '302.50', '4819', '5747.50', '0.00', NULL, '{\"bank_account\":\"8138317494\",\"full_name\":\"200512\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-02 14:56:59', '2024-09-02 14:56:59'),
(10, NULL, 1, '8138317494', '6100.00', 0.00, 'NGN', '0.00', '305.00', '1753', '5795.00', '0.00', NULL, '{\"bank_account\":\"8138317494\",\"full_name\":\"200512\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', 'sunwave', '2024-09-02 21:32:15', '2024-09-02 22:05:23'),
(11, NULL, 1, '8138317494', '2000.00', 0.00, 'NGN', '0.00', '100.00', '5730', '1900.00', '0.00', NULL, '{\"bank_account\":\"8138317494\",\"full_name\":\"200512\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-02 22:22:21', '2024-09-02 22:22:21'),
(12, NULL, 1, '8138317494', '2000.00', 0.00, 'NGN', '0.00', '100.00', '34575', '1900.00', '0.00', NULL, '{\"bank_account\":\"8138317494\",\"full_name\":\"200512\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'rejected', NULL, '2024-09-02 22:23:08', '2024-09-02 22:24:23'),
(13, NULL, 1, '8138317494', '2550.00', 0.00, 'NGN', '0.00', '127.50', '85249', '2422.50', '0.00', NULL, '{\"bank_account\":\"8138317494\",\"full_name\":\"200512\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-03 10:20:09', '2024-09-03 10:20:09'),
(14, NULL, 143, '3142554097', '5000.00', 0.00, 'NGN', '0.00', '250.00', '53426', '4750.00', '0.00', NULL, '{\"bank_account\":\"3142554097\",\"full_name\":\"Zailani Muhammad yusuf\",\"bank_name\":\"First Bank PLC\",\"bank_code\":\"011\"}', 'approved', NULL, '2024-09-03 13:01:40', '2024-09-03 13:01:40'),
(15, NULL, 152, '0086531440', '1850.00', 0.00, 'NGN', '0.00', '92.50', '40835', '1757.50', '0.00', NULL, '{\"bank_account\":\"0086531440\",\"full_name\":\"Umennadike Joy Nwabugo\",\"bank_name\":\"Access Bank\",\"bank_code\":\"044\"}', 'approved', NULL, '2024-09-03 13:09:29', '2024-09-03 13:09:29'),
(16, NULL, 167, '9151298701', '1500.00', 0.00, 'NGN', '0.00', '75.00', '86928', '1425.00', '0.00', NULL, '{\"bank_account\":\"9151298701\",\"full_name\":\"Favour Chinenye Tochukwu\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-06 08:32:44', '2024-09-06 08:32:44'),
(17, NULL, 294, '9014322030', '2000.00', 0.00, 'NGN', '0.00', '100.00', '11576', '1900.00', '0.00', NULL, '{\"bank_account\":\"9014322030\",\"full_name\":\"Francis Chukwuemeka Chukwude\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-06 22:10:50', '2024-09-06 22:10:50'),
(18, NULL, 152, '0086531440', '4800.00', 0.00, 'NGN', '0.00', '240.00', '44765', '4560.00', '0.00', NULL, '{\"bank_account\":\"0086531440\",\"full_name\":\"Umennadike Joy Nwabugo\",\"bank_name\":\"Access Bank\",\"bank_code\":\"044\"}', 'approved', NULL, '2024-09-06 23:25:42', '2024-09-06 23:25:42'),
(19, NULL, 167, '9151298701', '10000.00', 0.00, 'NGN', '0.00', '500.00', '7276', '9500.00', '0.00', NULL, '{\"bank_account\":\"9151298701\",\"full_name\":\"Favour Chinenye Tochukwu\",\"bank_name\":\"Opay (Paycom)\",\"bank_code\":\"100004\"}', 'approved', NULL, '2024-09-07 10:58:52', '2024-09-07 10:58:52'),
(20, NULL, 221, '7073665384', '2100.00', 0.00, 'NGN', '0.00', '105.00', '67115', '1995.00', '0.00', NULL, '{\"bank_account\":\"7073665384\",\"full_name\":\"Ridwan Adeshola Taofeek\",\"bank_name\":\"PALMPAY\",\"bank_code\":\"100033\"}', 'rejected', NULL, '2024-09-09 08:59:38', '2024-09-09 09:32:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `admin_ledgers`
--
ALTER TABLE `admin_ledgers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank`
--
ALTER TABLE `bank`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank_lists`
--
ALTER TABLE `bank_lists`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bonuses`
--
ALTER TABLE `bonuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bonus_ledgers`
--
ALTER TABLE `bonus_ledgers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `checkins`
--
ALTER TABLE `checkins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `checkins_user_id_foreign` (`user_id`);

--
-- Indexes for table `checkin_types`
--
ALTER TABLE `checkin_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notices`
--
ALTER TABLE `notices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_user_id_foreign` (`user_id`),
  ADD KEY `purchases_package_id_foreign` (`package_id`);

--
-- Indexes for table `rebates`
--
ALTER TABLE `rebates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `task_ledgers`
--
ALTER TABLE `task_ledgers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `task_types`
--
ALTER TABLE `task_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `usdts`
--
ALTER TABLE `usdts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usdts_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_ledgers`
--
ALTER TABLE `user_ledgers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vip_sliders`
--
ALTER TABLE `vip_sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vip_types`
--
ALTER TABLE `vip_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_ledgers`
--
ALTER TABLE `admin_ledgers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank`
--
ALTER TABLE `bank`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank_lists`
--
ALTER TABLE `bank_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1002;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bonuses`
--
ALTER TABLE `bonuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `bonus_ledgers`
--
ALTER TABLE `bonus_ledgers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `checkins`
--
ALTER TABLE `checkins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `checkin_types`
--
ALTER TABLE `checkin_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `notices`
--
ALTER TABLE `notices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rebates`
--
ALTER TABLE `rebates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `task_ledgers`
--
ALTER TABLE `task_ledgers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_types`
--
ALTER TABLE `task_types`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `usdts`
--
ALTER TABLE `usdts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_ledgers`
--
ALTER TABLE `user_ledgers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vip_sliders`
--
ALTER TABLE `vip_sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `vip_types`
--
ALTER TABLE `vip_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `withdrawals`
--
ALTER TABLE `withdrawals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchases_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
