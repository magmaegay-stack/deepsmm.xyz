/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.0.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: smmpanel
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `admin_constants`
--

DROP TABLE IF EXISTS `admin_constants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_constants` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `paidRent` int(11) NOT NULL DEFAULT 1,
  `brand_logo` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_constants`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `admin_constants` WRITE;
/*!40000 ALTER TABLE `admin_constants` DISABLE KEYS */;
INSERT INTO `admin_constants` VALUES
(1,1,'\"\"');
/*!40000 ALTER TABLE `admin_constants` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_name` varchar(255) DEFAULT 'Super Admin',
  `username` varchar(255) NOT NULL DEFAULT 'admin',
  `admin_email` varchar(255) NOT NULL DEFAULT 'admin@admin.com',
  `telephone` varchar(50) DEFAULT '',
  `password` varchar(255) NOT NULL DEFAULT 'admin',
  `access` text DEFAULT NULL,
  `client_type` int(11) DEFAULT 2,
  `admin_type` int(11) DEFAULT 1,
  `two_factor` tinyint(1) DEFAULT 0,
  `two_factor_secret_key` varchar(255) DEFAULT NULL,
  `email_2fa` tinyint(1) DEFAULT 0,
  `secure_token` varchar(255) DEFAULT NULL,
  `chat_id` varchar(255) DEFAULT NULL,
  `login_date` datetime DEFAULT NULL,
  `login_ip` varchar(100) DEFAULT NULL,
  `register_date` datetime DEFAULT NULL,
  `mode` varchar(50) DEFAULT 'day',
  PRIMARY KEY (`admin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES
(1,'Super Admin','admin','admin@admin.com','','admin','{\"admin_access\":\"1\",\"users\":\"1\",\"orders\":\"1\",\"subscriptions\":\"1\",\"dripfeed\":\"1\",\"tasks\":\"1\",\"services\":\"1\",\"payments\":\"1\",\"tickets\":\"1\",\"reports\":\"1\",\"general_settings\":\"1\",\"pages\":\"1\",\"blog\":\"1\",\"seo\":\"1\",\"menu\":\"1\",\"subject\":\"1\",\"child_panels\":\"1\",\"payments_settings\":\"1\",\"bank_accounts\":\"1\",\"payments_bonus\":\"1\",\"alert_settings\":\"1\",\"providers\":\"1\",\"modules\":\"1\",\"themes\":\"1\",\"language\":\"1\",\"logs\":\"1\",\"update-prices\":\"1\",\"crons\":\"1\",\"provider_logs\":\"1\",\"guard_logs\":\"1\",\"admins\":\"1\",\"kuponlar\":\"1\",\"currency_settings\":\"1\"}',2,1,0,NULL,0,NULL,NULL,'2026-11-11 19:17:10','127.0.0.1','2026-11-11 10:55:46','day');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `allowed_admin_ip`
--

DROP TABLE IF EXISTS `allowed_admin_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `allowed_admin_ip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allowed_admin_ip`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `allowed_admin_ip` WRITE;
/*!40000 ALTER TABLE `allowed_admin_ip` DISABLE KEYS */;
INSERT INTO `allowed_admin_ip` VALUES
(1,'*'),
(2,'127.0.0.1'),
(3,'::1'),
(4,'*'),
(5,'127.0.0.1'),
(6,'::1'),
(7,'*'),
(8,'127.0.0.1'),
(9,'::1'),
(10,'*'),
(11,'127.0.0.1'),
(12,'::1'),
(13,'*'),
(14,'127.0.0.1'),
(15,'::1'),
(16,'*'),
(17,'127.0.0.1'),
(18,'::1'),
(19,'*'),
(20,'127.0.0.1'),
(21,'::1'),
(22,'*'),
(23,'127.0.0.1'),
(24,'::1'),
(25,'*'),
(26,'127.0.0.1'),
(27,'::1'),
(28,'*'),
(29,'127.0.0.1'),
(30,'::1'),
(31,'*'),
(32,'127.0.0.1'),
(33,'::1'),
(34,'*'),
(35,'127.0.0.1'),
(36,'::1'),
(37,'*'),
(38,'127.0.0.1'),
(39,'::1'),
(40,'*'),
(41,'127.0.0.1'),
(42,'::1'),
(43,'*'),
(44,'127.0.0.1'),
(45,'::1'),
(46,'*'),
(47,'127.0.0.1'),
(48,'::1'),
(49,'*'),
(50,'127.0.0.1'),
(51,'::1'),
(52,'*'),
(53,'127.0.0.1'),
(54,'::1'),
(55,'*'),
(56,'127.0.0.1'),
(57,'::1'),
(58,'*'),
(59,'127.0.0.1'),
(60,'::1'),
(61,'*'),
(62,'127.0.0.1'),
(63,'::1'),
(64,'*'),
(65,'127.0.0.1'),
(66,'::1'),
(67,'*'),
(68,'127.0.0.1'),
(69,'::1'),
(70,'*'),
(71,'127.0.0.1'),
(72,'::1'),
(73,'*'),
(74,'127.0.0.1'),
(75,'::1'),
(76,'*'),
(77,'127.0.0.1'),
(78,'::1'),
(79,'*'),
(80,'127.0.0.1'),
(81,'::1');
/*!40000 ALTER TABLE `allowed_admin_ip` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `bank_accounts`
--

DROP TABLE IF EXISTS `bank_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bank_name` varchar(225) NOT NULL,
  `bank_sube` varchar(225) NOT NULL,
  `bank_hesap` varchar(225) NOT NULL,
  `bank_iban` text DEFAULT NULL,
  `bank_alici` varchar(225) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank_accounts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `bank_accounts` WRITE;
/*!40000 ALTER TABLE `bank_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `bank_accounts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `blacklisted_ips`
--

DROP TABLE IF EXISTS `blacklisted_ips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `blacklisted_ips` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blacklisted_ips`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `blacklisted_ips` WRITE;
/*!40000 ALTER TABLE `blacklisted_ips` DISABLE KEYS */;
/*!40000 ALTER TABLE `blacklisted_ips` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `blogs`
--

DROP TABLE IF EXISTS `blogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `blogs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `blog_title` text DEFAULT NULL,
  `blog_image` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `blog_content` text DEFAULT NULL,
  `blog_created` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `url` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `blog_get` varchar(255) DEFAULT '',
  `title` varchar(255) DEFAULT '',
  `content` text DEFAULT NULL,
  `image_file` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `published_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blogs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `blogs` WRITE;
/*!40000 ALTER TABLE `blogs` DISABLE KEYS */;
/*!40000 ALTER TABLE `blogs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `broadcast_notifications`
--

DROP TABLE IF EXISTS `broadcast_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `broadcast_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `broadcast_id` int(11) DEFAULT 0,
  `client_id` int(11) DEFAULT 0,
  `is_read` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `broadcast_notifications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `broadcast_notifications` WRITE;
/*!40000 ALTER TABLE `broadcast_notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `broadcast_notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `broadcasts`
--

DROP TABLE IF EXISTS `broadcasts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `broadcasts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT '',
  `content` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `broadcasts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `broadcasts` WRITE;
/*!40000 ALTER TABLE `broadcasts` DISABLE KEYS */;
/*!40000 ALTER TABLE `broadcasts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` text NOT NULL,
  `name_lang` text NOT NULL,
  `category_line` double NOT NULL,
  `category_type` enum('1','2') NOT NULL DEFAULT '2',
  `category_secret` enum('1','2') NOT NULL DEFAULT '2',
  `category_deleted` tinyint(1) DEFAULT 0,
  `category_icon` text DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=282 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES
(201,'SEO','',1,'2','2',0,NULL),
(202,'EXCLUSIVE SERVICES','',2,'2','2',0,NULL),
(203,'Instagram 🇺🇸 AI Growth Package','',3,'2','2',0,NULL),
(204,'Instagram THREADS Likes','',4,'2','2',0,NULL),
(205,'Instagram THREADS Followers','',5,'2','2',0,NULL),
(206,'Instagram THREADS Shares / Comments','',6,'2','2',0,NULL),
(207,'Instagram TOP Services [EXCLUSIVE]','',7,'2','2',0,NULL),
(208,'Instagram Growth [Monthly Packages]','',8,'2','2',0,NULL),
(209,'Instagram NFT Services','',9,'2','2',0,NULL),
(210,'Instagram Engagement [PACKAGES]','',10,'2','2',0,NULL),
(211,'Instagram Likes','',11,'2','2',0,NULL),
(212,'Instagram Likes [BOTS]','',12,'2','2',0,NULL),
(213,'Instagram Likes [Targeted]','',13,'2','2',0,NULL),
(214,'Instagram Likes Per Minute','',14,'2','2',0,NULL),
(215,'Instagram POWER Likes [Latest Posts]','',15,'2','2',0,NULL),
(216,'Instagram Followers [Guaranteed]','',16,'2','2',0,NULL),
(217,'Instagram Followers [Not Guaranteed]','',17,'2','2',0,NULL),
(218,'Instagram Followers [Targeted]','',18,'2','2',0,NULL),
(219,'Instagram ENGAGEMENT Services','',19,'2','2',0,NULL),
(220,'Instagram Views','',20,'2','2',0,NULL),
(221,'Instagram IGTV','',21,'2','2',0,NULL),
(222,'Instagram Reel','',22,'2','2',0,NULL),
(223,'Instagram Mentions','',23,'2','2',0,NULL),
(224,'Instagram Comments','',24,'2','2',0,NULL),
(225,'Instagram Comments [VERIFIED/TOP ACCOUNTS]','',25,'2','2',0,NULL),
(226,'Instagram Engagement [PACKAGES - TARGETED]','',26,'2','2',0,NULL),
(227,'Instagram Super Services','',27,'2','2',0,NULL),
(228,'Instagram Live Video','',28,'2','2',0,NULL),
(229,'Instagram Story','',29,'2','2',0,NULL),
(230,'Instagram Impressions','',30,'2','2',0,NULL),
(231,'Instagram Saves','',31,'2','2',0,NULL),
(232,'Instagram Reach','',32,'2','2',0,NULL),
(233,'Instagram Engagement','',33,'2','2',0,NULL),
(234,'Instagram Channel Members','',34,'2','2',0,NULL),
(235,'Instagram Profile Visits / Highlights / Shares','',35,'2','2',0,NULL),
(236,'Instagram Followers & Likes [BOTS with NO REFILL] [CAN FULLY DROP]','',36,'2','2',0,NULL),
(237,'Instagram Followers [BOTS with REFILL] [CAN FULLY DROP]','',37,'2','2',0,NULL),
(238,'Instagram Auto Likes','',38,'2','2',0,NULL),
(239,'Instagram Auto Views','',39,'2','2',0,NULL),
(240,'Instagram Eastern Europe + Central Asia Services','',40,'2','2',0,NULL),
(241,'Instagram Western Europe + USA Services 🇪🇺 🇬🇧 🇺🇸','',41,'2','2',0,NULL),
(242,'Facebook Page Likes','{\"en\":\"Facebook Page Likes\"}',1,'2','2',0,NULL),
(243,'Facebook Page Likes [Targeted]','{\"en\":\"Facebook Page Likes [Targeted]\"}',2,'2','2',0,NULL),
(244,'Facebook Post Likes','{\"en\":\"Facebook Post Likes\"}',3,'2','2',0,NULL),
(245,'Facebook Post Likes [EMOJI]','{\"en\":\"Facebook Post Likes [EMOJI]\"}',4,'2','2',0,NULL),
(246,'Facebook Video Views','{\"en\":\"Facebook Video Views\"}',5,'2','2',0,NULL),
(247,'Facebook Followers / Friends / Group Members','{\"en\":\"Facebook Followers \\/ Friends \\/ Group Members\"}',6,'2','2',0,NULL),
(248,'Facebook Live Stream','{\"en\":\"Facebook Live Stream\"}',7,'2','2',0,NULL),
(249,'Tiktok Views','{\"en\":\"Tiktok Views\"}',8,'2','2',0,NULL),
(250,'Tiktok Likes','{\"en\":\"Tiktok Likes\"}',9,'2','2',0,NULL),
(251,'Tiktok Followers','{\"en\":\"Tiktok Followers\"}',10,'2','2',0,NULL),
(252,'Tiktok Comments','{\"en\":\"Tiktok Comments\"}',11,'2','2',0,NULL),
(253,'TikTok Live Views','{\"en\":\"TikTok Live Views\"}',12,'2','2',0,NULL),
(254,'Tiktok Shares / Saves / Downloads','{\"en\":\"Tiktok Shares \\/ Saves \\/ Downloads\"}',13,'2','2',0,NULL),
(255,'YouTube Views [Guaranteed]','{\"en\":\"YouTube Views [Guaranteed]\"}',14,'2','2',0,NULL),
(256,'YouTube Views [Targeted]','{\"en\":\"YouTube Views [Targeted]\"}',15,'2','2',0,NULL),
(257,'YouTube Subscribers','{\"en\":\"YouTube Subscribers\"}',16,'2','2',0,NULL),
(258,'YouTube Likes & Comments','{\"en\":\"YouTube Likes & Comments\"}',17,'2','2',0,NULL),
(259,'YouTube Watch Time [4000 Hours]','{\"en\":\"YouTube Watch Time [4000 Hours]\"}',18,'2','2',0,NULL),
(260,'YouTube Shorts','{\"en\":\"YouTube Shorts\"}',19,'2','2',0,NULL),
(261,'YouTube Live Stream','{\"en\":\"YouTube Live Stream\"}',20,'2','2',0,NULL),
(262,'X - Twitter Followers','{\"en\":\"X - Twitter Followers\"}',21,'2','2',0,NULL),
(263,'X - Twitter Likes','{\"en\":\"X - Twitter Likes\"}',22,'2','2',0,NULL),
(264,'X - Twitter Retweets','{\"en\":\"X - Twitter Retweets\"}',23,'2','2',0,NULL),
(265,'X - Twitter Video Views & Impressions','{\"en\":\"X - Twitter Video Views & Impressions\"}',24,'2','2',0,NULL),
(266,'Telegram Members [Channel / Group]','{\"en\":\"Telegram Members [Channel \\/ Group]\"}',25,'2','2',0,NULL),
(267,'Telegram Post Views','{\"en\":\"Telegram Post Views\"}',26,'2','2',0,NULL),
(268,'Telegram Post Reactions','{\"en\":\"Telegram Post Reactions\"}',27,'2','2',0,NULL),
(269,'Telegram Premium Members & Boosts','{\"en\":\"Telegram Premium Members & Boosts\"}',28,'2','2',0,NULL),
(270,'Spotify Plays [Global]','{\"en\":\"Spotify Plays [Global]\"}',29,'2','2',0,NULL),
(271,'Spotify Plays [Targeted Geo]','{\"en\":\"Spotify Plays [Targeted Geo]\"}',30,'2','2',0,NULL),
(272,'Spotify Followers & Monthly Listeners','{\"en\":\"Spotify Followers & Monthly Listeners\"}',31,'2','2',0,NULL),
(273,'Discord Server Members','{\"en\":\"Discord Server Members\"}',32,'2','2',0,NULL),
(274,'Discord Server Boosts','{\"en\":\"Discord Server Boosts\"}',33,'2','2',0,NULL),
(275,'LinkedIn Connections & Followers','{\"en\":\"LinkedIn Connections & Followers\"}',34,'2','2',0,NULL),
(276,'LinkedIn Post Engagement','{\"en\":\"LinkedIn Post Engagement\"}',35,'2','2',0,NULL),
(277,'Google Reviews','{\"en\":\"Google Reviews\"}',36,'2','2',0,NULL),
(278,'Snapchat Services','{\"en\":\"Snapchat Services\"}',37,'2','2',0,NULL),
(279,'Twitch Live Viewers & Followers','{\"en\":\"Twitch Live Viewers & Followers\"}',38,'2','2',0,NULL),
(280,'Website Traffic [Global Organic]','{\"en\":\"Website Traffic [Global Organic]\"}',39,'2','2',0,NULL),
(281,'Website Traffic [Geo-Targeted]','{\"en\":\"Website Traffic [Geo-Targeted]\"}',40,'2','2',0,NULL);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `child_panels`
--

DROP TABLE IF EXISTS `child_panels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `child_panels` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT NULL,
  `panel_domain` text DEFAULT NULL,
  `panel_currency` text DEFAULT NULL,
  `panel_status` varchar(225) NOT NULL DEFAULT 'pending',
  `panel_price` text DEFAULT NULL,
  `panel_created` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `child_panels`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `child_panels` WRITE;
/*!40000 ALTER TABLE `child_panels` DISABLE KEYS */;
/*!40000 ALTER TABLE `child_panels` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `childpanels`
--

DROP TABLE IF EXISTS `childpanels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `childpanels` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT NULL,
  `panel_domain` text DEFAULT NULL,
  `panel_currency` text DEFAULT NULL,
  `panel_status` varchar(225) NOT NULL DEFAULT 'pending',
  `child_panel_status` varchar(225) NOT NULL DEFAULT 'pending',
  `panel_price` text DEFAULT NULL,
  `panel_created` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `childpanels`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `childpanels` WRITE;
/*!40000 ALTER TABLE `childpanels` DISABLE KEYS */;
/*!40000 ALTER TABLE `childpanels` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `client_report`
--

DROP TABLE IF EXISTS `client_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `action` text NOT NULL,
  `report_ip` varchar(225) NOT NULL,
  `report_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=368 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_report`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `client_report` WRITE;
/*!40000 ALTER TABLE `client_report` DISABLE KEYS */;
INSERT INTO `client_report` VALUES
(242,20,'Admin giriÅŸi yapÄ±ldÄ±.','2001:8f8:1a61:5362:ada7:340:2fae:dde0','2022-10-31 18:49:46'),
(243,20,'Admin giriÅŸi yapÄ±ldÄ±.','2001:8f8:1a61:5362:ada7:340:2fae:dde0','2022-10-31 18:52:27'),
(244,20,'Yeni destek talebi oluÅŸturuldu #62','2001:8f8:1a61:5362:ada7:340:2fae:dde0','2022-10-31 18:53:08'),
(245,20,'Admin giriÅŸi yapÄ±ldÄ±.','2001:8f8:1a61:5362:ada7:340:2fae:dde0','2022-10-31 19:12:13'),
(246,20,'Member logged in.','127.0.0.1','2026-11-11 11:09:48'),
(247,20,'User successfully authenticated.','127.0.0.1','2026-11-11 11:09:48'),
(248,20,'Member logged in.','127.0.0.1','2026-11-11 11:10:01'),
(249,20,'User successfully authenticated.','127.0.0.1','2026-11-11 11:10:01'),
(250,20,'Member logged in.','127.0.0.1','2026-11-11 11:10:43'),
(251,20,'User successfully authenticated.','127.0.0.1','2026-11-11 11:10:44'),
(252,20,'Member logged in.','127.0.0.1','2026-11-11 11:11:02'),
(253,20,'Member logged in.','127.0.0.1','2026-11-11 11:11:13'),
(254,20,'Member logged in.','127.0.0.1','2026-11-11 11:11:58'),
(255,22,'A new user has successfully registered.','127.0.0.1','2026-11-11 11:20:17'),
(256,23,'A new user has successfully registered.','127.0.0.1','2026-11-11 11:20:49'),
(257,24,'A new user has successfully registered.','127.0.0.1','2026-11-11 11:21:44'),
(258,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:21:44'),
(259,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:21:53'),
(260,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:22:17'),
(261,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:22:22'),
(262,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:22:23'),
(263,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:22:25'),
(264,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:22:26'),
(265,24,'Member logged in.','127.0.0.1','2026-11-11 11:35:09'),
(266,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:35:09'),
(267,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:36:23'),
(268,25,'A new user has successfully registered.','127.0.0.1','2026-11-11 11:41:35'),
(269,20,'Member logged in.','127.0.0.1','2026-11-11 11:44:47'),
(270,20,'User successfully authenticated.','127.0.0.1','2026-11-11 11:44:47'),
(271,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:47:01'),
(272,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:47:05'),
(273,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:47:14'),
(274,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:47:27'),
(275,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:47:28'),
(276,24,'Member logged in.','127.0.0.1','2026-11-11 11:48:00'),
(277,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:48:00'),
(278,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:48:02'),
(279,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:48:05'),
(280,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:48:06'),
(281,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:52:51'),
(282,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:52:56'),
(283,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:52:59'),
(284,24,'Member logged in.','127.0.0.1','2026-11-11 11:53:12'),
(285,24,'User successfully authenticated.','127.0.0.1','2026-11-11 11:53:12'),
(286,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:21:41'),
(287,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:21:46'),
(288,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:22:04'),
(289,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:22:10'),
(290,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:22:16'),
(291,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:23:05'),
(292,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:23:07'),
(293,24,'Member logged in.','127.0.0.1','2026-11-11 14:23:27'),
(294,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:23:27'),
(295,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:23:32'),
(296,24,'User successfully authenticated.','127.0.0.1','2026-11-11 14:23:43'),
(297,24,'User successfully authenticated.','127.0.0.1','2026-11-11 16:54:25'),
(298,24,'User successfully authenticated.','127.0.0.1','2026-11-11 16:54:28'),
(299,24,'User successfully authenticated.','127.0.0.1','2026-11-11 16:54:35'),
(300,24,'User successfully authenticated.','127.0.0.1','2026-11-11 16:54:40'),
(301,20,'Member  in.','127.0.0.1','2026-11-11 17:23:04'),
(302,20,'User successfully authenticated.','127.0.0.1','2026-11-11 17:23:04'),
(303,20,'User successfully authenticated.','127.0.0.1','2026-11-11 17:23:18'),
(304,20,'User successfully authenticated.','127.0.0.1','2026-11-11 17:23:21'),
(305,26,'A new user has successfully registered.','127.0.0.1','2026-11-11 18:03:47'),
(306,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:09:11'),
(307,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:09:14'),
(308,20,'Member  in.','127.0.0.1','2026-11-11 18:16:49'),
(309,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:16:49'),
(310,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:16:55'),
(311,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:17:16'),
(312,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:17:20'),
(313,20,'Member logged in.','127.0.0.1','2026-11-11 18:47:20'),
(314,20,'Member logged in.','127.0.0.1','2026-11-11 18:48:04'),
(315,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:48:56'),
(316,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:50:25'),
(317,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:50:48'),
(318,20,'User successfully authenticated.','127.0.0.1','2026-11-11 18:51:18'),
(319,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:13'),
(320,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:15'),
(321,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:31'),
(322,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:44'),
(323,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:45'),
(324,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:46'),
(325,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:07:49'),
(326,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:08:56'),
(327,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:09:55'),
(328,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:16:13'),
(329,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:17:04'),
(330,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:17:35'),
(331,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:17:37'),
(332,20,'Member  in.','127.0.0.1','2026-11-11 19:18:31'),
(333,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:18:33'),
(334,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:25:13'),
(335,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:25:21'),
(336,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:25:27'),
(337,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:43:18'),
(338,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:43:24'),
(339,20,'A new order (Order ID: #299) has been placed for 0.05.','127.0.0.1','2026-11-11 19:43:25'),
(340,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:43:31'),
(341,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:44:06'),
(342,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:46:43'),
(343,20,'Member  in.','127.0.0.1','2026-11-11 19:48:46'),
(344,20,'User successfully authenticated.','127.0.0.1','2026-11-11 19:52:18'),
(345,20,'Member  in.','127.0.0.1','2026-11-11 19:52:59'),
(346,20,'Member  in.','127.0.0.1','2026-11-12 17:12:02'),
(347,20,'User successfully authenticated.','127.0.0.1','2026-11-12 17:12:05'),
(348,27,'A new user has successfully registered.','127.0.0.1','2026-11-12 19:15:53'),
(349,20,'Member  in.','127.0.0.1','2026-11-12 19:16:21'),
(350,20,'User successfully authenticated.','127.0.0.1','2026-11-12 19:16:24'),
(351,28,'A new user has successfully registered.','127.0.0.1','2026-11-12 19:29:56'),
(352,28,'User successfully authenticated.','127.0.0.1','2026-11-12 19:56:53'),
(353,20,'Member  in.','127.0.0.1','2026-11-13 15:52:52'),
(354,20,'User successfully authenticated.','127.0.0.1','2026-11-13 15:52:54'),
(355,20,'User successfully authenticated.','127.0.0.1','2026-11-13 15:54:08'),
(356,29,'A new user has successfully registered.','127.0.0.1','2026-11-13 17:38:23'),
(357,30,'A new user has successfully registered.','127.0.0.1','2026-11-13 18:30:37'),
(358,31,'A new user has successfully registered.','127.0.0.1','2026-11-13 18:57:14'),
(359,32,'A new user has successfully registered.','127.0.0.1','2026-11-13 19:04:24'),
(360,32,'User successfully authenticated.','127.0.0.1','2026-11-13 19:05:33'),
(361,32,'User successfully authenticated.','127.0.0.1','2026-11-13 19:05:43'),
(362,32,'User successfully authenticated.','127.0.0.1','2026-11-13 19:06:43'),
(363,20,'Member logged in.','127.0.0.1','2026-11-13 19:36:50'),
(364,20,'Member  in.','127.0.0.1','2026-11-13 19:46:17'),
(365,20,'New support ticket created#65','127.0.0.1','2026-11-13 19:46:21'),
(366,20,'User successfully authenticated.','127.0.0.1','2026-11-13 19:47:00'),
(367,33,'A new user has successfully registered.','127.0.0.1','2026-11-13 20:11:17');
/*!40000 ALTER TABLE `client_report` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(225) DEFAULT NULL,
  `last_name` varchar(225) DEFAULT NULL,
  `email` varchar(225) NOT NULL,
  `username` varchar(225) NOT NULL,
  `password` text NOT NULL,
  `telephone` varchar(225) DEFAULT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `balance_type` enum('1','2') NOT NULL DEFAULT '2',
  `debit_limit` varchar(225) DEFAULT '0',
  `spent` double NOT NULL DEFAULT 0,
  `register_date` datetime NOT NULL,
  `login_date` datetime DEFAULT NULL,
  `login_ip` varchar(225) DEFAULT '',
  `register_ip` varchar(225) DEFAULT '',
  `apikey` text NOT NULL,
  `client_type` enum('1','2') NOT NULL DEFAULT '2' COMMENT '2 -> ON, 1 -> OFF',
  `access` text DEFAULT NULL,
  `lang` varchar(255) NOT NULL DEFAULT 'tr',
  `timezone` double NOT NULL DEFAULT 0,
  `admin_theme` enum('1','2') NOT NULL DEFAULT '1',
  `referral` varchar(225) DEFAULT NULL,
  `referral_code` varchar(225) DEFAULT '',
  `refchar` varchar(225) DEFAULT '0',
  `reforder` varchar(225) DEFAULT '0',
  `total_click` varchar(225) DEFAULT '0',
  `sms_verify` int(11) NOT NULL DEFAULT 1,
  `mail_verify` int(11) NOT NULL DEFAULT 1,
  `currency` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT '',
  `ref_code` varchar(50) DEFAULT 'd22b8',
  `ref_by` varchar(50) DEFAULT NULL,
  `email_type` int(11) DEFAULT 2,
  `currency_type` varchar(10) DEFAULT 'USD',
  `broadcast_id` int(11) DEFAULT 0,
  `chat_id` varchar(255) DEFAULT NULL,
  `two_factor` tinyint(1) DEFAULT 0,
  `two_factor_code` varchar(50) DEFAULT NULL,
  `passwordreset_token` varchar(255) DEFAULT NULL,
  `rank` varchar(50) DEFAULT 'Newbie',
  `mode` varchar(50) DEFAULT 'day',
  `secure_token` varchar(255) DEFAULT NULL,
  `rank_name` varchar(100) DEFAULT 'Newbie',
  `discount_percentage` double DEFAULT 0,
  `auth_token` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `email_verify_code` varchar(10) DEFAULT NULL,
  `email_verify_expire` datetime DEFAULT NULL,
  PRIMARY KEY (`client_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES
(20,'admin','account','admin@admin.com','admin','21232f297a57a5a743894a0e4a801fc3','',1000,'2','0',0,'2022-10-11 11:16:08','2026-11-13 19:47:00','127.0.0.1','','2bf9f076b7fd3b45a24f07d19158dba2','2','{\"admin_access\":\"1\",\"users\":\"1\",\"orders\":\"1\",\"subscriptions\":\"1\",\"dripfeed\":\"1\",\"tasks\":\"1\",\"services\":\"1\",\"payments\":\"1\",\"tickets\":\"1\",\"reports\":\"1\",\"general_settings\":\"1\",\"pages\":\"1\",\"blog\":\"1\",\"seo\":\"1\",\"menu\":\"1\",\"subject\":\"1\",\"child_panels\":\"1\",\"payments_settings\":\"1\",\"bank_accounts\":\"1\",\"payments_bonus\":\"1\",\"alert_settings\":\"1\",\"providers\":\"1\",\"modules\":\"1\",\"themes\":\"1\",\"language\":\"1\",\"logs\":\"1\",\"update-prices\":\"1\",\"crons\":\"1\",\"provider_logs\":\"1\",\"guard_logs\":\"1\",\"admins\":\"1\",\"kuponlar\":\"1\",\"currency_settings\":\"1\"}','it',9000,'1',NULL,'d22b8','0','0','0',1,2,12,'Admin','d22b8',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day',NULL,'Newbie',0,NULL,NULL,NULL,NULL),
(22,NULL,NULL,'testuser_1764594035@example.com','testuser_2102282649','482c811da5d5b4bc6d497ffa98491e38','39123456789',0,'2','',0,'2026-11-11 11:20:17',NULL,'','','53a8884087b3a141f23c305788271be1','2','','en',0,'1',NULL,'','0','0','0',1,2,NULL,'Test User','d873a1',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','9cc730b71fad70626adae52c1f42cb4674e382bea9806002bd19415fe4ef9eeb','Newbie',0,NULL,NULL,NULL,NULL),
(23,NULL,NULL,'user_78610425@example.com','user_78610425','482c811da5d5b4bc6d497ffa98491e38','39123456789',0,'2','',0,'2026-11-11 11:20:49',NULL,'','','3f089b9c5615e86ef6cac3eda0677e99','2','','en',0,'1',NULL,'','0','0','0',1,2,NULL,'Test User','1ddd04',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','c90e5fbcb209d5d96d9e260310393a2658f5f4cb308849f2d62ec5b7af885129','Newbie',0,NULL,NULL,NULL,NULL),
(24,NULL,NULL,'magmaegay@gmail.com','tool','3382c7511c541bf2664ed70e56a471f8','2056831069',0,'2','',0,'2026-11-11 11:21:44','2026-11-11 16:54:40','127.0.0.1','','b15b0a7983f9d6d959f6d58c029c2bc4','2','','en',0,'1',NULL,'','0','0','0',1,2,NULL,'mropsec Opsec','998485',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','2bd34f371e0faa3f2ba294d1077a28b218c9406ec86c17e3ca2222534db0ecf8','Newbie',0,NULL,NULL,NULL,NULL),
(26,NULL,NULL,'test1@example.com','testuser1','2c103f2c4ed1e59c0b4e2e01821770fa','39123456789',0,'2','',0,'2026-11-11 18:03:47',NULL,'','','87ee12c199241f962d2898c9a4cfe61a','2','','en',0,'1',NULL,'','0','0','0',1,2,NULL,'Test User','0550f9',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','cbfb2980e8a61a41c27129c355d27fbfd698215c4aac5a6064fd1a44eb77fd8f','Newbie',0,NULL,NULL,NULL,NULL),
(28,NULL,NULL,'rigo.simone2012@gmail.com','awdawdaw','3382c7511c541bf2664ed70e56a471f8','2056831069',0,'2','',0,'2026-11-12 19:29:56','2026-11-12 19:56:53','127.0.0.1','','58061286565a51b55ae05aa0450d3736','2','','it',0,'1',NULL,'','0','0','0',1,2,NULL,'mropsec Opsec','e049cd',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','d8a54d5e4a51fa83a7a3d479d541065ebdd930ea0629f185a1da9e00b8393224','Newbie',0,NULL,NULL,NULL,NULL),
(29,NULL,NULL,'awdwadaw@skimu.org','asdadad','0fe4f43e1dd173abc07ce508a74800e2','2056831069',0,'2','',0,'2026-11-13 17:38:23',NULL,'','','251c84edd2074618cecc2275ae70e4ea','2','','en',0,'1',NULL,'','0','0','0',1,2,NULL,'asdasdads','b44d45',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','fe21d17768a81183bbd4d81503d203fe7fe6d00dfd096a561eb04f9f9afbf553','Newbie',0,NULL,NULL,NULL,NULL),
(30,NULL,NULL,'mario.rossi.test283@example.com','mariorossi310','2c103f2c4ed1e59c0b4e2e01821770fa','39333123456',0,'2','',0,'2026-11-13 18:30:37',NULL,'','','2dbc87efea0bc96fd37d58c020261dc0','2','','it',0,'1',NULL,'','0','0','0',1,2,NULL,'Mario Rossi','aa9278',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','7816276d4436858605c62e9c3d968efbfd0bb3d62804ce36ae9fc1f27de2fcfe','Newbie',0,NULL,NULL,NULL,NULL),
(31,NULL,NULL,'spinach_6891@testmail.com','spinachuser_6891','5c24d2c3f50e213b2263747b3c8e953f','39333999888',0,'2','',0,'2026-11-13 18:57:14',NULL,'','','c90eaa100d7880cd024cb3b082867bfc','2','','it',0,'1',NULL,'','0','0','0',1,2,NULL,'Spinach Tester','e1d127',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','e2908d1cbd2ff641d4b330f989483986e10fa54a69ce08b4ebcee24aa85993c8','Newbie',0,NULL,NULL,NULL,NULL),
(32,NULL,NULL,'asdasdasdas@skimu.org','dawdawdaw','0fe4f43e1dd173abc07ce508a74800e2','2056831069',0,'2','',0,'2026-11-13 19:04:24','2026-11-13 19:06:43','127.0.0.1','','c6222e4ea6f929d31f14ad954bd0e23d','2','','it',0,'1',NULL,'','0','0','0',1,2,NULL,'mropsec Opsec','582d61',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','80673aae8c9983734aaa4529f21176437e7dc39f9bd08dcfcd8cd5bb3dd154a8','Newbie',0,NULL,NULL,NULL,NULL),
(33,NULL,NULL,'directuser_4069@test.com','directuser_4069','b25510ab40585fd6fb6369393fe305cd','',0,'2','',0,'2026-11-13 20:11:17',NULL,'','','99eb3ff1c8ef8ac81af3aa057cf3c923','2','','it',0,'1',NULL,'','0','0','0',1,2,NULL,'directuser_4069','7718d1',NULL,2,'USD',0,NULL,0,NULL,NULL,'Newbie','day','867c0cc66eb411043303714e5d127d46881f7d32f33ccb6b54c3180d133ca803','Newbie',0,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `clients_category`
--

DROP TABLE IF EXISTS `clients_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients_category`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clients_category` WRITE;
/*!40000 ALTER TABLE `clients_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `clients_category` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `clients_price`
--

DROP TABLE IF EXISTS `clients_price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients_price` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `service_price` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients_price`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clients_price` WRITE;
/*!40000 ALTER TABLE `clients_price` DISABLE KEYS */;
/*!40000 ALTER TABLE `clients_price` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `clients_service`
--

DROP TABLE IF EXISTS `clients_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients_service` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients_service`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `clients_service` WRITE;
/*!40000 ALTER TABLE `clients_service` DISABLE KEYS */;
/*!40000 ALTER TABLE `clients_service` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `crons`
--

DROP TABLE IF EXISTS `crons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `crons` (
  `cron_id` int(11) NOT NULL AUTO_INCREMENT,
  `cron_name` varchar(50) NOT NULL,
  `cron_operation` varchar(200) NOT NULL,
  `cron_updefault` int(11) NOT NULL DEFAULT 1,
  `cron_endup` int(11) NOT NULL,
  `cron_date_update` timestamp NOT NULL DEFAULT current_timestamp(),
  `cron_status` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`cron_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crons`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `crons` WRITE;
/*!40000 ALTER TABLE `crons` DISABLE KEYS */;
INSERT INTO `crons` VALUES
(1,'Api Orders','API Order',1,1,'2022-10-25 16:29:15',1),
(2,'Site Orders','Dripfeed Control',2,2,'2022-10-25 16:29:15',1),
(3,'DripFeed','Order Control',1,1,'2022-10-25 16:29:15',1),
(4,'Sync','API Provider Control',1,1,'2022-10-25 16:29:15',1),
(5,'Providers','Provider',1,1,'2022-10-25 16:29:15',1),
(6,'Send Task','Posting a Task',1,1,'2022-10-25 16:29:15',1),
(7,'Balance Alert','Balance alert',15,15,'2022-10-25 16:29:15',1);
/*!40000 ALTER TABLE `crons` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `crons_report`
--

DROP TABLE IF EXISTS `crons_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `crons_report` (
  `crons_id` int(11) NOT NULL AUTO_INCREMENT,
  `crons_service_name` varchar(255) NOT NULL,
  `crons_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `crons_detail` text NOT NULL,
  PRIMARY KEY (`crons_id`)
) ENGINE=MyISAM AUTO_INCREMENT=258 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crons_report`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `crons_report` WRITE;
/*!40000 ALTER TABLE `crons_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `crons_report` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `currencies` (
  `id` int(100) NOT NULL AUTO_INCREMENT,
  `currency_name` varchar(50) NOT NULL DEFAULT 'US Dollar',
  `currency_code` varchar(10) NOT NULL DEFAULT 'USD',
  `currency_symbol` varchar(10) DEFAULT '$',
  `symbol_position` varchar(10) DEFAULT 'left',
  `currency_rate` double NOT NULL DEFAULT 1,
  `currency_inverse_rate` double NOT NULL DEFAULT 1,
  `is_enable` tinyint(1) NOT NULL DEFAULT 1,
  `currency_hash` varchar(100) NOT NULL DEFAULT '1234567890abcdef',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currencies`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `currencies` WRITE;
/*!40000 ALTER TABLE `currencies` DISABLE KEYS */;
INSERT INTO `currencies` VALUES
(1,'US Dollar','USD','$','left',1,1,1,'1234567890abcdef');
/*!40000 ALTER TABLE `currencies` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `currency`
--

DROP TABLE IF EXISTS `currency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `symbol` text DEFAULT NULL,
  `value` double DEFAULT NULL,
  `name` varchar(225) NOT NULL,
  `status` enum('1','2') NOT NULL DEFAULT '1',
  `default` enum('2','1') NOT NULL DEFAULT '2',
  `nouse` enum('1','2') NOT NULL DEFAULT '2',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `currency` WRITE;
/*!40000 ALTER TABLE `currency` DISABLE KEYS */;
INSERT INTO `currency` VALUES
(2,'â‚¹',78,'INR','1','2','2'),
(12,'$',1,'USD','1','2','2');
/*!40000 ALTER TABLE `currency` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `decoration`
--

DROP TABLE IF EXISTS `decoration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `decoration` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fire_works` varchar(50) DEFAULT 'false',
  `snowflakes` int(11) DEFAULT 50,
  `garlands` varchar(50) DEFAULT 'false',
  `toys` varchar(50) DEFAULT 'false',
  `toy_a` varchar(50) DEFAULT 'false',
  `toy_b` varchar(50) DEFAULT 'false',
  `toy_c` varchar(50) DEFAULT 'false',
  `toy_d` varchar(50) DEFAULT 'false',
  `toy_e` varchar(50) DEFAULT 'false',
  `toy_f` varchar(50) DEFAULT 'false',
  `toy_g` varchar(50) DEFAULT 'false',
  `toy_h` varchar(50) DEFAULT 'false',
  `toy_i` varchar(50) DEFAULT 'false',
  `toy_j` varchar(50) DEFAULT 'false',
  `toy_k` varchar(50) DEFAULT 'false',
  `toy_l` varchar(50) DEFAULT 'false',
  `toy_size` int(11) DEFAULT 50,
  `toy_quantity` int(11) DEFAULT 10,
  `toy_speed` int(11) DEFAULT 5,
  `toy_launch` varchar(50) DEFAULT 'false',
  `fire_speed` int(11) DEFAULT 5,
  `fire_size` int(11) DEFAULT 50,
  `gar_style` varchar(50) DEFAULT '1',
  `gar_shape` varchar(50) DEFAULT 'apple',
  `snow_speed` int(11) DEFAULT 5,
  `snow_fall` varchar(50) DEFAULT 'false',
  `snow_colour` varchar(50) DEFAULT '#ffffff',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `decoration`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `decoration` WRITE;
/*!40000 ALTER TABLE `decoration` DISABLE KEYS */;
INSERT INTO `decoration` VALUES
(1,'false',50,'false','false','false','false','false','false','false','false','false','false','false','false','false','false',50,10,5,'false',5,50,'1','apple',5,'false','#ffffff');
/*!40000 ALTER TABLE `decoration` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `earn`
--

DROP TABLE IF EXISTS `earn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `earn` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT 0,
  `amount` decimal(10,2) DEFAULT 0.00,
  `status` varchar(50) DEFAULT 'Pending',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `earn`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `earn` WRITE;
/*!40000 ALTER TABLE `earn` DISABLE KEYS */;
/*!40000 ALTER TABLE `earn` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `favorite_services`
--

DROP TABLE IF EXISTS `favorite_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorite_services` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorite_services`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `favorite_services` WRITE;
/*!40000 ALTER TABLE `favorite_services` DISABLE KEYS */;
/*!40000 ALTER TABLE `favorite_services` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `link` text DEFAULT NULL,
  `date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `files` WRITE;
/*!40000 ALTER TABLE `files` DISABLE KEYS */;
/*!40000 ALTER TABLE `files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `general_options`
--

DROP TABLE IF EXISTS `general_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `general_options` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `currency_format` varchar(50) DEFAULT '1',
  `massorder` int(11) DEFAULT 1,
  `updates_show` int(11) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `general_options`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `general_options` WRITE;
/*!40000 ALTER TABLE `general_options` DISABLE KEYS */;
INSERT INTO `general_options` VALUES
(1,'1',1,1);
/*!40000 ALTER TABLE `general_options` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `guard_log`
--

DROP TABLE IF EXISTS `guard_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `guard_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `action` varchar(225) NOT NULL,
  `date` varchar(225) NOT NULL,
  `ip` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guard_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `guard_log` WRITE;
/*!40000 ALTER TABLE `guard_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `guard_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `integrations`
--

DROP TABLE IF EXISTS `integrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `integrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(225) NOT NULL,
  `description` varchar(225) NOT NULL,
  `icon_url` varchar(225) NOT NULL,
  `code` text NOT NULL,
  `visibility` int(11) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `integrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `integrations` WRITE;
/*!40000 ALTER TABLE `integrations` DISABLE KEYS */;
INSERT INTO `integrations` VALUES
(1,'Beamer','Announce updates and get feedback with in-app notification center, widgets and changelog','/img/integrations/Beamer.svg','<!-- GetButton.io widget -->\r\n<script type=\"text/javascript\">\r\n    (function () {\r\n        var options = {\r\n            whatsapp: \"+916378252325\", // WhatsApp number\r\n            call_to_action: \"To buy this product contact me\", // Call to action\r\n            button_color: \"#FF6550\", // Color of button\r\n            position: \"right\", // Position may be \'right\' or \'left\'\r\n            pre_filled_message: \"Hello, i have a query!\", // WhatsApp pre-filled message\r\n        };\r\n        var proto = document.location.protocol, host = \"getbutton.io\", url = proto + \"//static.\" + host;\r\n        var s = document.createElement(\'script\'); s.type = \'text/javascript\'; s.async = true; s.src = url + \'/widget-send-button/js/init.js\';\r\n        s.onload = function () { WhWidgetSendButton.init(host, proto, options); };\r\n        var x = document.getElementsByTagName(\'script\')[0]; x.parentNode.insertBefore(s, x);\r\n    })();\r\n</script>\r\n<!-- /GetButton.io widget -->',1,1),
(2,'Getsitecontrol','It helps you prevent website visitors from leaving your website without taking any action.','/img/integrations/Getsitecontrol.svg','<script>\r\n	var beamer_config = {\r\n		product_id : \"mTnKEftt44491\" //DO NOT CHANGE: This is your product code on Beamer\r\n	};\r\n</script>\r\n<script type=\"text/javascript\" src=\"https://app.getbeamer.com/js/beamer-embed.js\" defer=\"defer\"></script>\r\n					',3,1),
(3,'Google Analytics','Statistics and basic analytical tools for search engine optimization (SEO) and marketing purposes','/img/integrations/Google%20Analytics.svg','',1,1),
(4,'Google Tag manager','Manage all your website tags without editing the code using simple tag management solutions','/img/integrations/Google%20Tag%20manager.svg','',1,1),
(5,'JivoChat','All-in-one business messenger to talk to customers: live chat, phone, email and social','/img/integrations/JivoChat.svg','',1,1),
(6,'Onesignal','Leader in customer engagement, empowers mobile push, web push, email, in-app messages','/img/integrations/Onesignal.svg','',1,1),
(7,'Push alert','Increase reach, revenue, retarget users with Push Notifications on desktop and mobile','/img/integrations/Push%20alert.svg','<!-- PushAlert -->\r\n<script type=\"text/javascript\">\r\n        (function(d, t) {\r\n                var g = d.createElement(t),\r\n                s = d.getElementsByTagName(t)[0];\r\n                g.src = \"https://cdn.pushalert.co/integrate_eda0a20844eebca311bcfe9e81831780.js\";\r\n                s.parentNode.insertBefore(g, s);\r\n        }(document, \"script\"));\r\n</script>\r\n<!-- End PushAlert -->',1,1),
(8,'Smartsupp','Live chat, email inbox and Facebook Messenger in one customer messaging platform','/img/integrations/Smartsupp.svg','',1,1),
(9,'Tawk.to','Track and chat with visitors on your website, mobile app or a free customizable page','/img/integrations/Tawk.to.svg','',1,1),
(10,'Tidio','Communicator for businesses that keep live chat, chatbots, Messenger and email in one place','/img/integrations/Tidio.svg','',1,1),
(11,'Zendesk Chat','Helps respond quickly to customer questions, reduce wait times and increase sales','/img/integrations/Zendesk%20Chat.svg','',1,1),
(12,'Getbutton.io','Chat with website visitors through popular messaging apps. Whatsapp, messenger etc. contact button.','/img/integrations/Getbutton.svg','62999477907',3,1),
(13,'Google reCAPTCHA v2','It uses an advanced risk analysis engine and adaptive challenges to prevent malware from engaging in abusive activities on your website.','/img/integrations/reCAPTCHA.svg','',1,2),
(14,'SEO Adjustments','Search Engine Optimization (SEO) is the name given to all the work done to make websites perform better in search engines.','/img/integrations/Seo settings.png','',1,2);
/*!40000 ALTER TABLE `integrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `kupon_kullananlar`
--

DROP TABLE IF EXISTS `kupon_kullananlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kupon_kullananlar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uye_id` int(11) NOT NULL,
  `kuponadi` varchar(255) NOT NULL,
  `tutar` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kupon_kullananlar`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `kupon_kullananlar` WRITE;
/*!40000 ALTER TABLE `kupon_kullananlar` DISABLE KEYS */;
/*!40000 ALTER TABLE `kupon_kullananlar` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `kuponlar`
--

DROP TABLE IF EXISTS `kuponlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kuponlar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kuponadi` varchar(255) NOT NULL,
  `adet` int(11) NOT NULL,
  `tutar` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kuponlar`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `kuponlar` WRITE;
/*!40000 ALTER TABLE `kuponlar` DISABLE KEYS */;
/*!40000 ALTER TABLE `kuponlar` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `languages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `language_name` varchar(225) NOT NULL,
  `language_code` varchar(225) NOT NULL,
  `language_type` enum('2','1') NOT NULL DEFAULT '2',
  `default_language` enum('0','1') NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `languages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `languages` WRITE;
/*!40000 ALTER TABLE `languages` DISABLE KEYS */;
INSERT INTO `languages` VALUES
(1,'English (US)','en','1','1'),
(12,'Arabic (SA)','ar','2','0'),
(14,'ä¸­æ–‡ï¼ˆå°ç£ï¼‰','zh-TW','2','0'),
(15,'Italiano','it','1','0'),
(16,'English','en','1',''),
(17,'Español','es','1',''),
(18,'Français','fr','1',''),
(19,'Deutsch','de','1',''),
(20,'Português','pt','1',''),
(21,'Türkçe','tr','1','');
/*!40000 ALTER TABLE `languages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tag` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `status` int(11) NOT NULL,
  `public` int(11) NOT NULL,
  `edit` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES
(2,'API','api',2,2,0),
(3,'User Agreement','terms',2,2,0),
(4,'Frequently Asked Questions','faq',2,2,0),
(5,'Blog <span class=\"fa fa-info-circle\" data-toggle=\"tooltip\" data-placement=\"top\"></span>','blog',1,1,0);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `menu_line` double NOT NULL,
  `type` enum('1','2') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '2',
  `slug` varchar(225) NOT NULL DEFAULT '2',
  `icon` varchar(225) DEFAULT NULL,
  `menu_status` enum('1','2') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '1',
  `visible` enum('Internal','External') NOT NULL DEFAULT 'Internal',
  `active` varchar(225) NOT NULL,
  `tiptext` varchar(225) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES
(2,'New Order',2,'2','/','fas fa-cart-plus','1','Internal','neworder','Shown only if Mass Order system enabled for use'),
(4,'Refill',5,'2','/refill','fas fa-recycle','1','Internal','refill','Shown only if user have at least one refill task'),
(5,'Login',2,'2','/','fas fa-sign-in-alt','1','External','login',''),
(6,'Services',6,'2','/services','fas fa-cogs','1','Internal','services',''),
(7,'Add Funds',7,'2','/addfunds','fas fa-cogs','1','Internal','addfunds',''),
(9,'Tickets ',9,'2','/tickets','fas fa-headset','1','Internal','tickets',''),
(8,'Orders',8,'2','/orders','fas fa-cogs','1','Internal','orders',''),
(11,'Refer & Earn',8,'1','/refer','fas fa-cogs','1','Internal','refer','Shown only if affiliate system enabled for use'),
(15,'Api',4,'2','/api','fas fa-code','1','External','api',''),
(18,'Services',5,'2','/services','fas fa-list-alt','1','External','terms',''),
(45,'terms',13,'2','terms','fas fa-cogs','1','Internal','terms','');
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `modules`
--

DROP TABLE IF EXISTS `modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `modules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `ajax_name` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 2,
  `mod_sec` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modules`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `modules` WRITE;
/*!40000 ALTER TABLE `modules` DISABLE KEYS */;
INSERT INTO `modules` VALUES
(1,'Reference System','Existing users invite new users and receive commissions on all their payments. Users can request payment when they reach the minimum payment.','module_ref',2,1),
(2,'Child panel','A panel with limited features that can only pull APIs from you. Users can order child panels from your panel.','module_child',2,1),
(3,'Free Balance','One-time free automatic balance for newly registered members.','module_balance',2,1),
(4,'Support System','The canned answers you enter in the headings you add are automatically sent to customers who create new support requests.','',2,1),
(6,'Guard','24/7 Maximum security, limit all activities! 100% protection against attacks.','module_guard',1,2),
(7,'Cache ','It is aimed to create a more efficient system that increases the site speed by reducing the resource consumption of the site.','module_cache',2,1);
/*!40000 ALTER TABLE `modules` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `news_icon` varchar(225) NOT NULL,
  `news_title` varchar(225) NOT NULL,
  `news_content` varchar(225) NOT NULL,
  `news_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES
(14,'duyuru','Demo text','Demo text ~ ','2022-09-16 01:07:23');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `title` text NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notifications_popup`
--

DROP TABLE IF EXISTS `notifications_popup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications_popup` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT '',
  `message` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications_popup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notifications_popup` WRITE;
/*!40000 ALTER TABLE `notifications_popup` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications_popup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `api_orderid` int(11) NOT NULL DEFAULT 0,
  `order_error` text NOT NULL,
  `order_detail` text NOT NULL,
  `order_api` int(11) NOT NULL DEFAULT 0,
  `api_serviceid` int(11) NOT NULL DEFAULT 0,
  `api_charge` double DEFAULT 0,
  `api_currencycharge` double DEFAULT 1,
  `order_profit` double DEFAULT 0,
  `order_quantity` double NOT NULL,
  `order_extras` text NOT NULL,
  `order_charge` double DEFAULT NULL,
  `dripfeed` enum('1','2','3') DEFAULT '1' COMMENT '2 -> ON, 1 -> OFF',
  `dripfeed_id` double DEFAULT 0,
  `subscriptions_id` double NOT NULL DEFAULT 0,
  `subscriptions_type` enum('1','2') NOT NULL DEFAULT '1' COMMENT '2 -> ON, 1 -> OFF',
  `dripfeed_totalcharges` double DEFAULT NULL,
  `dripfeed_runs` double DEFAULT NULL,
  `dripfeed_delivery` double NOT NULL DEFAULT 0,
  `dripfeed_interval` double DEFAULT NULL,
  `dripfeed_totalquantity` double DEFAULT NULL,
  `dripfeed_status` enum('active','completed','canceled') NOT NULL DEFAULT 'active',
  `order_url` text NOT NULL,
  `order_start` double DEFAULT 0,
  `order_finish` double DEFAULT 0,
  `order_remains` double DEFAULT 0,
  `order_create` datetime NOT NULL,
  `order_status` enum('pending','inprogress','completed','partial','processing','canceled') NOT NULL DEFAULT 'pending',
  `subscriptions_status` enum('active','paused','completed','canceled','expired','limit') NOT NULL DEFAULT 'active',
  `subscriptions_username` text DEFAULT NULL,
  `subscriptions_posts` double DEFAULT 0,
  `subscriptions_delivery` double NOT NULL DEFAULT 0,
  `subscriptions_delay` double DEFAULT 0,
  `subscriptions_min` double DEFAULT 0,
  `subscriptions_max` double DEFAULT 0,
  `subscriptions_expiry` date DEFAULT NULL,
  `last_check` datetime NOT NULL,
  `order_where` enum('site','api') NOT NULL DEFAULT 'site',
  `order_increase` int(11) DEFAULT 0,
  PRIMARY KEY (`order_id`),
  KEY `client_id` (`client_id`),
  KEY `service_id` (`service_id`),
  KEY `api_orderid` (`api_orderid`),
  KEY `order_api` (`order_api`),
  KEY `api_serviceid` (`api_serviceid`),
  KEY `client_id_2` (`client_id`),
  KEY `service_id_2` (`service_id`),
  KEY `api_orderid_2` (`api_orderid`),
  KEY `order_api_2` (`order_api`),
  KEY `api_serviceid_2` (`api_serviceid`)
) ENGINE=InnoDB AUTO_INCREMENT=300 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES
(299,20,9373,0,'-','null',1,9373,0,1,0,0,'',0,'1',0,0,'1',NULL,NULL,0,NULL,NULL,'active','11asdas',0,0,1,'2026-11-11 19:43:25','canceled','active','',0,0,0,0,0,'1970-01-01','2026-11-11 19:43:25','site',0);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `page_id` int(11) NOT NULL AUTO_INCREMENT,
  `page_name` varchar(225) NOT NULL,
  `page_get` varchar(225) NOT NULL,
  `page_content` text NOT NULL,
  `page_status` tinyint(1) DEFAULT 1,
  `seo_title` varchar(255) DEFAULT '',
  `seo_keywords` text DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `page_content2` text DEFAULT NULL,
  `last_modified` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`page_id`),
  UNIQUE KEY `page_id` (`page_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES
(1,'Login','auth','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(2,'Services','services','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(3,'Frequently Asked Questions','faq','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(4,'Contracts','terms','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(5,'New order','neworder','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(6,'Add Balance','addfunds','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(7,'Child panels','child-panels','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(8,'Support','tickets','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35'),
(9,'Invite Earn','affiliates','',1,'',NULL,NULL,NULL,'2026-11-11 11:02:35');
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `panel_info`
--

DROP TABLE IF EXISTS `panel_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `panel_info` (
  `panel_id` int(11) NOT NULL AUTO_INCREMENT,
  `panel_type` varchar(50) DEFAULT 'single',
  PRIMARY KEY (`panel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `panel_info`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `panel_info` WRITE;
/*!40000 ALTER TABLE `panel_info` DISABLE KEYS */;
INSERT INTO `panel_info` VALUES
(1,'single');
/*!40000 ALTER TABLE `panel_info` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `panel_master`
--

DROP TABLE IF EXISTS `panel_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `panel_master` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `panel_domain` varchar(255) DEFAULT '',
  `razorpay_payment_amount` decimal(10,2) DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `panel_master`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `panel_master` WRITE;
/*!40000 ALTER TABLE `panel_master` DISABLE KEYS */;
INSERT INTO `panel_master` VALUES
(1,'127.0.0.1',0.00),
(2,'localhost',0.00);
/*!40000 ALTER TABLE `panel_master` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_methods` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `method_name` varchar(225) NOT NULL,
  `method_get` varchar(225) NOT NULL,
  `method_min` double NOT NULL,
  `method_max` double NOT NULL,
  `method_type` enum('1','2') NOT NULL DEFAULT '2' COMMENT '2 -> ON, 1 -> OFF	',
  `method_extras` text NOT NULL,
  `method_line` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_methods`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `payment_methods` WRITE;
/*!40000 ALTER TABLE `payment_methods` DISABLE KEYS */;
INSERT INTO `payment_methods` VALUES
(1,'Paytr','paytr',1,0,'2','{\"method_type\":\"2\",\"name\":\"Paytr\",\"min\":\"1\",\"max\":\"0\",\"merchant_id\":\"\",\"merchant_key\":\"\",\"merchant_salt\":\"\",\"fee\":\"0\"}',11),
(2,'Paytrhavale','paytr_havale',1,0,'2','{\"method_type\":\"2\",\"name\":\"Paytrhavale\",\"min\":\"1\",\"max\":\"0\",\"merchant_id\":\"\",\"merchant_key\":\"\",\"merchant_salt\":\"\",\"fee\":\"0\"}',12),
(3,'Paywant','paywant',1,0,'2','{\"method_type\":\"2\",\"name\":\"Paywant\",\"min\":\"1\",\"max\":\"0\",\"apiKey\":\"\",\"apiSecret\":\"\",\"fee\":\"0\",\"commissionType\":\"2\",\"payment_type\":[\"1\",\"2\",\"3\"]}',13),
(4,'Shopier','shopier',1,0,'2','{\"method_type\":\"2\",\"name\":\"Shopier\",\"min\":\"1\",\"max\":\"0\",\"apiKey\":\"\",\"apiSecret\":\"\",\"website_index\":\"1\",\"processing_fee\":\"1\",\"fee\":\"0\"}',14),
(5,'Shoplemo','shoplemo',1,0,'2','{\"method_type\":\"2\",\"name\":\"Shoplemo\",\"min\":\"1\",\"max\":\"0\",\"apiKey\":\"\",\"apiSecret\":\"\",\"fee\":\"0\"}',15),
(6,'CoinPayments','coinpayments',1,0,'2','{\"method_type\":\"2\",\"name\":\"Coinpayments\",\"min\":\"1\",\"max\":\"0\",\"coinpayments_public_key\":\"\",\"coinpayments_private_key\":\"\",\"coinpayments_currency\":\"BTC\",\"merchant_id\":\"\",\"ipn_secret\":\"\",\"fee\":\"5\"}',5),
(7,'Banka Ã–demeleri','havale-eft',0,0,'2','{\"method_type\":\"2\",\"name\":\"Bank manwal\"}',19),
(9,'2checkout','2checkout',1,0,'2','{\"method_type\":\"2\",\"name\":\"2checkout\",\"min\":\"1\",\"max\":\"0\",\"seller_id\":\"\",\"private_key\":\"\",\"currency\":\"\",\"fee\":\"\"}',17),
(10,'CardLink','cardlink',1,0,'2','{\"method_type\":\"2\",\"name\":\"Card link\",\"min\":\"1\",\"max\":\"0\",\"shop_id\":\"\",\"private_key\":\"\",\"currency\":\"$\",\"fee\":\"6\"}',20),
(11,'Paypal','paypal',10,100,'2','{\"method_type\":\"2\",\"mode\":\"live\",\"name\":\"paypal\",\"min\":\"10\",\"max\":\"100\",\"clientId\":\"\",\"clientSecret\":\"\",\"currency\":\"$\",\"fee\":\"10\"}',6),
(12,'PayTM','paytm',1,0,'2','{\"method_type\":\"2\",\"name\":\"Paytm\",\"min\":\"1\",\"max\":\"0\",\"merchant_key\":\"\",\"merchant_mid\":\"\",\"merchant_website\":\"DEFAULT\",\"currency\":\"INR\",\"fee\":\"1\"}',18),
(13,'Weepay','weepay',1,0,'2','{\"method_type\":\"2\",\"name\":\"Weepay\",\"min\":\"1\",\"max\":\"0\",\"bayi_id\":\"\",\"api_key\":\"\",\"secret_key\":\"\",\"currency\":\"USD\",\"fee\":\"0\"}',16),
(14,'paytmqr','paytmqr',10,10000,'2','{\"method_type\":\"2\",\"name\":\"Paytm QR\",\"min\":\"10\",\"max\":\"10000\",\"merchant_key\":\"\",\"merchant_mid\":\"\",\"merchant_website\":\"\",\"fee\":\"0\"}',118),
(16,'LemonSqueezy','lemon',1,0,'2','{\"method_type\":\"2\",\"name\":\"Credit Card & Paypal\",\"min\":\"1\",\"max\":\"0\",\"merchant_id\":\"\",\"merchant_key\":\"\",\"merchant_salt\":\"\",\"fee\":\"0\"}',8),
(17,'<b>FundsSystem</b>','funds',1,0,'2','{}',21),
(18,'Perfect Money','perfectmoney',1,10000,'2','{\"method_type\":\"2\",\"name\":\"Perfect Money\",\"min\":\"1\",\"max\":\"10000\",\"passphrase\":\"\",\"usd\":\"\",\"merchant_website\":\"\",\"fee\":\"1\"}',2),
(19,'Payeer','payeer',5,0,'2','{\"method_type\":\"2\",\"name\":\"Payeer\",\"min\":\"5\",\"max\":\"0\",\"account\":\"\",\"client_secret\":\"\",\"user_id\":\"\",\"user_pass\":\"\",\"m_shop\":\"\"}',1),
(20,'Opay','opay',10,1000,'2','{\"method_type\":\"2\",\"is_demo\":\"0\",\"name\":\"opay.eg\",\"min\":\"10\",\"max\":\"1000\",\"merchant_id\":\"\",\"secret_key\":\"\",\"public_key\":\"\",\"dollar_rate\":\"19.5\"}',9),
(21,'Custom','custom',0,0,'2','{\"method_type\":\"2\",\"name\":\"\\u0641\\u0648\\u062f\\u0641\\u0648\\u0627\\u0646 \\u0643\\u0627\\u0634\",\"content\":\"\"}',10),
(22,'Webmoney','webmoney',1,0,'2','{\"method_type\":\"2\",\"name\":\"Webmoney\",\"min\":\"1\",\"max\":\"0\",\"wmid\":\"\",\"purse\":\"\",\"secret_key\":\"\",\"fee\":\"0\"}',3),
(23,'Kashier','kashier',1,1000,'2','{\"method_type\":\"2\",\"is_demo\":\"0\",\"name\":\"Kashier EG\",\"min\":\"1\",\"max\":\"1000\",\"merchant_id\":\"\",\"secret_key\":\"\",\"api_key\":\"\",\"dollar_rate\":\"19\"}',7),
(24,'Coinbase','coinbase',0.1,0,'2','{\"method_type\":\"2\",\"name\":\"Coinbase ( Cryptocurrency )\",\"min\":\"0.1\",\"max\":\"0\",\"api_key\":\"\",\"webhook_api\":\"\",\"fee\":\"1\"}',4),
(25,'Wish Money','wish_money',1,0,'2','{\"method_type\":\"2\",\"mode\":\"live\",\"name\":\"mastercard- visa- creditcard\",\"min\":\"1\",\"max\":\"0\",\"channel\":\"100000\",\"secret\":\"\",\"website\":\"\",\"fee\":\"3\"}',22),
(26,'Stripe','stripe',1,100,'2','{\"method_type\":\"2\",\"name\":\"Stripe\",\"min\":\"1\",\"max\":\"100\",\"stripe_publishable_key\":\"\",\"stripe_secret_key\":\"\",\"stripe_webhooks_secret\":\"\",\"fee\":\"1\",\"currency\":\"USD\"}',24),
(27,'Thawani','thawani',1,0,'2','{\"method_type\":\"2\",\"is_demo\":\"1\",\"name\":\"Thawani\",\"min\":\"1\",\"max\":\"0\",\"secret_key\":\"\",\"publishable_key\":\"\",\"dollar_rate\":\"0.39\",\"fee\":\"2\"}',25);
/*!40000 ALTER TABLE `payment_methods` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `paymentmethods`
--

DROP TABLE IF EXISTS `paymentmethods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `paymentmethods` (
  `methodId` int(11) NOT NULL AUTO_INCREMENT,
  `methodName` varchar(255) DEFAULT '',
  `methodVisibleName` varchar(255) DEFAULT '',
  `methodLogo` varchar(255) DEFAULT '',
  `methodMin` double DEFAULT 1,
  `methodMax` double DEFAULT 1000,
  `methodFee` double DEFAULT 0,
  `methodBonusPercentage` double DEFAULT 0,
  `methodBonusStartAmount` double DEFAULT 0,
  `methodStatus` tinyint(1) DEFAULT 1,
  `methodPosition` int(11) DEFAULT 1,
  `methodInstructions` text DEFAULT NULL,
  `methodExtras` text DEFAULT NULL,
  `methodCallback` varchar(255) DEFAULT '',
  PRIMARY KEY (`methodId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paymentmethods`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `paymentmethods` WRITE;
/*!40000 ALTER TABLE `paymentmethods` DISABLE KEYS */;
INSERT INTO `paymentmethods` VALUES
(1,'PayPal','PayPal','',5,500,0,0,0,1,1,'Pay securely with PayPal','{\"clientId\":\"\",\"clientSecret\":\"\"}','paypal'),
(2,'Stripe','Credit / Debit Card','',5,500,0,0,0,1,2,'Pay securely with Credit / Debit Card','{\"publishableKey\":\"\",\"secretKey\":\"\"}','stripe'),
(3,'Cryptocurrency','Crypto (Bitcoin, USDT)','',10,1000,0,0,0,1,3,'Pay with Crypto','{\"apiKey\":\"\"}','crypto');
/*!40000 ALTER TABLE `paymentmethods` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `client_balance` double NOT NULL DEFAULT 0,
  `payment_amount` double NOT NULL,
  `papara_amount` double DEFAULT NULL,
  `payment_privatecode` double DEFAULT NULL,
  `payment_method` int(11) NOT NULL,
  `payment_status` enum('1','2','3') NOT NULL DEFAULT '1',
  `payment_delivery` enum('1','2') NOT NULL DEFAULT '1',
  `payment_note` text DEFAULT NULL,
  `payment_mode` enum('Manuel','Otomatik') NOT NULL DEFAULT 'Otomatik',
  `payment_create_date` datetime NOT NULL,
  `payment_update_date` datetime NOT NULL,
  `payment_ip` varchar(225) NOT NULL,
  `payment_extra` text DEFAULT NULL,
  `payment_bank` int(11) DEFAULT 0,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `payment_privatecode` (`payment_privatecode`),
  KEY `client_id` (`client_id`),
  KEY `client_balance` (`client_balance`),
  KEY `payment_amount` (`payment_amount`),
  KEY `payment_method` (`payment_method`),
  KEY `payment_status` (`payment_status`),
  KEY `client_id_2` (`client_id`),
  KEY `client_balance_2` (`client_balance`),
  KEY `payment_amount_2` (`payment_amount`),
  KEY `payment_method_2` (`payment_method`),
  KEY `payment_status_2` (`payment_status`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `payments_bonus`
--

DROP TABLE IF EXISTS `payments_bonus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_bonus` (
  `bonus_id` int(11) NOT NULL AUTO_INCREMENT,
  `bonus_method` int(11) NOT NULL,
  `bonus_from` double NOT NULL,
  `bonus_amount` double NOT NULL,
  `bonus_type` enum('1','2') NOT NULL DEFAULT '2',
  PRIMARY KEY (`bonus_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments_bonus`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `payments_bonus` WRITE;
/*!40000 ALTER TABLE `payments_bonus` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments_bonus` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `proxy`
--

DROP TABLE IF EXISTS `proxy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proxy` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `pass` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `ip` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `port` varchar(225) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proxy`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `proxy` WRITE;
/*!40000 ALTER TABLE `proxy` DISABLE KEYS */;
/*!40000 ALTER TABLE `proxy` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ranks`
--

DROP TABLE IF EXISTS `ranks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ranks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `rank_name` varchar(100) NOT NULL,
  `min_spent` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ranks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ranks` WRITE;
/*!40000 ALTER TABLE `ranks` DISABLE KEYS */;
INSERT INTO `ranks` VALUES
(1,'Newbie',0.00),
(2,'Junior',50.00),
(3,'Regular',200.00),
(4,'Expert',500.00),
(5,'VIP',1000.00);
/*!40000 ALTER TABLE `ranks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `referral`
--

DROP TABLE IF EXISTS `referral`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `referral` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT 0,
  `refferal` int(11) DEFAULT 0,
  `action` text DEFAULT NULL,
  `register_date` varchar(225) DEFAULT '',
  `referral_code` varchar(50) DEFAULT NULL,
  `r_p_code` varchar(50) DEFAULT NULL,
  `referral_sign_up` int(11) DEFAULT 0,
  `referral_client_id` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referral`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `referral` WRITE;
/*!40000 ALTER TABLE `referral` DISABLE KEYS */;
INSERT INTO `referral` VALUES
(1,0,0,NULL,'','1ddd04',NULL,0,23),
(2,0,0,NULL,'','998485',NULL,0,24),
(3,0,0,NULL,'','41a96a',NULL,0,25),
(4,0,0,NULL,'','0550f9',NULL,0,26),
(5,0,0,NULL,'','eb4992',NULL,0,27),
(6,0,0,NULL,'','e049cd',NULL,0,28),
(7,0,0,NULL,'','b44d45',NULL,0,29),
(8,0,0,NULL,'','aa9278',NULL,0,30),
(9,0,0,NULL,'','e1d127',NULL,0,31),
(10,0,0,NULL,'','582d61',NULL,0,32),
(11,0,0,NULL,'','7718d1',NULL,0,33);
/*!40000 ALTER TABLE `referral` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `referral_payouts`
--

DROP TABLE IF EXISTS `referral_payouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `referral_payouts` (
  `r_p_id` int(11) NOT NULL AUTO_INCREMENT,
  `r_p_code` varchar(50) DEFAULT '',
  `r_p_amount` decimal(10,2) DEFAULT 0.00,
  `r_p_status` varchar(50) DEFAULT 'Pending',
  `r_p_requested` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`r_p_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referral_payouts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `referral_payouts` WRITE;
/*!40000 ALTER TABLE `referral_payouts` DISABLE KEYS */;
/*!40000 ALTER TABLE `referral_payouts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `refill_status`
--

DROP TABLE IF EXISTS `refill_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `refill_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `order_id` int(11) NOT NULL DEFAULT 0,
  `service_id` int(11) NOT NULL DEFAULT 0,
  `refill_status` varchar(50) DEFAULT 'Pending',
  `creation_date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refill_status`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `refill_status` WRITE;
/*!40000 ALTER TABLE `refill_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `refill_status` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `reset_log`
--

DROP TABLE IF EXISTS `reset_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reset_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `token` varchar(225) NOT NULL,
  `type` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reset_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `reset_log` WRITE;
/*!40000 ALTER TABLE `reset_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `reset_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `service_api`
--

DROP TABLE IF EXISTS `service_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_api` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `api_name` varchar(225) NOT NULL,
  `api_url` text NOT NULL,
  `api_key` varchar(225) NOT NULL,
  `api_type` int(11) NOT NULL,
  `api_limit` double NOT NULL DEFAULT 0,
  `api_alert` enum('1','2') NOT NULL DEFAULT '2' COMMENT '2 -> GÃ¶nder, 1 -> GÃ¶nderildi',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_api`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `service_api` WRITE;
/*!40000 ALTER TABLE `service_api` DISABLE KEYS */;
INSERT INTO `service_api` VALUES
(1,'JustAnotherPanel','https://justanotherpanel.com/api/v2','569ab465264fdea7f7627d0b62114e3f',1,0,'2');
/*!40000 ALTER TABLE `service_api` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `serviceapi_alert`
--

DROP TABLE IF EXISTS `serviceapi_alert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `serviceapi_alert` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `service_id` int(11) NOT NULL,
  `serviceapi_alert` text NOT NULL,
  `servicealert_extra` text NOT NULL,
  `servicealert_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=135 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `serviceapi_alert`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `serviceapi_alert` WRITE;
/*!40000 ALTER TABLE `serviceapi_alert` DISABLE KEYS */;
/*!40000 ALTER TABLE `serviceapi_alert` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `service_id` int(11) NOT NULL AUTO_INCREMENT,
  `service_api` int(11) NOT NULL DEFAULT 0,
  `api_service` int(11) NOT NULL DEFAULT 0,
  `api_servicetype` enum('1','2') NOT NULL DEFAULT '2',
  `api_detail` mediumtext NOT NULL,
  `category_id` int(11) NOT NULL,
  `service_line` double NOT NULL,
  `service_type` enum('1','2') NOT NULL DEFAULT '2',
  `service_package` enum('1','2','3','4','5','6','7','8','9','10','11','12','13','14','15','16','17') NOT NULL,
  `service_name` text NOT NULL,
  `service_description` text NOT NULL,
  `service_price` double NOT NULL DEFAULT 0,
  `sync_price` int(11) NOT NULL,
  `sync_rate` int(11) NOT NULL,
  `service_min` double NOT NULL,
  `sync_min` int(11) NOT NULL,
  `service_max` double NOT NULL,
  `sync_max` int(11) NOT NULL,
  `service_dripfeed` enum('1','2') NOT NULL DEFAULT '1',
  `service_autotime` double NOT NULL DEFAULT 0,
  `service_autopost` double NOT NULL DEFAULT 0,
  `service_speed` enum('1','2','3','4') NOT NULL,
  `want_username` enum('1','2') NOT NULL DEFAULT '1',
  `service_secret` enum('1','2') NOT NULL DEFAULT '2',
  `price_type` enum('normal','percent','amount') NOT NULL DEFAULT 'normal',
  `price_cal` mediumtext NOT NULL,
  `start_count` enum('none','instagram_follower','instagram_photo','') NOT NULL,
  `instagram_private` enum('1','2') NOT NULL,
  `name_lang` text NOT NULL,
  `description_lang` mediumtext NOT NULL,
  `cancel_type` int(11) NOT NULL DEFAULT 1,
  `refill_type` int(11) NOT NULL DEFAULT 1,
  `refill_time` int(11) NOT NULL,
  `sync_lastcheck` varchar(225) DEFAULT NULL,
  `provider_lastcheck` varchar(225) DEFAULT NULL,
  `service_deleted` tinyint(1) DEFAULT 0,
  `price_profit` double DEFAULT 0,
  PRIMARY KEY (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10589 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES
(2,1,2,'2','',220,25,'2','1','Instagram EMERGENCY Views [All Videos] [Max: 100M] [Start Time: 0 - 1 Hour] [Speed: 400K/Day] 💧','4 minutes',0.2556,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram EMERGENCY Views [All Videos] [Max: 100M] [Start Time: 0 - 1 Hour] [Speed: 400K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(4,1,4,'2','',224,66,'2','1','Instagram Comments [RANDOM] [FEMALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day] 💧','13 hours 47 minutes',50,0,0,10,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [FEMALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day] 💧\"}','{\"en\": \"13 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(6,1,6,'2','',223,1,'2','1','Instagram Mentions [USER FOLLOWERS] [Max: 250K] [Start Time: 0 - 24 Hour] [Speed: 50K/Day]','51 hours 20 minutes',3.9125,0,0,100,0,2500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [USER FOLLOWERS] [Max: 250K] [Start Time: 0 - 24 Hour] [Speed: 50K/Day]\"}','{\"en\": \"51 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(25,1,25,'2','',218,16,'2','1','Instagram Followers [🇦🇪 ARAB / 🇮🇳 INDIA / 🇹🇷 TURK MIX] [Refill: 30D] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔','138 hours 23 minutes',6.25,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [🇦🇪 ARAB / 🇮🇳 INDIA / 🇹🇷 TURK MIX] [Refill: 30D] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔\"}','{\"en\": \"138 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(28,1,28,'2','',216,79,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 90D] [Start Time: 0 - 1 Hour] [Speed: Up to 50K/Day] ♻️💧⛔','42 hours',4.3125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 90D] [Start Time: 0 - 1 Hour] [Speed: Up to 50K/Day] ♻️💧⛔\"}','{\"en\": \"42 hours\"}',1,1,0,NULL,NULL,0,0),
(41,1,41,'2','',224,75,'2','1','Instagram Comments [CUSTOM] [MALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]','4 hours 18 minutes',62.5,0,0,10,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [MALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"4 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(42,1,42,'2','',224,64,'2','1','Instagram Comments [RANDOM] [MALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day] 💧','52 minutes',50,0,0,10,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [MALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day] 💧\"}','{\"en\": \"52 minutes\"}',1,1,0,NULL,NULL,0,0),
(46,1,46,'2','',216,95,'2','1','Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: 15 Days] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 20K/Day] 💧♻️','19 hours 5 minutes',2.418,0,0,100,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: 15 Days] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 20K/Day] 💧♻️\"}','{\"en\": \"19 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(84,1,84,'2','',217,89,'2','1','Instagram Followers [Max:3K] [Mix] [Speed: 3K/Day] [Start Time: 0 - 1Hr] ⛔💧','49 hours 47 minutes',3.725,0,0,10,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max:3K] [Mix] [Speed: 3K/Day] [Start Time: 0 - 1Hr] ⛔💧\"}','{\"en\": \"49 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(88,1,88,'2','',224,12,'2','1','Instagram Comments [Custom] [Refill: No] [Max: 2K] [Start Time: 0 - 2 Hrs] [Speed: Up to 2K/D]','14 hours 21 minutes',75,0,0,1,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Custom] [Refill: No] [Max: 2K] [Start Time: 0 - 2 Hrs] [Speed: Up to 2K/D]\"}','{\"en\": \"14 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(89,1,89,'2','',213,12,'2','1','Instagram Likes [ARAB] [Refill: No] [Max: 5K] Start Time: 0-1 Hour] [Speed: 2K/Day]','18 minutes',3.36,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [ARAB] [Refill: No] [Max: 5K] Start Time: 0-1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(92,1,92,'2','',229,27,'2','1','Instagram Story Views [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','25 hours 53 minutes',0.3,0,0,100,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"25 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(102,1,102,'2','',217,88,'2','1','Instagram Followers [WORKING - SPAM ON] [Refill: No] [Max: 10K] [Start Time: 0 - 1Hr] [Speed: 3K/D] 💧⛔️','48 hours 38 minutes',1.875,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING - SPAM ON] [Refill: No] [Max: 10K] [Start Time: 0 - 1Hr] [Speed: 3K/D] 💧⛔️\"}','{\"en\": \"48 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(109,1,109,'2','',213,9,'2','1','Instagram Likes [ARAB - عرب متفاعلين] [Refill: 90 Days] [Max: 500] [Start Time: 0 -12 Hours] [Speed: 500/Day] 💧♻️','1 hour 49 minutes',1.1025,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [ARAB - عرب متفاعلين] [Refill: 90 Days] [Max: 500] [Start Time: 0 -12 Hours] [Speed: 500/Day] 💧♻️\"}','{\"en\": \"1 hour 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(112,1,112,'2','',224,20,'2','1','Instagram Comments [RANDOM] [Refill: 30 Days] [Max: 1M] [Start Time: 0 - 3 Hours] [Speed: 25K/Day] 💧','32 minutes',0.75,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [Refill: 30 Days] [Max: 1M] [Start Time: 0 - 3 Hours] [Speed: 25K/Day] 💧\"}','{\"en\": \"32 minutes\"}',1,1,0,NULL,NULL,0,0),
(113,1,113,'2','',224,7,'2','1','Instagram Comments [Random Positive Emoji] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]💧','10 minutes',5.625,0,0,5,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Random Positive Emoji] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]💧\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(116,1,116,'2','',228,5,'2','1','Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]',0.2,0,0,200,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(166,1,166,'2','',220,11,'2','1','Instagram Views [Max: 999K] [Start Time: 0-1 Hour] [Speed: 500K/Day] 💧','5 minutes',0.2063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 999K] [Start Time: 0-1 Hour] [Speed: 500K/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(167,1,167,'2','',220,10,'2','1','Instagram Views [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','16 minutes',0.0032,0,0,100,0,217545811,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(169,1,169,'2','',228,1,'2','1','Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]',0.2,0,0,200,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Live Video Likes [Refill: No] [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(170,1,170,'2','',228,2,'2','1','Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]',5.5,0,0,50,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(171,1,171,'2','',228,6,'2','1','Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]',6,0,0,50,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Live Video Comments [RANDOM] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(175,1,175,'2','',239,28,'2','1','Instagram Auto Views [EMERGENCY - ALL TYPE OF VIDEOS - AUTO ON / OFF]','2 minutes',1.3886,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [EMERGENCY - ALL TYPE OF VIDEOS - AUTO ON / OFF]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(176,1,176,'2','',238,70,'2','1','🇮🇷Instagram Auto Likes [10K] [IRAN / ARAB] [Start Time: 1 Hour] [Speed: 10K/Day]','16 minutes',1.625,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇷Instagram Auto Likes [10K] [IRAN / ARAB] [Start Time: 1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(179,1,179,'2','',217,100,'2','1','Instagram Followers [Refill: No] [Max: 600K] [Start Time: 0 - 3 Hours] [Speed: 20K/Day]','49 minutes',2.015,0,0,10,0,600000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 600K] [Start Time: 0 - 3 Hours] [Speed: 20K/Day]\"}','{\"en\": \"49 minutes\"}',1,1,0,NULL,NULL,0,0),
(208,1,208,'2','',224,38,'2','1','Instagram Comments [RANDOM - FEMALE] [MAX: 2K] [Start Time: 0 - 1 Hr] [Speed: 2K/D]','112 hours 24 minutes',12.525,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM - FEMALE] [MAX: 2K] [Start Time: 0 - 1 Hr] [Speed: 2K/D]\"}','{\"en\": \"112 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(232,1,232,'2','',238,61,'2','1','Instagram Auto Likes [SUPER HQ] [Max: 45K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥','32 minutes',0.247,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [SUPER HQ] [Max: 45K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥\"}','{\"en\": \"32 minutes\"}',1,1,0,NULL,NULL,0,0),
(254,1,254,'2','',230,20,'2','1','Instagram Impressions [Max: 1M] [Start Time: 1 Hour] [Speed: 20K/Day] 💧♻🛑','3 minutes',0.0998,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 1M] [Start Time: 1 Hour] [Speed: 20K/Day] 💧♻🛑\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(260,1,260,'2','',220,12,'2','1','Instagram Views [Max: 5M] [Start Time: 1 Hour] [Speed: 500K/Day]','5 minutes',0.2088,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 5M] [Start Time: 1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(266,1,266,'2','',211,94,'2','1','Instagram Likes [MIX] [Refill: No] [Max: 6K] [Start Time: 0-1 Hour] [Speed: INSTANT]💧⛔','16 minutes',3.51,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [MIX] [Refill: No] [Max: 6K] [Start Time: 0-1 Hour] [Speed: INSTANT]💧⛔\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(292,1,292,'2','',217,97,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 100K] [Start Time: 0 - 1Hr] [Speed: 5K/D] 💧⛔️','1 hour 32 minutes',1.75,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 100K] [Start Time: 0 - 1Hr] [Speed: 5K/D] 💧⛔️\"}','{\"en\": \"1 hour 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(293,1,293,'2','',217,87,'2','1','Instagram Followers [Refill: No] [Max: 20K] [Start Time: 0 - 1Hr] [Speed: 10K/D] 💧⛔️','3 hours 29 minutes',2,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 20K] [Start Time: 0 - 1Hr] [Speed: 10K/D] 💧⛔️\"}','{\"en\": \"3 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(295,1,295,'2','',217,91,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 50K] [Start Time: 0 - 1Hr] [Speed: 50K/D] 💧⛔️','13 hours 12 minutes',2,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 50K] [Start Time: 0 - 1Hr] [Speed: 50K/D] 💧⛔️\"}','{\"en\": \"13 hours 12 minutes\"}',1,1,0,NULL,NULL,0,0),
(307,1,307,'2','',219,12,'2','1','Instagram Likes [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥💧','Instagram Likes [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥💧',0.75,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥💧\"}','{\"en\": \"Instagram Likes [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥💧\"}',1,1,0,NULL,NULL,0,0),
(312,1,312,'2','',229,1,'2','1','Instagram Story Views [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 5 minutes',0.0032,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(319,1,319,'2','',218,34,'2','1','🇸🇦Instagram Followers [ARAB - خليجي حقيقي متفاعلين] [Refill: No] [Max: 100K] [Start Time: Up to 48 Hours] [Speed: 200/Day] ⚡️💧⭐','337 hours 36 minutes',5.94,0,0,2000,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦Instagram Followers [ARAB - خليجي حقيقي متفاعلين] [Refill: No] [Max: 100K] [Start Time: Up to 48 Hours] [Speed: 200/Day] ⚡️💧⭐\"}','{\"en\": \"337 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(322,1,322,'2','',205,1,'2','1','Threads Followers [Refill: No] [Max: 5K] [Start Time: 0-1 Hours] [Speed: Up to 5K/Day] 💧','16 minutes',5.8933,0,0,10,0,65000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Followers [Refill: No] [Max: 5K] [Start Time: 0-1 Hours] [Speed: Up to 5K/Day] 💧\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(339,1,339,'2','',220,27,'2','1','Instagram Views [Max: 60K] [Start Time: 0-1 Hour] [Speed: 60K/Day] 💧','4 minutes',0.001,0,0,100,0,217545811,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 60K] [Start Time: 0-1 Hour] [Speed: 60K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(340,1,340,'2','',239,16,'2','1','Instagram Auto HQ Views [ALL LINKS] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Hour] ⚡💧','5 minutes',1,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto HQ Views [ALL LINKS] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Hour] ⚡💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(406,1,406,'2','',231,13,'2','1','Instagram Saves [Max: 400K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧','6 hours 36 minutes',0.2,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 400K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"6 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(411,1,411,'2','',213,29,'2','1','🇮🇳 Instagram Likes [INDIA] [Refill: 30D] [Max: 20K] [Start Time: Instant] [Speed: 3K/D]','3 hours 18 minutes',0.275,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Likes [INDIA] [Refill: 30D] [Max: 20K] [Start Time: Instant] [Speed: 3K/D]\"}','{\"en\": \"3 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(413,1,413,'2','',229,20,'2','1','Instagram Story Views [Max: 40K] [Start Time: 0-1 Hour] [Speed: 40K/Day]','23 hours 13 minutes',0.2,0,0,100,0,40000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 40K] [Start Time: 0-1 Hour] [Speed: 40K/Day]\"}','{\"en\": \"23 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(414,1,414,'2','',229,7,'2','1','Instagram Story Views [ALL STORIES] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 15K/Day]','12 hours 10 minutes',0.1,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [ALL STORIES] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 15K/Day]\"}','{\"en\": \"12 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(429,1,429,'2','',230,9,'2','1','Instagram Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','4 minutes',0.06,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(434,1,434,'2','',217,98,'2','1','Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0 - 1Hr] [Speed: 100K/D] 💧⛔️','26 hours 4 minutes',2.4875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0 - 1Hr] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"26 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(438,1,438,'2','',224,76,'2','1','Instagram Comments [CUSTOM] [FEMALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]','8 hours 52 minutes',62.5,0,0,10,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [FEMALE] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"8 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(439,1,439,'2','',224,68,'2','1','🇮🇳Instagram Comments [100] [RANDOM] [INDIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧','4 hours 36 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳Instagram Comments [100] [RANDOM] [INDIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧\"}','{\"en\": \"4 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(440,1,440,'2','',224,77,'2','1','🇮🇳Instagram Comments [CUSTOM] [INDIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]','2 hours 59 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳Instagram Comments [CUSTOM] [INDIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"2 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(441,1,441,'2','',220,44,'2','1','Instagram Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧','3 minutes',1.225,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(442,1,442,'2','',220,4,'2','1','Instagram Views [Max: 5M] [Start Time: 1 - 4 Hours] [Speed: 5M/Day] ⚡💧','6 minutes',0.01,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 5M] [Start Time: 1 - 4 Hours] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(448,1,448,'2','',231,12,'2','1','Instagram Saves [Max: 400K] [Start Time: 0-1 Hour] [Speed: 15K/Day] 💧','27 hours 42 minutes',0.2,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 400K] [Start Time: 0-1 Hour] [Speed: 15K/Day] 💧\"}','{\"en\": \"27 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(449,1,449,'2','',217,94,'2','1','Instagram Followers [Mix] [Max:60K] [Start Time: 0 - 1Hr] [Speed: 50K/Day] ⛔💧','3 hours 15 minutes',3.9,0,0,10,0,60000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Mix] [Max:60K] [Start Time: 0 - 1Hr] [Speed: 50K/Day] ⛔💧\"}','{\"en\": \"3 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(459,1,459,'2','',224,50,'2','1','Instagram Comment Likes [5K] [SPECIFIC COMMENT] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 5K/Day] ⚡️','37 minutes',3,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comment Likes [5K] [SPECIFIC COMMENT] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 5K/Day] ⚡️\"}','{\"en\": \"37 minutes\"}',1,1,0,NULL,NULL,0,0),
(471,1,471,'2','',216,89,'2','1','Instagram Followers [SPAM ON] [Max: 25K] [Refill: 15D] [Start Time: 0 - 1 Hr] [Speed: 20K/Day] ♻️💧','15 hours 24 minutes',2.25,0,0,20,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 25K] [Refill: 15D] [Start Time: 0 - 1 Hr] [Speed: 20K/Day] ♻️💧\"}','{\"en\": \"15 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(490,1,490,'2','',239,15,'2','1','Instagram Auto Views [Max: 50K] [Start Time: Instant] [Speed: 50K/Day] 💧','5 minutes',0.625,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 50K] [Start Time: Instant] [Speed: 50K/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(492,1,492,'2','',220,8,'2','1','Instagram Views [Max: 1M] [Start Time: 0-1 Hr] [Speed: 1M/D] 💧','4 minutes',0.125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 0-1 Hr] [Speed: 1M/D] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(493,1,493,'2','',223,2,'2','1','Instagram Mentions [CUSTOM LIST] [Max: 250K] [Start Time: 0 - 24 Hour] [Speed: 50K/Day]','1 minute',3.6,0,0,100,0,2500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [CUSTOM LIST] [Max: 250K] [Start Time: 0 - 24 Hour] [Speed: 50K/Day]\"}','{\"en\": \"1 minute\"}',1,1,0,NULL,NULL,0,0),
(503,1,503,'2','',216,145,'2','1','Instagram Followers [AUTO-Refill: 30 Days] [Max: 6K] [Start Time: 1 Hour] [Speed: 1K/Day] ♻️','84 hours 15 minutes',1.755,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [AUTO-Refill: 30 Days] [Max: 6K] [Start Time: 1 Hour] [Speed: 1K/Day] ♻️\"}','{\"en\": \"84 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(513,1,513,'2','',220,2,'2','1','Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','8 minutes',0.0063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(519,1,519,'2','',220,53,'2','1','Instagram Views [Max: 1M] [Start Time: Insatnt] [Speed: 1M/Day] 💧','Instagram Views [Max: 1M] [Start Time: Insatnt] [Speed: 1M/Day] 💧',1.3335,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 1M] [Start Time: Insatnt] [Speed: 1M/Day] 💧\"}','{\"en\": \"Instagram Views [Max: 1M] [Start Time: Insatnt] [Speed: 1M/Day] 💧\"}',1,1,0,NULL,NULL,0,0),
(521,1,521,'2','',218,15,'2','1','Instagram Followers [🇦🇪 UAE - ARAB] [Refill: 365D- Auto] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧♻️','32 hours 17 minutes',16.25,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [🇦🇪 UAE - ARAB] [Refill: 365D- Auto] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧♻️\"}','{\"en\": \"32 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(523,1,523,'2','',217,31,'2','1','Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧','3 hours 43 minutes',0.9375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧\"}','{\"en\": \"3 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(524,1,524,'2','',216,98,'2','1','Instagram Followers HIGH DROP [Refill: 30D] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 25K/Day] 💧♻️','1 hour 23 minutes',1.875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers HIGH DROP [Refill: 30D] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 25K/Day] 💧♻️\"}','{\"en\": \"1 hour 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(525,1,525,'2','',216,77,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: 50K/Day] ♻️💧⛔','3 hours 7 minutes',3,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: 50K/Day] ♻️💧⛔\"}','{\"en\": \"3 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(529,1,529,'2','',239,22,'2','1','Instagram Auto Views [Max: 20M] [Start Time: 0-1 Hour] [Speed: Medium]','3 minutes',1.26,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 20M] [Start Time: 0-1 Hour] [Speed: Medium]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(545,1,545,'2','',224,46,'2','1','Instagram Comments [EMOJI RANDOM] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧','2 hours 50 minutes',5.625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [EMOJI RANDOM] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧\"}','{\"en\": \"2 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(546,1,546,'2','',229,14,'2','1','Instagram Story Views [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','17 minutes',0.1063,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"17 minutes\"}',1,1,0,NULL,NULL,0,0),
(554,1,554,'2','',224,45,'2','1','Instagram Comments [CUSTOM] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','17 hours 39 minutes',5.625,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"17 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(555,1,555,'2','',224,44,'2','1','Instagram Comments [RANDOM] [Max: 75K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧','4 hours 40 minutes',5.625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [Max: 75K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧\"}','{\"en\": \"4 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(556,1,556,'2','',220,38,'2','1','Instagram Views [ALL LINKs] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Hour] ⚡💧','4 minutes',1,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL LINKs] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Hour] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(557,1,557,'2','',220,32,'2','1','Instagram Views [ALL LINKS] [Max: 10M] [Start Time: 0-1 Hr] [Speed: 1M/Day] 💧','4 minutes',0.2,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL LINKS] [Max: 10M] [Start Time: 0-1 Hr] [Speed: 1M/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(566,1,566,'2','',224,28,'2','1','Instagram Comments [RANDOM POST RELATED] [Max: 20K] [Start Time: 0 - 1 Hr] [Speed: 2K/D]','7 hours 38 minutes',7.5,0,0,20,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM POST RELATED] [Max: 20K] [Start Time: 0 - 1 Hr] [Speed: 2K/D]\"}','{\"en\": \"7 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(567,1,567,'2','',224,51,'2','1','Instagram Comments [PREMIUM - RANDOM] [Refill: No] [Max: 250] [Start Time: 0 - 3 Hours] [Speed: 250/Day] 💧','13 hours 7 minutes',312.5,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [PREMIUM - RANDOM] [Refill: No] [Max: 250] [Start Time: 0 - 3 Hours] [Speed: 250/Day] 💧\"}','{\"en\": \"13 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(570,1,570,'2','',229,21,'2','1','Instagram Story Views [Max: 20K] [Start Time: 0-1 Hour] [Speed: 20K/Day]','30 hours 43 minutes',0.22,0,0,100,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 20K] [Start Time: 0-1 Hour] [Speed: 20K/Day]\"}','{\"en\": \"30 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(575,1,575,'2','',216,118,'2','1','Instagram Followers [Auto-Refill: 15 Days] [Max: 10K] [Start Time: 3 Hours] [Speed: 1K/Day] ♻️','24 hours 58 minutes',3.432,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Auto-Refill: 15 Days] [Max: 10K] [Start Time: 3 Hours] [Speed: 1K/Day] ♻️\"}','{\"en\": \"24 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(576,1,576,'2','',230,6,'2','1','Instagram Impressions [Max: 1M] [Start Time: 1 Hour] [Speed: 500K/Day]','7 minutes',0.046,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 1M] [Start Time: 1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(579,1,579,'2','',216,71,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: 25K/Day] ♻️💧⛔','10 hours 26 minutes',2.8125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: 25K/Day] ♻️💧⛔\"}','{\"en\": \"10 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(584,1,584,'2','',235,3,'2','1','Instagram Shares [Max: 50K] [Start Time: 0 -1 Hr] [Speed: 20K/D]💧⛔','4 minutes',0.1775,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Shares [Max: 50K] [Start Time: 0 -1 Hr] [Speed: 20K/D]💧⛔\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(616,1,616,'2','',230,10,'2','1','Instagram Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','9 minutes',0.07,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(617,1,617,'2','',229,2,'2','1','Instagram Story Views + Profile Visits [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧','Instagram Story Views + Profile Visits [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧',0.35,0,0,10,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Profile Visits [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧\"}','{\"en\": \"Instagram Story Views + Profile Visits [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧\"}',1,1,0,NULL,NULL,0,0),
(632,1,632,'2','',220,37,'2','1','Instagram Views [EMERGENCY] [Max: 1M] [Start Time: Instant] [Speed: 50K/Day] 💧','5 minutes',0.625,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [EMERGENCY] [Max: 1M] [Start Time: Instant] [Speed: 50K/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(633,1,633,'2','',220,24,'2','1','Instagram Views [All Videos] [Max: 100M] [Start Time: 1 Hour] [Speed: 200K/Day] 💧','5 minutes',0.25,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 100M] [Start Time: 1 Hour] [Speed: 200K/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(634,1,634,'2','',220,18,'2','1','Instagram Views + Reach + Impressions [Max: 10M] [Start Time: 0-1 Hr] [Speed: 500K/D] 💧','4 minutes',0.2375,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views + Reach + Impressions [Max: 10M] [Start Time: 0-1 Hr] [Speed: 500K/D] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(635,1,635,'2','',220,23,'2','1','Instagram Views [ALL] [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧','4 minutes',0.2438,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL] [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(636,1,636,'2','',220,57,'2','1','Instagram Views [ALL VIDEOS / EMERGENCY] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','4 minutes',1.5,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL VIDEOS / EMERGENCY] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(637,1,637,'2','',221,10,'2','1','Instagram IGTV Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧','3 minutes',0.2338,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram IGTV Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(638,1,638,'2','',221,15,'2','1','Instagram IGTV Views + Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧','3 minutes',0.6078,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram IGTV Views + Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(639,1,639,'2','',222,3,'2','1','Instagram Reel Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧','5 minutes',0.01,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(640,1,640,'2','',220,26,'2','1','Instagram Views [500K] [1Hour - 500K/Day] 💧','Instagram Views [500K] [1Hour - 500K/Day] 💧',0.0017,0,0,50,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [500K] [1Hour - 500K/Day] 💧\"}','{\"en\": \"Instagram Views [500K] [1Hour - 500K/Day] 💧\"}',1,1,0,NULL,NULL,0,0),
(658,1,658,'2','',228,3,'2','1','Instagram Live Video Comments [RANDOM] [MALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Live Video Comments [RANDOM] [MALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]',9,0,0,50,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Live Video Comments [RANDOM] [MALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Live Video Comments [RANDOM] [MALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(659,1,659,'2','',228,4,'2','1','Instagram Live Video Comments [RANDOM] [FEMALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Live Video Comments [RANDOM] [FEMALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]',5,0,0,50,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Live Video Comments [RANDOM] [FEMALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Live Video Comments [RANDOM] [FEMALE] [Refill: No] [Max: 2K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(661,1,661,'2','',230,11,'2','1','Instagram Impressions [EXPLORE - HOME - LOCATION - PROFILE] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','3 minutes',0.07,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [EXPLORE - HOME - LOCATION - PROFILE] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(662,1,662,'2','',229,24,'2','1','Instagram Story Views [MALE] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','15 hours 59 minutes',0.25,0,0,20,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [MALE] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"15 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(663,1,663,'2','',229,25,'2','1','Instagram Story Views [FEMALE] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','17 hours 42 minutes',0.25,0,0,20,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [FEMALE] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"17 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(664,1,664,'2','',229,44,'2','1','Instagram Story Poll Votes [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','24 hours 32 minutes',5,0,0,50,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Poll Votes [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"24 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(665,1,665,'2','',229,54,'2','1','Instagram AUTO Story Views [30 DAYS] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','Instagram AUTO Story Views [30 DAYS] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]',20,0,0,500,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram AUTO Story Views [30 DAYS] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"Instagram AUTO Story Views [30 DAYS] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}',1,1,0,NULL,NULL,0,0),
(666,1,666,'2','',238,74,'2','1','Instagram Auto Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: 50K/Day]','8 minutes',2.3564,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: 50K/Day]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(667,1,667,'2','',229,13,'2','1','Instagram Story Views [LAST STORY ONLY] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','15 hours 58 minutes',0.1,0,0,20,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [LAST STORY ONLY] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"15 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(668,1,668,'2','',224,21,'2','1','Instagram Comments [EMOJI] [Refill: 30 Days] [Max: 1M] [Start Time: 0 - 3 Hours] [Speed: 25K/Day] 💧','1 hour 39 minutes',0.75,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [EMOJI] [Refill: 30 Days] [Max: 1M] [Start Time: 0 - 3 Hours] [Speed: 25K/Day] 💧\"}','{\"en\": \"1 hour 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(669,1,669,'2','',230,7,'2','1','Instagram Impressions [Photo + Explore + Home] [Max: 1M] [Start Time: 0-1 Hour] [Speed: INSTANT]','2 minutes',0.045,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Photo + Explore + Home] [Max: 1M] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(676,1,676,'2','',217,99,'2','1','Instagram Followers [Max 200K] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 50K/D] 💧','14 hours 57 minutes',3.975,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 200K] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 50K/D] 💧\"}','{\"en\": \"14 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(677,1,677,'2','',217,20,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 200K/D] 💧⛔','19 hours 50 minutes',0.6875,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 200K/D] 💧⛔\"}','{\"en\": \"19 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(685,1,685,'2','',216,90,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24Hrs] [Speed: 5K/D] ♻️💧⛔','15 hours 44 minutes',5.875,0,0,10,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24Hrs] [Speed: 5K/D] ♻️💧⛔\"}','{\"en\": \"15 hours 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(698,1,698,'2','',238,71,'2','1','Instagram Auto Likes + Impressions + PV [Refill: No] [Max: 50K] [Start Time: 2 Hours] [Speed: 20K/Day] 🔥⛔','2 hours 3 minutes',2.064,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes + Impressions + PV [Refill: No] [Max: 50K] [Start Time: 2 Hours] [Speed: 20K/Day] 🔥⛔\"}','{\"en\": \"2 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(715,1,715,'2','',238,79,'2','1','Instagram Auto Likes [Max: 1K] [USA 🇺🇸 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]','2 hours 34 minutes',4,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 1K] [USA 🇺🇸 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"2 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(719,1,719,'2','',217,112,'2','1','Instagram Followers [Max 1M] [WORKING - SPAM ON] [Start Time: 0 - 1 Hrs] [Refill: No] [Speed: Up to 70K/D] 💧⛔','Instagram Followers [Max 1M] [WORKING - SPAM ON] [Start Time: 0 - 1 Hrs] [Refill: No] [Speed: Up to 70K/D] 💧⛔',2.5625,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [WORKING - SPAM ON] [Start Time: 0 - 1 Hrs] [Refill: No] [Speed: Up to 70K/D] 💧⛔\"}','{\"en\": \"Instagram Followers [Max 1M] [WORKING - SPAM ON] [Start Time: 0 - 1 Hrs] [Refill: No] [Speed: Up to 70K/D] 💧⛔\"}',1,1,0,NULL,NULL,0,0),
(720,1,720,'2','',217,50,'2','1','Instagram Followers [Refill: No] [Max: 250K] [Start Time: 0 - 1 Hrs] [Speed: 100K/Day] ♻️💧⛔','50 minutes',0.5625,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 250K] [Start Time: 0 - 1 Hrs] [Speed: 100K/Day] ♻️💧⛔\"}','{\"en\": \"50 minutes\"}',1,1,0,NULL,NULL,0,0),
(729,1,729,'2','',239,9,'2','1','Instagram Auto Views [All Videos] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧','6 minutes',0.2556,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [All Videos] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(731,1,731,'2','',239,3,'2','1','Instagram Auto Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day]','5 minutes',0.03,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(732,1,732,'2','',235,12,'2','1','Instagram Highlights Views [Max: 300K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','Instagram Highlights Views [Max: 300K] [Start Time: 0-1 Hour] [Speed: 100K/Day]',1,0,0,20,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Highlights Views [Max: 300K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"Instagram Highlights Views [Max: 300K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}',1,1,0,NULL,NULL,0,0),
(733,1,733,'2','',222,23,'2','1','Instagram Reel Views + Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧','5 minutes',2.14,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views + Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(764,1,764,'2','',229,17,'2','1','Instagram Story Views [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]','1 hour 55 minutes',0.125,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day]\"}','{\"en\": \"1 hour 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(765,1,765,'2','',220,22,'2','1','Instagram Reel Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day] 💧','4 minutes',0.24,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(767,1,767,'2','',220,6,'2','1','Instagram EMERGENCY Views [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧','6 minutes',0.0812,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram EMERGENCY Views [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(776,1,776,'2','',229,35,'2','1','Instagram Story Likes [GULF ARAB] [Max: 5K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 5K/D]','Instagram Story Likes [GULF ARAB] [Max: 5K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 5K/D]',0.3325,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Likes [GULF ARAB] [Max: 5K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 5K/D]\"}','{\"en\": \"Instagram Story Likes [GULF ARAB] [Max: 5K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 5K/D]\"}',1,1,0,NULL,NULL,0,0),
(778,1,778,'2','',231,8,'2','1','Instagram Saves [Max: 15K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','29 hours 39 minutes',0.0938,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 15K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"29 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(779,1,779,'2','',224,18,'2','1','Instagram Comments [HQ - RANDOM] [Refill: 30 Days] [Max: 100K] [Start Time: 0 - 3 Hours] [Speed: 20K/Day] 💧','16 hours 33 minutes',3.66,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [HQ - RANDOM] [Refill: 30 Days] [Max: 100K] [Start Time: 0 - 3 Hours] [Speed: 20K/Day] 💧\"}','{\"en\": \"16 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(781,1,781,'2','',231,9,'2','1','Instagram Saves [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]','8 hours 2 minutes',0.0938,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"8 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(790,1,790,'2','',220,30,'2','1','Instagram Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧','29 minutes',0.002,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧\"}','{\"en\": \"29 minutes\"}',1,1,0,NULL,NULL,0,0),
(791,1,791,'2','',239,14,'2','1','Instagram Auto Views [All Posts] [Max: 10M] [Start Time: 0-1 Hour] [Speed:1M/Day] 💧','6 minutes',0.248,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [All Posts] [Max: 10M] [Start Time: 0-1 Hour] [Speed:1M/Day] 💧\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(792,1,792,'2','',239,6,'2','1','Instagram Auto Views [ALL] [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧','5 minutes',0.125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [ALL] [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(793,1,793,'2','',239,2,'2','1','Instagram Auto Views [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 500K/D] 💧','5 minutes',0.01,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 500K/D] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(794,1,794,'2','',239,8,'2','1','Instagram Auto Views + Reach + Impressions [Max: 10M] [Start Time: 0-1 Hr] [Speed: 500K/D] 💧','5 minutes',0.2375,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views + Reach + Impressions [Max: 10M] [Start Time: 0-1 Hr] [Speed: 500K/D] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(795,1,795,'2','',239,11,'2','1','Instagram Auto Views [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','6 minutes',0.0032,0,0,100,0,217545811,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(797,1,797,'2','',239,20,'2','1','Instagram Auto Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','3 minutes',1.2375,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(798,1,798,'2','',239,1,'2','1','Instagram Auto Views [Max: 1M] [Start Time: Insatnt] [Speed: 1M/Day] 💧','10 minutes',0.0063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 1M] [Start Time: Insatnt] [Speed: 1M/Day] 💧\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(809,1,809,'2','',230,18,'2','1','Instagram Impressions [OTHER] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','11 minutes',0.1,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [OTHER] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(813,1,813,'2','',229,18,'2','1','Instagram Story Views [Max: 35K] [Start Time: 1 Hour] [Speed: INSTANT] ⛔️💧','46 minutes',0.1375,0,0,100,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 35K] [Start Time: 1 Hour] [Speed: INSTANT] ⛔️💧\"}','{\"en\": \"46 minutes\"}',1,1,0,NULL,NULL,0,0),
(831,1,831,'2','',238,64,'2','1','Instagram Auto Likes RAU™ [KOREA 🇰🇷 🇰🇵] [Max: 1.5K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧','1 hour 38 minutes',10.4,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes RAU™ [KOREA 🇰🇷 🇰🇵] [Max: 1.5K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧\"}','{\"en\": \"1 hour 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(833,1,833,'2','',230,22,'2','1','Instagram USA Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧','11 minutes',0.27,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram USA Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(847,1,847,'2','',221,9,'2','1','IGTV Views [Max: 10M] [Start Time: 0 - 1 Hour] [Speed: 5M/D] 💧','3 minutes',0.2313,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 10M] [Start Time: 0 - 1 Hour] [Speed: 5M/D] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(848,1,848,'2','',224,69,'2','1','🇹🇷Instagram Comments [RANDOM] [TURKEY] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧','5 hours 16 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇹🇷Instagram Comments [RANDOM] [TURKEY] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧\"}','{\"en\": \"5 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(849,1,849,'2','',224,78,'2','1','🇹🇷Instagram Comments [100] [CUSTOM] [TURKEY] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]','3 hours 48 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇹🇷Instagram Comments [100] [CUSTOM] [TURKEY] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"3 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(850,1,850,'2','',224,70,'2','1','🇷🇺Instagram Comments [RANDOM] [RUSSIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧','27 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Comments [RANDOM] [RUSSIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧\"}','{\"en\": \"27 minutes\"}',1,1,0,NULL,NULL,0,0),
(851,1,851,'2','',224,79,'2','1','🇷🇺Instagram Comments [CUSTOM] [RUSSIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]','6 hours 46 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Comments [CUSTOM] [RUSSIA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"6 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(852,1,852,'2','',224,71,'2','1','🇰🇵🇰🇷🇹🇭Instagram Comments [RANDOM] [KOREAN THAILAND] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧','4 hours 40 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇵🇰🇷🇹🇭Instagram Comments [RANDOM] [KOREAN THAILAND] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧\"}','{\"en\": \"4 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(853,1,853,'2','',224,80,'2','1','🇰🇵🇰🇷🇹🇭Instagram Comments [CUSTOM] [KOREAN THAILAND] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]','1 hour 45 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇵🇰🇷🇹🇭Instagram Comments [CUSTOM] [KOREAN THAILAND] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"1 hour 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(854,1,854,'2','',224,72,'2','1','🇯🇵🇨🇳Instagram Comments [RANDOM] [JAPAN CHINA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧','5 hours 11 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇯🇵🇨🇳Instagram Comments [RANDOM] [JAPAN CHINA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧\"}','{\"en\": \"5 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(855,1,855,'2','',224,81,'2','1','🇯🇵🇨🇳Instagram Comments [CUSTOM] [JAPAN CHINA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]','2 hours 58 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇯🇵🇨🇳Instagram Comments [CUSTOM] [JAPAN CHINA] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"2 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(856,1,856,'2','',216,107,'2','1','Instagram Followers [Refill: 30D] [Max: 5K] [Start Time: 2 Hours] [Speed: 5K/D] 💧♻️⛔️','203 hours 28 minutes',3.125,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 5K] [Start Time: 2 Hours] [Speed: 5K/D] 💧♻️⛔️\"}','{\"en\": \"203 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(864,1,864,'2','',229,32,'2','1','Instagram Story Views [GULF ARAB] [Max: 5K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 5K/D]','249 hours 34 minutes',0.2625,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [GULF ARAB] [Max: 5K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 5K/D]\"}','{\"en\": \"249 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(865,1,865,'2','',232,1,'2','1','Instagram Reach + Impressions [Max: 300K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧⛔️','10 minutes',0.05,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions [Max: 300K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧⛔️\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(866,1,866,'2','',232,7,'2','1','Instagram Video Reach [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day] 💧','11 minutes',0.36,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Video Reach [Max: 30K] [Start Time: 0-1 Hour] [Speed: 30K/Day] 💧\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(873,1,873,'2','',216,117,'2','1','Instagram Followers [Refill: 20 Days] [Max: 100K] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥','46 hours 32 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 20 Days] [Max: 100K] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥\"}','{\"en\": \"46 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(900,1,900,'2','',229,10,'2','1','Instagram Story Views [Max: 80K] [Start Time: 0-1 Hour] [Speed: 80K/Day]','26 minutes',0.1425,0,0,100,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 80K] [Start Time: 0-1 Hour] [Speed: 80K/Day]\"}','{\"en\": \"26 minutes\"}',1,1,0,NULL,NULL,0,0),
(901,1,901,'2','',231,10,'2','1','Instagram Saves [Max: 50K] [Start Time: 0-1 Hour] [Speed: 50K/Day]','37 hours 15 minutes',0.1,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 50K] [Start Time: 0-1 Hour] [Speed: 50K/Day]\"}','{\"en\": \"37 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(905,1,905,'2','',216,121,'2','1','Instagram Followers [Refill: 20 Days] [Max: 250K] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥','2 hours 26 minutes',3.649,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 20 Days] [Max: 250K] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥\"}','{\"en\": \"2 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(906,1,906,'2','',217,63,'2','1','Instagram BOT Followers [Refill: No] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D] 💧','61 hours 29 minutes',1.0625,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram BOT Followers [Refill: No] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D] 💧\"}','{\"en\": \"61 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(933,1,933,'2','',220,34,'2','1','Instagram Views [All Videos] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧','4 minutes',0.298,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(939,1,939,'2','',205,3,'2','1','Threads Real Followers [NO DROP] [Max: 2K] [Start Time: 0-2 Hours] [Speed: 2k/Day]','164 hours 51 minutes',43.75,0,0,100,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Real Followers [NO DROP] [Max: 2K] [Start Time: 0-2 Hours] [Speed: 2k/Day]\"}','{\"en\": \"164 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(948,1,948,'2','',224,67,'2','1','Instagram Comments [RANDOM] [HISPANIC] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧','5 hours 28 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [HISPANIC] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day] 💧\"}','{\"en\": \"5 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(949,1,949,'2','',224,82,'2','1','Instagram Comments [CUSTOM] [HISPANIC] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]','25 hours 22 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [HISPANIC] [Max: 100] [Start Time: 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"25 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(950,1,950,'2','',218,26,'2','1','🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: 30 Days] [Max: 10K] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','46 hours 21 minutes',33.75,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: 30 Days] [Max: 10K] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"46 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(954,1,954,'2','',238,57,'2','1','Instagram Auto Likes [Max: 100K] [Start Time: 0-1 Hours] [Speed: 20K/Day]','16 minutes',0.13,0,0,100,0,2500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 100K] [Start Time: 0-1 Hours] [Speed: 20K/Day]\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(960,1,960,'2','',221,1,'2','1','Instagram Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','21 minutes',0.0063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"21 minutes\"}',1,1,0,NULL,NULL,0,0),
(964,1,964,'2','',216,36,'2','1','Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 100K/D] 💧⛔','10 hours 29 minutes',4.8125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"10 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(969,1,969,'2','',217,123,'2','1','Instagram Followers [WORKING - SPAM ON] [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️','54 minutes',3.1875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING - SPAM ON] [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️\"}','{\"en\": \"54 minutes\"}',1,1,0,NULL,NULL,0,0),
(982,1,982,'2','',238,36,'2','1','Instagram Auto RAL™ Likes [Refill: No Drop] [Max: 15K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧','29 minutes',6.875,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto RAL™ Likes [Refill: No Drop] [Max: 15K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧\"}','{\"en\": \"29 minutes\"}',1,1,0,NULL,NULL,0,0),
(983,1,983,'2','',211,44,'2','1','Instagram HQ Likes [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] 💧','10 hours 54 minutes',0.749,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram HQ Likes [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] 💧\"}','{\"en\": \"10 hours 54 minutes\"}',1,1,0,NULL,NULL,0,0),
(984,1,984,'2','',238,11,'2','1','Instagram Auto Likes [FROM APP] [Refill: AR30] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: Up to 5K/Day]','14 minutes',0.3,0,0,100,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [FROM APP] [Refill: AR30] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: Up to 5K/Day]\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(1003,1,1003,'2','',238,78,'2','1','🇺🇸 Instagram Auto Likes [USA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','15 minutes',3.36,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Auto Likes [USA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(1018,1,1018,'2','',213,5,'2','1','🇰🇷🇰🇵 Instagram Likes + Impressions + Reach [Korea] [HQ] [Refill: 90 Days] [Max: 10K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day]','19 hours 57 minutes',10.4,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷🇰🇵 Instagram Likes + Impressions + Reach [Korea] [HQ] [Refill: 90 Days] [Max: 10K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"19 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(1028,1,1028,'2','',213,14,'2','1','🇮🇳 Instagram Likes [INDIA] [Refill: 30D] [Max: 100K] [Start Time: Instant] [Speed: 15K/Day]','3 minutes',2.24,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Likes [INDIA] [Refill: 30D] [Max: 100K] [Start Time: Instant] [Speed: 15K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1030,1,1030,'2','',213,11,'2','1','🇦🇪 Instagram Likes [UAE - ARAB] [Refill: 45D] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] ⛔💧♻️','134 hours 17 minutes',2.1875,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇦🇪 Instagram Likes [UAE - ARAB] [Refill: 45D] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] ⛔💧♻️\"}','{\"en\": \"134 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(1031,1,1031,'2','',213,10,'2','1','Instagram Likes [🇦🇪 ARAB / 🇮🇳 INDIA / 🇹🇷 TURK MIX] [Refill: 30D] [Max: 200K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧♻️⛔','8 minutes',1.25,0,0,100,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [🇦🇪 ARAB / 🇮🇳 INDIA / 🇹🇷 TURK MIX] [Refill: 30D] [Max: 200K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧♻️⛔\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1032,1,1032,'2','',213,32,'2','1','Instagram Likes [Max: 15K] [USA 🇺🇸 ] [Refill: 90 Days] [Speed: 10K/Day] [Start Time: 0 - 1 Hours] 💧 ⛔️ ♻️','9 minutes',1.375,0,0,20,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 15K] [USA 🇺🇸 ] [Refill: 90 Days] [Speed: 10K/Day] [Start Time: 0 - 1 Hours] 💧 ⛔️ ♻️\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(1034,1,1034,'2','',213,35,'2','1','Instagram Likes [10K] [UKRAINE] [1H - 10K/Day]','5 hours 30 minutes',23.75,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [10K] [UKRAINE] [1H - 10K/Day]\"}','{\"en\": \"5 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(1035,1,1035,'2','',207,40,'2','1','Instagram Followers [MALE] [Afro-Americans] [250/Day] [NO DROP]','21 hours 22 minutes',28.8125,0,0,30,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [MALE] [Afro-Americans] [250/Day] [NO DROP]\"}','{\"en\": \"21 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(1037,1,1037,'2','',213,24,'2','1','Instagram Likes [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','15 minutes',4.125,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(1039,1,1039,'2','',207,50,'2','1','Instagram Followers [FEMALE] [Afro-Americans] [USA] [250/Day] [NO DROP]','4 hours 30 minutes',28.8125,0,0,30,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [FEMALE] [Afro-Americans] [USA] [250/Day] [NO DROP]\"}','{\"en\": \"4 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(1041,1,1041,'2','',213,39,'2','1','Instagram Likes [MALE] [Afro-Americans] [USA] [250/Day] [NO DROP]','1 hour 56 minutes',13.2,0,0,30,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [MALE] [Afro-Americans] [USA] [250/Day] [NO DROP]\"}','{\"en\": \"1 hour 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(1042,1,1042,'2','',213,40,'2','1','Instagram Likes [FEMALE] [Afro-Americans] [USA] [250/Day] [NO DROP]','4 hours 24 minutes',13.2,0,0,30,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [FEMALE] [Afro-Americans] [USA] [250/Day] [NO DROP]\"}','{\"en\": \"4 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(1047,1,1047,'2','',219,2,'2','1','Instagram RAF™ Followers [Refill: No Drop] [Max: 10K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧','1 hour 47 minutes',21.875,0,0,50,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAF™ Followers [Refill: No Drop] [Max: 10K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧\"}','{\"en\": \"1 hour 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(1048,1,1048,'2','',224,52,'2','1','Instagram Comments [PREMIUM - CUSTOM] [Refill: No] [Max: 250] [Start Time: 0 - 3 Hours] [Speed: 250/Day]','12 hours',312.5,0,0,1,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [PREMIUM - CUSTOM] [Refill: No] [Max: 250] [Start Time: 0 - 3 Hours] [Speed: 250/Day]\"}','{\"en\": \"12 hours\"}',1,1,0,NULL,NULL,0,0),
(1064,1,1064,'2','',216,94,'2','1','Instagram Followers [SPAM ON] [Max: 25K] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 20K/Day] ♻️💧','14 hours 48 minutes',2.6875,0,0,20,0,40000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 25K] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 20K/Day] ♻️💧\"}','{\"en\": \"14 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(1065,1,1065,'2','',238,6,'2','1','Instagram Auto Likes [Refill: No] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 300K/Day] ⚡⛔💧','19 minutes',0.1215,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 300K/Day] ⚡⛔💧\"}','{\"en\": \"19 minutes\"}',1,1,0,NULL,NULL,0,0),
(1067,1,1067,'2','',235,11,'2','1','Instagram Profile Visits / Views [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⚡️💧🔥','3 minutes',0.875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Visits / Views [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⚡️💧🔥\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1068,1,1068,'2','',232,10,'2','1','Instagram Reach + Impressions [Max: 100K] [Start Time: 0-1Hour] [Speed: 100K/Day] ⚡️💧🔥','2 hours 56 minutes',0.8125,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions [Max: 100K] [Start Time: 0-1Hour] [Speed: 100K/Day] ⚡️💧🔥\"}','{\"en\": \"2 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(1075,1,1075,'2','',218,25,'2','1','🇮🇳 Instagram Followers [Refill: 180 Days] [Max: 500K] [Start Time: 0 - 1 Hours] [Speed: 15K/Day]','13 hours 50 minutes',4.75,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [Refill: 180 Days] [Max: 500K] [Start Time: 0 - 1 Hours] [Speed: 15K/Day]\"}','{\"en\": \"13 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(1136,1,1136,'2','',217,81,'2','1','Instagram Followers [WORKING - SPAM OFF] [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧⛔️','3 hours 38 minutes',1.5,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING - SPAM OFF] [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧⛔️\"}','{\"en\": \"3 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(1160,1,1160,'2','',238,39,'2','1','Instagram Auto Likes + Impressions + Reach [Max: 45K] [Start Time: 0-1 Hour] [Speed: 1K/Day]','7 minutes',0.2375,0,0,10,0,45000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes + Impressions + Reach [Max: 45K] [Start Time: 0-1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(1161,1,1161,'2','',238,25,'2','1','🇮🇹 Instagram Auto Likes + Impressions + Reach [ITALY] [NON DROP] [Max: 2.5K] [Start Time: 4 Hours] [Speed: 1K/Day]','7 hours 7 minutes',11.5875,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹 Instagram Auto Likes + Impressions + Reach [ITALY] [NON DROP] [Max: 2.5K] [Start Time: 4 Hours] [Speed: 1K/Day]\"}','{\"en\": \"7 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(1163,1,1163,'2','',235,6,'2','1','Instagram Profile Visits [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/Day]💧⛔','3 minutes',0.025,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Visits [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/Day]💧⛔\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1171,1,1171,'2','',224,19,'2','1','Instagram Comments [HQ - EMOJI] [Refill: 30 Days] [Max: 100K] [Start Time: 0 - 3 Hours] [Speed: 20K/Day] 💧','41 minutes',4.27,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [HQ - EMOJI] [Refill: 30 Days] [Max: 100K] [Start Time: 0 - 3 Hours] [Speed: 20K/Day] 💧\"}','{\"en\": \"41 minutes\"}',1,1,0,NULL,NULL,0,0),
(1178,1,1178,'2','',219,15,'2','1','Instagram POWER Likes [PERFECT QUALITY] [Max: 10K] [Start Time: 0-6 Hours] [Speed: INSTANT] 🔥🔥🔥','9 minutes',1.625,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram POWER Likes [PERFECT QUALITY] [Max: 10K] [Start Time: 0-6 Hours] [Speed: INSTANT] 🔥🔥🔥\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(1237,1,1237,'2','',213,43,'2','1','Instagram Likes [10K] [AFRICAN] [1H - 10K/Day]','Instagram Likes [10K] [AFRICAN] [1H - 10K/Day]',39.5,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [10K] [AFRICAN] [1H - 10K/Day]\"}','{\"en\": \"Instagram Likes [10K] [AFRICAN] [1H - 10K/Day]\"}',1,1,0,NULL,NULL,0,0),
(1259,1,1259,'2','',216,78,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 365D] [Start Time: 0 - 1 Hour] [Speed: 50K/Day] ♻️💧⛔','16 hours 57 minutes',4.75,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 365D] [Start Time: 0 - 1 Hour] [Speed: 50K/Day] ♻️💧⛔\"}','{\"en\": \"16 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(1346,1,1346,'2','',216,85,'2','1','Instagram Followers [SPAN ON] [Refill: 365D] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 100K/D] 💧♻️','8 hours 33 minutes',10,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAN ON] [Refill: 365D] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 100K/D] 💧♻️\"}','{\"en\": \"8 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(1398,1,1398,'2','',235,20,'2','1','Instagram Reposts [10K] [Start Time : 0-1 Hour] [NO REFILL]','7 minutes',0.5,0,0,1,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reposts [10K] [Start Time : 0-1 Hour] [NO REFILL]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(1633,1,1633,'2','',220,28,'2','1','Instagram Views [5M] [INSTANT - 5M/Day] 💧','46 minutes',0.0012,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [5M] [INSTANT - 5M/Day] 💧\"}','{\"en\": \"46 minutes\"}',1,1,0,NULL,NULL,0,0),
(1634,1,1634,'2','',217,33,'2','1','Instagram Followers [HQ] [Max: 10K] [Start Time: 0 - 2 Hrs] [Speed: 10K/D] 💧','48 hours 23 minutes',2.0188,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Max: 10K] [Start Time: 0 - 2 Hrs] [Speed: 10K/D] 💧\"}','{\"en\": \"48 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(1645,1,1645,'2','',220,40,'2','1','Instagram Views [10M] [Start Time: Instant] [Speed: 10M/Day]','5 minutes',1.0875,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [10M] [Start Time: Instant] [Speed: 10M/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(1694,1,1694,'2','',224,13,'2','1','Instagram Comments [AI Releveant] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 3K/D]','6 hours 1 minute',18.75,0,0,1,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [AI Releveant] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 3K/D]\"}','{\"en\": \"6 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(1697,1,1697,'2','',238,10,'2','1','Instagram Auto Likes [Refill: 90D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day]','13 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: 90D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day]\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(1700,1,1700,'2','',211,5,'2','1','Instagram Likes [Refill: No] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔','9 minutes',0.1375,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(1717,1,1717,'2','',216,87,'2','1','Instagram Followers [SPAM ON] [Refill: 365D] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧⛔♻️🔥','27 hours 47 minutes',4.875,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 365D] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧⛔♻️🔥\"}','{\"en\": \"27 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(1718,1,1718,'2','',216,136,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 1 Hour] [Speed: 15K/Day] 💧⛔♻️','20 hours 31 minutes',2.8125,0,0,10,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 1 Hour] [Speed: 15K/Day] 💧⛔♻️\"}','{\"en\": \"20 hours 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(1719,1,1719,'2','',216,139,'2','1','Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 6 Hours] [Speed: 20K/Day] ♻️🔥','Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 6 Hours] [Speed: 20K/Day] ♻️🔥',3.4622,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 6 Hours] [Speed: 20K/Day] ♻️🔥\"}','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 6 Hours] [Speed: 20K/Day] ♻️🔥\"}',1,1,0,NULL,NULL,0,0),
(1726,1,1726,'2','',217,90,'2','1','Instagram Followers [Max 3K] [WORKING] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 1K/D] 💧⛔','12 hours 49 minutes',2.6875,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 3K] [WORKING] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 1K/D] 💧⛔\"}','{\"en\": \"12 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(1727,1,1727,'2','',217,126,'2','1','Instagram Followers [MIX] [Refill: No] [Max: 150K] [Start Time: 3 Hour] [Speed: 5K/Day] 💧','3 hours 8 minutes',5.9536,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [MIX] [Refill: No] [Max: 150K] [Start Time: 3 Hour] [Speed: 5K/Day] 💧\"}','{\"en\": \"3 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1736,1,1736,'2','',241,6,'2','1','🇺🇸 Instagram Likes [USA] [Refill: 30D] [Max: 4K] [Start Time: 0 - 1 Hr] [Speed: 3K/D]','50 minutes',1.5,0,0,20,0,4000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Refill: 30D] [Max: 4K] [Start Time: 0 - 1 Hr] [Speed: 3K/D]\"}','{\"en\": \"50 minutes\"}',1,1,0,NULL,NULL,0,0),
(1753,1,1753,'2','',241,11,'2','1','🇺🇸 / 🇪🇺 Instagram Likes [USA & EU] [Refill: 30D] [Max: 5K] [Start Time: 0 - 3 Hrs] [Speed: 3K/D]','20 minutes',2,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇪🇺 Instagram Likes [USA & EU] [Refill: 30D] [Max: 5K] [Start Time: 0 - 3 Hrs] [Speed: 3K/D]\"}','{\"en\": \"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(1757,1,1757,'2','',217,4,'2','1','Instagram Followers [Drop: Up to 30%] [Refill: No] [Max: 100K] [Start Time: 0 - 12 Hrs] [Speed: 30K/D] 💧⛔','187 hours 44 minutes',1.5,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Drop: Up to 30%] [Refill: No] [Max: 100K] [Start Time: 0 - 12 Hrs] [Speed: 30K/D] 💧⛔\"}','{\"en\": \"187 hours 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(1758,1,1758,'2','',224,54,'2','1','Instagram Comments [RANDOM] [90% ENGLISH] [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 2K/Day]','43 hours 57 minutes',30,0,0,10,0,50,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [90% ENGLISH] [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"43 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(1759,1,1759,'2','',224,11,'2','1','Instagram Comments [Custom] [Refill: No] [Max: 50K] [Start Time: 0 - 2 Hrs] [Speed: Up to 3K/D]','13 hours 25 minutes',12.5,0,0,1,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Custom] [Refill: No] [Max: 50K] [Start Time: 0 - 2 Hrs] [Speed: Up to 3K/D]\"}','{\"en\": \"13 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(1761,1,1761,'2','',211,16,'2','1','Instagram Likes [TOP QUALITY] [Refill: 30D] [60K] [Start Time: 0 - 1 Hr] [Speed: 60K/D] ♻️🔥','19 hours 20 minutes',1.4836,0,0,50,0,60000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [TOP QUALITY] [Refill: 30D] [60K] [Start Time: 0 - 1 Hr] [Speed: 60K/D] ♻️🔥\"}','{\"en\": \"19 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(1766,1,1766,'2','',216,30,'2','1','Instagram Followers [HQ] [Max 100K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 40K/D] 💧⛔','2 hours 5 minutes',2,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Max 100K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 40K/D] 💧⛔\"}','{\"en\": \"2 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(1767,1,1767,'2','',211,91,'2','1','Instagram Likes [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⚡⚡🔥','Instagram Likes [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⚡⚡🔥',2.15,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⚡⚡🔥\"}','{\"en\": \"Instagram Likes [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⚡⚡🔥\"}',1,1,0,NULL,NULL,0,0),
(1768,1,1768,'2','',211,56,'2','1','Instagram Likes + Impressions [HQ] [Max: 7K] [Start Time: Instant] [Speed: 7K/Day]💧🔥','9 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [HQ] [Max: 7K] [Start Time: Instant] [Speed: 7K/Day]💧🔥\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(1769,1,1769,'2','',211,59,'2','1','Instagram Likes [EXCLUSIVE - Up to 15% Drop Max] [Refill: 30 Days] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 💧','5 hours 18 minutes',0.0756,0,0,10,0,8000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EXCLUSIVE - Up to 15% Drop Max] [Refill: 30 Days] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 💧\"}','{\"en\": \"5 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(1771,1,1771,'2','',238,80,'2','1','Instagram Auto Likes [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','20 minutes',4.125,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(1772,1,1772,'2','',238,75,'2','1','Instagram Auto Likes + Impressions + PV [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 🔥','6 minutes',2.408,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes + Impressions + PV [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 🔥\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(1773,1,1773,'2','',238,2,'2','1','Instagram Auto HQ Likes [Refill: 30D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day] ⚡⛔','31 minutes',0.4125,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto HQ Likes [Refill: 30D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day] ⚡⛔\"}','{\"en\": \"31 minutes\"}',1,1,0,NULL,NULL,0,0),
(1776,1,1776,'2','',211,77,'2','1','Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⛔💧','1 hour 13 minutes',0.2375,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⛔💧\"}','{\"en\": \"1 hour 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(1777,1,1777,'2','',211,47,'2','1','Instagram Likes [NO REFILL] [Max: 150K] [Start Time: 5 Minute] [Speed: 1K/Hour]💧🔥','4 hours 30 minutes',0.081,0,0,50,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NO REFILL] [Max: 150K] [Start Time: 5 Minute] [Speed: 1K/Hour]💧🔥\"}','{\"en\": \"4 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(1778,1,1778,'2','',211,72,'2','1','Instagram Likes [30K] [REAL ] [1H - 1k/Day] 💧⚡','1 hour 53 minutes',2,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [30K] [REAL ] [1H - 1k/Day] 💧⚡\"}','{\"en\": \"1 hour 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(1782,1,1782,'2','',211,21,'2','1','Instagram Likes [Max: 10K] [Start Time: 0-1 Hr] [Speed: 5K/Hr] 💧⛔','45 minutes',0.1875,0,0,50,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 10K] [Start Time: 0-1 Hr] [Speed: 5K/Hr] 💧⛔\"}','{\"en\": \"45 minutes\"}',1,1,0,NULL,NULL,0,0),
(1784,1,1784,'2','',219,17,'2','1','Instagram POWER Likes [Max: 50K] [Start Time: 0-6 Hours] [Speed: INSTANT] 💧','Instagram POWER Likes [Max: 50K] [Start Time: 0-6 Hours] [Speed: INSTANT] 💧',2.15,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram POWER Likes [Max: 50K] [Start Time: 0-6 Hours] [Speed: INSTANT] 💧\"}','{\"en\": \"Instagram POWER Likes [Max: 50K] [Start Time: 0-6 Hours] [Speed: INSTANT] 💧\"}',1,1,0,NULL,NULL,0,0),
(1788,1,1788,'2','',211,51,'2','1','Instagram Likes [Max: 200K] [Start Time: 1 Hour] [Speed: 50K/Day] 💧⛔️','2 hours 24 minutes',0.075,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 200K] [Start Time: 1 Hour] [Speed: 50K/Day] 💧⛔️\"}','{\"en\": \"2 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(1789,1,1789,'2','',211,75,'2','1','Instagram Likes [Refill: 30D] [Max: 50K] [Start Time: 0-1 Hr] [Speed: 20K/Day] 💧♻️','2 hours 56 minutes',0.275,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 50K] [Start Time: 0-1 Hr] [Speed: 20K/Day] 💧♻️\"}','{\"en\": \"2 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(1791,1,1791,'2','',211,96,'2','1','Instagram Likes [HQ] [Refill: No] [Start Time: Instant] [Speed: 50k/Day]💧⛔️','1 hour 44 minutes',3.08,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Refill: No] [Start Time: Instant] [Speed: 50k/Day]💧⛔️\"}','{\"en\": \"1 hour 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(1792,1,1792,'2','',239,10,'2','1','Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 10M/Day]','8 minutes',0.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 10M/Day]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1794,1,1794,'2','',211,35,'2','1','Instagram Likes [Refill: 30D] [Max: 250K] [Start Time: 0-1 Hr] [Speed: 50K/Day]','50 minutes',0.2375,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 250K] [Start Time: 0-1 Hr] [Speed: 50K/Day]\"}','{\"en\": \"50 minutes\"}',1,1,0,NULL,NULL,0,0),
(1795,1,1795,'2','',217,82,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 1M] [Start Time: 0 - 3Hrs] [Speed: 2K/D] 💧⛔️','6 hours 8 minutes',0.7975,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 1M] [Start Time: 0 - 3Hrs] [Speed: 2K/D] 💧⛔️\"}','{\"en\": \"6 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1796,1,1796,'2','',216,116,'2','1','Instagram Followers [Refill: 15 Days] [Max: 15K] [HQ] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥','8 hours 22 minutes',3.649,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 15K] [HQ] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥\"}','{\"en\": \"8 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(1797,1,1797,'2','',212,43,'2','1','Instagram Likes [MQ] [Refill: 180 Days] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] ♻️⚡','Instagram Likes [MQ] [Refill: 180 Days] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] ♻️⚡',1.2482,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [MQ] [Refill: 180 Days] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] ♻️⚡\"}','{\"en\": \"Instagram Likes [MQ] [Refill: 180 Days] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] ♻️⚡\"}',1,1,0,NULL,NULL,0,0),
(1799,1,1799,'2','',230,2,'2','1','Instagram Impressions + Reach [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D]','6 minutes',0.0238,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions + Reach [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D]\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(1802,1,1802,'2','',217,71,'2','1','Instagram BOT Followers [Refill: No] [Max: 15K] [Start Time: 0-1 Hr] [Speed: 15K/D] 💧','55 hours 3 minutes',2.75,0,0,20,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram BOT Followers [Refill: No] [Max: 15K] [Start Time: 0-1 Hr] [Speed: 15K/D] 💧\"}','{\"en\": \"55 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1804,1,1804,'2','',216,45,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 200K/D] 💧⛔♻️','3 hours 53 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 200K/D] 💧⛔♻️\"}','{\"en\": \"3 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(1805,1,1805,'2','',211,22,'2','1','Instagram Likes [Max: 100K] [Start Time: 0-1 Hr] [Speed: 25K/D] 💧⛔','1 hour 46 minutes',0.6875,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 100K] [Start Time: 0-1 Hr] [Speed: 25K/D] 💧⛔\"}','{\"en\": \"1 hour 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(1806,1,1806,'2','',217,59,'2','1','Instagram Followers [BOTS HIGH % DROP] [MIX] [Refill: No] [Max: 250K] [Start Time: 0-1 Hour] [Speed: 5K/Day]','7 hours 14 minutes',0.221,0,0,10,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [BOTS HIGH % DROP] [MIX] [Refill: No] [Max: 250K] [Start Time: 0-1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"7 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(1808,1,1808,'2','',216,102,'2','1','Instagram Followers [Refill: 30 Days] [Max: 200K] [HIGH DROP] [Start Time: 2 Hours] [Speed: 20K/Day] ♻️','56 minutes',1.708,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 200K] [HIGH DROP] [Start Time: 2 Hours] [Speed: 20K/Day] ♻️\"}','{\"en\": \"56 minutes\"}',1,1,0,NULL,NULL,0,0),
(1809,1,1809,'2','',217,53,'2','1','Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔','9 hours 27 minutes',0.88,0,0,10,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"9 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(1810,1,1810,'2','',202,1,'2','1','🇺🇸 Instagram Followers [MIX USA] [Refill: 30D] [200K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] ♻️🔥','108 hours 41 minutes',4.7475,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [MIX USA] [Refill: 30D] [200K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] ♻️🔥\"}','{\"en\": \"108 hours 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(1811,1,1811,'2','',217,35,'2','1','Instagram Followers [HQ] [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D]💧','65 hours 42 minutes',2.1375,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D]💧\"}','{\"en\": \"65 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(1812,1,1812,'2','',216,60,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ♻️💧⛔','16 hours 27 minutes',1.6875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ♻️💧⛔\"}','{\"en\": \"16 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(1813,1,1813,'2','',211,25,'2','1','Instagram Likes [HQ] [Max: 10K] [Start Time: 0-1 Hr] [Speed: 10K/D] 💧','19 hours 37 minutes',0.4,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Max: 10K] [Start Time: 0-1 Hr] [Speed: 10K/D] 💧\"}','{\"en\": \"19 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(1814,1,1814,'2','',216,86,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 50K/Day] 💧⛔♻️🔥','16 hours 2 minutes',4.375,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 50K/Day] 💧⛔♻️🔥\"}','{\"en\": \"16 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(1817,1,1817,'2','',212,42,'2','1','Instagram Likes [MQ] [Refill: 30 Days] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 💧⛔','10 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [MQ] [Refill: 30 Days] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 💧⛔\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(1819,1,1819,'2','',213,1,'2','1','Instagram Likes RAU™ [USA 🇺🇸] [Max: 1.5K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧','18 minutes',2.9124,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes RAU™ [USA 🇺🇸] [Max: 1.5K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(1820,1,1820,'2','',212,11,'2','1','Instagram Likes [Refill: NO] [Max: 1M] [Start Time: 0-3 Hrs] [Speed: Up to 100K/D] 💧⛔♻️','8 minutes',0.1313,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: NO] [Max: 1M] [Start Time: 0-3 Hrs] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1821,1,1821,'2','',218,29,'2','1','🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: 30D] [Max: 50K] [Start Time: 0 - 3 Hrs] [Speed: 1K/D] 💧','12 minutes',51.6207,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: 30D] [Max: 50K] [Start Time: 0 - 3 Hrs] [Speed: 1K/D] 💧\"}','{\"en\": \"12 minutes\"}',1,1,0,NULL,NULL,0,0),
(1822,1,1822,'2','',213,16,'2','1','🇮🇷Instagram Likes [IRAN] [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day]','42 minutes',0.88,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇷Instagram Likes [IRAN] [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"42 minutes\"}',1,1,0,NULL,NULL,0,0),
(1823,1,1823,'2','',211,20,'2','1','Instagram Likes [Max: 50K] [Start Time: 0-1 Hr] [Speed: 1K/Hour] ⛔🔥💧','19 minutes',0.2375,0,0,10,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 50K] [Start Time: 0-1 Hr] [Speed: 1K/Hour] ⛔🔥💧\"}','{\"en\": \"19 minutes\"}',1,1,0,NULL,NULL,0,0),
(1824,1,1824,'2','',219,8,'2','1','Instagram RAL™ Likes [FEMALE] [Refill: No Drop] [Max: 7K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧','54 minutes',7.125,0,0,50,0,7000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAL™ Likes [FEMALE] [Refill: No Drop] [Max: 7K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧\"}','{\"en\": \"54 minutes\"}',1,1,0,NULL,NULL,0,0),
(1834,1,1834,'2','',217,54,'2','1','Instagram Followers [PRANK FOLLOWERS] [READ DESCRIPTION] [No Refill] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K to 10K/Day]','2 hours 15 minutes',1.25,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [PRANK FOLLOWERS] [READ DESCRIPTION] [No Refill] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K to 10K/Day]\"}','{\"en\": \"2 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(1836,1,1836,'2','',211,85,'2','1','Instagram Likes [Max: 2K] [Start Time: 1 Hour] [Speed: 3K/Hour]💧','10 minutes',2.4,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 2K] [Start Time: 1 Hour] [Speed: 3K/Hour]💧\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(1837,1,1837,'2','',211,1,'2','1','Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 300K/D]💧','3 minutes',0.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 300K/D]💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1844,1,1844,'2','',212,50,'2','1','Instagram Likes [MQ] [Refill: 180 Days] [Max: 30K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧♻️⚡⚡⚡','11 minutes',2.7,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [MQ] [Refill: 180 Days] [Max: 30K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧♻️⚡⚡⚡\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(1845,1,1845,'2','',211,15,'2','1','Instagram Likes [HQ] [NON DROP] [Max: 25K] [Start Time: 0-1 Hr] [Speed: 5K/Hr] 💧⛔','12 hours 21 minutes',1.5625,0,0,100,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [NON DROP] [Max: 25K] [Start Time: 0-1 Hr] [Speed: 5K/Hr] 💧⛔\"}','{\"en\": \"12 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(1847,1,1847,'2','',235,16,'2','1','🇧🇷 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔','4 minutes',9.875,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(1849,1,1849,'2','',212,49,'2','1','Instagram Likes [MQ] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 5K/Day]💧','8 minutes',0.96,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [MQ] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 5K/Day]💧\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1852,1,1852,'2','',224,86,'2','1','🇫🇷Instagram Comments [CUSTOM] [FRENCH] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]','6 hours 27 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷Instagram Comments [CUSTOM] [FRENCH] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"6 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(1853,1,1853,'2','',224,61,'2','1','🇫🇷Instagram Comments [RANDOM] [FRENCH] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]','7 hours 14 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷Instagram Comments [RANDOM] [FRENCH] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"7 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(1854,1,1854,'2','',224,74,'2','1','🇮🇹Instagram Comments [CUSTOM] [ITALIAN] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]','7 hours 56 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹Instagram Comments [CUSTOM] [ITALIAN] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"7 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(1855,1,1855,'2','',224,62,'2','1','🇮🇹Instagram Comments [RANDOM] [ITALIAN] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]','8 hours 35 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹Instagram Comments [RANDOM] [ITALIAN] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"8 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(1856,1,1856,'2','',224,87,'2','1','🇩🇪Instagram Comments [CUSTOM] [GERMANY] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]','7 hours 24 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪Instagram Comments [CUSTOM] [GERMANY] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"7 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(1857,1,1857,'2','',224,63,'2','1','🇩🇪Instagram Comments [RANDOM] [GERMANY] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]','8 hours 4 minutes',50,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪Instagram Comments [RANDOM] [GERMANY] [Max: 100] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"8 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(1858,1,1858,'2','',224,49,'2','1','Instagram Comments [RANDOM] [NEVER DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT]','Instagram Comments [RANDOM] [NEVER DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT]',16.8,0,0,5,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [NEVER DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"Instagram Comments [RANDOM] [NEVER DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(1859,1,1859,'2','',224,53,'2','1','Instagram Comments [MQ - 🇧🇷] [CUSTOM] [Max: 1K] [Start Time: 0-1 Hr] [Speed: Up to 1K/D]','74 hours 35 minutes',125,0,0,1,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [MQ - 🇧🇷] [CUSTOM] [Max: 1K] [Start Time: 0-1 Hr] [Speed: Up to 1K/D]\"}','{\"en\": \"74 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(1860,1,1860,'2','',217,39,'2','1','Instagram Followers [Super HQ + Low Drop] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: 100K/D] 💧⛔','14 hours 3 minutes',2.0188,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Super HQ + Low Drop] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: 100K/D] 💧⛔\"}','{\"en\": \"14 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1861,1,1861,'2','',216,38,'2','1','Instagram Followers [Refill: 30D] [Max 5M] [SPAM ON] [Start Time: 0 - 3Hrs] [Speed: Up to 100K/D] 💧⛔♻️','19 hours 32 minutes',2.1125,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max 5M] [SPAM ON] [Start Time: 0 - 3Hrs] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"19 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(1862,1,1862,'2','',216,72,'2','1','Instagram Followers [Max 200K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 365D] [Speed: Up to 75K/D] ♻️💧⛔','119 hours 3 minutes',4.6075,0,0,20,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 200K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 365D] [Speed: Up to 75K/D] ♻️💧⛔\"}','{\"en\": \"119 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1863,1,1863,'2','',212,1,'2','1','Instagram Likes [Refill: No] [Max: 1M] [Start time: 0 - 1 Hr] [Speed: 200K/D] 💧⛔️','1 hour 25 minutes',0.1125,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 1M] [Start time: 0 - 1 Hr] [Speed: 200K/D] 💧⛔️\"}','{\"en\": \"1 hour 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(1864,1,1864,'2','',212,18,'2','1','Instagram Likes [Refill: 60D] [Max: 250k] [Start Time: 0 - 3 Hrs] [Speed: 25K/D] 💧♻️⛔️','12 minutes',0.1674,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 60D] [Max: 250k] [Start Time: 0 - 3 Hrs] [Speed: 25K/D] 💧♻️⛔️\"}','{\"en\": \"12 minutes\"}',1,1,0,NULL,NULL,0,0),
(1865,1,1865,'2','',211,87,'2','1','Instagram Likes [Max: 10M] [Start Time: 0-3 Hrs] [Speed: 300K/D] 💧','2 hours 4 minutes',0.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 10M] [Start Time: 0-3 Hrs] [Speed: 300K/D] 💧\"}','{\"en\": \"2 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(1866,1,1866,'2','',221,4,'2','1','Instagram Views [IGTV] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Hour] ⚡💧','11 minutes',0.03,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [IGTV] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Hour] ⚡💧\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(1867,1,1867,'2','',219,6,'2','1','Instagram Female Likes [Engagement Booster]','10 hours 42 minutes',12,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Female Likes [Engagement Booster]\"}','{\"en\": \"10 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(1868,1,1868,'2','',216,144,'2','1','Instagram Followers [3K] [AUTO R15] [1H - INSTANT] 💧⛔♻🔥','4 hours 50 minutes',5.04,0,0,10,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [3K] [AUTO R15] [1H - INSTANT] 💧⛔♻🔥\"}','{\"en\": \"4 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(1869,1,1869,'2','',211,11,'2','1','Instagram Likes [HQ] [Refill: No] [Max: 300K] [Start Time: 0-1 Hr] [Speed: 25k/D] 💧⛔','42 minutes',0.175,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Refill: No] [Max: 300K] [Start Time: 0-1 Hr] [Speed: 25k/D] 💧⛔\"}','{\"en\": \"42 minutes\"}',1,1,0,NULL,NULL,0,0),
(1873,1,1873,'2','',217,68,'2','1','Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 5K/D] 💧⛔','159 hours 11 minutes',1.625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 5K/D] 💧⛔\"}','{\"en\": \"159 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(1881,1,1881,'2','',216,33,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: 7D] [Speed: Up to 50K/D] 💧♻️','49 hours 56 minutes',2.6719,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: 7D] [Speed: Up to 50K/D] 💧♻️\"}','{\"en\": \"49 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(1883,1,1883,'2','',211,49,'2','1','Instagram Likes + Impressions [Max: 45K] [Start Time: 0-1 Hr] [Speed: INSTANT] 🔥🔥🔥','2 hours 2 minutes',0.6875,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [Max: 45K] [Start Time: 0-1 Hr] [Speed: INSTANT] 🔥🔥🔥\"}','{\"en\": \"2 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(1884,1,1884,'2','',211,88,'2','1','Instagram Likes [EMERGENCY] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT]','3 hours 18 minutes',0.4375,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EMERGENCY] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"3 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(1885,1,1885,'2','',229,50,'2','1','Instagram Story Slider Vote [Random 0-100 Vote] [Max: 300K] [Start Time: 1 Hour] [Speed: 300K/Day]','11 hours 54 minutes',1.1,0,0,100,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Slider Vote [Random 0-100 Vote] [Max: 300K] [Start Time: 1 Hour] [Speed: 300K/Day]\"}','{\"en\": \"11 hours 54 minutes\"}',1,1,0,NULL,NULL,0,0),
(1891,1,1891,'2','',235,10,'2','1','Instagram Profile Visits / Views [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10K/Hour]','4 minutes',0.125,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Visits / Views [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10K/Hour]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(1892,1,1892,'2','',238,66,'2','1','🇫🇷 Instagram Auto Likes [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]','🇫🇷 Instagram Auto Likes [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]',8.148,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Auto Likes [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]\"}','{\"en\": \"🇫🇷 Instagram Auto Likes [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]\"}',1,1,0,NULL,NULL,0,0),
(1893,1,1893,'2','',224,89,'2','1','Instagram Comments [CUSTOM] [100] [INDONESIA]','7 hours',72,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [100] [INDONESIA]\"}','{\"en\": \"7 hours\"}',1,1,0,NULL,NULL,0,0),
(1894,1,1894,'2','',224,90,'2','1','Instagram Comments [RANDOM] [100] [INDONESIA]','Instagram Comments [RANDOM] [100] [INDONESIA]',72,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [100] [INDONESIA]\"}','{\"en\": \"Instagram Comments [RANDOM] [100] [INDONESIA]\"}',1,1,0,NULL,NULL,0,0),
(1895,1,1895,'2','',224,92,'2','1','Instagram Comment Reply [CUSTOM] [Max: 1K] [Start Time: 0-1 Hour] [Speed: FAST]','6 hours 8 minutes',375,0,0,5,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comment Reply [CUSTOM] [Max: 1K] [Start Time: 0-1 Hour] [Speed: FAST]\"}','{\"en\": \"6 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(1896,1,1896,'2','',238,72,'2','1','Instagram Auto Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 🔥','14 minutes',2.064,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 🔥\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(1901,1,1901,'2','',224,83,'2','1','🇧🇷 Instagram Comments [CUSTOM] [BRAZIL] [Max: 250] [Start Time: 0-1 Hour] [Speed: Fast]','8 hours 46 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Comments [CUSTOM] [BRAZIL] [Max: 250] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"8 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(1902,1,1902,'2','',224,48,'2','1','Instagram Comments [CUSTOM] [100] [UNITED KINGDOM]','Instagram Comments [CUSTOM] [100] [UNITED KINGDOM]',48,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [100] [UNITED KINGDOM]\"}','{\"en\": \"Instagram Comments [CUSTOM] [100] [UNITED KINGDOM]\"}',1,1,0,NULL,NULL,0,0),
(1903,1,1903,'2','',224,84,'2','1','Instagram Comments [CUSTOM] [ARAB] [Max:100] [Start Time: 0-1 Hour] [Speed: FAST]','6 hours 38 minutes',62.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [ARAB] [Max:100] [Start Time: 0-1 Hour] [Speed: FAST]\"}','{\"en\": \"6 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(1904,1,1904,'2','',224,91,'2','1','Instagram Comments [RANDOM] [ARAB] [Max: 100] [Start Time: 0-1 Hour] [Speed: FAST]','1 hour 44 minutes',87.5,0,0,10,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [ARAB] [Max: 100] [Start Time: 0-1 Hour] [Speed: FAST]\"}','{\"en\": \"1 hour 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(1910,1,1910,'2','',202,3,'2','1','🇺🇸 Instagram Likes [MIX USA] [Refill: 30D] [200K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 🔥','6 hours 33 minutes',1.68,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [MIX USA] [Refill: 30D] [200K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 🔥\"}','{\"en\": \"6 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(1913,1,1913,'2','',212,35,'2','1','Instagram Likes [HQ] [Refill: No] [Max: 20K] [Start Time: 0-1 Hour] [Speed: FAST] 💧⛔','1 hour 31 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Refill: No] [Max: 20K] [Start Time: 0-1 Hour] [Speed: FAST] 💧⛔\"}','{\"en\": \"1 hour 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(1914,1,1914,'2','',212,34,'2','1','Instagram Likes [NATURAL INCREASE] [Refill: No] [Max: 25K] 🔥','26 minutes',0.1931,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NATURAL INCREASE] [Refill: No] [Max: 25K] 🔥\"}','{\"en\": \"26 minutes\"}',1,1,0,NULL,NULL,0,0),
(1916,1,1916,'2','',211,76,'2','1','Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]','Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]\"}',1,1,0,NULL,NULL,0,0),
(1920,1,1920,'2','',238,76,'2','1','Instagram Auto Likes [SUPER FAST] [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 🔥🔥','3 hours 29 minutes',3.08,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [SUPER FAST] [Refill: No] [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 🔥🔥\"}','{\"en\": \"3 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(1922,1,1922,'2','',238,47,'2','1','Instagram Auto Likes [HQ] [BEST QUALITY] [Refill: No] [Max:10K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 🔥🔥🔥','1 hour 2 minutes',0.2375,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [HQ] [BEST QUALITY] [Refill: No] [Max:10K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 🔥🔥🔥\"}','{\"en\": \"1 hour 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(1923,1,1923,'2','',238,45,'2','1','Instagram Auto Likes [LQ] [EXCLUSIVE] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 5K/Day]🔥🔥🔥','11 minutes',0.1609,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [LQ] [EXCLUSIVE] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 5K/Day]🔥🔥🔥\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(1947,1,1947,'2','',216,127,'2','1','Instagram Followers [Auto-Refill: 20 Days] [Max: 250K] [HQ] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥','60 hours 3 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Auto-Refill: 20 Days] [Max: 250K] [HQ] [Start Time: 6 Hours] [Speed: 5K/Day] ♻️🔥\"}','{\"en\": \"60 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(1950,1,1950,'2','',211,81,'2','1','Instagram Likes [EMERGENCY] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 10/Day ]','3 hours 37 minutes',0.13,0,0,10,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EMERGENCY] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 10/Day ]\"}','{\"en\": \"3 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(1957,1,1957,'2','',211,54,'2','1','Instagram Likes [HQ][Refill: 30D] [Max: 30K] [Start Time: 0-1 Hr] [Speed: 10K/D]','3 hours 38 minutes',0.3375,0,0,10,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ][Refill: 30D] [Max: 30K] [Start Time: 0-1 Hr] [Speed: 10K/D]\"}','{\"en\": \"3 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(1967,1,1967,'2','',212,3,'2','1','Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0-3 Hrs] [Speed: Up to 100K/D] 💧⛔','5 minutes',0.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0-3 Hrs] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(1969,1,1969,'2','',216,73,'2','1','Instagram Followers [Max 500K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 5K/D] ♻️💧⛔','7 hours 38 minutes',2.725,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 500K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 5K/D] ♻️💧⛔\"}','{\"en\": \"7 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(1977,1,1977,'2','',216,74,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 500K] [Start Time: 0 - 3Hrs] [Speed: Up to 50K/D] ♻️💧⛔','42 minutes',2.5625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 500K] [Start Time: 0 - 3Hrs] [Speed: Up to 50K/D] ♻️💧⛔\"}','{\"en\": \"42 minutes\"}',1,1,0,NULL,NULL,0,0),
(1981,1,1981,'2','',218,40,'2','1','Instagram Followers [50K] [EUROPE] [Refill: 30 Days] [Start Time: 1 Hour] [Speed: 2K/Day]','1 hour 20 minutes',5.85,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [50K] [EUROPE] [Refill: 30 Days] [Start Time: 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"1 hour 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(1989,1,1989,'2','',238,65,'2','1','Instagram Auto Likes [FAST] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500/Hour] 🔥🔥','11 minutes',1.1,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [FAST] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500/Hour] 🔥🔥\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(1992,1,1992,'2','',219,14,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 🔥🔥🔥','54 minutes',0.825,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 🔥🔥🔥\"}','{\"en\": \"54 minutes\"}',1,1,0,NULL,NULL,0,0),
(1994,1,1994,'2','',216,92,'2','1','Instagram Followers [SPAM ON] [Auto Refill: 30D] [Max: 50K] [Start Time: 0 - 2 Hrs] [Speed: 5K/D] 💧♻️⛔️','2 hours 46 minutes',2.1125,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Auto Refill: 30D] [Max: 50K] [Start Time: 0 - 2 Hrs] [Speed: 5K/D] 💧♻️⛔️\"}','{\"en\": \"2 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(1995,1,1995,'2','',216,53,'2','1','Instagram Followers [SPAM ON] [Refill: Auto -30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 10K/D] ♻️💧⛔','24 hours 52 minutes',4,0,0,50,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: Auto -30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 10K/D] ♻️💧⛔\"}','{\"en\": \"24 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(2003,1,2003,'2','',217,26,'2','1','Instagram Followers [Refill: No] [Max: 20K] [Start Time: 0 - 1Hr] [Speed: Up to 20K/D] 💧','1 hour 23 minutes',0.625,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 20K] [Start Time: 0 - 1Hr] [Speed: Up to 20K/D] 💧\"}','{\"en\": \"1 hour 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(2012,1,2012,'2','',217,67,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 5M] [Start Time: 0 - 1Hr] [Speed: 100K/D] 💧⛔️','4 hours 25 minutes',0.8525,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 5M] [Start Time: 0 - 1Hr] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"4 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(2094,1,2094,'2','',206,3,'2','1','Threads Real Nigerian Comments [RANDOM] [NO DROP] [Max: 2k] [Start Time: 0-3 Hours] [Speed: 2k/Day]','117 hours 23 minutes',37.5,0,0,25,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Real Nigerian Comments [RANDOM] [NO DROP] [Max: 2k] [Start Time: 0-3 Hours] [Speed: 2k/Day]\"}','{\"en\": \"117 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(2108,1,2108,'2','',204,2,'2','1','🇳🇬Threads Likes [NO DROP] [Max: 2K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day]','101 hours 26 minutes',25,0,0,50,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇬Threads Likes [NO DROP] [Max: 2K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day]\"}','{\"en\": \"101 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(2119,1,2119,'2','',205,2,'2','1','Threads Followers [Refill: 30D] [Max: 20K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day] 💧⛔','6 hours 53 minutes',7.5,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Followers [Refill: 30D] [Max: 20K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day] 💧⛔\"}','{\"en\": \"6 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(2135,1,2135,'2','',206,2,'2','1','Threads Shares [Real] [NO DROP] [Max: 20k] [Start Time: 0-3 Hours] [Speed: Up to 2k/Day]','19 hours 7 minutes',3,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Shares [Real] [NO DROP] [Max: 20k] [Start Time: 0-3 Hours] [Speed: Up to 2k/Day]\"}','{\"en\": \"19 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(2146,1,2146,'2','',238,69,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram AUTO Likes + Impressions [Refill: No] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 400-800/Hour] 🔥🔥🔥','31 minutes',1.625,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram AUTO Likes + Impressions [Refill: No] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 400-800/Hour] 🔥🔥🔥\"}','{\"en\": \"31 minutes\"}',1,1,0,NULL,NULL,0,0),
(2147,1,2147,'2','',219,16,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 2K/Day] 🔥🔥🔥','1 hour 22 minutes',0.7875,0,0,10,0,80000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 2K/Day] 🔥🔥🔥\"}','{\"en\": \"1 hour 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(2148,1,2148,'2','',212,6,'2','1','Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 50K/D] 💧⛔♻️','1 hour 14 minutes',0.4125,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 50K/D] 💧⛔♻️\"}','{\"en\": \"1 hour 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(2153,1,2153,'2','',216,156,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 5.9K/order] [Start Time: 0-1 Hours] [Speed: 5.9K/Day] ♻️🔥🔥🔥','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 5.9K/order] [Start Time: 0-1 Hours] [Speed: 5.9K/Day] ♻️🔥🔥🔥',3.222,0,0,5900,0,5900,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 5.9K/order] [Start Time: 0-1 Hours] [Speed: 5.9K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 5.9K/order] [Start Time: 0-1 Hours] [Speed: 5.9K/Day] ♻️🔥🔥🔥\"}',1,1,0,NULL,NULL,0,0),
(2173,1,2173,'2','',224,14,'2','1','Instagram Comments [AI Releveant] [Refill: No] [Max: 2K] [Start Time: 0 - 2 Hrs] [Speed: Up to 2K/D]','5 hours 23 minutes',100,0,0,1,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [AI Releveant] [Refill: No] [Max: 2K] [Start Time: 0 - 2 Hrs] [Speed: Up to 2K/D]\"}','{\"en\": \"5 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(2180,1,2180,'2','',220,35,'2','1','Instagram Views [Max: 1M] [Start Time: 1 Hour] [Speed: 1M/Day] ⚡💧','9 minutes',0.3072,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 1 Hour] [Speed: 1M/Day] ⚡💧\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(2181,1,2181,'2','',216,46,'2','1','Instagram Followers [Refill: 365D] [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Speed: Up to 100K/D] 💧⛔♻️','28 hours 58 minutes',4.55,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 365D] [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"28 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(2182,1,2182,'2','',216,59,'2','1','Instagram Followers [Refill: 30D] [SPAM ON] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 20K/D] 💧⛔','2 hours 4 minutes',1.625,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [SPAM ON] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 20K/D] 💧⛔\"}','{\"en\": \"2 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(2192,1,2192,'2','',212,33,'2','1','Instagram Likes [HQ] [Refill: 30D] [Max: 30K] [Start time: 0 - 1 Hr] [Speed: 10K/Day]','7 hours 49 minutes',0.3375,0,0,10,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Refill: 30D] [Max: 30K] [Start time: 0 - 1 Hr] [Speed: 10K/Day]\"}','{\"en\": \"7 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(2193,1,2193,'2','',216,138,'2','1','Instagram Followers [SPAN ON] [Refill: 30D] [Max: 100K] [Start Time: 1 Hour] [Speed: 25K/Day] 💧⛔♻️','361 hours 19 minutes',3.19,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAN ON] [Refill: 30D] [Max: 100K] [Start Time: 1 Hour] [Speed: 25K/Day] 💧⛔♻️\"}','{\"en\": \"361 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(2194,1,2194,'2','',239,21,'2','1','Instagram Auto Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡','4 minutes',1.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(2195,1,2195,'2','',238,43,'2','1','Instagram Auto Likes [EXCLUSIVE] [WITH PP] [Max: 15K] [Start Time: 0-1 Hour] [Speed: 1.5K/Hour]⚡🔥💧⛔','28 minutes',0.275,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [EXCLUSIVE] [WITH PP] [Max: 15K] [Start Time: 0-1 Hour] [Speed: 1.5K/Hour]⚡🔥💧⛔\"}','{\"en\": \"28 minutes\"}',1,1,0,NULL,NULL,0,0),
(2196,1,2196,'2','',216,109,'2','1','Instagram Followers [Refill: 30 Days] [Max: 30K] [HIGH DROP] [Start Time: 1 Hour] [Speed: 3K/Day] ♻️','3 hours 16 minutes',1.3125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 30K] [HIGH DROP] [Start Time: 1 Hour] [Speed: 3K/Day] ♻️\"}','{\"en\": \"3 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(2206,1,2206,'2','',216,151,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 140/order] [Start Time: 0-1 Hour] [Speed: 140/Day] ♻️🔥🔥🔥','2 hours 33 minutes',3.222,0,0,140,0,140,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 140/order] [Start Time: 0-1 Hour] [Speed: 140/Day] ♻️🔥🔥🔥\"}','{\"en\": \"2 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(2207,1,2207,'2','',216,150,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 290/order] [Start Time: 0-1 Hour] [Speed: 290/Day] ♻️🔥🔥🔥','2 hours 40 minutes',3.222,0,0,290,0,290,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 290/order] [Start Time: 0-1 Hour] [Speed: 290/Day] ♻️🔥🔥🔥\"}','{\"en\": \"2 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(2208,1,2208,'2','',216,149,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 700/order] [Start Time: 0-1 Hour] [Speed: 700/Day] ♻️🔥🔥🔥','111 hours 29 minutes',3.222,0,0,700,0,700,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 700/order] [Start Time: 0-1 Hour] [Speed: 700/Day] ♻️🔥🔥🔥\"}','{\"en\": \"111 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(2209,1,2209,'2','',216,152,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 1K/order] [Start Time: 0-1 Hour] [Speed: 1K/Day] ♻️🔥🔥🔥','110 hours 20 minutes',3.222,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 1K/order] [Start Time: 0-1 Hour] [Speed: 1K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"110 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(2210,1,2210,'2','',216,159,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 1.4K/order] [Start Time: 0-1 Hour] [Speed: 1.4K/Day] ♻️🔥🔥🔥','145 hours 4 minutes',3.222,0,0,1400,0,1400,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 1.4K/order] [Start Time: 0-1 Hour] [Speed: 1.4K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"145 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(2211,1,2211,'2','',216,158,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 2.9K/order] [Start Time: 0-1 Hour] [Speed: 2.9K/Day] ♻️🔥🔥🔥','314 hours 22 minutes',3.222,0,0,2900,0,2900,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 2.9K/order] [Start Time: 0-1 Hour] [Speed: 2.9K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"314 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(2212,1,2212,'2','',216,157,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 365 Days] [Max: 100K/username - 4.4K/order] [Start Time: 0-1 Hours] [Speed: 4.4K/Day] ♻️🔥🔥🔥','133 hours 2 minutes',3.222,0,0,4400,0,4400,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 365 Days] [Max: 100K/username - 4.4K/order] [Start Time: 0-1 Hours] [Speed: 4.4K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"133 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(2245,1,2245,'2','',224,55,'2','1','🇧🇷 Instagram BRAZIL Comments [RANDOM] [Max: 1K] [Refill: No] [Start Time: 1 Hour] [Speed: 500/Day]','12 hours 21 minutes',36.0999,0,0,1,0,250,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram BRAZIL Comments [RANDOM] [Max: 1K] [Refill: No] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"12 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(2246,1,2246,'2','',224,57,'2','1','🇧🇷Instagram BRAZIL Comments [CUSTOM] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Day]','1 hour 10 minutes',44.8,0,0,1,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷Instagram BRAZIL Comments [CUSTOM] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"1 hour 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(2247,1,2247,'2','',224,58,'2','1','🇧🇷Instagram BRAZIL Comments [CUSTOM - FEMALE] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Day]','3 hours 21 minutes',44.8,0,0,1,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷Instagram BRAZIL Comments [CUSTOM - FEMALE] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"3 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(2248,1,2248,'2','',224,59,'2','1','🇧🇷Instagram BRAZIL Comments [CUSTOM - MALE] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Day]','2 hours 17 minutes',44.8,0,0,1,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷Instagram BRAZIL Comments [CUSTOM - MALE] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"2 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(2257,1,2257,'2','',235,17,'2','1','🇪🇸 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔','11 minutes',9.875,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(2259,1,2259,'2','',212,46,'2','1','Instagram Likes [Refill: No] [Max: 20K] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 🔥⚡⛔','2 hours 21 minutes',0.1609,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 20K] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 🔥⚡⛔\"}','{\"en\": \"2 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(2261,1,2261,'2','',220,46,'2','1','Instagram Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡💧','7 minutes',1.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡💧\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(2289,1,2289,'2','',216,84,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 100K/D] 💧♻️','10 hours 52 minutes',6.25,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 100K/D] 💧♻️\"}','{\"en\": \"10 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(2290,1,2290,'2','',216,42,'2','1','Instagram Followers [Refill: 30D] [SPAM ON] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','13 minutes',2.725,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [SPAM ON] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(2291,1,2291,'2','',216,97,'2','1','Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: 30 Days] [Max: 300K] [Start Time: 0 - 1 Hour] [Speed: 50K/Day] 💧⛔♻️','3 hours 31 minutes',3.6024,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: 30 Days] [Max: 300K] [Start Time: 0 - 1 Hour] [Speed: 50K/Day] 💧⛔♻️\"}','{\"en\": \"3 hours 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(2292,1,2292,'2','',238,16,'2','1','Instagram Auto Likes [Max: 300K] [Start Time: 0-1 Hr] [Speed: 5K/Day] 🔥','11 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 300K] [Start Time: 0-1 Hr] [Speed: 5K/Day] 🔥\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(2293,1,2293,'2','',217,65,'2','1','Instagram Followers [SPAM ON] [NO REFILL] [ NO REFUND] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 50K/Day] 💧⛔','25 hours 1 minute',0.488,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [NO REFILL] [ NO REFUND] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 50K/Day] 💧⛔\"}','{\"en\": \"25 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(2294,1,2294,'2','',213,28,'2','1','🇮🇳 Instagram Likes [INDIA] [Refill: 30D] [Max: 30K] [Start Time: Instant] [Speed: 10K/D]','3 hours 51 minutes',0.3375,0,0,10,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Likes [INDIA] [Refill: 30D] [Max: 30K] [Start Time: Instant] [Speed: 10K/D]\"}','{\"en\": \"3 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(2932,1,2932,'2','',231,7,'2','1','Instagram Saves [Max: 20K] [Start Time: 0-1 Hr] [Speed: 10K/D] 💧','44 hours 25 minutes',0.0938,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 20K] [Start Time: 0-1 Hr] [Speed: 10K/D] 💧\"}','{\"en\": \"44 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(2937,1,2937,'2','',217,83,'2','1','Instagram Followers [ [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: No] [Max: 80K] [Start Time: 0-1 Hr] [Speed: 50K/D] 💧🔥','11 hours 7 minutes',3.75,0,0,10,0,120000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [ [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: No] [Max: 80K] [Start Time: 0-1 Hr] [Speed: 50K/D] 💧🔥\"}','{\"en\": \"11 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(2939,1,2939,'2','',212,10,'2','1','Instagram Likes [Refill: 90D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day] ♻️ ⛔ 💧','1 hour 40 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 90D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day] ♻️ ⛔ 💧\"}','{\"en\": \"1 hour 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(2942,1,2942,'2','',239,19,'2','1','Instagram Auto Views + Impressions [Max: 5M] [Start Time: 1 Hour] [Speed: 500K/Day]','4 minutes',1.2,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views + Impressions [Max: 5M] [Start Time: 1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(2946,1,2946,'2','',216,16,'2','1','Instagram Followers [Refill: 30D] [Max: 100K] [REAL] [Start Time: 1 Hour] [Speed: 100K/Day] 💧♻️⛔️','48 hours 42 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 100K] [REAL] [Start Time: 1 Hour] [Speed: 100K/Day] 💧♻️⛔️\"}','{\"en\": \"48 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(2959,1,2959,'2','',235,19,'2','1','🇺🇸 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔','2 minutes',9.875,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(2965,1,2965,'2','',217,23,'2','1','Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 20K/D] ⛔💧','42 minutes',1.125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 20K/D] ⛔💧\"}','{\"en\": \"42 minutes\"}',1,1,0,NULL,NULL,0,0),
(2966,1,2966,'2','',216,82,'2','1','Instagram Followers [Max 300K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 300K/D] ♻️💧⛔','51 hours 57 minutes',3.125,0,0,20,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 300K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 300K/D] ♻️💧⛔\"}','{\"en\": \"51 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(2971,1,2971,'2','',218,38,'2','1','🇮🇩Instagram Followers [Indonesia] [Refill: 30] [Max: 50K] [Start Time: 12 Hours] [Speed: 500/Day]','4 hours 25 minutes',2.125,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇩Instagram Followers [Indonesia] [Refill: 30] [Max: 50K] [Start Time: 12 Hours] [Speed: 500/Day]\"}','{\"en\": \"4 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(2973,1,2973,'2','',217,55,'2','1','Instagram Followers [Max:100k] [NO REFILL] [Start Time 0-1 Hr] [Speed :10k/Day]','62 hours 29 minutes',2.4875,0,0,10,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max:100k] [NO REFILL] [Start Time 0-1 Hr] [Speed :10k/Day]\"}','{\"en\": \"62 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(2974,1,2974,'2','',217,38,'2','1','Instagram Followers [Max:10M] [Refill: NO] [Speed: Up to 150K/D] [Start Time: Instant] ⛔💧','12 hours 59 minutes',1.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max:10M] [Refill: NO] [Speed: Up to 150K/D] [Start Time: Instant] ⛔💧\"}','{\"en\": \"12 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(2981,1,2981,'2','',217,27,'2','1','Instagram Followers [Max:10M] [Refill: NO] [Speed: Up to 100K/D] [Start Time: Instant] ⛔💧','6 hours 26 minutes',0.468,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max:10M] [Refill: NO] [Speed: Up to 100K/D] [Start Time: Instant] ⛔💧\"}','{\"en\": \"6 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(2983,1,2983,'2','',212,36,'2','1','Instagram Likes [Bots with PP] [Refill: AR30] [Max: 300K] [Start Time: 0-1 Hour] [Speed: FAST] ⛔♻️','12 minutes',0.2,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Bots with PP] [Refill: AR30] [Max: 300K] [Start Time: 0-1 Hour] [Speed: FAST] ⛔♻️\"}','{\"en\": \"12 minutes\"}',1,1,0,NULL,NULL,0,0),
(2987,1,2987,'2','',213,17,'2','1','🇸🇦🇮🇷Instagram Likes [ARAB - IRAN MIX] [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day]','48 minutes',0.99,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦🇮🇷Instagram Likes [ARAB - IRAN MIX] [Refill: No] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"48 minutes\"}',1,1,0,NULL,NULL,0,0),
(2988,1,2988,'2','',218,39,'2','1','🇸🇦🇮🇷Instagram Followers [ARAB - IRAN MIX] [Refill: No] [Max: 3K] [Start Time: 1 Hour] [Speed: 3K/Day]','4 hours 49 minutes',3.2,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦🇮🇷Instagram Followers [ARAB - IRAN MIX] [Refill: No] [Max: 3K] [Start Time: 1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"4 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(2989,1,2989,'2','',217,57,'2','1','Instagram PRANK Followers [READ DESCRIPTION] [Refill: No] [Max: 25K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧⛔️','2 hours 5 minutes',0.2125,0,0,10,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram PRANK Followers [READ DESCRIPTION] [Refill: No] [Max: 25K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧⛔️\"}','{\"en\": \"2 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(2991,1,2991,'2','',212,24,'2','1','Instagram Likes [Refill: 30D] [Max: 300K] [Start Time: 0 - 2 Hrs] [Speed: 20K/Day] ⛔♻️','48 minutes',0.247,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 300K] [Start Time: 0 - 2 Hrs] [Speed: 20K/Day] ⛔♻️\"}','{\"en\": \"48 minutes\"}',1,1,0,NULL,NULL,0,0),
(2993,1,2993,'2','',212,32,'2','1','Instagram Likes [Max: 50K] [Start Time: 0 - 1 Hours] [Speed: 50K Per Day] 💧⛔','16 minutes',0.5,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 50K] [Start Time: 0 - 1 Hours] [Speed: 50K Per Day] 💧⛔\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(2994,1,2994,'2','',212,19,'2','1','Instagram Likes [Refill: 90D] [Max: 250k] [Start Time: 0 - 3 Hrs] [Speed: 25K/D] 💧♻️⛔️','2 hours 15 minutes',0.1712,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 90D] [Max: 250k] [Start Time: 0 - 3 Hrs] [Speed: 25K/D] 💧♻️⛔️\"}','{\"en\": \"2 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(2995,1,2995,'2','',238,41,'2','1','Instagram Auto Likes [EXCLUSIVE] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500-1K/Hour]','2 hours 56 minutes',0.1,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [EXCLUSIVE] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500-1K/Hour]\"}','{\"en\": \"2 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(2996,1,2996,'2','',235,21,'2','1','Instagram Reposts + Reach [10K] [INSTANT - 3K/Day]','8 minutes',0.5625,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reposts + Reach [10K] [INSTANT - 3K/Day]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(2997,1,2997,'2','',212,30,'2','1','Instagram Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: 1K/Hour] ⛔🔥💧','44 minutes',0.2375,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: 1K/Hour] ⛔🔥💧\"}','{\"en\": \"44 minutes\"}',1,1,0,NULL,NULL,0,0),
(2998,1,2998,'2','',212,40,'2','1','Instagram Likes [Refill: 30 Days] [Max: 5K] [Start Time: 6 Hours] [Speed: 5K/Day]','1 hour 11 minutes',0.2375,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30 Days] [Max: 5K] [Start Time: 6 Hours] [Speed: 5K/Day]\"}','{\"en\": \"1 hour 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(2999,1,2999,'2','',217,19,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','14 hours',0.627,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"14 hours\"}',1,1,0,NULL,NULL,0,0),
(3008,1,3008,'2','',220,36,'2','1','Instagram Views [All Videos] [Max: 100M] [Start Time: 0-1 Hour] [Speed: 5M/Hour]','4 minutes',0.625,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 100M] [Start Time: 0-1 Hour] [Speed: 5M/Hour]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(3009,1,3009,'2','',217,69,'2','1','Instagram Followers [Max 500K] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 150K/D] ⛔💧','31 hours 8 minutes',1.2375,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 500K] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 150K/D] ⛔💧\"}','{\"en\": \"31 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(3019,1,3019,'2','',211,66,'2','1','Instagram Likes [SUPER] [Refill: No] [Max:10K] [Start Time: 0-1 Hour] [Speed: 3K/Hour]','2 hours 17 minutes',0.1246,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [SUPER] [Refill: No] [Max:10K] [Start Time: 0-1 Hour] [Speed: 3K/Hour]\"}','{\"en\": \"2 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(3020,1,3020,'2','',211,98,'2','1','Instagram Likes [NON DROP] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','5 hours 11 minutes',0.1728,0,0,100,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NON DROP] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"5 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(3021,1,3021,'2','',216,155,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 7.5K/order] [Start Time: 0-1 Hour] [Speed: 7.5K/Day] ♻️🔥🔥🔥','34 hours 21 minutes',3.222,0,0,7500,0,7500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 7.5K/order] [Start Time: 0-1 Hour] [Speed: 7.5K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"34 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(3022,1,3022,'2','',216,154,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 8.4K/order] [Start Time: 0-1 Hour] [Speed: 8.4K/Day] ♻️🔥🔥🔥','3 hours 24 minutes',3.222,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 8.4K/order] [Start Time: 0-1 Hour] [Speed: 8.4K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"3 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(3023,1,3023,'2','',216,153,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 9.1K/order] [Start time: 0-1 Hour] [Speed: 9.1K/Day] ♻️🔥🔥🔥','21 hours 38 minutes',3.222,0,0,9100,0,9100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 9.1K/order] [Start time: 0-1 Hour] [Speed: 9.1K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"21 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(3024,1,3024,'2','',216,146,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 11K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥','391 hours 18 minutes',3.222,0,0,11000,0,11000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 11K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"391 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(3025,1,3025,'2','',216,147,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 12K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥','464 hours 16 minutes',3.222,0,0,12000,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 12K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"464 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(3026,1,3026,'2','',216,148,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 13K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥','505 hours 8 minutes',3.222,0,0,13000,0,13000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 13K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"505 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(3027,1,3027,'2','',216,161,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 14K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥','379 hours 19 minutes',3.222,0,0,14000,0,14000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 65 Days] [Max: 100K/username - 14K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"379 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(3028,1,3028,'2','',216,160,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 365 Days] [Max: 100K/username - 15K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥','385 hours 14 minutes',3.3563,0,0,15000,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram Followers [Spam On] [Refill: 365 Days] [Max: 100K/username - 15K/order] [Start Time: 0-1 Hour] [Speed: 5-10K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"385 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(3029,1,3029,'2','',224,88,'2','1','Instagram Comments [CUSTOM] [HIGH END] [Max: 100] [Start Time: 2 Hours] [Speed: 100/Day]','17 hours 58 minutes',9,0,0,10,0,7000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [HIGH END] [Max: 100] [Start Time: 2 Hours] [Speed: 100/Day]\"}','{\"en\": \"17 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(3130,1,3130,'2','',212,20,'2','1','Instagram Likes [Refill: 365D] [Max: 250k] [Start Time: 0 - 3 Hrs] [Speed: 25K/D] 💧♻️⛔️','11 minutes',0.1738,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 365D] [Max: 250k] [Start Time: 0 - 3 Hrs] [Speed: 25K/D] 💧♻️⛔️\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(3226,1,3226,'2','',212,41,'2','1','Instagram Likes + Impressions [Refill: 30 Days] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 1-3K/Hour] ♻️','9 minutes',0.1609,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [Refill: 30 Days] [Max: 30K] [Start Time: 0-1 Hour] [Speed: 1-3K/Hour] ♻️\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(3237,1,3237,'2','',217,96,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 300K] [Start Time: 0 - 1Hr] [Speed: 30K/D] 💧⛔️','10 hours 25 minutes',1.9375,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 300K] [Start Time: 0 - 1Hr] [Speed: 30K/D] 💧⛔️\"}','{\"en\": \"10 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(3238,1,3238,'2','',224,23,'2','1','Instagram Comments [RANDOM] [ENGLISH WORLDWIDE ] [Refill: Lifetime] [Max: 5K] [Start Time: 6 Hours] [Speed: 2.5K/Day] ♻️','29 hours 23 minutes',7.5,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [ENGLISH WORLDWIDE ] [Refill: Lifetime] [Max: 5K] [Start Time: 6 Hours] [Speed: 2.5K/Day] ♻️\"}','{\"en\": \"29 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(3240,1,3240,'2','',217,121,'2','1','Instagram Followers [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 50K/Day] 🔥🔥🔥🔥','17 hours 52 minutes',1.625,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 50K/Day] 🔥🔥🔥🔥\"}','{\"en\": \"17 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(3242,1,3242,'2','',211,10,'2','1','Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 50K/D] 💧⛔♻️','57 minutes',0.4125,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 50K/D] 💧⛔♻️\"}','{\"en\": \"57 minutes\"}',1,1,0,NULL,NULL,0,0),
(3243,1,3243,'2','',216,141,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 6 Hours] [Speed: 10K/Day] ♻️💧🔥','7 hours 6 minutes',9.375,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 6 Hours] [Speed: 10K/Day] ♻️💧🔥\"}','{\"en\": \"7 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(3244,1,3244,'2','',216,143,'2','1','Instagram Followers [AUTO-Refill: 30 Days] [Max: 250K] [Start Time: 3 Hours] [Speed: 1.5K/Day] ♻️','21 hours 21 minutes',3.366,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [AUTO-Refill: 30 Days] [Max: 250K] [Start Time: 3 Hours] [Speed: 1.5K/Day] ♻️\"}','{\"en\": \"21 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(3245,1,3245,'2','',216,135,'2','1','Instagram Followers [Refill: 30 Days] [Max: 75K] [Start Time: 1 Hour] [Speed: 1K/Day] ♻️🔥','5 hours 13 minutes',3.7625,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 75K] [Start Time: 1 Hour] [Speed: 1K/Day] ♻️🔥\"}','{\"en\": \"5 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(3246,1,3246,'2','',238,63,'2','1','Instagram Auto Likes [MIGHT DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]','Instagram Auto Likes [MIGHT DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [MIGHT DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"Instagram Auto Likes [MIGHT DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Day]\"}',1,1,0,NULL,NULL,0,0),
(3256,1,3256,'2','',216,81,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧♻️','4 hours 53 minutes',9.508,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧♻️\"}','{\"en\": \"4 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(3273,1,3273,'2','',229,9,'2','1','Instagram HQ Story Views + Profile Visits [Max: 6K] [Start Time: 0-1 Hr] [Speed: 6K/D] 💧⛔','Instagram HQ Story Views + Profile Visits [Max: 6K] [Start Time: 0-1 Hr] [Speed: 6K/D] 💧⛔',0.3625,0,0,10,0,26000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram HQ Story Views + Profile Visits [Max: 6K] [Start Time: 0-1 Hr] [Speed: 6K/D] 💧⛔\"}','{\"en\": \"Instagram HQ Story Views + Profile Visits [Max: 6K] [Start Time: 0-1 Hr] [Speed: 6K/D] 💧⛔\"}',1,1,0,NULL,NULL,0,0),
(3274,1,3274,'2','',229,51,'2','1','Instagram Story SWIPE UP [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','Instagram Story SWIPE UP [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]',2.75,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story SWIPE UP [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"Instagram Story SWIPE UP [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}',1,1,0,NULL,NULL,0,0),
(3275,1,3275,'2','',229,49,'2','1','Instagram Story Profile Visits [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','2 minutes',2,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Profile Visits [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(3277,1,3277,'2','',216,124,'2','1','Instagram Followers [AUTO-Refill: 60 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 2.5K/Day] ♻️','13 hours 53 minutes',4.3938,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [AUTO-Refill: 60 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 2.5K/Day] ♻️\"}','{\"en\": \"13 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(3278,1,3278,'2','',211,90,'2','1','Instagram Likes [Max: 5K] [Start Time: 0-1 Hour] [Speed: 1K/Hour]','7 hours 16 minutes',2,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 5K] [Start Time: 0-1 Hour] [Speed: 1K/Hour]\"}','{\"en\": \"7 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(3287,1,3287,'2','',216,140,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 2K/Day] 🔥♻️🛑','7 hours 58 minutes',9.375,0,0,25,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 2K/Day] 🔥♻️🛑\"}','{\"en\": \"7 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(3292,1,3292,'2','',211,86,'2','1','Instagram Likes + Impressions + Reach [English PUBLIC with Stories Accounts] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 🔥🔥🔥','14 minutes',2,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions + Reach [English PUBLIC with Stories Accounts] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 🔥🔥🔥\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(3304,1,3304,'2','',217,80,'2','1','Instagram Followers [SPAM OFF] [Refill: No] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 20K/D] 💧⛔','5 hours 38 minutes',0.9375,0,0,10,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: No] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 20K/D] 💧⛔\"}','{\"en\": \"5 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(3305,1,3305,'2','',216,35,'2','1','Instagram Followers [TOP QUALITY] [SPAM ON] [Refill: 30D] [500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] ♻️🔥','40 minutes',3.9,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [TOP QUALITY] [SPAM ON] [Refill: 30D] [500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] ♻️🔥\"}','{\"en\": \"40 minutes\"}',1,1,0,NULL,NULL,0,0),
(3306,1,3306,'2','',224,47,'2','1','Instagram Comments [CUSTOM] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Day]','17 hours 24 minutes',3.3538,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"17 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(3335,1,3335,'2','',238,68,'2','1','Instagram Auto Likes + Impressions + Reach + Views [English Private Profiles] [Refill: No] [Max: 1.5K] [Start Time: 0-1 Hour] [Speed: 1 Hour] 🔥🔥🔥','35 minutes',2,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes + Impressions + Reach + Views [English Private Profiles] [Refill: No] [Max: 1.5K] [Start Time: 0-1 Hour] [Speed: 1 Hour] 🔥🔥🔥\"}','{\"en\": \"35 minutes\"}',1,1,0,NULL,NULL,0,0),
(3336,1,3336,'2','',211,36,'2','1','Instagram Likes + Reach + Impressions [Refill: 30] [Max: 10K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] 💧','53 minutes',0.3,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Reach + Impressions [Refill: 30] [Max: 10K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] 💧\"}','{\"en\": \"53 minutes\"}',1,1,0,NULL,NULL,0,0),
(3343,1,3343,'2','',211,58,'2','1','Instagram Likes [Refill: No] [Max: 3K/order 30k/link] [Start Time: 0-12 Hours]','18 minutes',0.348,0,0,50,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 3K/order 30k/link] [Start Time: 0-12 Hours]\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(3345,1,3345,'2','',229,28,'2','1','Instagram Story Views + Story Profile Visits + Story Impressions + Story Interactions [Max: 100K] [Start Time: 0-1 Hour] [Speed: INSTANT]','11 hours 18 minutes',0.3,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Story Profile Visits + Story Impressions + Story Interactions [Max: 100K] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"11 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(3347,1,3347,'2','',216,125,'2','1','Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 2K/Day] ♻️','2 hours 57 minutes',4.4,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 2K/Day] ♻️\"}','{\"en\": \"2 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(3349,1,3349,'2','',211,67,'2','1','Instagram Likes [Max: 150K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 💧♻️🔥🔥','55 minutes',0.247,0,0,10,0,130000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 150K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 💧♻️🔥🔥\"}','{\"en\": \"55 minutes\"}',1,1,0,NULL,NULL,0,0),
(3350,1,3350,'2','',220,42,'2','1','Instagram Views + Impression [Max: 100M] [Start Time: 0-1 Hour] [Speed: 50M/Day] 💧','4 minutes',0.24,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views + Impression [Max: 100M] [Start Time: 0-1 Hour] [Speed: 50M/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(3355,1,3355,'2','',225,43,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 20 Comments] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','22 hours 12 minutes',2.25,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 20 Comments] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"22 hours 12 minutes\"}',1,1,0,NULL,NULL,0,0),
(3356,1,3356,'2','',225,10,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 20 Comments] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','139 hours 45 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 20 Comments] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"139 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(3357,1,3357,'2','',225,13,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','4 hours 45 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"4 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(3358,1,3358,'2','',225,14,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','6 hours 4 minutes',3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"6 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(3359,1,3359,'2','',225,8,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 5 Comments] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','2 hours 22 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 5 Comments] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"2 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(3360,1,3360,'2','',225,34,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','15 hours 52 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"15 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(3361,1,3361,'2','',225,35,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','149 hours 22 minutes',3.3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"149 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(3362,1,3362,'2','',225,9,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 10 Comments] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','146 hours 32 minutes',3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 10 Comments] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"146 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(3372,1,3372,'2','',217,92,'2','1','Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 10K/Day] 💧','7 hours 55 minutes',3.77,0,0,10,0,500100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 10K/Day] 💧\"}','{\"en\": \"7 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(3374,1,3374,'2','',216,93,'2','1','Instagram Followers [SPAM ON] [Max: 100K] [Refill: 60D] [Start Time: 0 - 1 Hour] [Speed: 20K/Day] ♻️💧⛔','6 hours 45 minutes',2.3389,0,0,1,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 100K] [Refill: 60D] [Start Time: 0 - 1 Hour] [Speed: 20K/Day] ♻️💧⛔\"}','{\"en\": \"6 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(3380,1,3380,'2','',218,31,'2','1','🇷🇺Instagram Followers [RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 200K] [Start Time: 1 Hour] [Speed: 1K/Day] 💧🔥♻️','128 hours 37 minutes',10.625,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Followers [RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 200K] [Start Time: 1 Hour] [Speed: 1K/Day] 💧🔥♻️\"}','{\"en\": \"128 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(3381,1,3381,'2','',213,22,'2','1','🇷🇺Instagram Likes + Impressions [RUSSIAN] [NON-DROP] [Max: 150K] [Refill: 30 Days] [Start Time: 1 Hour] [Speed: 2K/Day] 💧🔥♻️','69 hours 46 minutes',5,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Likes + Impressions [RUSSIAN] [NON-DROP] [Max: 150K] [Refill: 30 Days] [Start Time: 1 Hour] [Speed: 2K/Day] 💧🔥♻️\"}','{\"en\": \"69 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(3382,1,3382,'2','',224,39,'2','1','Instagram Comments [CUSTOM] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day] ⚡⭐💧♻️','2 hours 35 minutes',11.25,0,0,5,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day] ⚡⭐💧♻️\"}','{\"en\": \"2 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(3383,1,3383,'2','',224,40,'2','1','🇷🇺Instagram Comment [RANDOM RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day]⚡⭐💧♻️','6 hours 34 minutes',11.25,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Comment [RANDOM RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day]⚡⭐💧♻️\"}','{\"en\": \"6 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(3384,1,3384,'2','',224,41,'2','1','🇷🇺Instagram Comment [POSITIVE RANDOM RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day]⚡⭐💧♻️','9 hours 15 minutes',11.25,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Comment [POSITIVE RANDOM RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day]⚡⭐💧♻️\"}','{\"en\": \"9 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(3385,1,3385,'2','',224,42,'2','1','🇷🇺Instagram Comment [NEUTRAL RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day]⚡⭐💧♻️','9 hours 15 minutes',11.25,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺Instagram Comment [NEUTRAL RUSSIAN] [NON-DROP] [Refill: 30 Days] [Max: 150К] [Start Time: 1 Hour] [Speed: 300/Day]⚡⭐💧♻️\"}','{\"en\": \"9 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(3427,1,3427,'2','',220,21,'2','1','Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧','8 minutes',0.0013,0,0,100,0,217545811,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(3428,1,3428,'2','',229,12,'2','1','Instagram Story Views [Max: 10K] [Start Time: 0-1 Hour] [Speed: INSTANT] ⚡️⭐','17 hours 27 minutes',0.1,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 10K] [Start Time: 0-1 Hour] [Speed: INSTANT] ⚡️⭐\"}','{\"en\": \"17 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(3429,1,3429,'2','',229,48,'2','1','Instagram Story POFILE VISTS [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','2 minutes',1,0,0,100,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story POFILE VISTS [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(3434,1,3434,'2','',225,4,'2','1','Instagram FEMALE Comments [Random 40 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','4 hours 7 minutes',6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 40 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"4 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(3435,1,3435,'2','',225,50,'2','1','Instagram Verified Random Comments [10/Day]','16 hours 37 minutes',1125,0,0,1,0,16,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Verified Random Comments [10/Day]\"}','{\"en\": \"16 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(3438,1,3438,'2','',216,61,'2','1','Instagram Followers [SPAM ON] [Max: 250K] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 50K/D] ♻️💧⛔','4 hours 42 minutes',3.649,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 250K] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 50K/D] ♻️💧⛔\"}','{\"en\": \"4 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(3456,1,3456,'2','',216,20,'2','1','Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D] 💧♻️','18 minutes',2.5,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D] 💧♻️\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(3476,1,3476,'2','',219,13,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] 🔥🔥🔥','20 minutes',0.7875,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] 🔥🔥🔥\"}','{\"en\": \"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(3481,1,3481,'2','',217,117,'2','1','Instagram Followers [90% INDIAN] [Max 1M] [SPAM OFF] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 10K/D] 💧⛔','1 hour 4 minutes',2.684,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [90% INDIAN] [Max 1M] [SPAM OFF] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 10K/D] 💧⛔\"}','{\"en\": \"1 hour 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(3510,1,3510,'2','',218,5,'2','1','🇪🇺 Instagram Followers [EU] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: Up to 5K/D] 💧⛔♻️','2 hours 49 minutes',5.875,0,0,10,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇺 Instagram Followers [EU] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: Up to 5K/D] 💧⛔♻️\"}','{\"en\": \"2 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(3518,1,3518,'2','',213,33,'2','1','🇰🇷🇰🇵Instagram Likes [Korea] + Impressions + Reach [Refill: No] [Max: 15K] [Start Time: 1 Hour] [Speed: 5K/Day]','43 hours 1 minute',12.8,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷🇰🇵Instagram Likes [Korea] + Impressions + Reach [Refill: No] [Max: 15K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"43 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(3523,1,3523,'2','',221,14,'2','1','IGTV Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧','3 minutes',0.298,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(3524,1,3524,'2','',217,45,'2','1','Instagram Followers [20K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 20K/D]💧⛔','137 hours 28 minutes',0.9375,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [20K] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 20K/D]💧⛔\"}','{\"en\": \"137 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(3525,1,3525,'2','',211,79,'2','1','Instagram Likes [EXCLUSIVE] [NON DROP] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 1K/Hour]','35 minutes',1.104,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EXCLUSIVE] [NON DROP] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 1K/Hour]\"}','{\"en\": \"35 minutes\"}',1,1,0,NULL,NULL,0,0),
(3526,1,3526,'2','',222,20,'2','1','Instagram Reel Views [Refill: No] [Max: 20M] [Start Time: 0-1 Hour] [Speed: Fast]','6 minutes',0.26,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Refill: No] [Max: 20M] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(3528,1,3528,'2','',222,1,'2','1','Instagram Reel Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧','5 minutes',0.0063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(3529,1,3529,'2','',222,6,'2','1','Instagram Reel Views [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 50K/Hour] ⚡💧','5 minutes',0.125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 50K/Hour] ⚡💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(3530,1,3530,'2','',217,41,'2','1','Instagram Followers [EMERGENCY] [Refill: No] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 5K to 10K/Day]','31 minutes',1.1125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [EMERGENCY] [Refill: No] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 5K to 10K/Day]\"}','{\"en\": \"31 minutes\"}',1,1,0,NULL,NULL,0,0),
(3576,1,3576,'2','',219,4,'2','1','🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 50K] [Start Time: 0-1 Hr] [Speed: 20K/Day] 🔥🔥🔥','9 minutes',0.275,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🔥🔥🔥 [EXCLUSIVE] Instagram POWER Likes [TOP IN MARKET] [Max: 50K] [Start Time: 0-1 Hr] [Speed: 20K/Day] 🔥🔥🔥\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(3585,1,3585,'2','',211,78,'2','1','Instagram Likes [NON DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500/Hour]','48 minutes',1.035,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NON DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"48 minutes\"}',1,1,0,NULL,NULL,0,0),
(3587,1,3587,'2','',207,47,'2','1','Instagram Likes [NON DROP] [Refill: 1 Year] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','3 hours 35 minutes',0.324,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NON DROP] [Refill: 1 Year] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"3 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(3588,1,3588,'2','',207,46,'2','1','Instagram Likes [NON DROP] [Refill: 1 Year] [Max: 3K] [Start Time: 1 Hour] [Speed: 3K/Day] ♻️','7 hours 10 minutes',0.2193,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NON DROP] [Refill: 1 Year] [Max: 3K] [Start Time: 1 Hour] [Speed: 3K/Day] ♻️\"}','{\"en\": \"7 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(3591,1,3591,'2','',230,17,'2','1','Instagram Impressions [Max: 1M] [Start Time: 1 Hour] [Speed: 50K/Day] 💧♻🛑','3 minutes',0.075,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 1M] [Start Time: 1 Hour] [Speed: 50K/Day] 💧♻🛑\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(3592,1,3592,'2','',211,64,'2','1','Instagram Likes [Refill: 30D] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 1K+/Hour]💧♻️⛔','13 minutes',0.5,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 1K+/Hour]💧♻️⛔\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(3593,1,3593,'2','',222,13,'2','1','Instagram Reel Saves [Max: 100K] [Start Time: 0-1 Hour] [Speed: INSTANT]','1 hour 48 minutes',0.1485,0,0,100,0,217545811,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Saves [Max: 100K] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"1 hour 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(3594,1,3594,'2','',230,12,'2','1','Instagram Impression [Explore] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','3 minutes',0.0719,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impression [Explore] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(3595,1,3595,'2','',230,13,'2','1','Instagram Impression [Home] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','2 minutes',0.0719,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impression [Home] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(3596,1,3596,'2','',230,4,'2','1','Instagram Impressions + Reach + Profile Visits [Max: 1M] [Start Time: 0-1 Hour] [Speed: 50K/Day] 💧','4 minutes',0.035,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions + Reach + Profile Visits [Max: 1M] [Start Time: 0-1 Hour] [Speed: 50K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(3597,1,3597,'2','',230,14,'2','1','Instagram Impression [Others] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','3 minutes',0.0719,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impression [Others] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(3598,1,3598,'2','',230,15,'2','1','Instagram Impression [Home+ Explore + Discover Others] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','2 minutes',0.0719,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impression [Home+ Explore + Discover Others] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(3744,1,3744,'2','',229,8,'2','1','Instagram Story Views + Profile Visits [Max: 15K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧⛔','Instagram Story Views + Profile Visits [Max: 15K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧⛔',0.35,0,0,10,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Profile Visits [Max: 15K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧⛔\"}','{\"en\": \"Instagram Story Views + Profile Visits [Max: 15K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧⛔\"}',1,1,0,NULL,NULL,0,0),
(3745,1,3745,'2','',229,47,'2','1','Instagram Story Trend [Max: 10M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','9 hours 58 minutes',0.82,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Trend [Max: 10M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"9 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(3746,1,3746,'2','',216,122,'2','1','Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','15 hours',2.9025,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"15 hours\"}',1,1,0,NULL,NULL,0,0),
(3747,1,3747,'2','',216,129,'2','1','Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','12 hours 46 minutes',2.88,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"12 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(3748,1,3748,'2','',216,130,'2','1','Instagram Followers [Refill: 30 Days] [Max: 15K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','2 hours 16 minutes',2.925,0,0,100,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 15K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"2 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(3749,1,3749,'2','',216,131,'2','1','Instagram Followers [Refill: 30 Days] [Max: 20K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','13 hours 1 minute',2.97,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 20K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"13 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(3750,1,3750,'2','',216,132,'2','1','Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','54 hours 43 minutes',2.97,0,0,100,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"54 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(3751,1,3751,'2','',216,134,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','40 hours 27 minutes',2.925,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"40 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(3788,1,3788,'2','',211,73,'2','1','Instagram Likes [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','50 hours 16 minutes',0.51,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"50 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(3791,1,3791,'2','',216,28,'2','1','Instagram Followers [Refill: 90D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔♻️','5 hours 30 minutes',4.2157,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 90D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"5 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(3792,1,3792,'2','',211,71,'2','1','Instagram Likes [NON DROP] [Max: 8K] [Start Time: 0-1 Hour] [Speed: 8K/Day] 💧🔥🔥','23 minutes',0.2318,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NON DROP] [Max: 8K] [Start Time: 0-1 Hour] [Speed: 8K/Day] 💧🔥🔥\"}','{\"en\": \"23 minutes\"}',1,1,0,NULL,NULL,0,0),
(3794,1,3794,'2','',213,31,'2','1','Instagram Likes [ARAB] [Refill: 30D] [Max: 20K] [Start Time: 1 Hour] [Speed: Up to 5K/Day]','62 hours 9 minutes',3.75,0,0,250,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [ARAB] [Refill: 30D] [Max: 20K] [Start Time: 1 Hour] [Speed: Up to 5K/Day]\"}','{\"en\": \"62 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(3811,1,3811,'2','',238,60,'2','1','Instagram AUTO POWER Likes [TOP IN MARKET] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] 🔥','10 minutes',0.4968,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram AUTO POWER Likes [TOP IN MARKET] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] 🔥\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(3812,1,3812,'2','',238,54,'2','1','Instagram AUTO POWER Likes [TOP IN MARKET] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] 🔥','2 hours 11 minutes',0.784,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram AUTO POWER Likes [TOP IN MARKET] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] 🔥\"}','{\"en\": \"2 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(3816,1,3816,'2','',222,19,'2','1','Instagram Reel Impressions + Reach + Profile Visits [Max: 25K]','39 minutes',0.0767,0,0,10,0,217545811,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Impressions + Reach + Profile Visits [Max: 25K]\"}','{\"en\": \"39 minutes\"}',1,1,0,NULL,NULL,0,0),
(3818,1,3818,'2','',220,15,'2','1','Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 5M/Day]','5 minutes',0.2338,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 5M/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(3836,1,3836,'2','',222,24,'2','1','Instagram Reel Comments [RANDOM] [MALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]','1 hour 44 minutes',62.5,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Comments [RANDOM] [MALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"1 hour 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(3837,1,3837,'2','',222,37,'2','1','Instagram Reel Comments [CUSTOM] [MALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]','6 hours 49 minutes',75,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Comments [CUSTOM] [MALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"6 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(3838,1,3838,'2','',222,25,'2','1','Instagram Reel Comments [RANDOM] [FEMALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]','7 hours 11 minutes',62.5,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Comments [RANDOM] [FEMALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"7 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(3839,1,3839,'2','',222,26,'2','1','Instagram Reel Comments [RANDOM] [INDIAN] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]','10 hours 36 minutes',62.5,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Comments [RANDOM] [INDIAN] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"10 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(3840,1,3840,'2','',222,38,'2','1','Instagram Reel Comments [CUSTOM] [INDIAN] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]','8 hours 45 minutes',75,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Comments [CUSTOM] [INDIAN] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"8 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(3841,1,3841,'2','',222,39,'2','1','Instagram Reel Comments [CUSTOM] [FEMALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]','9 hours 6 minutes',75,0,0,10,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Comments [CUSTOM] [FEMALE] [Refill: No] [Max: 200] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"9 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(3853,1,3853,'2','',238,46,'2','1','Instagram Auto Likes [MIX] [NO REFILL] [Max: 150K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 💧🔥','13 minutes',0.2375,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [MIX] [NO REFILL] [Max: 150K] [Start Time: 0-1 Hour] [Speed: 5K/Day] 💧🔥\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(3855,1,3855,'2','',230,21,'2','1','Instagram Impressions + Reach + Profile Visits [Max: 10K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','9 minutes',0.225,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions + Reach + Profile Visits [Max: 10K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(3858,1,3858,'2','',227,17,'2','1','🇫🇷Instagram Followers [FRANCE] [NON DROP] [Max: 200] [Start Time: 12 Hours] [Speed: 50/Day]','13 hours 23 minutes',390,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷Instagram Followers [FRANCE] [NON DROP] [Max: 200] [Start Time: 12 Hours] [Speed: 50/Day]\"}','{\"en\": \"13 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(3859,1,3859,'2','',227,18,'2','1','🇺🇸🇬🇧Instagram Followers [USA/UK] [NON DROP] [Max:250] [Start Time: 12 Hours] [Speed: 50/Day]','5 hours 15 minutes',390,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧Instagram Followers [USA/UK] [NON DROP] [Max:250] [Start Time: 12 Hours] [Speed: 50/Day]\"}','{\"en\": \"5 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(3860,1,3860,'2','',227,19,'2','1','🇩🇪Instagram Followers [GERMANY] [NON DROP] [Max: 700] [Start Time: 12 Hours] [Speed: 50/Day]','6 hours 39 minutes',390,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪Instagram Followers [GERMANY] [NON DROP] [Max: 700] [Start Time: 12 Hours] [Speed: 50/Day]\"}','{\"en\": \"6 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(3861,1,3861,'2','',227,20,'2','1','🇸🇪Instagram Followers [SWEDEN] [NON DROP] [Max: 100] [Start Time: 12 Hours] [Speed: 50/Day]','5 hours 4 minutes',375,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪Instagram Followers [SWEDEN] [NON DROP] [Max: 100] [Start Time: 12 Hours] [Speed: 50/Day]\"}','{\"en\": \"5 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(3862,1,3862,'2','',207,42,'2','1','Instagram Followers [LEBANON] [Refill: No] [Max: 500] [Start Time: 12 Hour] [Speed: 100/Day]','Instagram Followers [LEBANON] [Refill: No] [Max: 500] [Start Time: 12 Hour] [Speed: 100/Day]',75,0,0,25,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LEBANON] [Refill: No] [Max: 500] [Start Time: 12 Hour] [Speed: 100/Day]\"}','{\"en\": \"Instagram Followers [LEBANON] [Refill: No] [Max: 500] [Start Time: 12 Hour] [Speed: 100/Day]\"}',1,1,0,NULL,NULL,0,0),
(3865,1,3865,'2','',216,83,'2','1','Instagram Followers [Max 500K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 365D] [Speed: Up to 500K/D] ♻️💧⛔','110 hours 28 minutes',4.6313,0,0,20,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 500K] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: 365D] [Speed: Up to 500K/D] ♻️💧⛔\"}','{\"en\": \"110 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(3866,1,3866,'2','',211,9,'2','1','Instagram Likes [Refill: No] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: 100K/D]💧⛔️','18 minutes',0.3625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: 100K/D]💧⛔️\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(3867,1,3867,'2','',237,1,'2','1','Instagram Followers [Refill: 7 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 7 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.25,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3868,1,3868,'2','',237,2,'2','1','Instagram Followers [Refill: 7 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 7 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.25,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3869,1,3869,'2','',237,4,'2','1','Instagram Followers [Refill: 7 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 7 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.25,0,0,10,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3870,1,3870,'2','',237,7,'2','1','Instagram Followers [Refill: 7 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 7 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.25,0,0,10,0,40000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3871,1,3871,'2','',237,10,'2','1','Instagram Followers [Refill: 7 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 7 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.25,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 7 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3872,1,3872,'2','',237,3,'2','1','Instagram Followers [Refill: 15 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 15 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.3125,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3873,1,3873,'2','',237,5,'2','1','Instagram Followers [Refill: 15 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 15 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.3125,0,0,20,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3874,1,3874,'2','',237,8,'2','1','Instagram Followers [Refill: 15 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 15 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.3125,0,0,20,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3875,1,3875,'2','',237,11,'2','1','Instagram Followers [Refill: 15 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 15 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.3125,0,0,20,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3876,1,3876,'2','',237,13,'2','1','Instagram Followers [Refill: 15 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 15 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.3125,0,0,20,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 15 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3877,1,3877,'2','',237,6,'2','1','Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.625,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3878,1,3878,'2','',237,9,'2','1','Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.625,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3879,1,3879,'2','',237,12,'2','1','Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3880,1,3880,'2','',237,14,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.625,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3881,1,3881,'2','',237,15,'2','1','Instagram Followers [Refill: 30 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️','Instagram Followers [Refill: 30 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️',4.625,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour] ♻️\"}',1,1,0,NULL,NULL,0,0),
(3892,1,3892,'2','',218,37,'2','1','Instagram Followers [English Names - HQ] [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','29 hours 55 minutes',6.1475,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [English Names - HQ] [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"29 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(3893,1,3893,'2','',217,109,'2','1','Instagram Followers [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]','2 hours 19 minutes',2.1082,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"2 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(3894,1,3894,'2','',217,36,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1 Hrs] [Refill: No] [Speed: Up to 0K/D] 💧⛔','4 hours 8 minutes',1.05,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1 Hrs] [Refill: No] [Speed: Up to 0K/D] 💧⛔\"}','{\"en\": \"4 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(3895,1,3895,'2','',217,114,'2','1','Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day]','6 hours 37 minutes',2.0031,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"6 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(3896,1,3896,'2','',217,116,'2','1','Instagram Followers [Refill: No] [Max: 20K] [Start Time: 1 Hour] [Speed: 5K/Day]','2 hours 50 minutes',2.0442,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 20K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"2 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(3909,1,3909,'2','',224,43,'2','1','🇮🇳 Instagram Comments [INDIA] [RANDOM] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]','🇮🇳 Instagram Comments [INDIA] [RANDOM] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]',8.125,0,0,1,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Comments [INDIA] [RANDOM] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"🇮🇳 Instagram Comments [INDIA] [RANDOM] [Max: 500] [Start Time: 1 Hour] [Speed: 500/Day]\"}',1,1,0,NULL,NULL,0,0),
(3910,1,3910,'2','',222,15,'2','1','Instagram Reel Impressions + Profile Visits + Reach [Max: 100M] [Start Time: 0-1 Hour] [Speed: INSTANT]','2 minutes',0.22,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Impressions + Profile Visits + Reach [Max: 100M] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(4107,1,4107,'2','',236,2,'2','1','Instagram Likes [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Likes [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]',0.1,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4108,1,4108,'2','',236,3,'2','1','Instagram Likes [With PP & Posts] [Refill: No] [Max: 10K] [Start Time 1 Hour] [Speed: 500/Hour]','Instagram Likes [With PP & Posts] [Refill: No] [Max: 10K] [Start Time 1 Hour] [Speed: 500/Hour]',0.1375,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 10K] [Start Time 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 10K] [Start Time 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4109,1,4109,'2','',236,4,'2','1','Instagram Likes [With PP & Posts] [Refill: No] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Likes [With PP & Posts] [Refill: No] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour]',0.1625,0,0,50,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 30K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4110,1,4110,'2','',236,5,'2','1','Instagram Likes [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Likes [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]',0.175,0,0,50,0,400000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4111,1,4111,'2','',236,7,'2','1','Instagram Likes [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Likes [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]',0.1375,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Likes [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4112,1,4112,'2','',236,6,'2','1','Instagram Followers [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Followers [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]',3.9375,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4113,1,4113,'2','',236,8,'2','1','Instagram Followers [With PP & Posts] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Followers [With PP & Posts] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour]',3.9375,0,0,50,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4114,1,4114,'2','',236,9,'2','1','Instagram Followers [With PP & Posts] [Refill: No] [Max: 30k] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Followers [With PP & Posts] [Refill: No] [Max: 30k] [Start Time: 1 Hour] [Speed: 500/Hour]',3.9375,0,0,50,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 30k] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 30k] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4115,1,4115,'2','',236,10,'2','1','Instagram Followers [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Followers [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]',3.9375,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4116,1,4116,'2','',236,11,'2','1','Instagram Followers [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]','Instagram Followers [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]',4,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}','{\"en\": \"Instagram Followers [With PP & Posts] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 500/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4121,1,4121,'2','',207,39,'2','1','Instagram Followers FEMALE TOP ACCOUNTS [PRICE IS FOR 50 FOLLOWERS] [Max: 50] [Start Time: 0-9 Hours] [Speed: 50/Day]','9 hours 24 minutes',5.04,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers FEMALE TOP ACCOUNTS [PRICE IS FOR 50 FOLLOWERS] [Max: 50] [Start Time: 0-9 Hours] [Speed: 50/Day]\"}','{\"en\": \"9 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(4122,1,4122,'2','',225,48,'2','1','Instagram Comments [from 10K+ Followers accounts] [Custom 5 Comments] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','17 hours 5 minutes',600,0,0,1,0,40,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [from 10K+ Followers accounts] [Custom 5 Comments] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"17 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(4123,1,4123,'2','',225,49,'2','1','Instagram Comments [from 10K+ Followers accounts] [Custom 10 Comments] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','10 hours 34 minutes',600,0,0,1,0,40,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [from 10K+ Followers accounts] [Custom 10 Comments] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"10 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(4127,1,4127,'2','',211,80,'2','1','Instagram Likes [EMERGENCY] [NON DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 🔥🔥🔥','18 minutes',1.15,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EMERGENCY] [NON DROP] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 🔥🔥🔥\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(4128,1,4128,'2','',211,83,'2','1','Instagram Likes [EMERGENCY] [Max: 10K] [Start Time: 0-1 Hour] [Speed: FAST] 🔥🔥🔥','36 hours 28 minutes',0.7695,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EMERGENCY] [Max: 10K] [Start Time: 0-1 Hour] [Speed: FAST] 🔥🔥🔥\"}','{\"en\": \"36 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(4162,1,4162,'2','',220,41,'2','1','Instagram Views [WORKS ON REEL AND IGTV] [Max: 10M] [Start Time: 0-1 Hour] [Speed: SLOW]','7 minutes',1.197,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [WORKS ON REEL AND IGTV] [Max: 10M] [Start Time: 0-1 Hour] [Speed: SLOW]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(4163,1,4163,'2','',207,38,'2','1','🇩🇪 Instagram Followers [GERMANY] [Refill: No] [Max: 20K] [Start Time: 48 Hours] [Speed: 50/Day]','🇩🇪 Instagram Followers [GERMANY] [Refill: No] [Max: 20K] [Start Time: 48 Hours] [Speed: 50/Day]',128.7,0,0,10,0,4000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Followers [GERMANY] [Refill: No] [Max: 20K] [Start Time: 48 Hours] [Speed: 50/Day]\"}','{\"en\": \"🇩🇪 Instagram Followers [GERMANY] [Refill: No] [Max: 20K] [Start Time: 48 Hours] [Speed: 50/Day]\"}',1,1,0,NULL,NULL,0,0),
(4164,1,4164,'2','',207,53,'2','1','🇩🇪 Instagram Likes [GERMANY] [Max: 200] [Start Time: 2 Hours] [Speed: 100/Day]','🇩🇪 Instagram Likes [GERMANY] [Max: 200] [Start Time: 2 Hours] [Speed: 100/Day]',62.4,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Likes [GERMANY] [Max: 200] [Start Time: 2 Hours] [Speed: 100/Day]\"}','{\"en\": \"🇩🇪 Instagram Likes [GERMANY] [Max: 200] [Start Time: 2 Hours] [Speed: 100/Day]\"}',1,1,0,NULL,NULL,0,0),
(4167,1,4167,'2','',224,31,'2','1','Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 5/Hour]','9 hours 47 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 5/Hour]\"}','{\"en\": \"9 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(4168,1,4168,'2','',224,32,'2','1','Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 10/Hour]','3 hours 40 minutes',3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}','{\"en\": \"3 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(4169,1,4169,'2','',224,36,'2','1','🇸🇦Instagram Power Comments [10K+ Followers] [Random ARABIC 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 5/Hour]','3 hours 8 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦Instagram Power Comments [10K+ Followers] [Random ARABIC 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 5/Hour]\"}','{\"en\": \"3 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(4170,1,4170,'2','',224,37,'2','1','🇸🇦Instagram Power Comments [10K+ Followers] [Random ARABIC 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 10/Hour]','🇸🇦Instagram Power Comments [10K+ Followers] [Random ARABIC 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 10/Hour]',3.3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦Instagram Power Comments [10K+ Followers] [Random ARABIC 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}','{\"en\": \"🇸🇦Instagram Power Comments [10K+ Followers] [Random ARABIC 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}',1,1,0,NULL,NULL,0,0),
(4172,1,4172,'2','',212,45,'2','1','Instagram Likes [Refill: No] [Max: 150K] [Start Time: 1 Hour] [Speed: 3K/Day]','9 minutes',0.32,0,0,10,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 150K] [Start Time: 1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(4173,1,4173,'2','',211,24,'2','1','Instagram Likes [Refill: 30] [Max: 30K] [Start Time: 0 - 1 Hr] [Speed: 30K/Day]','41 hours 4 minutes',0.1413,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30] [Max: 30K] [Start Time: 0 - 1 Hr] [Speed: 30K/Day]\"}','{\"en\": \"41 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(4176,1,4176,'2','',207,28,'2','1','🇺🇸🇪🇺 Instagram Likes USA / EUROPE [EXCLUSIVE - NON DROP] [Max: 15K] [Refill: 90D]','1 hour 37 minutes',6.5,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇪🇺 Instagram Likes USA / EUROPE [EXCLUSIVE - NON DROP] [Max: 15K] [Refill: 90D]\"}','{\"en\": \"1 hour 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(4180,1,4180,'2','',227,22,'2','1','🇫🇷Instagram Likes [FRANCE] [NON DROP] [Max: 300] [Start Time: 1 Hour] [Speed: 50/Day]','9 minutes',65,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷Instagram Likes [FRANCE] [NON DROP] [Max: 300] [Start Time: 1 Hour] [Speed: 50/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(4181,1,4181,'2','',227,23,'2','1','🇺🇸🇬🇧Instagram Likes [USA/UK] [NON DROP] [Max: 500] [Start Time: 1 Hour] [Speed: 50/Day]','2 hours 54 minutes',65,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧Instagram Likes [USA/UK] [NON DROP] [Max: 500] [Start Time: 1 Hour] [Speed: 50/Day]\"}','{\"en\": \"2 hours 54 minutes\"}',1,1,0,NULL,NULL,0,0),
(4182,1,4182,'2','',227,24,'2','1','🇩🇪Instagram Likes [GERMANY] [NON DROP] [Max: 700] [Start Time: 1 Hour] [Speed: 50/Day]','1 hour 7 minutes',65,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪Instagram Likes [GERMANY] [NON DROP] [Max: 700] [Start Time: 1 Hour] [Speed: 50/Day]\"}','{\"en\": \"1 hour 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(4183,1,4183,'2','',227,25,'2','1','🇸🇪Instagram Likes [SWEDEN] [NON DROP] [Max: 100] [Start Time: 1 Hour] [Speed: 50/Day]','2 hours 24 minutes',62.5,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪Instagram Likes [SWEDEN] [NON DROP] [Max: 100] [Start Time: 1 Hour] [Speed: 50/Day]\"}','{\"en\": \"2 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(4206,1,4206,'2','',224,85,'2','1','🇳🇬🇬🇭Instagram Custom Comments VOTES [NIGERIA & GHANA] [Max: 5k] [Start Time: 1 Hour] [Speed: 1k/Day]','185 hours 49 minutes',31.25,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇬🇬🇭Instagram Custom Comments VOTES [NIGERIA & GHANA] [Max: 5k] [Start Time: 1 Hour] [Speed: 1k/Day]\"}','{\"en\": \"185 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(4207,1,4207,'2','',213,38,'2','1','🇳🇬Instagram Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]','🇳🇬Instagram Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]',25,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇬Instagram Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"🇳🇬Instagram Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]\"}',1,1,0,NULL,NULL,0,0),
(4213,1,4213,'2','',218,45,'2','1','🇳🇬Instagram Followers [NIGERIA] [NON DROP] [Max: 2K] [Start Time: 2 Hours] [Speed: 100/Day] ♻️','204 hours 23 minutes',31.25,0,0,200,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇬Instagram Followers [NIGERIA] [NON DROP] [Max: 2K] [Start Time: 2 Hours] [Speed: 100/Day] ♻️\"}','{\"en\": \"204 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(4232,1,4232,'2','',207,44,'2','1','Instagram Likes + Impressions + Reach [NON DROP] [English PUBLIC with Stories Accounts] [Max: 7K] [Start Time: 0-1 Hour] [Speed: FAST] 💧🔥🔥🔥','14 minutes',2.4,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions + Reach [NON DROP] [English PUBLIC with Stories Accounts] [Max: 7K] [Start Time: 0-1 Hour] [Speed: FAST] 💧🔥🔥🔥\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(4234,1,4234,'2','',212,47,'2','1','Instagram Likes [NO DROP] [Auto-Refill: 7 Days] [Max: 20K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 🔥💧♻️⛔️','48 minutes',0.264,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [NO DROP] [Auto-Refill: 7 Days] [Max: 20K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 🔥💧♻️⛔️\"}','{\"en\": \"48 minutes\"}',1,1,0,NULL,NULL,0,0),
(4235,1,4235,'2','',216,126,'2','1','Instagram Followers [HQ] [Refill: 120 Days] [Max: 150K] [Start Time: 1 Hour] [Speed: 2.5-5K/Day] ♻️🔥🔥🔥','10 hours 5 minutes',4.3938,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Refill: 120 Days] [Max: 150K] [Start Time: 1 Hour] [Speed: 2.5-5K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"10 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(4236,1,4236,'2','',211,84,'2','1','Instagram Likes [Max: 20K] [Start Time: 0-1 Hour] [Speed: FAST] 🔥🔥🔥','1 hour 59 minutes',1.3125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 20K] [Start Time: 0-1 Hour] [Speed: FAST] 🔥🔥🔥\"}','{\"en\": \"1 hour 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(4238,1,4238,'2','',207,45,'2','1','Instagram Likes [ADS] [Refill: No] [Max: 50K] [Start time: 1 Hour] [Speed: 5K/Day]','1 hour 52 minutes',2.375,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [ADS] [Refill: No] [Max: 50K] [Start time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"1 hour 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(4239,1,4239,'2','',221,2,'2','1','IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT] ⛔💧','16 minutes',0.0063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT] ⛔💧\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(4257,1,4257,'2','',225,15,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','56 hours 10 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"56 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(4258,1,4258,'2','',225,36,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','68 hours 59 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"68 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(4261,1,4261,'2','',238,73,'2','1','Instagram Auto Likes [ADS] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day]','Instagram Auto Likes [ADS] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day]',2.375,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [ADS] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"Instagram Auto Likes [ADS] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}',1,1,0,NULL,NULL,0,0),
(4278,1,4278,'2','',216,80,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 365D] [Start Time: 0 - 1 Hour] [Speed: 25K/Day] ♻️💧⛔','36 hours 40 minutes',4.3125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 365D] [Start Time: 0 - 1 Hour] [Speed: 25K/Day] ♻️💧⛔\"}','{\"en\": \"36 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(4289,1,4289,'2','',211,23,'2','1','Instagram Likes [HQ] [FEW DROPS] [Refill: 30D] [Max: 100K] [Speed: 10K/D]💧⛔','2 hours 11 minutes',0.1238,0,0,30,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [FEW DROPS] [Refill: 30D] [Max: 100K] [Speed: 10K/D]💧⛔\"}','{\"en\": \"2 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(4301,1,4301,'2','',211,93,'2','1','Instagram Likes [REAL] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Hour]','30 minutes',3.36,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [REAL] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 2K/Hour]\"}','{\"en\": \"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(4302,1,4302,'2','',216,128,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50k] [Start time: 1 Hour] [Speed: 5K/Day] ♻️🔥','3 hours 39 minutes',2.5,0,0,100,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50k] [Start time: 1 Hour] [Speed: 5K/Day] ♻️🔥\"}','{\"en\": \"3 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(4306,1,4306,'2','',218,46,'2','1','Instagram Followers [EAST AFRICA] [Refill: No Drop] [Max: 1k] [Start Time: 4 Hours] [Speed: 1K/Day]','Instagram Followers [EAST AFRICA] [Refill: No Drop] [Max: 1k] [Start Time: 4 Hours] [Speed: 1K/Day]',18.75,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [EAST AFRICA] [Refill: No Drop] [Max: 1k] [Start Time: 4 Hours] [Speed: 1K/Day]\"}','{\"en\": \"Instagram Followers [EAST AFRICA] [Refill: No Drop] [Max: 1k] [Start Time: 4 Hours] [Speed: 1K/Day]\"}',1,1,0,NULL,NULL,0,0),
(4307,1,4307,'2','',218,47,'2','1','Instagram Followers [WEST AFRICA] [Refill: No Drop] [Max: 1K] [Start Time: 4 Hours] [Speed: 1K/Day]','Instagram Followers [WEST AFRICA] [Refill: No Drop] [Max: 1K] [Start Time: 4 Hours] [Speed: 1K/Day]',18.75,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WEST AFRICA] [Refill: No Drop] [Max: 1K] [Start Time: 4 Hours] [Speed: 1K/Day]\"}','{\"en\": \"Instagram Followers [WEST AFRICA] [Refill: No Drop] [Max: 1K] [Start Time: 4 Hours] [Speed: 1K/Day]\"}',1,1,0,NULL,NULL,0,0),
(4317,1,4317,'2','',222,27,'2','1','INSTAGRAM REEL COMMENTS [RANDOM] [HISPANIC] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','4 hours 51 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"INSTAGRAM REEL COMMENTS [RANDOM] [HISPANIC] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"4 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(4318,1,4318,'2','',222,40,'2','1','🇹🇷INSTAGRAM REEL COMMENTS [CUSTOM] [TURKISH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','3 hours 14 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇹🇷INSTAGRAM REEL COMMENTS [CUSTOM] [TURKISH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"3 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(4319,1,4319,'2','',222,41,'2','1','INSTAGRAM REEL COMMENTS [CUSTOM] [HISPANIC] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','10 hours 23 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"INSTAGRAM REEL COMMENTS [CUSTOM] [HISPANIC] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"10 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(4320,1,4320,'2','',222,28,'2','1','🇹🇷INSTAGRAM REEL COMMENTS [RANDOM] [TURKISH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','6 hours 34 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇹🇷INSTAGRAM REEL COMMENTS [RANDOM] [TURKISH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"6 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(4321,1,4321,'2','',222,29,'2','1','🇫🇷INSTAGRAM REEL COMMENTS [RANDOM] [FRENCH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','7 hours 40 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷INSTAGRAM REEL COMMENTS [RANDOM] [FRENCH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"7 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(4322,1,4322,'2','',222,42,'2','1','🇯🇵🇨🇳INSTAGRAM REEL COMMENTS [CUSTOM] [JAPAN CHINESE MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','8 hours 9 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇯🇵🇨🇳INSTAGRAM REEL COMMENTS [CUSTOM] [JAPAN CHINESE MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"8 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(4323,1,4323,'2','',222,43,'2','1','🇫🇷INSTAGRAM REEL COMMENTS [CUSTOM] [FRENCH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','4 hours 22 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷INSTAGRAM REEL COMMENTS [CUSTOM] [FRENCH] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"4 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(4324,1,4324,'2','',222,30,'2','1','🇯🇵🇨🇳INSTAGRAM REEL COMMENTS [RANDOM ][JAPAN CHINESE MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','15 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇯🇵🇨🇳INSTAGRAM REEL COMMENTS [RANDOM ][JAPAN CHINESE MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(4325,1,4325,'2','',222,31,'2','1','🇩🇪INSTAGRAM REEL COMMENTS [RANDOM] [GERMANY] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','4 hours 1 minute',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪INSTAGRAM REEL COMMENTS [RANDOM] [GERMANY] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"4 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(4326,1,4326,'2','',222,44,'2','1','🇩🇪INSTAGRAM REEL COMMENTS [CUSTOM] [GERMANY] [HQ] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','2 hours 11 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪INSTAGRAM REEL COMMENTS [CUSTOM] [GERMANY] [HQ] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"2 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(4327,1,4327,'2','',222,45,'2','1','🇹🇭INSTAGRAM REEL COMMENTS [CUSTOM] [KOREAN THAILAND MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','3 hours 15 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇹🇭INSTAGRAM REEL COMMENTS [CUSTOM] [KOREAN THAILAND MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"3 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(4328,1,4328,'2','',222,32,'2','1','🇧🇷INSTAGRAM REEL COMMENTS [RANDOM] [BRAZIL FEMALE] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','7 hours 28 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷INSTAGRAM REEL COMMENTS [RANDOM] [BRAZIL FEMALE] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"7 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(4329,1,4329,'2','',222,33,'2','1','🇹🇭INSTAGRAM REEL COMMENTS [RANDOM] [KOREAN THAILAND MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','🇹🇭INSTAGRAM REEL COMMENTS [RANDOM] [KOREAN THAILAND MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇹🇭INSTAGRAM REEL COMMENTS [RANDOM] [KOREAN THAILAND MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"🇹🇭INSTAGRAM REEL COMMENTS [RANDOM] [KOREAN THAILAND MIX] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(4330,1,4330,'2','',222,46,'2','1','🇧🇷INSTAGRAM REEL COMMENTS [CUSTOM] [BRAZIL FEMALE] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','5 hours 13 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷INSTAGRAM REEL COMMENTS [CUSTOM] [BRAZIL FEMALE] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"5 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(4331,1,4331,'2','',222,34,'2','1','INSTAGRAM REEL COMMENTS [RANDOM] [ARAB] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','2 hours 28 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"INSTAGRAM REEL COMMENTS [RANDOM] [ARAB] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"2 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(4332,1,4332,'2','',222,47,'2','1','INSTAGRAM REEL COMMENTS [CUSTOM] [ARAB] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','2 hours 32 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"INSTAGRAM REEL COMMENTS [CUSTOM] [ARAB] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"2 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(4333,1,4333,'2','',222,35,'2','1','🇷🇺INSTAGRAM REEL COMMENTS [RANDOM] [RUSSIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','31 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺INSTAGRAM REEL COMMENTS [RANDOM] [RUSSIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"31 minutes\"}',1,1,0,NULL,NULL,0,0),
(4334,1,4334,'2','',222,48,'2','1','🇷🇺INSTAGRAM REEL COMMENTS [CUSTOM] [RUSSIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','1 hour 43 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇷🇺INSTAGRAM REEL COMMENTS [CUSTOM] [RUSSIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"1 hour 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(4335,1,4335,'2','',222,36,'2','1','🇮🇹INSTAGRAM REEL COMMENTS [RANDOM] [ITALIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','22 minutes',62.5,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹INSTAGRAM REEL COMMENTS [RANDOM] [ITALIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"22 minutes\"}',1,1,0,NULL,NULL,0,0),
(4336,1,4336,'2','',222,49,'2','1','🇮🇹INSTAGRAM REEL COMMENTS [CUSTOM] [ITALIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]','6 hours 10 minutes',75,0,0,10,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹INSTAGRAM REEL COMMENTS [CUSTOM] [ITALIAN] [HQ] [Refill: No] [Max: 100] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"6 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(4337,1,4337,'2','',230,16,'2','1','Instagram Impressions + Reach [Max: 250K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','14 minutes',0.075,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions + Reach [Max: 250K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(4340,1,4340,'2','',217,58,'2','1','Instagram Followers [HIGH DROP] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 1K/Day]','2 hours 31 minutes',0.2434,0,0,10,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HIGH DROP] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"2 hours 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(4341,1,4341,'2','',217,107,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 1K/Day]','1 hour 22 minutes',2.5,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"1 hour 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(4342,1,4342,'2','',212,9,'2','1','Instagram Likes [Refill: No] [Max: 500K] [Start Time: 0-1 Hr] [Speed: 10K/Day] ⛔ 💧','2 hours 48 minutes',0.1114,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 500K] [Start Time: 0-1 Hr] [Speed: 10K/Day] ⛔ 💧\"}','{\"en\": \"2 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(4343,1,4343,'2','',211,4,'2','1','Instagram Likes [Refill: No] [Max: 5M] [Start Time: 0 - 1 Hr] [Speed: 100K/D] ⛔💧','4 minutes',0.275,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 5M] [Start Time: 0 - 1 Hr] [Speed: 100K/D] ⛔💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(4349,1,4349,'2','',220,31,'2','1','Instagram Views [Max: 2M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧','8 minutes',0.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 2M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(4356,1,4356,'2','',211,2,'2','1','Instagram Likes [Refill: 365D] [Max: 2K] [Start Time: 0 - 1 Hr] [Speed: Up to 10K/D] 💧','4 minutes',0.2125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 365D] [Max: 2K] [Start Time: 0 - 1 Hr] [Speed: Up to 10K/D] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(4358,1,4358,'2','',222,8,'2','1','Instagram Views [ALL LINKS] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: 500K/D] 💧','4 minutes',0.2063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL LINKS] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: 500K/D] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(4371,1,4371,'2','',231,11,'2','1','Instagram Saves [Max: 50K] [Start Time: 1 Hour] [Speed: 50K/Day] ⛔️💧','11 hours 21 minutes',0.1125,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 50K] [Start Time: 1 Hour] [Speed: 50K/Day] ⛔️💧\"}','{\"en\": \"11 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(4372,1,4372,'2','',232,6,'2','1','Instagram Reach + Impression [Max: 100K] [Start Time: 1 Hour] [Speed: 100K/Day] ⛔️💧','3 minutes',0.0813,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impression [Max: 100K] [Start Time: 1 Hour] [Speed: 100K/Day] ⛔️💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(4394,1,4394,'2','',211,60,'2','1','Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 20K/Hour] 🔥⚡⚡⚡⛔','39 minutes',0.5,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 20K/Hour] 🔥⚡⚡⚡⛔\"}','{\"en\": \"39 minutes\"}',1,1,0,NULL,NULL,0,0),
(4401,1,4401,'2','',217,62,'2','1','Instagram Followers [HQ] [Max 10K] [WORKING] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 10K/D] 💧','10 hours 20 minutes',1.1,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Max 10K] [WORKING] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 10K/D] 💧\"}','{\"en\": \"10 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(4409,1,4409,'2','',235,8,'2','1','Instagram Profile Visits [Max: 5M] [Start Time: 1 Hour] [Speed: 1M/Day]💧⛔','2 minutes',0.0813,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Visits [Max: 5M] [Start Time: 1 Hour] [Speed: 1M/Day]💧⛔\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(4410,1,4410,'2','',230,19,'2','1','Instagram Impressions + Reach + Profile Visits [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','3 minutes',0.127,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions + Reach + Profile Visits [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(4413,1,4413,'2','',217,120,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day]','9 hours 46 minutes',2.1852,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"9 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(4414,1,4414,'2','',217,119,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 5K/Day]','9 hours 56 minutes',2.1147,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 100K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"9 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(4415,1,4415,'2','',217,111,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]','9 hours 55 minutes',1.962,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"9 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(4416,1,4416,'2','',217,115,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day]','18 minutes',1.35,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(4424,1,4424,'2','',207,62,'2','1','Instagram Package [FEMALE] [400-500 likes] [100 Comments] [100 Comment Like] [50 Comment Reply] [100 Story View] [10 Post Share]','9 hours 48 minutes',1.875,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Package [FEMALE] [400-500 likes] [100 Comments] [100 Comment Like] [50 Comment Reply] [100 Story View] [10 Post Share]\"}','{\"en\": \"9 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(4426,1,4426,'2','',217,72,'2','1','Instagram Followers [Refill: No] [Max: 5K] [Start Time: 6 Hours] [Speed: 2K/Day]','4 hours 52 minutes',2.4375,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 5K] [Start Time: 6 Hours] [Speed: 2K/Day]\"}','{\"en\": \"4 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(4428,1,4428,'2','',216,25,'2','1','Instagram Followers [HIGH DROP] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 25K/D] ♻️💧⛔','30 minutes',1.5,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HIGH DROP] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 25K/D] ♻️💧⛔\"}','{\"en\": \"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(4429,1,4429,'2','',212,48,'2','1','Instagram Likes [Refill: 30 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 20K/Day] ♻️💧🔥','22 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30 Days] [Max: 100K] [Start Time: 1 Hour] [Speed: 20K/Day] ♻️💧🔥\"}','{\"en\": \"22 minutes\"}',1,1,0,NULL,NULL,0,0),
(4434,1,4434,'2','',231,5,'2','1','Instagram Save [Max: 150K] [Start Time: 1 Hour] [Speed: 150K/Day]','8 minutes',0.1224,0,0,1,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Save [Max: 150K] [Start Time: 1 Hour] [Speed: 150K/Day]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(4435,1,4435,'2','',229,6,'2','1','Instagram Story Views [Max: 4K] [Start Time: 1 Hour] [Speed: 4K/Day]','4 hours 5 minutes',0.0168,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 4K] [Start Time: 1 Hour] [Speed: 4K/Day]\"}','{\"en\": \"4 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(4436,1,4436,'2','',217,128,'2','1','Instagram Followers [Refill: No] [Max: 1K] [Start Time: 1 Hour] [Speed: 1K/Day]','1 hour 47 minutes',5.8115,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1K] [Start Time: 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"1 hour 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(4437,1,4437,'2','',217,130,'2','1','Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]','Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]',8.5443,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]\"}',1,1,0,NULL,NULL,0,0),
(4438,1,4438,'2','',236,1,'2','1','Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]','51 minutes',3.2849,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"51 minutes\"}',1,1,0,NULL,NULL,0,0),
(4439,1,4439,'2','',217,122,'2','1','Instagram Followers [Refill: No] [Max: 23K] [Start Time: 1 Hour] [Speed: 5K/Day]','4 hours 27 minutes',2.4084,0,0,10,0,23000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 23K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"4 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(4442,1,4442,'2','',217,105,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]','3 hours 20 minutes',2.4,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 5K] [Start Time: 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"3 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(4443,1,4443,'2','',217,86,'2','1','Instagram Followers [Max 20K] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 20K/D] 💧⛔','34 hours 35 minutes',1.9375,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 20K] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 20K/D] 💧⛔\"}','{\"en\": \"34 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(4445,1,4445,'2','',217,60,'2','1','Instagram Followers [Refill: No] [Max: 5K] [Start Time: 1 Hr] [Speed: 5K/D]','107 hours 24 minutes',3.125,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 5K] [Start Time: 1 Hr] [Speed: 5K/D]\"}','{\"en\": \"107 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(4446,1,4446,'2','',217,10,'2','1','Instagram Followers [Max 5M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 500K/D] 💧⛔','12 hours 40 minutes',1.625,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 5M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 500K/D] 💧⛔\"}','{\"en\": \"12 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(4448,1,4448,'2','',216,114,'2','1','Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 15K/Day] ♻️🔥🔥🔥','5 hours 6 minutes',3.649,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 30K] [Start Time: 1 Hour] [Speed: 15K/Day] ♻️🔥🔥🔥\"}','{\"en\": \"5 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(4450,1,4450,'2','',216,142,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 3 Hours] [Speed: 3K/Day] 🔥♻️🛑','25 hours 10 minutes',9.375,0,0,25,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 3 Hours] [Speed: 3K/Day] 🔥♻️🛑\"}','{\"en\": \"25 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(5026,1,5026,'2','',204,1,'2','1','Threads Likes [Refill: 30D] [Max: 20K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day] 💧⛔','3 hours 14 minutes',3.75,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Likes [Refill: 30D] [Max: 20K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day] 💧⛔\"}','{\"en\": \"3 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(5560,1,5560,'2','',211,68,'2','1','Instagram Likes + Impressions [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day] ⚡','10 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day] ⚡\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(5563,1,5563,'2','',217,101,'2','1','Instagram Followers [Max 1M] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 100K/D] ⛔💧','10 hours 21 minutes',0.7425,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [WORKING AFTER UPDATE] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 100K/D] ⛔💧\"}','{\"en\": \"10 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(5566,1,5566,'2','',216,119,'2','1','Instagram Followers [Refill: 30 Days] [Max: 6K] [Start Time: 1 Hour] [Speed: 6K/Day] ♻️','28 hours 43 minutes',2.79,0,0,100,0,6000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 6K] [Start Time: 1 Hour] [Speed: 6K/Day] ♻️\"}','{\"en\": \"28 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(5567,1,5567,'2','',216,120,'2','1','Instagram Followers [Refill: 30 Days] [Max: 12K] [Start Time: 1 Hour] [Speed: 12K/Day] ♻️','89 hours 42 minutes',2.88,0,0,100,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 12K] [Start Time: 1 Hour] [Speed: 12K/Day] ♻️\"}','{\"en\": \"89 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(5626,1,5626,'2','',212,2,'2','1','Instagram Likes [Refill: No] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔','8 minutes',0.1375,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5628,1,5628,'2','',211,61,'2','1','Instagram Likes [Drops 5-7%] [Refill: 30D] [Max: 10K] [Start Time: 0-1 Hour [Speed: 1-2K/Hour]','8 minutes',0.2,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Drops 5-7%] [Refill: 30D] [Max: 10K] [Start Time: 0-1 Hour [Speed: 1-2K/Hour]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5629,1,5629,'2','',211,62,'2','1','Instagram Likes [Drops 5-7%] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 1-2K/Hour]','9 hours 16 minutes',0.081,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Drops 5-7%] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 1-2K/Hour]\"}','{\"en\": \"9 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(5630,1,5630,'2','',211,63,'2','1','Instagram Likes [Drops LOW] [Refill: AR30D] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 10K/D]♻️💧⛔','3 hours 30 minutes',0.5625,0,0,1,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Drops LOW] [Refill: AR30D] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 10K/D]♻️💧⛔\"}','{\"en\": \"3 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(5631,1,5631,'2','',211,65,'2','1','Instagram Likes [Refill: 30D - AUTO] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 10K/D] 💧⛔️♻️','20 hours 55 minutes',0.3,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D - AUTO] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 10K/D] 💧⛔️♻️\"}','{\"en\": \"20 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(5632,1,5632,'2','',216,133,'2','1','Instagram Followers [Drops 5-20%] [Auto-Refill: 30 Days] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day] ♻️','28 hours 23 minutes',2.9935,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Drops 5-20%] [Auto-Refill: 30 Days] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"28 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(5633,1,5633,'2','',216,137,'2','1','Instagram Followers [Drops 5-20%] [Auto-Refill: 30 Days] [Max: 20K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','40 hours 26 minutes',3.0965,0,0,20,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Drops 5-20%] [Auto-Refill: 30 Days] [Max: 20K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"40 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(5639,1,5639,'2','',239,17,'2','1','Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT]⛔️','Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT]⛔️',0.2088,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT]⛔️\"}','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT]⛔️\"}',1,1,0,NULL,NULL,0,0),
(5643,1,5643,'2','',220,5,'2','1','Instagram Views [ALL VIDEOS] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧','4 minutes',0.07,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL VIDEOS] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 1M/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5660,1,5660,'2','',238,44,'2','1','Instagram Auto Likes [HQ] [NON DROP] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 5K/Hour]','3 hours 58 minutes',0.7375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [HQ] [NON DROP] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 5K/Hour]\"}','{\"en\": \"3 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(5662,1,5662,'2','',216,50,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 5K/D] 💧⛔♻️','57 hours 32 minutes',4,0,0,50,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 5K/D] 💧⛔♻️\"}','{\"en\": \"57 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(5665,1,5665,'2','',210,1,'2','1','Promo Pack [8-12 Comments + 4-6 Followers + 20-25 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]','247 hours 26 minutes',6.858,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Promo Pack [8-12 Comments + 4-6 Followers + 20-25 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]\"}','{\"en\": \"247 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(5666,1,5666,'2','',210,2,'2','1','Starter Pack [15-20 Comments + 7-10 Followers + 35-45 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]','192 hours 37 minutes',9.525,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Starter Pack [15-20 Comments + 7-10 Followers + 35-45 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]\"}','{\"en\": \"192 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(5667,1,5667,'2','',210,3,'2','1','Micro Pack [30-35 Comments + 11-13 Followers + 55-65 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]','170 hours 46 minutes',17.4336,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Micro Pack [30-35 Comments + 11-13 Followers + 55-65 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]\"}','{\"en\": \"170 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(5668,1,5668,'2','',210,4,'2','1','Influencer Pack [45-52 Comments + 15-18 Followers + 80-90 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]','171 hours 9 minutes',24.825,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Influencer Pack [45-52 Comments + 15-18 Followers + 80-90 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]\"}','{\"en\": \"171 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(5669,1,5669,'2','',210,5,'2','1','Advanced Pack [65-72 Comments + 18-20 Followers + 120-130 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]','Advanced Pack [65-72 Comments + 18-20 Followers + 120-130 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]',33,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Advanced Pack [65-72 Comments + 18-20 Followers + 120-130 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]\"}','{\"en\": \"Advanced Pack [65-72 Comments + 18-20 Followers + 120-130 Post Likes] [Start Time: 2 Hours] [Speed: 24 Hours Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5670,1,5670,'2','',211,70,'2','1','Instagram Likes [Max: 10K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⚡⚡🔥','18 minutes',0.35,0,0,20,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 10K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⚡⚡🔥\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(5671,1,5671,'2','',238,50,'2','1','Instagram Auto Likes [Refill: No] [Max: 10K] [Start Time: 2 Hours] [Speed: 20K/Day] 🔥⛔','7 minutes',0.208,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 10K] [Start Time: 2 Hours] [Speed: 20K/Day] 🔥⛔\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(5691,1,5691,'2','',229,45,'2','1','Instagram Story Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day]','28 hours',0.12,0,0,200,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: 1M/Day]\"}','{\"en\": \"28 hours\"}',1,1,0,NULL,NULL,0,0),
(5692,1,5692,'2','',229,31,'2','1','Instagram Story Views + Impressions [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]','6 hours 1 minute',0.5,0,0,200,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Impressions [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"6 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(5712,1,5712,'2','',216,115,'2','1','Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','24 hours 15 minutes',2.8,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"24 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(5714,1,5714,'2','',207,48,'2','1','Instagram Likes + Impressions + Reach [NON DROP] [Max: 7K] [Start Time: 0-1 Hour] [Speed: FAST] 💧🔥🔥🔥','15 minutes',2.08,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions + Reach [NON DROP] [Max: 7K] [Start Time: 0-1 Hour] [Speed: FAST] 💧🔥🔥🔥\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(5715,1,5715,'2','',211,92,'2','1','Instagram Likes RAU™ [USA 🇺🇸] [Max: 1.5K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧','1 hour 46 minutes',2.325,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes RAU™ [USA 🇺🇸] [Max: 1.5K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧\"}','{\"en\": \"1 hour 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(5716,1,5716,'2','',238,4,'2','1','Instagram Auto Likes [80% FEMALE] [Refill: LIFETIME GUARANTEED] [Max: 25K] [Start Time: Instant] [Speed: 10K/Hour]','5 hours 4 minutes',0.585,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [80% FEMALE] [Refill: LIFETIME GUARANTEED] [Max: 25K] [Start Time: Instant] [Speed: 10K/Hour]\"}','{\"en\": \"5 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5717,1,5717,'2','',238,53,'2','1','Instagram Auto Likes [NON DROP] [Max: 8K] [Start Time: 0-1 Hour] [Speed: 8K/Day] 💧🔥🔥','12 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [NON DROP] [Max: 8K] [Start Time: 0-1 Hour] [Speed: 8K/Day] 💧🔥🔥\"}','{\"en\": \"12 minutes\"}',1,1,0,NULL,NULL,0,0),
(5718,1,5718,'2','',218,48,'2','1','🇸🇦Instagram Followers [ARAB - خليجي حقيقي متفاعلين] [Refill: No] [Max: 5K] [Start Time: Up to 48 Hours] [Speed: 400 - 800/Day] ⚡️💧⭐','311 hours 33 minutes',5,0,0,1000,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦Instagram Followers [ARAB - خليجي حقيقي متفاعلين] [Refill: No] [Max: 5K] [Start Time: Up to 48 Hours] [Speed: 400 - 800/Day] ⚡️💧⭐\"}','{\"en\": \"311 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(5719,1,5719,'2','',218,33,'2','1','🇸🇦Instagram Followers [ARAB - خليجي حقيقي متفاعلين] [Refill: No] [Max: 25K] [Start Time: Up to 48 Hours] [Speed: 500 - 1K/Day] ⚡️💧⭐','321 hours 5 minutes',6.5,0,0,1000,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦Instagram Followers [ARAB - خليجي حقيقي متفاعلين] [Refill: No] [Max: 25K] [Start Time: Up to 48 Hours] [Speed: 500 - 1K/Day] ⚡️💧⭐\"}','{\"en\": \"321 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(5731,1,5731,'2','',213,13,'2','1','🇮🇳 Instagram Likes [INDIA] [Refill: 30 Days] [Max: 100K] [Start Time: Instant] [Speed: 10K/Day]','3 minutes',1.75,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Likes [INDIA] [Refill: 30 Days] [Max: 100K] [Start Time: Instant] [Speed: 10K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(5732,1,5732,'2','',218,35,'2','1','🇮🇳 Instagram Followers [70% INDIA] [Refill: 30 Days] [Max: 2K] [Start Time: 1H] [Speed: 5K/Day] ♻️','39 hours 32 minutes',5,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [70% INDIA] [Refill: 30 Days] [Max: 2K] [Start Time: 1H] [Speed: 5K/Day] ♻️\"}','{\"en\": \"39 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(5733,1,5733,'2','',238,40,'2','1','Instagram Auto Likes [Refill: No] [Max: 3K/order 30k/link] [Start Time: 0-1 Hour]','20 minutes',0.348,0,0,25,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 3K/order 30k/link] [Start Time: 0-1 Hour]\"}','{\"en\": \"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(5770,1,5770,'2','',207,63,'2','1','INSTAGRAM PACKAGE HQ [MALE] [150-200 likes] [20 Comments] [20 Comment Like][10 Comment Reply]','6 hours 41 minutes',1.875,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"INSTAGRAM PACKAGE HQ [MALE] [150-200 likes] [20 Comments] [20 Comment Like][10 Comment Reply]\"}','{\"en\": \"6 hours 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(5781,1,5781,'2','',212,21,'2','1','Instagram Likes [Refill: No] [Max: 10K] [Start Time: 1H] [Speed: 10K/Day]','10 minutes',0.1802,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 10K] [Start Time: 1H] [Speed: 10K/Day]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(5820,1,5820,'2','',214,2,'2','1','Instagram Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5821,1,5821,'2','',214,3,'2','1','Instagram Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5822,1,5822,'2','',214,4,'2','1','Instagram Likes [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5823,1,5823,'2','',214,5,'2','1','Instagram Likes [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5824,1,5824,'2','',214,6,'2','1','Instagram Likes [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5825,1,5825,'2','',214,1,'2','1','Instagram Likes [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5826,1,5826,'2','',214,7,'2','1','Instagram Likes + Impressions [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes + Impressions [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.5,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes + Impressions [1 Like Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5827,1,5827,'2','',214,8,'2','1','Instagram Likes + Impressions [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes + Impressions [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.5,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes + Impressions [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5828,1,5828,'2','',214,9,'2','1','Instagram Likes + Impressions [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes + Impressions [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.5,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes + Impressions [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5829,1,5829,'2','',214,10,'2','1','Instagram Likes + Impressions [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes + Impressions [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.5,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes + Impressions [25 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5830,1,5830,'2','',214,11,'2','1','Instagram Likes + Impressions [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes + Impressions [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.5,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes + Impressions [50 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5831,1,5831,'2','',214,12,'2','1','Instagram Likes + Impressions [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Likes + Impressions [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.5,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Likes + Impressions [60 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(5864,1,5864,'2','',238,23,'2','1','Instagram Auto Likes [Refill: 180 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','8 minutes',0.225,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: 180 Days] [Max: 50K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5865,1,5865,'2','',224,24,'2','1','Instagram Random Comments [Male] [High quality ] [Refill: LIFETIME] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 1K/Day] ♻️','20 hours 5 minutes',7.5,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Random Comments [Male] [High quality ] [Refill: LIFETIME] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 1K/Day] ♻️\"}','{\"en\": \"20 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(5866,1,5866,'2','',224,25,'2','1','Instagram Random Comments [Female] [High quality ] [Refill: LIFETIME] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 1K/Day] ♻️','29 hours 31 minutes',7.5,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Random Comments [Female] [High quality ] [Refill: LIFETIME] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 1K/Day] ♻️\"}','{\"en\": \"29 hours 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(5867,1,5867,'2','',224,26,'2','1','Instagram Random Comments [Emojis] [High quality ] [Refill: LIFETIME] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 1K/Day] ♻️','28 hours 1 minute',7.5,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Random Comments [Emojis] [High quality ] [Refill: LIFETIME] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 1K/Day] ♻️\"}','{\"en\": \"28 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(5870,1,5870,'2','',218,2,'2','1','🇺🇸 Instagram Followers [USA] [MIX] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 5K/D] 💧⛔♻️','5 hours 15 minutes',5.875,0,0,10,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [MIX] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 5K/D] 💧⛔♻️\"}','{\"en\": \"5 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(5873,1,5873,'2','',207,54,'2','1','⚠️🔥🎇Instagram Comments [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','2 hours 38 minutes',251.2,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇Instagram Comments [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"2 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(5874,1,5874,'2','',207,55,'2','1','Instagram Female Comments [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','130 hours 14 minutes',550,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Female Comments [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"130 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(5875,1,5875,'2','',207,56,'2','1','Instagram Male Comments [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','107 hours 3 minutes',550,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Male Comments [NON DROP] [Max: 500] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"107 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(5876,1,5876,'2','',207,52,'2','1','Instagram Female Likes [Premium] [NON DROP] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','1 hour 41 minutes',9.975,0,0,50,0,9050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Female Likes [Premium] [NON DROP] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"1 hour 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(5877,1,5877,'2','',207,49,'2','1','Instagram Likes [Premium] [NON DROP] [Max: 2.5K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','1 hour 8 minutes',4,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Premium] [NON DROP] [Max: 2.5K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"1 hour 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5878,1,5878,'2','',207,51,'2','1','Instagram Male Likes [Premium] [NON DROP] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','1 hour 9 minutes',9.975,0,0,30,0,6050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Male Likes [Premium] [NON DROP] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"1 hour 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(5879,1,5879,'2','',207,57,'2','1','Instagram Micro Package [4-6 Followers] [20-25 post likes] [8-12 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','Instagram Micro Package [4-6 Followers] [20-25 post likes] [8-12 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]',7.1875,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Micro Package [4-6 Followers] [20-25 post likes] [8-12 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"Instagram Micro Package [4-6 Followers] [20-25 post likes] [8-12 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5880,1,5880,'2','',207,58,'2','1','Instagram Starter Package [7-10 Followers] [35-45 Likes] [15-20 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','Instagram Starter Package [7-10 Followers] [35-45 Likes] [15-20 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]',9.6875,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Starter Package [7-10 Followers] [35-45 Likes] [15-20 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"Instagram Starter Package [7-10 Followers] [35-45 Likes] [15-20 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5881,1,5881,'2','',207,59,'2','1','Instagram Regular Package [11-13 Followers] [55-65 Likes] [30-35 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','181 hours 37 minutes',15.9375,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Regular Package [11-13 Followers] [55-65 Likes] [30-35 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"181 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(5882,1,5882,'2','',207,60,'2','1','Instagram Premium Package [15-18 Followers] [80-90 Likes] [45-52 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','Instagram Premium Package [15-18 Followers] [80-90 Likes] [45-52 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]',22.6875,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Premium Package [15-18 Followers] [80-90 Likes] [45-52 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"Instagram Premium Package [15-18 Followers] [80-90 Likes] [45-52 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5883,1,5883,'2','',207,61,'2','1','Instagram Advanced Package [18-20 Followers] [120-130 Likes] [65-72 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','Instagram Advanced Package [18-20 Followers] [120-130 Likes] [65-72 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]',30.9625,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Advanced Package [18-20 Followers] [120-130 Likes] [65-72 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"Instagram Advanced Package [18-20 Followers] [120-130 Likes] [65-72 Comments] [NON DROP] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5895,1,5895,'2','',217,40,'2','1','Instagram Followers [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D]💧','52 hours 27 minutes',2.3157,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D]💧\"}','{\"en\": \"52 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(5896,1,5896,'2','',216,104,'2','1','Instagram Followers [Refill: 365D] [Max: 1M] [Start Time: 0-3 Hours] [Speed: Up to 30K/Day] 💧♻️⛔️','64 hours 20 minutes',4.875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 365D] [Max: 1M] [Start Time: 0-3 Hours] [Speed: Up to 30K/Day] 💧♻️⛔️\"}','{\"en\": \"64 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(5897,1,5897,'2','',217,49,'2','1','Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','56 hours 53 minutes',1.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"56 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(5898,1,5898,'2','',224,22,'2','1','Instagram Comments [CUSTOM] [Refill: 30 Days] [Max: 1M] [Start Time: 0 - 3 Hours] [Speed: 25K/Day] 💧','30 hours 55 minutes',0.75,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [Refill: 30 Days] [Max: 1M] [Start Time: 0 - 3 Hours] [Speed: 25K/Day] 💧\"}','{\"en\": \"30 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(5899,1,5899,'2','',212,39,'2','1','Instagram Likes [HQ] [Max: 5K] [Start Time: Instant] [Speed: Instant] 🔥⛔','15 hours',1.5625,0,0,100,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Max: 5K] [Start Time: Instant] [Speed: Instant] 🔥⛔\"}','{\"en\": \"15 hours\"}',1,1,0,NULL,NULL,0,0),
(5903,1,5903,'2','',217,106,'2','1','Instagram Followers [SPAM ON] [Refill: No] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 20K/D] 💧⛔','5 hours 25 minutes',0.6875,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: No] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 20K/D] 💧⛔\"}','{\"en\": \"5 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(5917,1,5917,'2','',211,95,'2','1','Instagram Likes [REAL LOOKING] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 20K/Day]','4 hours 49 minutes',0.495,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [REAL LOOKING] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 20K/Day]\"}','{\"en\": \"4 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(5930,1,5930,'2','',225,51,'2','1','Instagram Comments [RANDOM] [FROM VERIFIED ACCOUNTS] [DONE IN 48 HOURS]','39 hours 57 minutes',1125,0,0,1,0,16,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [RANDOM] [FROM VERIFIED ACCOUNTS] [DONE IN 48 HOURS]\"}','{\"en\": \"39 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(5931,1,5931,'2','',225,52,'2','1','Instagram Comments [CUSTOM] [FROM VERIFIED ACCOUNTS] [DONE IN 24 HOURS]','29 hours 45 minutes',1500,0,0,1,0,16,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [CUSTOM] [FROM VERIFIED ACCOUNTS] [DONE IN 24 HOURS]\"}','{\"en\": \"29 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(5932,1,5932,'2','',233,2,'2','1','Instagram Likes [FROM VERIFIED ACCOUNTS] [DONE IN 24 HOURS]','37 hours 35 minutes',875,0,0,1,0,16,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [FROM VERIFIED ACCOUNTS] [DONE IN 24 HOURS]\"}','{\"en\": \"37 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(5933,1,5933,'2','',233,3,'2','1','Instagram Followers [FROM VERIFIED ACCOUNTS] [DONE IN 24 HOURS]','24 hours 38 minutes',6875,0,0,1,0,16,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [FROM VERIFIED ACCOUNTS] [DONE IN 24 HOURS]\"}','{\"en\": \"24 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(5936,1,5936,'2','',207,64,'2','1','Instagram Likes [USA- REAL] [Lifetime Guarantee] [Max: 50k] [Start Time: 1 Hours] [Speed: 20k/Day]','15 minutes',1,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [USA- REAL] [Lifetime Guarantee] [Max: 50k] [Start Time: 1 Hours] [Speed: 20k/Day]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(5939,1,5939,'2','',239,12,'2','1','Instagram Auto Views [Max: 10M] [Start Time: 0 - 1 Hours] [Speed: 2M/Day]','9 minutes',0.01,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 0 - 1 Hours] [Speed: 2M/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(5946,1,5946,'2','',238,82,'2','1','Instagram Auto Female Likes [Premium] [NON DROP] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]','59 minutes',11.4,0,0,50,0,9050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Female Likes [Premium] [NON DROP] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 24 Hours Delivery]\"}','{\"en\": \"59 minutes\"}',1,1,0,NULL,NULL,0,0),
(5948,1,5948,'2','',212,26,'2','1','Instagram Likes [BOTS] [Refill: 30] [Max: 20K] [Start Time: 0-1 Hour] [Speed: FAST]','8 minutes',0.434,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [BOTS] [Refill: 30] [Max: 20K] [Start Time: 0-1 Hour] [Speed: FAST]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5949,1,5949,'2','',212,27,'2','1','Instagram Likes [BOTS] [Refill: 30 Days] [Max: 20K] [Start Time: 0-1 Hour] [Speed: 10k/Day] ♻️','9 minutes',0.4256,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [BOTS] [Refill: 30 Days] [Max: 20K] [Start Time: 0-1 Hour] [Speed: 10k/Day] ♻️\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(5950,1,5950,'2','',207,19,'2','1','Instagram RAL™ Likes [Refill: No Drop] [Max: 15K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧','1 hour 42 minutes',6.875,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAL™ Likes [Refill: No Drop] [Max: 15K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧\"}','{\"en\": \"1 hour 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(5951,1,5951,'2','',207,27,'2','1','🇺🇸 Instagram Followers [USA] [SUPER QUALITY] [Refill: NON DROP] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 5K/D] 💧⛔♻️','6 hours 4 minutes',7.683,0,0,5,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [SUPER QUALITY] [Refill: NON DROP] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 5K/D] 💧⛔♻️\"}','{\"en\": \"6 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5952,1,5952,'2','',207,13,'2','1','Instagram RAF™ Followers [Max: 50K] [Start Time: 0-3 Hours] [Speed: 3K/Day] ⚡💧','6 hours 1 minute',6.25,0,0,5,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAF™ Followers [Max: 50K] [Start Time: 0-3 Hours] [Speed: 3K/Day] ⚡💧\"}','{\"en\": \"6 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(5955,1,5955,'2','',212,29,'2','1','Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧⛔','8 minutes',0.35,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧⛔\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5956,1,5956,'2','',211,39,'2','1','Instagram Likes [Refill: 30D] [Max: 200K] [Start Time: Instant] [Speed: Up to 100K/D] 💧⛔️♻️','28 minutes',0.225,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 200K] [Start Time: Instant] [Speed: Up to 100K/D] 💧⛔️♻️\"}','{\"en\": \"28 minutes\"}',1,1,0,NULL,NULL,0,0),
(5957,1,5957,'2','',238,26,'2','1','Instagram Auto Likes [Max: 100K] [Start Time: 0-1 Hour] [Speed: 15K/Day] ⛔️','8 minutes',0.3,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 100K] [Start Time: 0-1 Hour] [Speed: 15K/Day] ⛔️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5958,1,5958,'2','',211,57,'2','1','Instagram Likes + Reach + Impressions [Auto-Refill: 30 Days] [300K] [MQ] [Start Time: Instant] [Speed: 20K/Day] ♻️💧⛔️','16 minutes',0.2063,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Reach + Impressions [Auto-Refill: 30 Days] [300K] [MQ] [Start Time: Instant] [Speed: 20K/Day] ♻️💧⛔️\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(5959,1,5959,'2','',212,44,'2','1','Instagram Likes + Reach + Impressions [Auto-Refill: 30 Days] [300K] [MQ] [Start Time: Instant] [Speed: 20K/Day] 💧♻️⛔️','3 hours 54 minutes',0.2063,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Reach + Impressions [Auto-Refill: 30 Days] [300K] [MQ] [Start Time: Instant] [Speed: 20K/Day] 💧♻️⛔️\"}','{\"en\": \"3 hours 54 minutes\"}',1,1,0,NULL,NULL,0,0),
(5960,1,5960,'2','',238,38,'2','1','Instagram Auto Likes + Reach + Impressions [Auto-Refill: 30 Days] [300K] [MQ] [Start Time: Instant] [Speed: 20K/Day] ♻️⛔️','10 minutes',0.2063,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes + Reach + Impressions [Auto-Refill: 30 Days] [300K] [MQ] [Start Time: Instant] [Speed: 20K/Day] ♻️⛔️\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(5961,1,5961,'2','',225,5,'2','1','Instagram FEMALE Comments [Random 80 Comments] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','15 hours 40 minutes',7.2,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 80 Comments] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"15 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(5968,1,5968,'2','',225,40,'2','1','🇱🇧 Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇱🇧 Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇱🇧 Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇱🇧 Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5969,1,5969,'2','',225,41,'2','1','🇱🇧 Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇱🇧 Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',3.3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇱🇧 Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇱🇧 Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(5970,1,5970,'2','',225,42,'2','1','🇱🇧 Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','216 hours 51 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇱🇧 Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"216 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(5977,1,5977,'2','',225,20,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','23 hours 50 minutes',2.04,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"23 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(5978,1,5978,'2','',225,21,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','14 hours 49 minutes',3.6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"14 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(5979,1,5979,'2','',225,22,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','8 hours 49 minutes',5.52,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"8 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(5980,1,5980,'2','',207,3,'2','1','🌎 Instagram Power Comments [10K+ Followers] [WW] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','68 hours 27 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 Instagram Power Comments [10K+ Followers] [WW] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"68 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(5981,1,5981,'2','',207,6,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','13 hours 43 minutes',5.52,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"13 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(5982,1,5982,'2','',207,9,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','36 hours 57 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"36 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(5983,1,5983,'2','',207,10,'2','1','🇱🇧 Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','65 hours 8 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇱🇧 Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"65 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5985,1,5985,'2','',218,23,'2','1','🇮🇳 Instagram Followers [Refill: 45 Days] [Max: 200K] [Start Time: 0 - 1 Hours] [Speed: 10K/Day]','2 hours 52 minutes',4.5,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [Refill: 45 Days] [Max: 200K] [Start Time: 0 - 1 Hours] [Speed: 10K/Day]\"}','{\"en\": \"2 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(5986,1,5986,'2','',218,24,'2','1','🇮🇳 Instagram Followers [Refill: 99 Days] [Max: 300K] [Start Time: 0 - 1 Hours] [Speed: 15K/Day]','114 hours 53 minutes',4.625,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [Refill: 99 Days] [Max: 300K] [Start Time: 0 - 1 Hours] [Speed: 15K/Day]\"}','{\"en\": \"114 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(5989,1,5989,'2','',216,57,'2','1','Instagram Followers [SPAM ON] [Auto Refill: 30 Days] [Max: 50K] [Start Time: 4 Hours] [Speed: 30K/Day] 💧♻️⛔️','2 hours 57 minutes',2.4875,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Auto Refill: 30 Days] [Max: 50K] [Start Time: 4 Hours] [Speed: 30K/Day] 💧♻️⛔️\"}','{\"en\": \"2 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(5991,1,5991,'2','',221,8,'2','1','IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 1M/Day]','4 minutes',0.2063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 1M/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5992,1,5992,'2','',220,39,'2','1','Instagram Views [Max: 100M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','4 minutes',1.025,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 100M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5993,1,5993,'2','',222,7,'2','1','Instagram Reel Views [Max: 10M] [Start Time: 0-3 Hours] [Speed: 1M/Day] 💧','4 minutes',0.2,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 10M] [Start Time: 0-3 Hours] [Speed: 1M/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5994,1,5994,'2','',220,1,'2','1','Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 200K/D]','3 minutes',0.0015,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 200K/D]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(5995,1,5995,'2','',222,22,'2','1','Instagram Reel Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: SUPER SPEED] 💧','4 minutes',1.4375,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: SUPER SPEED] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(5996,1,5996,'2','',220,33,'2','1','Instagram Views [ALL / EMERGENCY] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','5 minutes',0.2188,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL / EMERGENCY] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(5997,1,5997,'2','',222,2,'2','1','Instagram Reel Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','7 minutes',0.0063,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(5998,1,5998,'2','',220,19,'2','1','Instagram Photo Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day] ⛔','8 minutes',0.01,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Photo Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day] ⛔\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(5999,1,5999,'2','',222,10,'2','1','Instagram Reel Views [Max: 5M] [Start Time: 0-3 Hours] [Speed: 500K/Day] 💧','3 minutes',0.2313,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 5M] [Start Time: 0-3 Hours] [Speed: 500K/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6000,1,6000,'2','',239,13,'2','1','Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT]','4 minutes',0.3,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6001,1,6001,'2','',211,38,'2','1','Instagram Likes [Refill: No / Low Drops] [Max: 150K] [Start Time: Instant] [Speed: 100K/Day] ⛔','9 minutes',0.35,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No / Low Drops] [Max: 150K] [Start Time: Instant] [Speed: 100K/Day] ⛔\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(6071,1,6071,'2','',218,14,'2','1','🇮🇳 Instagram Followers [INDIA] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: Up to 5K/D] 💧⛔♻️','2 hours 19 minutes',2.9,0,0,100,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [INDIA] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: Up to 5K/D] 💧⛔♻️\"}','{\"en\": \"2 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(6073,1,6073,'2','',207,29,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Likes USA / EUROPE [EXCLUSIVE - NON DROP]','49 minutes',7.8,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Likes USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"49 minutes\"}',1,1,0,NULL,NULL,0,0),
(6074,1,6074,'2','',207,30,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers USA / EUROPE [EXCLUSIVE]','4 hours 12 minutes',20.625,0,0,50,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers USA / EUROPE [EXCLUSIVE]\"}','{\"en\": \"4 hours 12 minutes\"}',1,1,0,NULL,NULL,0,0),
(6075,1,6075,'2','',207,31,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Comments [CUSTOM] USA / EUROPE [EXCLUSIVE - NON DROP]','8 hours 17 minutes',137.8125,0,0,5,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Comments [CUSTOM] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"8 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(6090,1,6090,'2','',238,67,'2','1','Instagram Auto Likes [Bots with PP] [Refill: AR30] [Max: 300K] [Start Time: 0-1 Hour] [Speed: FAST]','24 minutes',0.3125,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Bots with PP] [Refill: AR30] [Max: 300K] [Start Time: 0-1 Hour] [Speed: FAST]\"}','{\"en\": \"24 minutes\"}',1,1,0,NULL,NULL,0,0),
(6091,1,6091,'2','',238,34,'2','1','Instagram Auto Likes [Refill: AR30] [Max: 200K] [Start Time: 1 Hour] [Speed: 5K/D] ⛔️','8 minutes',0.27,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: AR30] [Max: 200K] [Start Time: 1 Hour] [Speed: 5K/D] ⛔️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(6092,1,6092,'2','',238,62,'2','1','Instagram Auto Likes [SUPER HQ] [Max: 150K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥','11 minutes',0.4125,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [SUPER HQ] [Max: 150K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥🔥🔥🔥\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6093,1,6093,'2','',239,23,'2','1','Instagram Auto Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧','Instagram Auto Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧',1.308,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"Instagram Auto Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}',1,1,0,NULL,NULL,0,0),
(6094,1,6094,'2','',211,27,'2','1','Instagram Likes [WITH CANCELATION] [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⛔🔥','8 minutes',0.225,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [WITH CANCELATION] [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡⛔🔥\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(6107,1,6107,'2','',241,1,'2','1','🇺🇸 Instagram Likes [USA] [Algorithm Tricking] [Refill: Auto - 30D] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]','6 hours 54 minutes',4.16,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Algorithm Tricking] [Refill: Auto - 30D] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]\"}','{\"en\": \"6 hours 54 minutes\"}',1,1,0,NULL,NULL,0,0),
(6108,1,6108,'2','',241,2,'2','1','🇺🇸 Instagram Followers [USA] [Algorithm Tricking] [Refill: NON DROP] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]','7 hours 57 minutes',6.5,0,0,5,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Algorithm Tricking] [Refill: NON DROP] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]\"}','{\"en\": \"7 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(6116,1,6116,'2','',225,16,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','9 hours 36 minutes',6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"9 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(6117,1,6117,'2','',225,17,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','15 hours 13 minutes',7.2,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"15 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(6125,1,6125,'2','',212,23,'2','1','Instagram Likes [Max: 500K] [BOTS] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 50K/Day] ⛔♻️','8 minutes',0.42,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 500K] [BOTS] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 50K/Day] ⛔♻️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(6126,1,6126,'2','',211,33,'2','1','Instagram Likes [Max: 200K] [Refill: 30Days] [Start Time: 0 - 2 Hours] [Speed: 10K/Day] ⛔💧','16 minutes',0.2375,0,0,10,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 200K] [Refill: 30Days] [Start Time: 0 - 2 Hours] [Speed: 10K/Day] ⛔💧\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(6213,1,6213,'2','',238,32,'2','1','Instagram Auto Likes [HQ] [Refill: AR30] [Max: 100K] [Start Time: 0-1 Hour] [Speed: FAST] ⛔','9 minutes',0.3,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [HQ] [Refill: AR30] [Max: 100K] [Start Time: 0-1 Hour] [Speed: FAST] ⛔\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(6216,1,6216,'2','',238,55,'2','1','🇳🇬Instagram Auto Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]','🇳🇬Instagram Auto Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]',31.25,0,0,100,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇬Instagram Auto Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"🇳🇬Instagram Auto Likes [NIGERIA] [Refill: No] [Max: 2K] [Start Time: 1 Hour] [Speed: 2K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6218,1,6218,'2','',238,42,'2','1','Instagram Auto Likes [LOW DROP] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]','9 minutes',0.1609,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [LOW DROP] [Refill: No] [Max: 10K] [Start Time: 1 Hour] [Speed: 10K/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(6269,1,6269,'2','',238,81,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Auto Likes USA / EUROPE [EXCLUSIVE - NON DROP]','7 hours 11 minutes',14,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Auto Likes USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"7 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6285,1,6285,'2','',216,105,'2','1','Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 6 Hours] [Speed: 20K/Day] ♻️🔥','22 hours 41 minutes',2.4375,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 6 Hours] [Speed: 20K/Day] ♻️🔥\"}','{\"en\": \"22 hours 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(6286,1,6286,'2','',211,48,'2','1','Instagram Likes + Reach + Impressions [Refill: 30D] [200K] [Start Time: Instant] [Speed: 25K/D] ♻️💧⛔️','8 minutes',0.2001,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Reach + Impressions [Refill: 30D] [200K] [Start Time: Instant] [Speed: 25K/D] ♻️💧⛔️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(6290,1,6290,'2','',217,30,'2','1','Instagram Followers [Max 500K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','11 hours 15 minutes',2.5,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 500K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"11 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(6313,1,6313,'2','',221,11,'2','1','IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','3 minutes',0.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6314,1,6314,'2','',222,17,'2','1','Instagram Reel Views [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧','4 minutes',0.625,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 10K] [Start Time: 0-1 Hour] [Speed: 10K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6316,1,6316,'2','',230,5,'2','1','Instagram Impressions [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','8 minutes',0.0423,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(6317,1,6317,'2','',232,4,'2','1','Instagram Reach + Impressions [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧','3 minutes',0.0845,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6318,1,6318,'2','',235,5,'2','1','Instagram Shares [Max: 5M] [Start Time: 0 -1 Hr] [Speed: 5M/D]💧⛔','3 minutes',0.25,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Shares [Max: 5M] [Start Time: 0 -1 Hr] [Speed: 5M/D]💧⛔\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6326,1,6326,'2','',222,18,'2','1','Instagram Reel Likes [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]','Instagram Reel Likes [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]',0.75,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Likes [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]\"}','{\"en\": \"Instagram Reel Likes [Max: 10K] [Start Time: INSTANT] [Speed: INSTANT]\"}',1,1,0,NULL,NULL,0,0),
(6328,1,6328,'2','',207,26,'2','1','🇺🇸 Instagram Followers [USA] [MIX] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 5K/D] 💧⛔♻️','3 hours 24 minutes',5.875,0,0,5,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [MIX] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: 5K/D] 💧⛔♻️\"}','{\"en\": \"3 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(6330,1,6330,'2','',217,25,'2','1','Instagram Followers [Refill: No] [Max: 1M] [Start Time: 1 Hour] [Speed: Up to 150K/D]💧⛔','4 hours 39 minutes',0.375,0,0,1,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1M] [Start Time: 1 Hour] [Speed: Up to 150K/D]💧⛔\"}','{\"en\": \"4 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(6331,1,6331,'2','',216,18,'2','1','Instagram Followers [Refill: 30D] [Max: 50K] [Start Time: 2 Hours] [Speed: 30K/Day]💧♻️','29 hours 2 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 50K] [Start Time: 2 Hours] [Speed: 30K/Day]💧♻️\"}','{\"en\": \"29 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(6339,1,6339,'2','',240,5,'2','1','Instagram Ukraine Followers [Max: 10K] [Refill: No] [Drop: ±5%] [Start Time: 0 - 1 Hour] [Speed: 500/Day]','28 hours 56 minutes',10.625,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Ukraine Followers [Max: 10K] [Refill: No] [Drop: ±5%] [Start Time: 0 - 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"28 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(6361,1,6361,'2','',211,37,'2','1','Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⚡','2 hours 55 minutes',0.1114,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⚡\"}','{\"en\": \"2 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(6362,1,6362,'2','',218,28,'2','1','🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: No] [Max: 50K] [Start Time: 0 - 3 Hrs] [Speed: 10K/D] 💧','29 minutes',44.2463,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: No] [Max: 50K] [Start Time: 0 - 3 Hrs] [Speed: 10K/D] 💧\"}','{\"en\": \"29 minutes\"}',1,1,0,NULL,NULL,0,0),
(6365,1,6365,'2','',220,51,'2','1','Instagram Views [All Posts] [Max: 10M] [Start Time: 0-1 Hour] [Speed:1M/Day] 💧','3 minutes',1.33,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Posts] [Max: 10M] [Start Time: 0-1 Hour] [Speed:1M/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6366,1,6366,'2','',238,51,'2','1','Instagram RAU™ Auto Likes [Refill: No Drop] [Max: 7K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 💧','4 hours 56 minutes',2.8,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAU™ Auto Likes [Refill: No Drop] [Max: 7K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 💧\"}','{\"en\": \"4 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(6372,1,6372,'2','',211,32,'2','1','Instagram Likes [Refill: No] [Low Drops] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 100K/D] ⚡⛔','11 minutes',0.225,0,0,50,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Low Drops] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 100K/D] ⚡⛔\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6373,1,6373,'2','',220,17,'2','1','Instagram Views [All Videos] [Max: 100M] [Start Time: 0 - 1 Hours] [Speed: 10M/Day] ⚡💧','13 minutes',0.1176,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 100M] [Start Time: 0 - 1 Hours] [Speed: 10M/Day] ⚡💧\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(6374,1,6374,'2','',216,106,'2','1','Instagram Followers [Refill: Auto 30 Days] [Max: 200K] [Start Time: 0 - 4 Hrs] [Speed: 20K/Day] 💧♻️⛔️','30 minutes',3.125,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: Auto 30 Days] [Max: 200K] [Start Time: 0 - 4 Hrs] [Speed: 20K/Day] 💧♻️⛔️\"}','{\"en\": \"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(6375,1,6375,'2','',239,26,'2','1','Instagram Auto Views [All Posts] [Max: 10M] [Start Time: 0-5 Minutes] [Speed:100K/Hour] 💧','4 minutes',1.3433,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [All Posts] [Max: 10M] [Start Time: 0-5 Minutes] [Speed:100K/Hour] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6379,1,6379,'2','',207,34,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Likes [FEMALE] USA / EUROPE [EXCLUSIVE - NON DROP]','1 hour 39 minutes',7.125,0,0,50,0,9050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Likes [FEMALE] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"1 hour 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(6380,1,6380,'2','',207,33,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Likes [MALE] USA / EUROPE [EXCLUSIVE - NON DROP]','3 hours 52 minutes',7.125,0,0,30,0,6050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Likes [MALE] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"3 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(6381,1,6381,'2','',207,37,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers [FEMALE] USA / EUROPE [EXCLUSIVE - NON DROP]','3 hours 6 minutes',26.725,0,0,50,0,9000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers [FEMALE] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"3 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(6382,1,6382,'2','',207,36,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers [MALE] USA / EUROPE [EXCLUSIVE - NON DROP]','28 hours 46 minutes',26.725,0,0,50,0,6000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers [MALE] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"28 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(6383,1,6383,'2','',207,35,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers [SMALL QUANTITY] [30] USA / EUROPE [EXCLUSIVE - NON DROP]','2 hours 8 minutes',30.4375,0,0,15,0,30,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Followers [SMALL QUANTITY] [30] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"2 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(6384,1,6384,'2','',207,32,'2','1','⚠️🔥🎇🇺🇸🇪🇺 Instagram Comments [RANDOM] USA / EUROPE [EXCLUSIVE - NON DROP]','3 hours 59 minutes',157,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇🇺🇸🇪🇺 Instagram Comments [RANDOM] USA / EUROPE [EXCLUSIVE - NON DROP]\"}','{\"en\": \"3 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(6392,1,6392,'2','',239,25,'2','1','Instagram Auto Views [Max: 10M] [Start Time: 1 Hour] [Speed: 1M/Day] ⚡','3 minutes',1.326,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 1 Hour] [Speed: 1M/Day] ⚡\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6454,1,6454,'2','',220,3,'2','1','Instagram Views [All Videos] [Max: 100M] [Start Time: 0 - 1 Hours] [Speed: 20M/Day] ⚡💧⛔','5 minutes',0.0062,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 100M] [Start Time: 0 - 1 Hours] [Speed: 20M/Day] ⚡💧⛔\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(6455,1,6455,'2','',222,16,'2','1','Instagram Reel Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧','4 minutes',0.298,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 1M] [Start Time: 0-1 Hour] [Speed: 10K/Hour] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6456,1,6456,'2','',221,5,'2','1','Instagram Views [REEL + IGTV + NORMAL] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','5 minutes',0.07,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [REEL + IGTV + NORMAL] [Max: 500K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(6457,1,6457,'2','',220,55,'2','1','Instagram Views [EMERGENCY - ALL TYPE OF VIDEOS - AUTO ON / OFF]','3 minutes',1.35,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [EMERGENCY - ALL TYPE OF VIDEOS - AUTO ON / OFF]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6458,1,6458,'2','',229,11,'2','1','Instagram Story Views [Max: 100K] [Start Time: 1 Hour] [Speed: 100K/Day]','1 hour 22 minutes',0.1425,0,0,100,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 100K] [Start Time: 1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"1 hour 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(6459,1,6459,'2','',222,4,'2','1','Instagram EMERGENCY Reel Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧','5 minutes',0.07,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram EMERGENCY Reel Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(6460,1,6460,'2','',221,7,'2','1','Instagram IGTV Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧','3 minutes',0.125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram IGTV Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 5M/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6462,1,6462,'2','',222,9,'2','1','Instagram EMERGENCY Reel Views [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 500K/D] 💧','5 minutes',0.125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram EMERGENCY Reel Views [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 500K/D] 💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(6468,1,6468,'2','',239,24,'2','1','Instagram Auto Views [Max: 1.5M] [Start Time: 0-1 Hour] [Speed: 1.5M/Day]','3 minutes',1.325,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 1.5M] [Start Time: 0-1 Hour] [Speed: 1.5M/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6469,1,6469,'2','',220,14,'2','1','Instagram Views [ALL LINKS] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','5 minutes',0.2313,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL LINKS] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(6470,1,6470,'2','',220,13,'2','1','Instagram Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','9 minutes',0.2188,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(6471,1,6471,'2','',222,5,'2','1','Instagram Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 minutes',0.1,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [REEL + IGTV + POSTS] [Max: 9M] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6472,1,6472,'2','',220,45,'2','1','Instagram Views [All Videos] [Start Time: 0 - 1 Hour] [Speed: 5M/Day]','Instagram Views [All Videos] [Start Time: 0 - 1 Hour] [Speed: 5M/Day]',1.23,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Start Time: 0 - 1 Hour] [Speed: 5M/Day]\"}','{\"en\": \"Instagram Views [All Videos] [Start Time: 0 - 1 Hour] [Speed: 5M/Day]\"}',1,1,0,NULL,NULL,0,0),
(6475,1,6475,'2','',207,23,'2','1','🇺🇸Instagram Subscription [USA] [15 Days] [100 Followers] [100 Likes/Comments/Views/Saves on Each Post] [Start Time: Instant] [Speed: 100/Day - 15 Days]','🇺🇸Instagram Subscription [USA] [15 Days] [100 Followers] [100 Likes/Comments/Views/Saves on Each Post] [Start Time: Instant] [Speed: 100/Day - 15 Days]',37.05,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸Instagram Subscription [USA] [15 Days] [100 Followers] [100 Likes/Comments/Views/Saves on Each Post] [Start Time: Instant] [Speed: 100/Day - 15 Days]\"}','{\"en\": \"🇺🇸Instagram Subscription [USA] [15 Days] [100 Followers] [100 Likes/Comments/Views/Saves on Each Post] [Start Time: Instant] [Speed: 100/Day - 15 Days]\"}',1,1,0,NULL,NULL,0,0),
(6476,1,6476,'2','',207,25,'2','1','🇺🇸Instagram Comments [RANDOM - USA] [150] [Start Time: 0 - 1 Hour] [Speed: 150/Day]','13 hours 50 minutes',37.05,0,0,5,0,150,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸Instagram Comments [RANDOM - USA] [150] [Start Time: 0 - 1 Hour] [Speed: 150/Day]\"}','{\"en\": \"13 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(6477,1,6477,'2','',207,24,'2','1','🇺🇸Instagram Comments [CUSTOM - USA] [150] [Start Time: 0 - 1 Hour] [Speed: 150/Day]','11 hours 44 minutes',43.225,0,0,5,0,150,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸Instagram Comments [CUSTOM - USA] [150] [Start Time: 0 - 1 Hour] [Speed: 150/Day]\"}','{\"en\": \"11 hours 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(6478,1,6478,'2','',221,13,'2','1','IGTV Views [Max: 1M] [Start Time: 1 Hour] [Speed: 1M/Day] ⚡💧','4 minutes',0.2556,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 1M] [Start Time: 1 Hour] [Speed: 1M/Day] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6479,1,6479,'2','',238,27,'2','1','Instagram Auto Likes [Refill: 30D] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 15K/Day] ⛔','11 minutes',0.25,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: 30D] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 15K/Day] ⛔\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6491,1,6491,'2','',220,9,'2','1','Instagram Views [EMERGENCY / WORKING] [ALL LINKS] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: 500K/D] 💧','4 minutes',0.2,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [EMERGENCY / WORKING] [ALL LINKS] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: 500K/D] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6492,1,6492,'2','',222,12,'2','1','Instagram Reel Views [Max: 1M] [Start Time: 2 Hours] [Speed: 5M/Day] ⚡💧','4 minutes',0.2556,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 1M] [Start Time: 2 Hours] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6493,1,6493,'2','',221,17,'2','1','IGTV Views [Max: 1M] [Start Time: 2 Hours] [Speed: 5M/Day] ⚡💧','4 minutes',1.3566,0,0,1000,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 1M] [Start Time: 2 Hours] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6494,1,6494,'2','',222,21,'2','1','Instagram Reel Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧','4 minutes',1.3516,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6495,1,6495,'2','',221,18,'2','1','IGTV Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧','4 minutes',1.3625,0,0,100,0,20000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6496,1,6496,'2','',220,50,'2','1','Instagram Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧','Instagram Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧',1.31,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}',1,1,0,NULL,NULL,0,0),
(6498,1,6498,'2','',220,47,'2','1','Instagram Views [Max: 1M] [Start Time: 1 Hour] [Speed: 5M/Day] ⚡💧','Instagram Views [Max: 1M] [Start Time: 1 Hour] [Speed: 5M/Day] ⚡💧',1.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 1 Hour] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"Instagram Views [Max: 1M] [Start Time: 1 Hour] [Speed: 5M/Day] ⚡💧\"}',1,1,0,NULL,NULL,0,0),
(6499,1,6499,'2','',241,41,'2','1','🇺🇸🇬🇧 Instagram Likes [USA/UK] [Start Time: Instant] [Speed: 50/Day]','2 hours 19 minutes',62.5,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧 Instagram Likes [USA/UK] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"2 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(6501,1,6501,'2','',227,27,'2','1','🇺🇸🇬🇧Instagram Comments [USA/UK] [Start Time: Instant] [Speed: 250/Day]','7 hours 2 minutes',625,0,0,4,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧Instagram Comments [USA/UK] [Start Time: Instant] [Speed: 250/Day]\"}','{\"en\": \"7 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(6502,1,6502,'2','',241,43,'2','1','🇩🇪 Instagram Likes [Germany] [Start Time: Instant] [Speed: 50/Day]','1 hour 9 minutes',62.5,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Likes [Germany] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"1 hour 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(6503,1,6503,'2','',241,46,'2','1','🇩🇪Instagram Followers [Germany] [Start Time: Instant] [Speed: 50/Day]','13 hours 1 minute',375,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪Instagram Followers [Germany] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"13 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(6504,1,6504,'2','',241,44,'2','1','🇸🇪 Instagram Likes [Sweden] [Start Time: Instant] [Speed: 50/Day]','5 hours 16 minutes',62.5,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪 Instagram Likes [Sweden] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"5 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(6505,1,6505,'2','',227,21,'2','1','🇪🇸Instagram Likes [Spain] [Start Time: Instant] [Speed: 100/Day]','2 hours 39 minutes',65,0,0,5,0,50,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸Instagram Likes [Spain] [Start Time: Instant] [Speed: 100/Day]\"}','{\"en\": \"2 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(6506,1,6506,'2','',241,47,'2','1','🇸🇪Instagram Followers [Sweden] [Start Time: Instant] [Speed: 50/Day]','🇸🇪Instagram Followers [Sweden] [Start Time: Instant] [Speed: 50/Day]',375,0,0,5,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪Instagram Followers [Sweden] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"🇸🇪Instagram Followers [Sweden] [Start Time: Instant] [Speed: 50/Day]\"}',1,1,0,NULL,NULL,0,0),
(6507,1,6507,'2','',227,26,'2','1','🇪🇸Instagram Followers [Spain] [Start Time: Instant] [Speed: 50/Day]','6 hours 41 minutes',390,0,0,5,0,50,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸Instagram Followers [Spain] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"6 hours 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(6508,1,6508,'2','',227,28,'2','1','🇩🇪Instagram Comments [Germany] [Start Time: Instant] [Speed: 700/Day]','5 hours 33 minutes',625,0,0,4,0,800,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪Instagram Comments [Germany] [Start Time: Instant] [Speed: 700/Day]\"}','{\"en\": \"5 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(6509,1,6509,'2','',227,29,'2','1','🇸🇪Instagram Comments [Sweden] [Start Time: Instant] [Speed: 50/Day]','2 hours 55 minutes',625,0,0,4,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪Instagram Comments [Sweden] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"2 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(6510,1,6510,'2','',227,30,'2','1','🇪🇸Instagram Comments [Spain] [Start Time: Instant] [Speed: 100/Day]','3 hours 40 minutes',625,0,0,4,0,50,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸Instagram Comments [Spain] [Start Time: Instant] [Speed: 100/Day]\"}','{\"en\": \"3 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(6511,1,6511,'2','',241,42,'2','1','🇫🇷 Instagram Likes [France] [Start Time: Instant] [Speed: 50/Day]','25 minutes',62.5,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Likes [France] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"25 minutes\"}',1,1,0,NULL,NULL,0,0),
(6512,1,6512,'2','',241,45,'2','1','🇫🇷Instagram Followers [France] [Start Time: Instant] [Speed: 50/Day]','5 hours 11 minutes',375,0,0,5,0,200,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷Instagram Followers [France] [Start Time: Instant] [Speed: 50/Day]\"}','{\"en\": \"5 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6514,1,6514,'2','',220,43,'2','1','Instagram Views [Max: 100M] [Start Time: 1 Hour] [Speed: 10M/Day] ⚡💧','3 minutes',1.2125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 100M] [Start Time: 1 Hour] [Speed: 10M/Day] ⚡💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6516,1,6516,'2','',220,49,'2','1','Instagram Views [Max: 2M] [Start Time: Instant] [Speed: 5M/Day] ⚡💧','3 minutes',1.3,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 2M] [Start Time: Instant] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6518,1,6518,'2','',225,37,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','169 hours 13 minutes',6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"169 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(6519,1,6519,'2','',220,7,'2','1','Instagram Views [Max: 10M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧','3 minutes',0.1,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 10M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6520,1,6520,'2','',219,7,'2','1','Instagram Female Likes [Engagement Booster] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','14 hours 26 minutes',1,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Female Likes [Engagement Booster] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"14 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(6549,1,6549,'2','',220,48,'2','1','Instagram Views [All Videos] [Max: 5M] [Start Time: Instant] [Speed: 5M/Day]','4 minutes',1.26,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 5M] [Start Time: Instant] [Speed: 5M/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6550,1,6550,'2','',241,22,'2','1','🇫🇷 Instagram Likes [500] [France] [Start Time: Instant] [Speed: 500/Day]','14 minutes',10.4,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Likes [500] [France] [Start Time: Instant] [Speed: 500/Day]\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(6551,1,6551,'2','',241,32,'2','1','🇫🇷 Instagram Followers [500] [France] [Start Time: Instant] [Speed: 500/Day]','6 hours 2 minutes',28.6,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Followers [500] [France] [Start Time: Instant] [Speed: 500/Day]\"}','{\"en\": \"6 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(6552,1,6552,'2','',241,17,'2','1','🇩🇪 Instagram Likes [GERMANY] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]','2 hours 25 minutes',8.148,0,0,25,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Likes [GERMANY] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]\"}','{\"en\": \"2 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(6553,1,6553,'2','',241,18,'2','1','🇩🇪 Instagram Followers [GERMANY] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]','2 hours 34 minutes',22.4375,0,0,25,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Followers [GERMANY] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]\"}','{\"en\": \"2 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(6557,1,6557,'2','',217,61,'2','1','Instagram Followers [Max: 25K] [Refill: No] [Start Time: 1 Hour] [Speed: 1K/Day]','2 hours 59 minutes',0.5625,0,0,10,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 25K] [Refill: No] [Start Time: 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"2 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(6558,1,6558,'2','',217,37,'2','1','Instagram Followers [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 30K/D]💧','13 hours 23 minutes',1.1063,0,0,50,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 30K/D]💧\"}','{\"en\": \"13 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(6560,1,6560,'2','',216,48,'2','1','Instagram Followers [SPAM ON] [Max: 500K] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: Up to 25K/D]💧♻️⛔️','13 hours 16 minutes',3.08,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 500K] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: Up to 25K/D]💧♻️⛔️\"}','{\"en\": \"13 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(6561,1,6561,'2','',220,56,'2','1','Instagram Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] ⛔','3 minutes',1.375,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: INSTANT] ⛔\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6562,1,6562,'2','',211,42,'2','1','Instagram Likes [Refill: Auto-Refill 30 Days] [50K] [HQ] [Start Time: Instant] [Speed: 30K/Day] 💧⛔️♻️','1 hour 3 minutes',0.2063,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: Auto-Refill 30 Days] [50K] [HQ] [Start Time: Instant] [Speed: 30K/Day] 💧⛔️♻️\"}','{\"en\": \"1 hour 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6563,1,6563,'2','',220,29,'2','1','Instagram Views [All Videos] [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧','4 minutes',0.25,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Videos] [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(6582,1,6582,'2','',211,55,'2','1','Instagram Likes + Impressions + Reach [Max: 45K] [Start Time: Instant] [Speed: 30K/Day] ⚡','21 minutes',1.1444,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes + Impressions + Reach [Max: 45K] [Start Time: Instant] [Speed: 30K/Day] ⚡\"}','{\"en\": \"21 minutes\"}',1,1,0,NULL,NULL,0,0),
(6593,1,6593,'2','',217,129,'2','1','Instagram Followers [LQ] [NO REFILL] [Max: 200K] [Start Time: 0-2 Hours] [Speed: 3K/Day] ♻️','6 minutes',3.75,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LQ] [NO REFILL] [Max: 200K] [Start Time: 0-2 Hours] [Speed: 3K/Day] ♻️\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(6594,1,6594,'2','',216,19,'2','1','Instagram Followers [Refill: 30 Days] [Max: 500K] [Start Time: 0-2 Hrs] [Speed: Up to 50K/D] 💧♻️','1 hour 46 minutes',1.9375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 500K] [Start Time: 0-2 Hrs] [Speed: Up to 50K/D] 💧♻️\"}','{\"en\": \"1 hour 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(6596,1,6596,'2','',229,52,'2','1','Instagram Story Sticker Link Press [250K] [Start Time: 0 - 1 Hour] [Speed: 250K/Day]','7 hours 22 minutes',3,0,0,100,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Sticker Link Press [250K] [Start Time: 0 - 1 Hour] [Speed: 250K/Day]\"}','{\"en\": \"7 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(6597,1,6597,'2','',229,36,'2','1','Instagram Story Likes [5K] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','Instagram Story Likes [5K] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]',0.8,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Likes [5K] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"Instagram Story Likes [5K] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6688,1,6688,'2','',216,113,'2','1','Instagram Followers [Refill:30 Days] [Max: 200K] [Start Time: 4 Hours] [Speed: 50K/Day] 💧♻️⛔️','14 minutes',1.875,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill:30 Days] [Max: 200K] [Start Time: 4 Hours] [Speed: 50K/Day] 💧♻️⛔️\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(6689,1,6689,'2','',211,52,'2','1','Instagram Likes [Refill: Auto 30 Days] [Start Time: 2 Hours] [Speed: 50k/Day]💧⛔️♻️','7 hours 14 minutes',0.1,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: Auto 30 Days] [Start Time: 2 Hours] [Speed: 50k/Day]💧⛔️♻️\"}','{\"en\": \"7 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(6690,1,6690,'2','',217,43,'2','1','Instagram Followers [Refill: No] [Max: 1M] [Start Time: Instant] [Speed: 100k/D]💧⛔️','28 hours 35 minutes',0.7975,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1M] [Start Time: Instant] [Speed: 100k/D]💧⛔️\"}','{\"en\": \"28 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(6691,1,6691,'2','',222,11,'2','1','Instagram Reel Views [Max: 100M] [Start Time: 0-1 Hour] [Speed: 100M Per Day] 💧','7 minutes',0.24,0,0,1000,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 100M] [Start Time: 0-1 Hour] [Speed: 100M Per Day] 💧\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(6692,1,6692,'2','',221,6,'2','1','IGTV Views [WORKING] [Max: 100M] [Start Time: 0-1 Hr] [Speed: 10M/D] 💧','6 minutes',0.1,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [WORKING] [Max: 100M] [Start Time: 0-1 Hr] [Speed: 10M/D] 💧\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(6696,1,6696,'2','',210,6,'2','1','Promo Pack [MONTLY] [40-50 Followers Daily + 200-300 Views Per Video + 100-120 Likes Per Post]','Promo Pack [MONTLY] [40-50 Followers Daily + 200-300 Views Per Video + 100-120 Likes Per Post]',8.75,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Promo Pack [MONTLY] [40-50 Followers Daily + 200-300 Views Per Video + 100-120 Likes Per Post]\"}','{\"en\": \"Promo Pack [MONTLY] [40-50 Followers Daily + 200-300 Views Per Video + 100-120 Likes Per Post]\"}',1,1,0,NULL,NULL,0,0),
(6697,1,6697,'2','',210,7,'2','1','Starter Pack [MONTHLY] [90-100 Followers Daily + 500-600 Views Per Video + 200-250 Likes Per Post]','Starter Pack [MONTHLY] [90-100 Followers Daily + 500-600 Views Per Video + 200-250 Likes Per Post]',15,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Starter Pack [MONTHLY] [90-100 Followers Daily + 500-600 Views Per Video + 200-250 Likes Per Post]\"}','{\"en\": \"Starter Pack [MONTHLY] [90-100 Followers Daily + 500-600 Views Per Video + 200-250 Likes Per Post]\"}',1,1,0,NULL,NULL,0,0),
(6713,1,6713,'2','',216,110,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D]💧♻️⛔️','16 hours 11 minutes',2.86,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D]💧♻️⛔️\"}','{\"en\": \"16 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6714,1,6714,'2','',223,7,'2','1','Instagram Mentions [for REELS] [USER FOLLOWERS] [Max: 5K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 1K/Day]','101 hours 3 minutes',3.125,0,0,100,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [for REELS] [USER FOLLOWERS] [Max: 5K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 1K/Day]\"}','{\"en\": \"101 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6715,1,6715,'2','',223,4,'2','1','Instagram Mentions [for REELS] [CUSTOM LIST] [Max: 5K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 1K/Day]','16 hours 6 minutes',2.875,0,0,100,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [for REELS] [CUSTOM LIST] [Max: 5K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 1K/Day]\"}','{\"en\": \"16 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(6716,1,6716,'2','',223,6,'2','1','Instagram Mentions [CUSTOM LIST] [Max: 100K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]','Instagram Mentions [CUSTOM LIST] [Max: 100K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]',2.875,0,0,100,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [CUSTOM LIST] [Max: 100K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]\"}','{\"en\": \"Instagram Mentions [CUSTOM LIST] [Max: 100K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6717,1,6717,'2','',223,5,'2','1','Instagram Mentions [USER FOLLOWERS] [Max: 100K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]','30 hours 28 minutes',3.125,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [USER FOLLOWERS] [Max: 100K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]\"}','{\"en\": \"30 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(6718,1,6718,'2','',223,3,'2','1','Instagram Mentions [CUSTOM LIST] [Max: 500K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]','12 hours 37 minutes',3.125,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [CUSTOM LIST] [Max: 500K] [Refill: No] [Start Time: 0 - 24 Hours] [Speed: 10K/Day]\"}','{\"en\": \"12 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(6719,1,6719,'2','',223,9,'2','1','Instagram Mentions [HASHTAG] [Max: 10K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 1K/Day]','1 hour 15 minutes',5.625,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [HASHTAG] [Max: 10K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 1K/Day]\"}','{\"en\": \"1 hour 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(6720,1,6720,'2','',223,10,'2','1','Instagram Mentions [MEDIA LIKERS] [Max: 1K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 1K/Day]','Instagram Mentions [MEDIA LIKERS] [Max: 1K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 1K/Day]',5.625,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [MEDIA LIKERS] [Max: 1K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 1K/Day]\"}','{\"en\": \"Instagram Mentions [MEDIA LIKERS] [Max: 1K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 1K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6721,1,6721,'2','',223,11,'2','1','Instagram Mentions [MEDIA LIKERS - Works for ALL type of posts] [Max: 30K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 5K/Day]','17 hours 28 minutes',6.25,0,0,500,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [MEDIA LIKERS - Works for ALL type of posts] [Max: 30K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 5K/Day]\"}','{\"en\": \"17 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(6722,1,6722,'2','',223,19,'2','1','Instagram Mentions [SUPER] [Lifetime Guaranteed] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500-1K/Day]','Instagram Mentions [SUPER] [Lifetime Guaranteed] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500-1K/Day]',25,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [SUPER] [Lifetime Guaranteed] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500-1K/Day]\"}','{\"en\": \"Instagram Mentions [SUPER] [Lifetime Guaranteed] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 500-1K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6723,1,6723,'2','',223,12,'2','1','Instagram Mentions [LOCATION] [Max: 10K] [Refill: No] [Start Time: 12 - 72 Hours] [Speed: 1K/Day]','6 hours 24 minutes',8.75,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [LOCATION] [Max: 10K] [Refill: No] [Start Time: 12 - 72 Hours] [Speed: 1K/Day]\"}','{\"en\": \"6 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(6724,1,6724,'2','',223,14,'2','1','Instagram Mentions [MULTIPLE HASHTAGS] [Max: 100K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 3K/Day]','Instagram Mentions [MULTIPLE HASHTAGS] [Max: 100K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 3K/Day]',12.5,0,0,500,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [MULTIPLE HASHTAGS] [Max: 100K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 3K/Day]\"}','{\"en\": \"Instagram Mentions [MULTIPLE HASHTAGS] [Max: 100K] [Refill: No] [Start Time: 24 - 48 Hours] [Speed: 3K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6725,1,6725,'2','',223,13,'2','1','Instagram Mentions [MEDIA COMMENTERS] [Max: 1K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 5K/Day]','14 hours 19 minutes',6.25,0,0,1000,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [MEDIA COMMENTERS] [Max: 1K] [Refill: No] [Start Time: 24 - 72 Hours] [Speed: 5K/Day]\"}','{\"en\": \"14 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(6726,1,6726,'2','',223,15,'2','1','Instagram Mentions [USER FEMALES\' FOLLOWERS] [Max: 5K] [Refill: No] [Start Time: 12 - 72 Hours] [Speed: 1K/Day]','92 hours 16 minutes',18.75,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [USER FEMALES\' FOLLOWERS] [Max: 5K] [Refill: No] [Start Time: 12 - 72 Hours] [Speed: 1K/Day]\"}','{\"en\": \"92 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(6775,1,6775,'2','',216,108,'2','1','Instagram Followers [Auto Refill: 30 Days] [Max: 300K] [Start Time: 2 Hours] [Speed: 50K/Day] 💧♻️⛔️','25 minutes',3.25,0,0,50,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Auto Refill: 30 Days] [Max: 300K] [Start Time: 2 Hours] [Speed: 50K/Day] 💧♻️⛔️\"}','{\"en\": \"25 minutes\"}',1,1,0,NULL,NULL,0,0),
(6777,1,6777,'2','',241,40,'2','1','🇫🇷Instagram Followers [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]','50 hours 11 minutes',22.4375,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷Instagram Followers [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]\"}','{\"en\": \"50 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(6779,1,6779,'2','',241,37,'2','1','🇫🇷 Instagram Likes [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]','4 hours 16 minutes',8.148,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Likes [FRANCE] [Max: 1K] [Refill: Non Drop] [Start Time: 0 - 8 Hrs] [Speed: Up to 100/D]\"}','{\"en\": \"4 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(6805,1,6805,'2','',241,3,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','5 hours 48 minutes',2.04,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"5 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(6806,1,6806,'2','',241,4,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',3.6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(6807,1,6807,'2','',241,5,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','13 hours 33 minutes',5.52,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"13 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(6815,1,6815,'2','',224,29,'2','1','🇺🇸Instagram Comments [RANDOM - USA] [300] [Start Time: 0 - 1 Hour] [Speed: 150/Day]','19 hours 6 minutes',37.05,0,0,5,0,300,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸Instagram Comments [RANDOM - USA] [300] [Start Time: 0 - 1 Hour] [Speed: 150/Day]\"}','{\"en\": \"19 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(6816,1,6816,'2','',224,30,'2','1','🇺🇸Instagram Comments [CUSTOM - USA] [300] [Start Time: 0 - 1 Hour] [Speed: 150/Day]','18 hours 46 minutes',43.225,0,0,5,0,300,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸Instagram Comments [CUSTOM - USA] [300] [Start Time: 0 - 1 Hour] [Speed: 150/Day]\"}','{\"en\": \"18 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(6817,1,6817,'2','',207,12,'2','1','🌎 WW Instagram Growth Package [200] [30 Days]','🌎 WW Instagram Growth Package [200] [30 Days]',144,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Growth Package [200] [30 Days]\"}','{\"en\": \"🌎 WW Instagram Growth Package [200] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(6818,1,6818,'2','',208,3,'2','1','🌎 Instagram Growth Package [WW] [200] [30 Days]','🌎 Instagram Growth Package [WW] [200] [30 Days]',144,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 Instagram Growth Package [WW] [200] [30 Days]\"}','{\"en\": \"🌎 Instagram Growth Package [WW] [200] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(6820,1,6820,'2','',226,1,'2','1','🇪🇸 Instagram Engagement Package [SPAIN - BASIC] [READ DESCRIPTION]','6 hours 43 minutes',12.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸 Instagram Engagement Package [SPAIN - BASIC] [READ DESCRIPTION]\"}','{\"en\": \"6 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(6821,1,6821,'2','',226,2,'2','1','🇪🇸 Instagram Engagement Package [SPAIN - STANDARD] [READ DESCRIPTION]','🇪🇸 Instagram Engagement Package [SPAIN - STANDARD] [READ DESCRIPTION]',62.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸 Instagram Engagement Package [SPAIN - STANDARD] [READ DESCRIPTION]\"}','{\"en\": \"🇪🇸 Instagram Engagement Package [SPAIN - STANDARD] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6822,1,6822,'2','',226,3,'2','1','🇪🇸 Instagram Engagement Package [SPAIN - PRO] [READ DESCRIPTION]','🇪🇸 Instagram Engagement Package [SPAIN - PRO] [READ DESCRIPTION]',125,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸 Instagram Engagement Package [SPAIN - PRO] [READ DESCRIPTION]\"}','{\"en\": \"🇪🇸 Instagram Engagement Package [SPAIN - PRO] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6823,1,6823,'2','',226,4,'2','1','🇸🇪 Instagram Engagement Package [SWEDEN - BASIC] [READ DESCRIPTION]','🇸🇪 Instagram Engagement Package [SWEDEN - BASIC] [READ DESCRIPTION]',12.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪 Instagram Engagement Package [SWEDEN - BASIC] [READ DESCRIPTION]\"}','{\"en\": \"🇸🇪 Instagram Engagement Package [SWEDEN - BASIC] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6824,1,6824,'2','',226,5,'2','1','🇸🇪 Instagram Engagement Package [SWEDEN - STANDARD] [READ DESCRIPTION]','🇸🇪 Instagram Engagement Package [SWEDEN - STANDARD] [READ DESCRIPTION]',62.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪 Instagram Engagement Package [SWEDEN - STANDARD] [READ DESCRIPTION]\"}','{\"en\": \"🇸🇪 Instagram Engagement Package [SWEDEN - STANDARD] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6825,1,6825,'2','',226,6,'2','1','🇸🇪 Instagram Engagement Package [SWEDEN - PRO] [READ DESCRIPTION]','🇸🇪 Instagram Engagement Package [SWEDEN - PRO] [READ DESCRIPTION]',125,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇪 Instagram Engagement Package [SWEDEN - PRO] [READ DESCRIPTION]\"}','{\"en\": \"🇸🇪 Instagram Engagement Package [SWEDEN - PRO] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6826,1,6826,'2','',226,7,'2','1','🇫🇷 Instagram Engagement Package [FRANCE - BASIC] [READ DESCRIPTION]','50 hours 33 minutes',12.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Engagement Package [FRANCE - BASIC] [READ DESCRIPTION]\"}','{\"en\": \"50 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(6827,1,6827,'2','',226,8,'2','1','🇫🇷 Instagram Engagement Package [FRANCE - STANDARD] [READ DESCRIPTION]','🇫🇷 Instagram Engagement Package [FRANCE - STANDARD] [READ DESCRIPTION]',62.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Engagement Package [FRANCE - STANDARD] [READ DESCRIPTION]\"}','{\"en\": \"🇫🇷 Instagram Engagement Package [FRANCE - STANDARD] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6828,1,6828,'2','',226,9,'2','1','🇫🇷 Instagram Engagement Package [FRANCE - PRO] [READ DESCRIPTION]','🇫🇷 Instagram Engagement Package [FRANCE - PRO] [READ DESCRIPTION]',125,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Engagement Package [FRANCE - PRO] [READ DESCRIPTION]\"}','{\"en\": \"🇫🇷 Instagram Engagement Package [FRANCE - PRO] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6829,1,6829,'2','',226,10,'2','1','🇩🇪 Instagram Engagement Package [GERMANY - BASIC] [READ DESCRIPTION]','🇩🇪 Instagram Engagement Package [GERMANY - BASIC] [READ DESCRIPTION]',12.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Engagement Package [GERMANY - BASIC] [READ DESCRIPTION]\"}','{\"en\": \"🇩🇪 Instagram Engagement Package [GERMANY - BASIC] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6830,1,6830,'2','',226,13,'2','1','🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - BASIC] [READ DESCRIPTION]','8 hours 28 minutes',12.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - BASIC] [READ DESCRIPTION]\"}','{\"en\": \"8 hours 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(6831,1,6831,'2','',226,11,'2','1','🇩🇪 Instagram Engagement Package [GERMANY - STANDARD] [READ DESCRIPTION]','🇩🇪 Instagram Engagement Package [GERMANY - STANDARD] [READ DESCRIPTION]',62.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Engagement Package [GERMANY - STANDARD] [READ DESCRIPTION]\"}','{\"en\": \"🇩🇪 Instagram Engagement Package [GERMANY - STANDARD] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6832,1,6832,'2','',226,14,'2','1','🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - STANDARD] [READ DESCRIPTION]','20 hours 1 minute',62.5,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - STANDARD] [READ DESCRIPTION]\"}','{\"en\": \"20 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(6833,1,6833,'2','',226,12,'2','1','🇩🇪 Instagram Engagement Package [GERMANY - PRO] [READ DESCRIPTION]','🇩🇪 Instagram Engagement Package [GERMANY - PRO] [READ DESCRIPTION]',125,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Engagement Package [GERMANY - PRO] [READ DESCRIPTION]\"}','{\"en\": \"🇩🇪 Instagram Engagement Package [GERMANY - PRO] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6834,1,6834,'2','',226,15,'2','1','🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - PRO] [READ DESCRIPTION]','🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - PRO] [READ DESCRIPTION]',125,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - PRO] [READ DESCRIPTION]\"}','{\"en\": \"🇺🇸🇬🇧 Instagram Engagement Package [USA/UK - PRO] [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(6835,1,6835,'2','',206,1,'2','1','Threads Reshare [Refill: 30D] [Max: 20K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day] 💧⛔','14 hours 38 minutes',5,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Threads Reshare [Refill: 30D] [Max: 20K] [Start Time: 0-3 Hours] [Speed: Up to 1K/Day] 💧⛔\"}','{\"en\": \"14 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(6836,1,6836,'2','',216,37,'2','1','Instagram Followers [Max: 5M] [Refill: 365D] [Start Time: 0 - 1 Hour] [Speed: 25K/Day] ♻️💧⛔','21 hours 42 minutes',4.3938,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 5M] [Refill: 365D] [Start Time: 0 - 1 Hour] [Speed: 25K/Day] ♻️💧⛔\"}','{\"en\": \"21 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(6837,1,6837,'2','',216,112,'2','1','Instagram Followers [Max: 100K] [Refill: 365D] [Start Time: 0 - 1 Hr] [Speed: 25K/Day] ♻️💧⛔','36 hours 3 minutes',4.1875,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 100K] [Refill: 365D] [Start Time: 0 - 1 Hr] [Speed: 25K/Day] ♻️💧⛔\"}','{\"en\": \"36 hours 3 minutes\"}',1,1,0,NULL,NULL,0,0),
(6845,1,6845,'2','',240,3,'2','1','Instagram Uzbekistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','Instagram Uzbekistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]',5,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Uzbekistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"Instagram Uzbekistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}',1,1,0,NULL,NULL,0,0),
(6846,1,6846,'2','',240,4,'2','1','Instagram Turkmenistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','Instagram Turkmenistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]',4.4375,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Turkmenistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"Instagram Turkmenistan Likes [Max: 50K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}',1,1,0,NULL,NULL,0,0),
(7016,1,7016,'2','',241,39,'2','1','🇩🇪 🇦🇹 🇨🇭 Instagram Followers [GERMANY MIX] [NON DROP] [Start Time: 0-12 Hours]','1 hour 58 minutes',56.25,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 🇦🇹 🇨🇭 Instagram Followers [GERMANY MIX] [NON DROP] [Start Time: 0-12 Hours]\"}','{\"en\": \"1 hour 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(7017,1,7017,'2','',241,38,'2','1','🇩🇪 🇦🇹 🇨🇭 Instagram Likes [GERMANY MIX] [NON DROP] [Start Time: 0-12 Hours]','6 hours 21 minutes',46.25,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 🇦🇹 🇨🇭 Instagram Likes [GERMANY MIX] [NON DROP] [Start Time: 0-12 Hours]\"}','{\"en\": \"6 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(7038,1,7038,'2','',230,3,'2','1','Instagram Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: INSTANT]','35 minutes',0.0698,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 1M] [Start Time: 0-1 Hour] [Speed: INSTANT]\"}','{\"en\": \"35 minutes\"}',1,1,0,NULL,NULL,0,0),
(7099,1,7099,'2','',238,35,'2','1','Instagram Auto Likes [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⛔⚡🔥','9 minutes',0.225,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 5K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⛔⚡🔥\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(7109,1,7109,'2','',216,99,'2','1','Instagram Followers [SPAM ON] [Max: 250K] [Refill: 60 Days] [Start Time: 0-1 Hour] [Speed 15K/Day] ♻️','35 hours 43 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 250K] [Refill: 60 Days] [Start Time: 0-1 Hour] [Speed 15K/Day] ♻️\"}','{\"en\": \"35 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(7117,1,7117,'2','',211,50,'2','1','Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 200K/Day] ⚡⛔','1 hour 43 minutes',0.2375,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 200K/Day] ⚡⛔\"}','{\"en\": \"1 hour 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(7124,1,7124,'2','',208,1,'2','1','🌎 WW Instagram Growth Package [50] [30 Days]','🌎 WW Instagram Growth Package [50] [30 Days]',60,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Growth Package [50] [30 Days]\"}','{\"en\": \"🌎 WW Instagram Growth Package [50] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7125,1,7125,'2','',208,4,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [50] [30 Days]','🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [50] [30 Days]',72,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [50] [30 Days]\"}','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [50] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7126,1,7126,'2','',208,8,'2','1','🇸🇦 Arab Instagram Growth Package [50] [30 Days]','🇸🇦 Arab Instagram Growth Package [50] [30 Days]',60,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Arab Instagram Growth Package [50] [30 Days]\"}','{\"en\": \"🇸🇦 Arab Instagram Growth Package [50] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7127,1,7127,'2','',208,2,'2','1','🌎 WW Instagram Growth Package [100] [30 Days]','🌎 WW Instagram Growth Package [100] [30 Days]',90,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Growth Package [100] [30 Days]\"}','{\"en\": \"🌎 WW Instagram Growth Package [100] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7128,1,7128,'2','',208,5,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [100] [30 Days]','🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [100] [30 Days]',102,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [100] [30 Days]\"}','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Growth Package [100] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7129,1,7129,'2','',208,9,'2','1','🇸🇦 Arab Instagram Growth Package [100] [30 Days]','🇸🇦 Arab Instagram Growth Package [100] [30 Days]',96,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Arab Instagram Growth Package [100] [30 Days]\"}','{\"en\": \"🇸🇦 Arab Instagram Growth Package [100] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7130,1,7130,'2','',208,6,'2','1','🇧🇷 BR Instagram Growth Package [50] [30 Days]','🇧🇷 BR Instagram Growth Package [50] [30 Days]',60,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 BR Instagram Growth Package [50] [30 Days]\"}','{\"en\": \"🇧🇷 BR Instagram Growth Package [50] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7131,1,7131,'2','',208,7,'2','1','🇰🇷 South Korea Instagram Growth Package [50] [30 Days]','🇰🇷 South Korea Instagram Growth Package [50] [30 Days]',60,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 South Korea Instagram Growth Package [50] [30 Days]\"}','{\"en\": \"🇰🇷 South Korea Instagram Growth Package [50] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7134,1,7134,'2','',209,1,'2','1','Instagram Followers [NFT Accounts] [Max: 150] [Start Time: 0-1 Hour] [Speed: 100/Day]','Instagram Followers [NFT Accounts] [Max: 150] [Start Time: 0-1 Hour] [Speed: 100/Day]',250,0,0,1,0,150,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [NFT Accounts] [Max: 150] [Start Time: 0-1 Hour] [Speed: 100/Day]\"}','{\"en\": \"Instagram Followers [NFT Accounts] [Max: 150] [Start Time: 0-1 Hour] [Speed: 100/Day]\"}',1,1,0,NULL,NULL,0,0),
(7135,1,7135,'2','',224,3,'2','1','Instagram Comments [Ukraine Accounts] [CUSTOM] [Max: 20k] [Start Time: 0-1 Hour] [Speed: 100/Day]','30 hours 41 minutes',11.25,0,0,5,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Ukraine Accounts] [CUSTOM] [Max: 20k] [Start Time: 0-1 Hour] [Speed: 100/Day]\"}','{\"en\": \"30 hours 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(7159,1,7159,'2','',209,2,'2','1','Instagram Followers [NFT Accounts] [500 Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]','Instagram Followers [NFT Accounts] [500 Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]',106.25,0,0,10,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [NFT Accounts] [500 Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]\"}','{\"en\": \"Instagram Followers [NFT Accounts] [500 Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]\"}',1,1,0,NULL,NULL,0,0),
(7160,1,7160,'2','',209,3,'2','1','Instagram Followers [NFT Accounts] [1K Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]','6 minutes',106.25,0,0,10,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [NFT Accounts] [1K Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(7161,1,7161,'2','',209,4,'2','1','Instagram Followers [NFT Accounts] [2-3K Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]','Instagram Followers [NFT Accounts] [2-3K Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]',300,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [NFT Accounts] [2-3K Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]\"}','{\"en\": \"Instagram Followers [NFT Accounts] [2-3K Package] [Refill: No] [Start Time: 0 - 12 Hours] [Speed: 50 - 100]\"}',1,1,0,NULL,NULL,0,0),
(7174,1,7174,'2','',223,8,'2','1','Instagram Mentions [User Followers] [Refill: No] [Max: 20K] [Start Time: 0-12 Hours] [Speed: 6-48 Hours to Complete]','Instagram Mentions [User Followers] [Refill: No] [Max: 20K] [Start Time: 0-12 Hours] [Speed: 6-48 Hours to Complete]',3.25,0,0,1000,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [User Followers] [Refill: No] [Max: 20K] [Start Time: 0-12 Hours] [Speed: 6-48 Hours to Complete]\"}','{\"en\": \"Instagram Mentions [User Followers] [Refill: No] [Max: 20K] [Start Time: 0-12 Hours] [Speed: 6-48 Hours to Complete]\"}',1,1,0,NULL,NULL,0,0),
(7178,1,7178,'2','',215,1,'2','1','Instagram Power Likes [Last 5 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]','1 hour 14 minutes',3.9375,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Likes [Last 5 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]\"}','{\"en\": \"1 hour 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(7179,1,7179,'2','',215,2,'2','1','Instagram Power Likes [Last 10 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]','4 hours 25 minutes',8.125,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Likes [Last 10 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]\"}','{\"en\": \"4 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(7180,1,7180,'2','',215,3,'2','1','Instagram Power Likes [Last 15 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]','3 minutes',12.1875,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Likes [Last 15 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(7181,1,7181,'2','',215,4,'2','1','Instagram Power Likes [Last 20 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]','26 minutes',16.25,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Likes [Last 20 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]\"}','{\"en\": \"26 minutes\"}',1,1,0,NULL,NULL,0,0),
(7182,1,7182,'2','',215,5,'2','1','Instagram Power Likes [Last 25 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]','34 hours 20 minutes',20.3125,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Likes [Last 25 Posts] [Package] [Non Drop] [Max: 22K] [Start Time: 0-1 Hour] [Speed: 5-10K/Day]\"}','{\"en\": \"34 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(7188,1,7188,'2','',223,20,'2','1','Instagram Mentions [Single Person] [Username] [Refill: No] [Max: 20K] [Start Time: 0-24 Hours] [Speed: 10K/Day]','118 hours 42 minutes',36.25,0,0,5,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [Single Person] [Username] [Refill: No] [Max: 20K] [Start Time: 0-24 Hours] [Speed: 10K/Day]\"}','{\"en\": \"118 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(7189,1,7189,'2','',223,17,'2','1','Instagram Mentions [Five Persons] [Username] [Refill: No] [Max: 20K] [Start Time: 0-24 Hours] [Speed: 10K/Day]','69 hours 33 minutes',31.25,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [Five Persons] [Username] [Refill: No] [Max: 20K] [Start Time: 0-24 Hours] [Speed: 10K/Day]\"}','{\"en\": \"69 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(7190,1,7190,'2','',223,18,'2','1','Instagram Mentions [Custom List] [Single Person] [Refill: No] [Start Time: 0-10 Hours] [Speed: 10-20K/Day]','40 hours 53 minutes',36.25,0,0,5,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [Custom List] [Single Person] [Refill: No] [Start Time: 0-10 Hours] [Speed: 10-20K/Day]\"}','{\"en\": \"40 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(7191,1,7191,'2','',223,16,'2','1','Instagram Mentions [Custom List] [Five Persons] [Refill: No] [Start Time: 0-10 Hours] [Speed: 10-20K/Day]','2 hours 17 minutes',30,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Mentions [Custom List] [Five Persons] [Refill: No] [Start Time: 0-10 Hours] [Speed: 10-20K/Day]\"}','{\"en\": \"2 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(7204,1,7204,'2','',210,8,'2','1','Instagram Subscription [Speed: 1 Month] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]','Instagram Subscription [Speed: 1 Month] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]',71.25,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Subscription [Speed: 1 Month] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]\"}','{\"en\": \"Instagram Subscription [Speed: 1 Month] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]\"}',1,1,0,NULL,NULL,0,0),
(7205,1,7205,'2','',210,10,'2','1','Instagram Subscription [Speed: 10 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]','Instagram Subscription [Speed: 10 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]',23.75,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Subscription [Speed: 10 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]\"}','{\"en\": \"Instagram Subscription [Speed: 10 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]\"}',1,1,0,NULL,NULL,0,0),
(7206,1,7206,'2','',210,11,'2','1','Instagram Subscription [Speed: 5 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]','114 hours 26 minutes',11.875,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Subscription [Speed: 5 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]\"}','{\"en\": \"114 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(7207,1,7207,'2','',210,9,'2','1','Instagram Subscription [Speed: 2 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]','28 hours 2 minutes',4.75,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Subscription [Speed: 2 Days] [Start Time: 0-4 Hours] [100 Followers + 100 Likes + 20-30 Comments + Saves + Story Views]\"}','{\"en\": \"28 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(7220,1,7220,'2','',216,3,'2','1','Instagram Followers [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 5K/D] 💧⛔♻️','8 hours 52 minutes',4.6875,0,0,50,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 5K/D] 💧⛔♻️\"}','{\"en\": \"8 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(7236,1,7236,'2','',217,66,'2','1','Instagram Followers [WORKING] [Refill: No] [Max: 1M] [Start Time: 0 - 1Hr] [Speed: 100K/D] 💧⛔️','4 hours 13 minutes',0.9075,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [WORKING] [Refill: No] [Max: 1M] [Start Time: 0 - 1Hr] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"4 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(7444,1,7444,'2','',207,20,'2','1','🇺🇸🇪🇺Instagram Story Views [USA/Europe] [Refill: No] [Max: 10K] [Start Time: 0-4 Hours] [Speed: 500-3K/Day]','6 hours 22 minutes',12.5,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇪🇺Instagram Story Views [USA/Europe] [Refill: No] [Max: 10K] [Start Time: 0-4 Hours] [Speed: 500-3K/Day]\"}','{\"en\": \"6 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(7445,1,7445,'2','',207,21,'2','1','🇺🇸🇪🇺Instagram Likes [USA/Europe] [Non Drop] [Refill: No] [Max: 15K] [Start Time: 0-4 Hours] [Speed: 1.5K/Day]','3 hours 27 minutes',13.75,0,0,100,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇪🇺Instagram Likes [USA/Europe] [Non Drop] [Refill: No] [Max: 15K] [Start Time: 0-4 Hours] [Speed: 1.5K/Day]\"}','{\"en\": \"3 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(7446,1,7446,'2','',207,22,'2','1','🇺🇸🇪🇺Instagram Followers [USA/Europe] [Non Drop] [Refill: No] [Max: 15K] [Start Time: 0-4 Hours] [Speed: 1.5K/Day]','10 hours 55 minutes',32.5,0,0,100,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸🇪🇺Instagram Followers [USA/Europe] [Non Drop] [Refill: No] [Max: 15K] [Start Time: 0-4 Hours] [Speed: 1.5K/Day]\"}','{\"en\": \"10 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(7448,1,7448,'2','',217,64,'2','1','Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0 -1 Hr] [Speed: 100K/D] ♻️💧','11 hours 34 minutes',0.585,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0 -1 Hr] [Speed: 100K/D] ♻️💧\"}','{\"en\": \"11 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(7455,1,7455,'2','',212,4,'2','1','Instagram Likes [Refill: 90D] [Max: 1M] [Start time: 0 - 1 Hr] [Speed: 200K/D] 💧⛔️♻️','1 hour 10 minutes',0.2,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 90D] [Max: 1M] [Start time: 0 - 1 Hr] [Speed: 200K/D] 💧⛔️♻️\"}','{\"en\": \"1 hour 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(7456,1,7456,'2','',212,28,'2','1','Instagram Likes [Bots] [Refill: 30 Days] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 30-60K/Day] ♻️','21 minutes',0.2375,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Bots] [Refill: 30 Days] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 30-60K/Day] ♻️\"}','{\"en\": \"21 minutes\"}',1,1,0,NULL,NULL,0,0),
(7460,1,7460,'2','',216,100,'2','1','Instagram Followers [Refill: 30 Days] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 50K/Day] ♻️','10 hours 7 minutes',4.3454,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 1M] [Start Time: 0-1 Hour] [Speed: 50K/Day] ♻️\"}','{\"en\": \"10 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(7461,1,7461,'2','',216,111,'2','1','Instagram Followers REAL LOOKING [Refill: 30 Days] [Max: 100k] [Start Time: 0-1 Hour] [Speed: Up to 100K/Day] ⛔💧','10 hours 51 minutes',12.5,0,0,30,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers REAL LOOKING [Refill: 30 Days] [Max: 100k] [Start Time: 0-1 Hour] [Speed: Up to 100K/Day] ⛔💧\"}','{\"en\": \"10 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(7464,1,7464,'2','',217,95,'2','1','Instagram Followers [10-20% Drop] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day]','16 hours 59 minutes',2.1932,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [10-20% Drop] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day]\"}','{\"en\": \"16 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(7465,1,7465,'2','',217,21,'2','1','Instagram Followers [10-20% Drop] [Refill: No] [Max: 15K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day]','53 hours 25 minutes',0.6875,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [10-20% Drop] [Refill: No] [Max: 15K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day]\"}','{\"en\": \"53 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(7466,1,7466,'2','',217,104,'2','1','Instagram Followers [10-20% Drop] [Refill: No] [Max: 300K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day]','8 hours 54 minutes',2.0637,0,0,20,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [10-20% Drop] [Refill: No] [Max: 300K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day]\"}','{\"en\": \"8 hours 54 minutes\"}',1,1,0,NULL,NULL,0,0),
(7467,1,7467,'2','',217,110,'2','1','Instagram Followers [15-20% Drop] [Refill: No] [Max: 300K] [Start Time: 0-1 Hour] [Speed: 30-50K/Day]','6 hours 34 minutes',2.1402,0,0,20,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [15-20% Drop] [Refill: No] [Max: 300K] [Start Time: 0-1 Hour] [Speed: 30-50K/Day]\"}','{\"en\": \"6 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(7468,1,7468,'2','',217,108,'2','1','Instagram Followers [15-20% Drop] [Refill: No] [Max: 3M] [Start Time: 0-1 Hour] [Speed: 30-50K/Day]','7 hours 33 minutes',2.6476,0,0,20,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [15-20% Drop] [Refill: No] [Max: 3M] [Start Time: 0-1 Hour] [Speed: 30-50K/Day]\"}','{\"en\": \"7 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(7469,1,7469,'2','',216,101,'2','1','Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day] ♻️','69 hours 52 minutes',2.79,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day] ♻️\"}','{\"en\": \"69 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(7470,1,7470,'2','',216,103,'2','1','Instagram Followers [Refill: 30 Days] [SPAM ON : WAITING / SPAM OFF SUCCESS] [AI] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day] 💧♻️⛔️','27 minutes',3.375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30 Days] [SPAM ON : WAITING / SPAM OFF SUCCESS] [AI] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 10-15K/Day] 💧♻️⛔️\"}','{\"en\": \"27 minutes\"}',1,1,0,NULL,NULL,0,0),
(7496,1,7496,'2','',219,9,'2','1','Instagram RAL™ Likes [MALE] [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧','1 hour',7.125,0,0,30,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAL™ Likes [MALE] [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧\"}','{\"en\": \"1 hour\"}',1,1,0,NULL,NULL,0,0),
(7497,1,7497,'2','',219,10,'2','1','Instagram RAF™ Followers [FEMALE] [Refill: No Drop] [Max: 7K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧','4 hours 22 minutes',27.9375,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAF™ Followers [FEMALE] [Refill: No Drop] [Max: 7K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧\"}','{\"en\": \"4 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(7498,1,7498,'2','',219,11,'2','1','Instagram RAF™ Followers [MALE] [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧','4 hours 34 minutes',27.9375,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAF™ Followers [MALE] [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧\"}','{\"en\": \"4 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(7499,1,7499,'2','',219,3,'2','1','Instagram Likes RAU™ [USA 🇺🇸] [Max: 7K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧','3 hours 49 minutes',3.2,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes RAU™ [USA 🇺🇸] [Max: 7K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: 1.5K/D] 💧\"}','{\"en\": \"3 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(7507,1,7507,'2','',219,5,'2','1','Instagram USA Likes [Refill: No Drop] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 💧','7 minutes',2.72,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram USA Likes [Refill: No Drop] [Max: 2K] [Start Time: 0-1 Hour] [Speed: 2K/Hour] 💧\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(7508,1,7508,'2','',211,45,'2','1','Instagram Likes [Refill: 30D Auto] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D]','16 hours 38 minutes',0.1188,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D Auto] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D]\"}','{\"en\": \"16 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(7514,1,7514,'2','',207,65,'2','1','🇺🇸 Instagram Followers [USA] [Refill: 30 Days] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 5K/Day] ♻️','3 hours 27 minutes',4.1875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill: 30 Days] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"3 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(7515,1,7515,'2','',207,66,'2','1','🇺🇸 Instagram Likes [USA] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 5K/Day]','2 hours 27 minutes',2.325,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Refill: No] [Max: 5K] [Start Time: 0-1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"2 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(7518,1,7518,'2','',220,16,'2','1','Instagram Views [Max: 100K] [Start Time: INSTANT] [Speed: 3k/Min]','5 minutes',0.2562,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [Max: 100K] [Start Time: INSTANT] [Speed: 3k/Min]\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(7524,1,7524,'2','',232,8,'2','1','Instagram Reach + Impressions [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]','3 minutes',0.5,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(7525,1,7525,'2','',232,9,'2','1','Instagram Reach + Impressions + Profile Visits [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]','10 minutes',0.55,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions + Profile Visits [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(7526,1,7526,'2','',233,1,'2','1','Instagram Engagement + Shares [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]','1 minute',0.425,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Engagement + Shares [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]\"}','{\"en\": \"1 minute\"}',1,1,0,NULL,NULL,0,0),
(7527,1,7527,'2','',233,4,'2','1','Instagram Engagement + Shares + Reach + Impressions [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]','59 minutes',0.85,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Engagement + Shares + Reach + Impressions [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]\"}','{\"en\": \"59 minutes\"}',1,1,0,NULL,NULL,0,0),
(7528,1,7528,'2','',233,5,'2','1','Instagram Engagement + Shares + Reach + Impressions + Profile Visits [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]','1 minute',0.8925,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Engagement + Shares + Reach + Impressions + Profile Visits [Max: 100K] [Start Time: INSTANT] [Speed: 100k/Hr]\"}','{\"en\": \"1 minute\"}',1,1,0,NULL,NULL,0,0),
(7530,1,7530,'2','',238,52,'2','1','Instagram Auto Likes [Refill: No] [Max: 10K] [Start Time: 0-1 Hours] [Speed: 20K/Day] 🔥⛔','31 minutes',0.13,0,0,100,0,2500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 10K] [Start Time: 0-1 Hours] [Speed: 20K/Day] 🔥⛔\"}','{\"en\": \"31 minutes\"}',1,1,0,NULL,NULL,0,0),
(7531,1,7531,'2','',239,27,'2','1','Instagram Auto Reel Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧','4 minutes',1.3516,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Reel Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day] ⚡💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(7532,1,7532,'2','',211,46,'2','1','Instagram Likes [Refill: 30D] [200K] [Start Time: Instant] [Speed: 10K/D] ♻️💧⛔','61 hours 40 minutes',0.2503,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [200K] [Start Time: Instant] [Speed: 10K/D] ♻️💧⛔\"}','{\"en\": \"61 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(7536,1,7536,'2','',230,8,'2','1','Instagram Reach + Impressions [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 250K/Day]','4 minutes',0.05,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions [Max: 1M] [Start Time: 0 - 1 Hour] [Speed: 250K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(7537,1,7537,'2','',232,3,'2','1','Instagram Reach + Impressions [1M] [Start Time: 0 - 1 Hour] [Speed: 250K/Day] ⛔💧','14 minutes',0.05,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + Impressions [1M] [Start Time: 0 - 1 Hour] [Speed: 250K/Day] ⛔💧\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(7538,1,7538,'2','',217,44,'2','1','Instagram Followers [5M] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 100K/D]💧⛔','3 hours 33 minutes',1.875,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [5M] [Refill: No] [Start Time: 0 - 3 Hrs] [Speed: 100K/D]💧⛔\"}','{\"en\": \"3 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(7539,1,7539,'2','',216,34,'2','1','Instagram Followers [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 50K/Day] ♻️💧','30 hours 36 minutes',3.0282,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 50K/Day] ♻️💧\"}','{\"en\": \"30 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(7540,1,7540,'2','',213,41,'2','1','🇨🇳 Instagram Likes [CHINA] [Refill: No] [Max: 6K] [Start Time: Instant] [Speed: 3K/Day]','🇨🇳 Instagram Likes [CHINA] [Refill: No] [Max: 6K] [Start Time: Instant] [Speed: 3K/Day]',1.5,0,0,20,0,6000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇨🇳 Instagram Likes [CHINA] [Refill: No] [Max: 6K] [Start Time: Instant] [Speed: 3K/Day]\"}','{\"en\": \"🇨🇳 Instagram Likes [CHINA] [Refill: No] [Max: 6K] [Start Time: Instant] [Speed: 3K/Day]\"}',1,1,0,NULL,NULL,0,0),
(7550,1,7550,'2','',238,14,'2','1','Instagram Auto Likes [Max: 50K] [BOTS] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 3K/Day] ⛔','1 hour 28 minutes',0.2,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 50K] [BOTS] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 3K/Day] ⛔\"}','{\"en\": \"1 hour 28 minutes\"}',1,1,0,NULL,NULL,0,0),
(7563,1,7563,'2','',211,30,'2','1','Instagram Likes [Max: 10K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 10K/Hour] 💧','17 minutes',0.1125,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 10K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 10K/Hour] 💧\"}','{\"en\": \"17 minutes\"}',1,1,0,NULL,NULL,0,0),
(7577,1,7577,'2','',229,53,'2','1','Instagram Story TAG TAPS [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','12 hours 24 minutes',10.2486,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story TAG TAPS [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"12 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(7583,1,7583,'2','',211,53,'2','1','Instagram Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡🔥⛔','1 hour 1 minute',0.1016,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 50K] [Start Time: 0-1 Hour] [Speed: INSTANT] 💧⚡🔥⛔\"}','{\"en\": \"1 hour 1 minute\"}',1,1,0,NULL,NULL,0,0),
(7585,1,7585,'2','',211,43,'2','1','Instagram Likes [Max: 50K] [Start Time: 0 - 1 Hours] [Speed: 50K Per Day] 💧⛔','11 minutes',0.3528,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 50K] [Start Time: 0 - 1 Hours] [Speed: 50K Per Day] 💧⛔\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(7586,1,7586,'2','',238,20,'2','1','Instagram Auto Likes [Refill: 30 Days] [10K] [Start Time: Instant] [Speed: 10K/Day] ⛔♻️','8 minutes',0.225,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: 30 Days] [10K] [Start Time: Instant] [Speed: 10K/Day] ⛔♻️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(7587,1,7587,'2','',224,27,'2','1','Instagram Comments [Custom] [Start Time: 0 - 1 Hour] [Speed: 5K/Day] [Refill: Non Drop]','2 hours 17 minutes',7.5,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Custom] [Start Time: 0 - 1 Hour] [Speed: 5K/Day] [Refill: Non Drop]\"}','{\"en\": \"2 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(7589,1,7589,'2','',220,20,'2','1','Instagram Photo Views + Impressions [Max: 500K] [Start Time: 0-1 Hour] [Speed: 500K/D] ⛔','27 minutes',0.0375,0,0,100,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Photo Views + Impressions [Max: 500K] [Start Time: 0-1 Hour] [Speed: 500K/D] ⛔\"}','{\"en\": \"27 minutes\"}',1,1,0,NULL,NULL,0,0),
(7590,1,7590,'2','',230,1,'2','1','Instagram Impressions [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D]','4 minutes',0.0194,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Impressions [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: 50K/D]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(7591,1,7591,'2','',217,48,'2','1','Instagram Followers [Max 10M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 500K/D] 💧⛔','2 hours 53 minutes',0.675,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 10M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 500K/D] 💧⛔\"}','{\"en\": \"2 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(7592,1,7592,'2','',216,56,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 25K/D] ♻️💧⛔','1 hour 37 minutes',2.7032,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 25K/D] ♻️💧⛔\"}','{\"en\": \"1 hour 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(7643,1,7643,'2','',207,67,'2','1','⚠️🔥🎇 Instagram Custom Comments [AFRO-AMERICANS] [USA]','2 hours 39 minutes',144.375,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇 Instagram Custom Comments [AFRO-AMERICANS] [USA]\"}','{\"en\": \"2 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(7644,1,7644,'2','',207,68,'2','1','⚠️🔥🎇 Instagram Random Comments [AFRO-AMERICAN] [USA]','2 hours 57 minutes',165,0,0,5,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"⚠️🔥🎇 Instagram Random Comments [AFRO-AMERICAN] [USA]\"}','{\"en\": \"2 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(7669,1,7669,'2','',229,33,'2','1','Instagram Story Likes [100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Day]','4 hours 18 minutes',0.225,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Likes [100K] [Start Time: 0 - 1 Hour] [Speed: 50K/Day]\"}','{\"en\": \"4 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(7670,1,7670,'2','',229,38,'2','1','Instagram Story \"YES\" Poll Votes [Max: 100K] [Start Time: 0-1 Hour] [Speed: 50K/Day]','4 hours 21 minutes',0.1625,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story \\\"YES\\\" Poll Votes [Max: 100K] [Start Time: 0-1 Hour] [Speed: 50K/Day]\"}','{\"en\": \"4 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(7671,1,7671,'2','',229,39,'2','1','Instagram Story \"NO\" Poll Votes [Max: 100K] [Start Time: 0-1 Hour] [Speed: 50K/Day]','4 hours 21 minutes',0.1625,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story \\\"NO\\\" Poll Votes [Max: 100K] [Start Time: 0-1 Hour] [Speed: 50K/Day]\"}','{\"en\": \"4 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(7672,1,7672,'2','',231,3,'2','1','Instagram Saves [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧','4 hours 50 minutes',0.0024,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day] 💧\"}','{\"en\": \"4 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(7673,1,7673,'2','',207,41,'2','1','Instagram Followers FEMALE TOP ACCOUNTS [PRICE IS FOR 300 FOLLOWERS] [Max: 300] [Start Time: 0-9 Hours] [Speed: 300/Day]','21 hours 12 minutes',11.4,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers FEMALE TOP ACCOUNTS [PRICE IS FOR 300 FOLLOWERS] [Max: 300] [Start Time: 0-9 Hours] [Speed: 300/Day]\"}','{\"en\": \"21 hours 12 minutes\"}',1,1,0,NULL,NULL,0,0),
(7682,1,7682,'2','',225,6,'2','1','Instagram FEMALE Comments [Random 100 Comments] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','14 hours 50 minutes',9,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 100 Comments] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"14 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(7683,1,7683,'2','',225,7,'2','1','Instagram FEMALE Comments [Random 200 Comments] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','Instagram FEMALE Comments [Random 200 Comments] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',12,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 200 Comments] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"Instagram FEMALE Comments [Random 200 Comments] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(7684,1,7684,'2','',225,11,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 40 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','8 hours 21 minutes',6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 40 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"8 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(7685,1,7685,'2','',225,12,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 100 Comments] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','17 hours 48 minutes',9,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 100 Comments] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"17 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(7686,1,7686,'2','',225,18,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','13 hours 43 minutes',9,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"13 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(7687,1,7687,'2','',225,19,'2','1','🌎 WW Instagram Power Comments [10K+ Followers] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','119 hours 27 minutes',12,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Power Comments [10K+ Followers] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"119 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(7688,1,7688,'2','',225,23,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','15 hours 30 minutes',6.6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"15 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(7689,1,7689,'2','',225,24,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','97 hours 23 minutes',9,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"97 hours 23 minutes\"}',1,1,0,NULL,NULL,0,0),
(7690,1,7690,'2','',225,25,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',10.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(7691,1,7691,'2','',225,38,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',8.4,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(7692,1,7692,'2','',225,39,'2','1','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',10.2,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇸🇦 Instagram Power Comments [10K+ Followers] [Random ARABIC 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(7693,1,7693,'2','',224,33,'2','1','Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 10/Hour]','Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 10/Hour]',6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}',1,1,0,NULL,NULL,0,0),
(7694,1,7694,'2','',224,34,'2','1','Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 10/Hour]','Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 10/Hour]',9,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}',1,1,0,NULL,NULL,0,0),
(7695,1,7695,'2','',224,35,'2','1','Instagram Power Comments [10K+ Followers] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 10/Hour]','Instagram Power Comments [10K+ Followers] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 10/Hour]',12,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}','{\"en\": \"Instagram Power Comments [10K+ Followers] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 10/Hour]\"}',1,1,0,NULL,NULL,0,0),
(7696,1,7696,'2','',207,4,'2','1','🌎 Instagram Power Comments [10K+ Followers] [WW] [Random 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','17 hours 21 minutes',7.2,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 Instagram Power Comments [10K+ Followers] [WW] [Random 80 Comments] [EXPLORE PAGE] [Max: 80] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"17 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(7697,1,7697,'2','',207,5,'2','1','🌎 Instagram Power Comments [10K+ Followers] [WW] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','51 hours 41 minutes',12,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 Instagram Power Comments [10K+ Followers] [WW] [Random 200 Comments] [EXPLORE PAGE] [Max: 200] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"51 hours 41 minutes\"}',1,1,0,NULL,NULL,0,0),
(7698,1,7698,'2','',207,7,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','10 hours 47 minutes',6.6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"10 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(7699,1,7699,'2','',207,8,'2','1','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',10.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇺🇸 / 🇬🇧 USA - UK Instagram Power Comments [10K+ Followers] [Random 100 Comments] [EXPLORE PAGE] [Max: 100] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(7700,1,7700,'2','',207,11,'2','1','🌎 WW Instagram Growth Package [50] [30 Days]','🌎 WW Instagram Growth Package [50] [30 Days]',60,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌎 WW Instagram Growth Package [50] [30 Days]\"}','{\"en\": \"🌎 WW Instagram Growth Package [50] [30 Days]\"}',1,1,0,NULL,NULL,0,0),
(7701,1,7701,'2','',235,9,'2','1','Instagram Profile Visits + Reach [Max: 12K] [Start Time: 0 to 1 Hour] [Speed: 12K/Day] ⛔️💧','5 minutes',0.0945,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Visits + Reach [Max: 12K] [Start Time: 0 to 1 Hour] [Speed: 12K/Day] ⛔️💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(7702,1,7702,'2','',232,5,'2','1','Instagram Profile Reach [Max: 12K] [Start Time: 0 to 1 Hour] [Speed: 12K/Day] ⛔️💧','2 minutes',0.0945,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Reach [Max: 12K] [Start Time: 0 to 1 Hour] [Speed: 12K/Day] ⛔️💧\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(7703,1,7703,'2','',238,30,'2','1','Instagram Auto Likes [Refill: Lifetime Guaranteed] [Max: 100K] [Start Time: 1 Hour] [Speed: 10K/Day] ♻️','9 minutes',0.225,0,0,50,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: Lifetime Guaranteed] [Max: 100K] [Start Time: 1 Hour] [Speed: 10K/Day] ♻️\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(7742,1,7742,'2','',211,34,'2','1','Instagram Likes [Max: 100K] [Refill: 30] [Start Time: 0 - 1 Hour] [Speed: 30K/Hour]','13 minutes',0.4125,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 100K] [Refill: 30] [Start Time: 0 - 1 Hour] [Speed: 30K/Hour]\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(7750,1,7750,'2','',211,41,'2','1','Instagram Likes [80% FEMALE] [Refill: LIFETIME GUARANTEED] [Max: 25K] [Start Time: Instant] [Speed: 10K/Hour]','2 hours 53 minutes',0.5625,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [80% FEMALE] [Refill: LIFETIME GUARANTEED] [Max: 25K] [Start Time: Instant] [Speed: 10K/Hour]\"}','{\"en\": \"2 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(7757,1,7757,'2','',238,19,'2','1','Instagram Auto Likes [Max: 10K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 10K/Hour]','8 minutes',0.225,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 10K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 10K/Hour]\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(7783,1,7783,'2','',238,33,'2','1','Instagram Auto Likes [Refill: 30D] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 200K/Day] ⚡⛔','1 hour 37 minutes',0.4125,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: 30D] [Max: 200K] [Start Time: 0-1 Hour] [Speed: 200K/Day] ⚡⛔\"}','{\"en\": \"1 hour 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(7787,1,7787,'2','',211,40,'2','1','Instagram Likes [Refill: 30D] [Max: 100K] [Start Time: Instant - 1 Hour] [Speed: 30K/D] ⚡💧⛔️','8 minutes',0.3125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 100K] [Start Time: Instant - 1 Hour] [Speed: 30K/D] ⚡💧⛔️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(7788,1,7788,'2','',211,29,'2','1','Instagram Likes [Refill: 90D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day] ♻️ ⛔ 💧','25 minutes',0.1609,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 90D] [Max: 150K] [Start Time: 0-1 Hr] [Speed: 150K/Day] ♻️ ⛔ 💧\"}','{\"en\": \"25 minutes\"}',1,1,0,NULL,NULL,0,0),
(7789,1,7789,'2','',212,31,'2','1','Instagram Likes [Refill: No] [Max: 30K] [Start Time: 0 - 1 Hour] [Speed: 30K/Day] 💧⛔️','11 minutes',0.364,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 30K] [Start Time: 0 - 1 Hour] [Speed: 30K/Day] 💧⛔️\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(7790,1,7790,'2','',217,29,'2','1','Instagram Followers [Refill: No] [Max: 500K] [Start Time: 0 - 2 Hrs] [Speed: Up to 50K/D]💧','28 hours 2 minutes',1.05,0,0,50,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 500K] [Start Time: 0 - 2 Hrs] [Speed: Up to 50K/D]💧\"}','{\"en\": \"28 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(7791,1,7791,'2','',207,17,'2','1','Instagram RAF™ Followers [Refill: No Drop] [Max: 10K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧','4 hours 12 minutes',21.875,0,0,50,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAF™ Followers [Refill: No Drop] [Max: 10K] [Start Time: 0-8 Hours] [Speed: 1K/Day] ⚡💧\"}','{\"en\": \"4 hours 12 minutes\"}',1,1,0,NULL,NULL,0,0),
(7793,1,7793,'2','',220,54,'2','1','Instagram Views [All Posts] [Max: 10M] [Start Time: 0-5 Minutes] [Speed:100K/Hour] 💧','3 minutes',1.3433,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Posts] [Max: 10M] [Start Time: 0-5 Minutes] [Speed:100K/Hour] 💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(7795,1,7795,'2','',211,31,'2','1','Instagram Likes [Refill: No] [Max: 80K] [Start Time: 0 - 1 Hour] [Speed: 80K/Day] 💧','20 minutes',0.225,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 80K] [Start Time: 0 - 1 Hour] [Speed: 80K/Day] 💧\"}','{\"en\": \"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(7796,1,7796,'2','',212,25,'2','1','Instagram Likes [Refill: 30D] [Max: 250K] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧⛔️','1 hour 13 minutes',0.1875,0,0,100,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 250K] [Start Time: 0 - 1 Hour] [Speed: 100K/Day] 💧⛔️\"}','{\"en\": \"1 hour 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(7797,1,7797,'2','',212,17,'2','1','Instagram Likes [BOTS] [Refill: No] [Max: 30K] [Start time: Instant] [Speed: 30K/Day]','7 minutes',0.2448,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [BOTS] [Refill: No] [Max: 30K] [Start time: Instant] [Speed: 30K/Day]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(7813,1,7813,'2','',207,2,'2','1','🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','25 hours 57 minutes',5.1,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"25 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(7814,1,7814,'2','',225,28,'2','1','🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','22 hours 47 minutes',5.1,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"22 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(7815,1,7815,'2','',225,26,'2','1','🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','13 hours 29 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 5 Comments] [EXPLORE PAGE] [Max: 5] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"13 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(7816,1,7816,'2','',225,27,'2','1','🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',3.24,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 10 Comments] [EXPLORE PAGE] [Max: 10] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(7817,1,7817,'2','',225,29,'2','1','🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','48 hours 43 minutes',6.6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Power Comments [10K+ Followers] [BR] [Random 40 Comments] [EXPLORE PAGE] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"48 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(7823,1,7823,'2','',239,7,'2','1','Instagram Auto Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day]','3 minutes',0.2,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 1M] [Start Time: 15 Minutes] [Speed: 5M/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(7829,1,7829,'2','',241,7,'2','1','🇺🇸 Instagram Likes [USA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','13 minutes',3.875,0,0,20,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(7830,1,7830,'2','',241,13,'2','1','🇺🇸 Instagram Followers [USA] [Start Time: 0 - 1 Hour] [Speed: 4K/Day]','10 hours 59 minutes',6.588,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Start Time: 0 - 1 Hour] [Speed: 4K/Day]\"}','{\"en\": \"10 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(7831,1,7831,'2','',241,10,'2','1','🇺🇸 Instagram Followers [USA] [Refill: 60 Days] [Start Time: 0 - 1 Hour] [Speed: 100/Day]','5 hours 39 minutes',6.75,0,0,10,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill: 60 Days] [Start Time: 0 - 1 Hour] [Speed: 100/Day]\"}','{\"en\": \"5 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(7832,1,7832,'2','',241,36,'2','1','🇺🇸 Instagram Comments [USA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','29 hours 1 minute',60,0,0,5,0,50,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Comments [USA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"29 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(7833,1,7833,'2','',241,23,'2','1','🇮🇹 Instagram Likes [ITALY] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','15 minutes',3.96,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹 Instagram Likes [ITALY] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(7834,1,7834,'2','',241,33,'2','1','🇮🇹 Instagram Followers [ITALY] [Start Time: 0 - 1 Hour] [Speed: 500/Day]','2 hours 30 minutes',7.44,0,0,10,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹 Instagram Followers [ITALY] [Start Time: 0 - 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"2 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(7835,1,7835,'2','',241,24,'2','1','🇪🇸 Instagram Likes [SPAIN] [Start Time: 0 - 1 Hour] [Speed: 500/Day]','16 minutes',3.96,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸 Instagram Likes [SPAIN] [Start Time: 0 - 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(7836,1,7836,'2','',241,34,'2','1','🇪🇸 Instagram Followers [SPAIN] [Start Time: 0 - 1 Hour] [Speed: 500/Day]','3 hours 30 minutes',7.44,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇸 Instagram Followers [SPAIN] [Start Time: 0 - 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"3 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(7837,1,7837,'2','',241,31,'2','1','🇪🇺🇺🇸 Instagram Likes [EU/US] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]','13 minutes',5.04,0,0,20,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇺🇺🇸 Instagram Likes [EU/US] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(7838,1,7838,'2','',241,35,'2','1','🇪🇺🇺🇸 Instagram Followers [EU/US] [Start Time: 0 - 1 Hour] [Speed: 500/Day][NO REFILL/NO REFUND]','2 hours 40 minutes',7.44,0,0,20,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇺🇺🇸 Instagram Followers [EU/US] [Start Time: 0 - 1 Hour] [Speed: 500/Day][NO REFILL/NO REFUND]\"}','{\"en\": \"2 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(7839,1,7839,'2','',213,30,'2','1','🇮🇳 Instagram Likes [INDIA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','18 minutes',1.32,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Likes [INDIA] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(7840,1,7840,'2','',218,41,'2','1','🇮🇳 Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','22 hours 15 minutes',3.5438,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"22 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(7841,1,7841,'2','',224,56,'2','1','🇮🇳 Instagram Comments [INDIA] [Start Time: 0 - 1 Hour] [Speed: 500/Day]','21 hours 52 minutes',50.4,0,0,5,0,20,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Comments [INDIA] [Start Time: 0 - 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"21 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(7842,1,7842,'2','',213,34,'2','1','🇭🇰 Instagram Likes [HONG KONG] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','16 minutes',3.36,0,0,20,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇭🇰 Instagram Likes [HONG KONG] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(7843,1,7843,'2','',218,42,'2','1','🇭🇰 Instagram Followers [HONG KONG] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','1 hour 14 minutes',6,0,0,50,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇭🇰 Instagram Followers [HONG KONG] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"1 hour 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(7844,1,7844,'2','',213,36,'2','1','🇰🇷 Instagram Likes [KOREA] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]','15 minutes',3.36,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Likes [KOREA] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(7845,1,7845,'2','',218,43,'2','1','🇰🇷 Instagram Followers [KOREA] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]','6 hours 53 minutes',14.4,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Followers [KOREA] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"6 hours 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(7846,1,7846,'2','',218,44,'2','1','🇮🇷 Instagram Followers [IRAN] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','11 hours 56 minutes',7.2,0,0,20,0,7000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇷 Instagram Followers [IRAN] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"11 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(7847,1,7847,'2','',213,37,'2','1','🇮🇷 Instagram Likes [IRAN] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','15 minutes',4.32,0,0,20,0,7000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇷 Instagram Likes [IRAN] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(7848,1,7848,'2','',224,65,'2','1','🇮🇷 Instagram English Comments [IRAN ACCOUNTS] [Start Time: 0 - 1 Hour] [Speed: 500/Day]','48 hours 26 minutes',50.4,0,0,5,0,20,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇷 Instagram English Comments [IRAN ACCOUNTS] [Start Time: 0 - 1 Hour] [Speed: 500/Day]\"}','{\"en\": \"48 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(7849,1,7849,'2','',216,96,'2','1','Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: 30D] [Max: 350K] [Start Time: 0 - 1 Hour] [Speed: 50K/D] 💧⛔♻️','27 hours 29 minutes',3.0625,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: 30D] [Max: 350K] [Start Time: 0 - 1 Hour] [Speed: 50K/D] 💧⛔♻️\"}','{\"en\": \"27 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(7853,1,7853,'2','',222,14,'2','1','Instagram Reel Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡💧','5 minutes',0.01,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reel Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(7854,1,7854,'2','',221,12,'2','1','Instagram IGTV Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡💧','30 minutes',0.01,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram IGTV Views [Max: 10M] [Start Time:0 - 1 Hours] [Speed: Up to 2M / Day] ⚡💧\"}','{\"en\": \"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(7864,1,7864,'2','',218,4,'2','1','🇬🇧 Instagram Followers [UK] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: Up to 10K/D] 💧⛔♻️','6 hours 45 minutes',5.875,0,0,10,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇬🇧 Instagram Followers [UK] [Refill: 30D] [Max: 100K] [Start Time: 0 - 24 Hrs] [Speed: Up to 10K/D] 💧⛔♻️\"}','{\"en\": \"6 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(7871,1,7871,'2','',217,79,'2','1','Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: No] [Max: 5K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧🔥','1 hour 56 minutes',2.35,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON : WAITING / SPAM OF SUCCESS] [AI] [Refill: No] [Max: 5K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧🔥\"}','{\"en\": \"1 hour 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(7872,1,7872,'2','',216,91,'2','1','Instagram Followers [SPAM ON : WAITING / SPAM OFF SUCCESS] [AI] [Refill: 15D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: 50K/D] 💧⛔♻️🔥','3 hours 55 minutes',4.3125,0,0,20,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON : WAITING / SPAM OFF SUCCESS] [AI] [Refill: 15D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: 50K/D] 💧⛔♻️🔥\"}','{\"en\": \"3 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(7950,1,7950,'2','',217,46,'2','1','Instagram Followers [Max 20k] [SPAM OFF] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 20K/D] 💧⛔','37 hours 59 minutes',1.625,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 20k] [SPAM OFF] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 20K/D] 💧⛔\"}','{\"en\": \"37 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(7992,1,7992,'2','',238,59,'2','1','Instagram Auto Likes [R365] [Max: 100K] [Start Time: 0-1 Hours] [Speed: 20K/Day]','15 minutes',0.1788,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [R365] [Max: 100K] [Start Time: 0-1 Hours] [Speed: 20K/Day]\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(8036,1,8036,'2','',211,74,'2','1','Instagram Likes [Refill: 365 Days] [Max: 10K] [Start Time: 0-1 Hours] [Speed: 10K/Day] 💧⛔','21 minutes',0.1788,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 365 Days] [Max: 10K] [Start Time: 0-1 Hours] [Speed: 10K/Day] 💧⛔\"}','{\"en\": \"21 minutes\"}',1,1,0,NULL,NULL,0,0),
(8042,1,8042,'2','',211,97,'2','1','Instagram RAL™ Likes [Refill: Lifetime] [Max: 1K] [Start Time: 0-2 Hours] [Speed: 1K/Hour] ⚡💧','13 minutes',2.4,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAL™ Likes [Refill: Lifetime] [Max: 1K] [Start Time: 0-2 Hours] [Speed: 1K/Hour] ⚡💧\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(8043,1,8043,'2','',219,1,'2','1','Instagram RAL™ Likes [Refill: No Drop] [Max: 15K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧','1 hour 17 minutes',6.875,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAL™ Likes [Refill: No Drop] [Max: 15K] [Start Time: 0-8 Hours] [Speed: 2K/Day] ⚡💧\"}','{\"en\": \"1 hour 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(8048,1,8048,'2','',213,23,'2','1','Instagram Likes [🇦🇪 🇸🇦 ARAB - GULF] [SUPER REAL] [Refill: No] [Max: 3K] [Start Time: 0-1 Hour] [Speed: 3K/Day]','38 minutes',2.75,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [🇦🇪 🇸🇦 ARAB - GULF] [SUPER REAL] [Refill: No] [Max: 3K] [Start Time: 0-1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"38 minutes\"}',1,1,0,NULL,NULL,0,0),
(8050,1,8050,'2','',213,27,'2','1','Instagram Likes [Max: 1K] [TAIWAN 🇹🇼 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]','10 minutes',3.5,0,0,20,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 1K] [TAIWAN 🇹🇼 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(8051,1,8051,'2','',213,26,'2','1','Instagram Likes [Max: 2K] [SPAIN 🇪🇸 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','18 minutes',4.125,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 2K] [SPAIN 🇪🇸 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(8052,1,8052,'2','',241,29,'2','1','Instagram Likes [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','11 minutes',4.125,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(8053,1,8053,'2','',241,25,'2','1','Instagram Likes [Max: 2K] [SPAIN 🇪🇸 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','13 minutes',4.125,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 2K] [SPAIN 🇪🇸 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(8054,1,8054,'2','',241,27,'2','1','Instagram Likes [Max: 1K] [USA 🇺🇸 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]','10 minutes',4,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 1K] [USA 🇺🇸 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(8055,1,8055,'2','',240,1,'2','1','Instagram Likes [Max: 1K] [TAIWAN 🇹🇼 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]','14 minutes',3.5,0,0,20,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Max: 1K] [TAIWAN 🇹🇼 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(8056,1,8056,'2','',241,28,'2','1','Instagram Followers [Max: 1K] [USA 🇺🇸 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]','7 hours 56 minutes',15.5,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 1K] [USA 🇺🇸 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"7 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(8057,1,8057,'2','',241,30,'2','1','Instagram Followers [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','1 hour 50 minutes',7.75,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 2K] [UK 🇬🇧 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"1 hour 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(8058,1,8058,'2','',241,26,'2','1','Instagram Followers [Max: 2K] [SPAIN 🇪🇸 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]','14 hours 52 minutes',7.75,0,0,20,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 2K] [SPAIN 🇪🇸 ] [Refill: No] [Speed: 2K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"14 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(8059,1,8059,'2','',240,2,'2','1','Instagram Followers [Max: 1K] [TAIWAN 🇹🇼 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]','2 hours 20 minutes',6.25,0,0,20,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 1K] [TAIWAN 🇹🇼 ] [Refill: No] [Speed: 1K/Day] [Start Time: 0 - 1 Hours]\"}','{\"en\": \"2 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(8060,1,8060,'2','',218,36,'2','1','Instagram Followers [ 🇦🇪 🇸🇦 ARAB - GULF] [Refill: No] [Max: 3K] [Start Time: 0-1 Hour] [Speed: 3K/Day]','1 hour 27 minutes',6,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [ 🇦🇪 🇸🇦 ARAB - GULF] [Refill: No] [Max: 3K] [Start Time: 0-1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"1 hour 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(8187,1,8187,'2','',224,10,'2','1','Instagram Comments [Custom] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','22 hours 9 minutes',0.75,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Custom] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"22 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8189,1,8189,'2','',224,17,'2','1','Instagram Comments [Random] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]','3 minutes',0.75,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Random] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: 5K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(8190,1,8190,'2','',220,52,'2','1','Instagram Views [All Links] [Max: 5M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day]','2 minutes',1.3332,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [All Links] [Max: 5M] [Start Time: 0 - 1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(8205,1,8205,'2','',207,1,'2','1','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','8 hours 19 minutes',5.1,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"8 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(8206,1,8206,'2','',225,30,'2','1','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 5 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','1 hour 53 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 5 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"1 hour 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(8207,1,8207,'2','',225,31,'2','1','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 10 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 10 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',3.24,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 10 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 10 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(8208,1,8208,'2','',225,32,'2','1','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','20 hours 57 minutes',5.1,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 20 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"20 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(8209,1,8209,'2','',225,33,'2','1','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 40 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 40 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]',6.6,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 40 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"🇰🇷 Instagram Power Comments [10K+ Followers] [SOUTH KOREA] [Random 40 Comments] [EXPLORE PAGE] [Max: 20] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}',1,1,0,NULL,NULL,0,0),
(8216,1,8216,'2','',211,28,'2','1','Instagram Likes [Refill: NO REFILL ] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 300K/Day] ⚡⛔💧','10 minutes',0.1125,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: NO REFILL ] [Max: 100K] [Start Time: 0-1 Hour] [Speed: 300K/Day] ⚡⛔💧\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(8217,1,8217,'2','',217,76,'2','1','Instagram PRANK Followers [READ DESCRIPTION] [Refill: No] [Max: 1K] [Start Time: Instant] [Speed: 1K/Day]','9 hours 39 minutes',0.6875,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram PRANK Followers [READ DESCRIPTION] [Refill: No] [Max: 1K] [Start Time: Instant] [Speed: 1K/Day]\"}','{\"en\": \"9 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(8218,1,8218,'2','',217,77,'2','1','Instagram PRANK Followers [READ DESCRIPTION] [Refill: No] [Max: 5K] [Start Time: Instant] [Speed: 5K/Day]','9 hours',0.693,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram PRANK Followers [READ DESCRIPTION] [Refill: No] [Max: 5K] [Start Time: Instant] [Speed: 5K/Day]\"}','{\"en\": \"9 hours\"}',1,1,0,NULL,NULL,0,0),
(8219,1,8219,'2','',211,18,'2','1','Instagram Likes [Refill: No] [Max: 150K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⛔💧','18 minutes',0.1875,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 150K] [Start Time: 0-1 Hour] [Speed: 100K/Day] ⛔💧\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(8220,1,8220,'2','',235,7,'2','1','Instagram Profile Visits + Reach + Impressions [Max: 1M] [Start Time: 0 to 1 Hour] [Speed: 50K/Day] ⛔️💧','4 minutes',0.075,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Profile Visits + Reach + Impressions [Max: 1M] [Start Time: 0 to 1 Hour] [Speed: 50K/Day] ⛔️💧\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(8222,1,8222,'2','',238,8,'2','1','Instagram Auto Likes [Refill: No] [Max: 300K] [Start Time: 0-1 Hour] [Speed: 300K/Day] ⚡⛔💧','9 minutes',0.35,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 300K] [Start Time: 0-1 Hour] [Speed: 300K/Day] ⚡⛔💧\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8227,1,8227,'2','',213,44,'2','1','Instagram Likes [ARAB-GULF] [Max: 50K] [Refill: 30 Days] [Start Time: 0 - 1 Hours] [Speed: 500/Day]','27 minutes',1.035,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [ARAB-GULF] [Max: 50K] [Refill: 30 Days] [Start Time: 0 - 1 Hours] [Speed: 500/Day]\"}','{\"en\": \"27 minutes\"}',1,1,0,NULL,NULL,0,0),
(8228,1,8228,'2','',213,45,'2','1','Instagram Likes Female [ARAB-GULF] [Max: 50K] [Refill: 30 Days] [Start Time: 0 - 1 Hours] [Speed: 500/Day]','37 hours 31 minutes',2.7875,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes Female [ARAB-GULF] [Max: 50K] [Refill: 30 Days] [Start Time: 0 - 1 Hours] [Speed: 500/Day]\"}','{\"en\": \"37 hours 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(8233,1,8233,'2','',238,9,'2','1','Instagram Auto Likes [Refill: No] [Max: 80K] [Start Time: 0 - 1 Hour] [Speed: 80K/Day] 💧','13 minutes',0.225,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 80K] [Start Time: 0 - 1 Hour] [Speed: 80K/Day] 💧\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(8253,1,8253,'2','',213,25,'2','1','Instagram Likes Male [ARAB-GULF] [Max: 50K] [Refill: 30 Days] [Start Time: 0 - 1 Hours] [Speed: 500/Day]','22 hours 8 minutes',2.7875,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes Male [ARAB-GULF] [Max: 50K] [Refill: 30 Days] [Start Time: 0 - 1 Hours] [Speed: 500/Day]\"}','{\"en\": \"22 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(8297,1,8297,'2','',241,8,'2','1','🇺🇸 Instagram Likes [USA] [Private Accounts] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]','11 minutes',4.5,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Private Accounts] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(8298,1,8298,'2','',241,12,'2','1','🇺🇸 Instagram Followers [USA] [Refill: 30 Days] [Private Accounts] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]','2 hours 17 minutes',7.75,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill: 30 Days] [Private Accounts] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"2 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(8299,1,8299,'2','',241,19,'2','1','🇦🇺 Instagram Followers [AUSTRALIA] Refill: 30 Days] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]','12 hours 22 minutes',7.75,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇦🇺 Instagram Followers [AUSTRALIA] Refill: 30 Days] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"12 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(8300,1,8300,'2','',241,20,'2','1','🇦🇺 Instagram Likes [AUSTRALIA] Refill: 30 Days] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]','10 minutes',3.96,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇦🇺 Instagram Likes [AUSTRALIA] Refill: 30 Days] [Start Time: 0 - 1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(8301,1,8301,'2','',229,19,'2','1','Instagram Story Views + Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 34 minutes',0.1563,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8302,1,8302,'2','',229,22,'2','1','Instagram Story Views + Impressions + Profile Visits [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 39 minutes',0.225,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Impressions + Profile Visits [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(8303,1,8303,'2','',229,23,'2','1','Instagram Story Views + Impressions + Profile Visits + Interactions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 14 minutes',0.2438,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Impressions + Profile Visits + Interactions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(8304,1,8304,'2','',229,30,'2','1','Instagram Story Views + Likes + Impressions + Profile Visits + Interactions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 14 minutes',0.3375,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Likes + Impressions + Profile Visits + Interactions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(8305,1,8305,'2','',229,26,'2','1','Instagram Story Views + Likes + Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 13 minutes',0.2688,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Likes + Impressions [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(8306,1,8306,'2','',229,29,'2','1','Instagram Story Views + Likes + Impressions + Profile Visits [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]','4 hours 9 minutes',0.3125,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Likes + Impressions + Profile Visits [Max: 100K] [Start Time: 0-1 Hour] [Speed: 100K/Day]\"}','{\"en\": \"4 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8371,1,8371,'2','',238,18,'2','1','Instagram Auto Likes [Max: 100K] [Refill: 30] [Start Time: 0 - 1 Hour] [Speed: 30K/Hour]','38 minutes',0.2375,0,0,10,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 100K] [Refill: 30] [Start Time: 0 - 1 Hour] [Speed: 30K/Hour]\"}','{\"en\": \"38 minutes\"}',1,1,0,NULL,NULL,0,0),
(8373,1,8373,'2','',207,43,'2','1','Instagram Likes RAU™ [USA 🇺🇸] [Max: 10K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: Up to 5K/D] 💧','16 minutes',2.72,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes RAU™ [USA 🇺🇸] [Max: 10K] [Refill: 60D] [Start Time: 0 - 1 Hr] [Speed: Up to 5K/D] 💧\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(8374,1,8374,'2','',238,22,'2','1','Instagram Auto Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Auto Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Auto Likes [5 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(8375,1,8375,'2','',238,24,'2','1','Instagram Auto Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]','Instagram Auto Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]',1.35,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}','{\"en\": \"Instagram Auto Likes [10 Likes Per Minute] [Max: 10K] [Start Time: 0-1 Hour]\"}',1,1,0,NULL,NULL,0,0),
(8384,1,8384,'2','',225,45,'2','1','Instagram ARAB/Gulf Comments [RANDOM] [Max: 50] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','7 hours 21 minutes',118.75,0,0,10,0,150,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram ARAB/Gulf Comments [RANDOM] [Max: 50] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"7 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(8385,1,8385,'2','',225,46,'2','1','Instagram ARAB/Gulf Comments [CUSTOM] [Max: 50] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','6 hours 39 minutes',118.75,0,0,10,0,150,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram ARAB/Gulf Comments [CUSTOM] [Max: 50] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"6 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(8386,1,8386,'2','',225,47,'2','1','Instagram ARAB/Gulf Comments [EMOJI] [Max: 50] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','14 hours 15 minutes',118.75,0,0,10,0,150,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram ARAB/Gulf Comments [EMOJI] [Max: 50] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"14 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(8389,1,8389,'2','',238,29,'2','1','Instagram Auto Likes [Refill: Auto-Refill 30 Days] [50K] [HQ] [Start Time: Instant] [Speed: 30K/Day] 💧⛔️♻️','8 minutes',0.5625,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: Auto-Refill 30 Days] [50K] [HQ] [Start Time: Instant] [Speed: 30K/Day] 💧⛔️♻️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(8390,1,8390,'2','',225,3,'2','1','Instagram FEMALE Comments [Random 20 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','34 hours 29 minutes',4.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 20 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"34 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(8391,1,8391,'2','',225,2,'2','1','Instagram FEMALE Comments [Random 10 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','46 hours 6 minutes',3,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 10 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"46 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(8392,1,8392,'2','',225,1,'2','1','Instagram FEMALE Comments [Random 5 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','5 hours 15 minutes',1.8,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [Random 5 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"5 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(8394,1,8394,'2','',231,4,'2','1','Instagram Saves [Max: 5K] [Start Time: 0 - 1 Hour] [Speed: 5K/Day] 💧','4 hours 58 minutes',0.0075,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 5K] [Start Time: 0 - 1 Hour] [Speed: 5K/Day] 💧\"}','{\"en\": \"4 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(8396,1,8396,'2','',232,2,'2','1','Instagram Reach + EXPLORE Impressions [Max: 40K] [Start Time: 0-1 Hour] [Speed: 40K/Day] 💧⛔️','6 minutes',0.05,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Reach + EXPLORE Impressions [Max: 40K] [Start Time: 0-1 Hour] [Speed: 40K/Day] 💧⛔️\"}','{\"en\": \"6 minutes\"}',1,1,0,NULL,NULL,0,0),
(8397,1,8397,'2','',211,89,'2','1','Instagram RAU™ Likes [Refill: No Drop] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 500/Hr] 💧','13 minutes',2.352,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAU™ Likes [Refill: No Drop] [Max: 10K] [Start Time: 0-1 Hour] [Speed: 500/Hr] 💧\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(8404,1,8404,'2','',212,38,'2','1','Instagram Likes [Refill: No] [Max: 1K] [Start Time: 0 - 6 Hours] [Speed: 1K/Day]','10 minutes',0.234,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 1K] [Start Time: 0 - 6 Hours] [Speed: 1K/Day]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(8409,1,8409,'2','',212,15,'2','1','Instagram Likes [LQ] [Refill: 30D] [Max: 500K] [Start Time: 0 - 3 Hours] [Speed: 10K/Day] 💧⛔️','8 minutes',0.42,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [LQ] [Refill: 30D] [Max: 500K] [Start Time: 0 - 3 Hours] [Speed: 10K/Day] 💧⛔️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(8442,1,8442,'2','',211,69,'2','1','Instagram Likes [Refill: 30 Days] [Max: 40K] [Start Time: 0-1 Hour] [Speed: Up to 15K/Day] 💧♻️','12 hours 36 minutes',0.7201,0,0,10,0,75000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30 Days] [Max: 40K] [Start Time: 0-1 Hour] [Speed: Up to 15K/Day] 💧♻️\"}','{\"en\": \"12 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(8443,1,8443,'2','',216,123,'2','1','Instagram Followers [Max: 100K] [Refill: 30 Days] [Start Time: 0 - 1 Hour] [Speed: Up to 10K/Day] ♻️','10 hours 29 minutes',1.6782,0,0,10,0,85000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max: 100K] [Refill: 30 Days] [Start Time: 0 - 1 Hour] [Speed: Up to 10K/Day] ♻️\"}','{\"en\": \"10 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(8445,1,8445,'2','',224,9,'2','1','Instagram Comments [Custom] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]','13 hours 14 minutes',11.25,0,0,1,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Custom] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]\"}','{\"en\": \"13 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(8446,1,8446,'2','',224,8,'2','1','Instagram Comments [Random Neg Emoji] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]💧','Instagram Comments [Random Neg Emoji] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]💧',5.625,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Random Neg Emoji] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]💧\"}','{\"en\": \"Instagram Comments [Random Neg Emoji] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D]💧\"}',1,1,0,NULL,NULL,0,0),
(8454,1,8454,'2','',212,37,'2','1','Instagram Likes [Refill: No] [Max: 5K] [Start Time: 6 Hours] [Speed: 5K/Day]','17 minutes',0.243,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 5K] [Start Time: 6 Hours] [Speed: 5K/Day]\"}','{\"en\": \"17 minutes\"}',1,1,0,NULL,NULL,0,0),
(8459,1,8459,'2','',218,49,'2','1','🇯🇵 Instagram Followers [JAPAN] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]','1 hour 34 minutes',15,0,0,20,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇯🇵 Instagram Followers [JAPAN] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"1 hour 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8460,1,8460,'2','',213,42,'2','1','🇯🇵 Instagram Likes [JAPAN] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]','12 minutes',3.5,0,0,20,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇯🇵 Instagram Likes [JAPAN] [Start Time: 0 - 1 Hour] [Speed: 2K/Day]\"}','{\"en\": \"12 minutes\"}',1,1,0,NULL,NULL,0,0),
(8464,1,8464,'2','',212,14,'2','1','Instagram Likes [LQ] [Refill: No] [Max: 100K] [Start Time: 0 - 6 Hours] [Speed: 10K/Day] 💧⛔️','28 minutes',0.1125,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [LQ] [Refill: No] [Max: 100K] [Start Time: 0 - 6 Hours] [Speed: 10K/Day] 💧⛔️\"}','{\"en\": \"28 minutes\"}',1,1,0,NULL,NULL,0,0),
(8465,1,8465,'2','',229,46,'2','1','Instagram Story Link Click [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','12 hours 11 minutes',0.9375,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Link Click [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"12 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(8505,1,8505,'2','',211,12,'2','1','Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 50K/Day]💧','20 minutes',0.4875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 50K/Day]💧\"}','{\"en\": \"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(8506,1,8506,'2','',218,30,'2','1','🇮🇳 Instagram Followers [INDIA] [Refill: 30 Days] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 5K/Day] ♻️','15 hours 1 minute',3.7625,0,0,50,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Followers [INDIA] [Refill: 30 Days] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 5K/Day] ♻️\"}','{\"en\": \"15 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(8509,1,8509,'2','',224,60,'2','1','🇺🇸 Instagram Comments [RANDOM] [USA] [Max: 500] [Start Time: 0-1 Hour] [Speed: Fast]','5 hours 1 minute',50,0,0,10,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Comments [RANDOM] [USA] [Max: 500] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"5 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(8510,1,8510,'2','',224,73,'2','1','🇺🇸 Instagram Comments [CUSTOM] [USA] [Max: 500] [Start Time: 0-1 Hour] [Speed: Fast]','2 hours 45 minutes',62.5,0,0,10,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Comments [CUSTOM] [USA] [Max: 500] [Start Time: 0-1 Hour] [Speed: Fast]\"}','{\"en\": \"2 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(8517,1,8517,'2','',231,14,'2','1','Instagram Saves [Max: 3K] [Start Time: 0 - 1 Hour] [Speed: 3K/Day] 💧','32 hours 57 minutes',1.5,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 3K] [Start Time: 0 - 1 Hour] [Speed: 3K/Day] 💧\"}','{\"en\": \"32 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(8519,1,8519,'2','',225,53,'2','1','Instagram Comments [TOP TIER] [300]','Instagram Comments [TOP TIER] [300]',17,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [TOP TIER] [300]\"}','{\"en\": \"Instagram Comments [TOP TIER] [300]\"}',1,1,0,NULL,NULL,0,0),
(8520,1,8520,'2','',225,54,'2','1','Instagram Comments [TOP TIER] [400]','Instagram Comments [TOP TIER] [400]',20,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [TOP TIER] [400]\"}','{\"en\": \"Instagram Comments [TOP TIER] [400]\"}',1,1,0,NULL,NULL,0,0),
(8529,1,8529,'2','',238,56,'2','1','Instagram Auto Likes [ARAB - عرب متفاعلين] [Refill: 30 Days] [Max: 500] [Start Time: 0 -12 Hours] [Speed: 500/Day]','Instagram Auto Likes [ARAB - عرب متفاعلين] [Refill: 30 Days] [Max: 500] [Start Time: 0 -12 Hours] [Speed: 500/Day]',1.035,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [ARAB - عرب متفاعلين] [Refill: 30 Days] [Max: 500] [Start Time: 0 -12 Hours] [Speed: 500/Day]\"}','{\"en\": \"Instagram Auto Likes [ARAB - عرب متفاعلين] [Refill: 30 Days] [Max: 500] [Start Time: 0 -12 Hours] [Speed: 500/Day]\"}',1,1,0,NULL,NULL,0,0),
(8530,1,8530,'2','',238,15,'2','1','Instagram Auto Likes [Max: 30K] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: 3K/Day] ⛔','44 minutes',0.1875,0,0,10,0,300000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 30K] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: 3K/Day] ⛔\"}','{\"en\": \"44 minutes\"}',1,1,0,NULL,NULL,0,0),
(8546,1,8546,'2','',238,28,'2','1','Instagram Auto Likes [Refill: No Drop] [Max: 30K] [Start Time: Instant - 1 Hour] [Speed: 30K/Day] ⚡💧⛔️','9 minutes',0.225,0,0,50,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No Drop] [Max: 30K] [Start Time: Instant - 1 Hour] [Speed: 30K/Day] ⚡💧⛔️\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8547,1,8547,'2','',238,31,'2','1','Instagram Auto Likes [Max: 50K] [Start Time: 0 - 1 Hours] [Speed: 50K Per Day] 💧⛔','8 minutes',0.5,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 50K] [Start Time: 0 - 1 Hours] [Speed: 50K Per Day] 💧⛔\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(8557,1,8557,'2','',241,21,'2','1','🇫🇷 Instagram Followers [France] [Refill: 30 Days] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 100/Day]','9 hours 6 minutes',33,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Followers [France] [Refill: 30 Days] [Max: 5K] [Start Time: 0-6 Hours] [Speed: 100/Day]\"}','{\"en\": \"9 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(8560,1,8560,'2','',217,127,'2','1','Instagram Followers [NO REFILL] [Max: 500K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] ⛔♻️','23 minutes',3.125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [NO REFILL] [Max: 500K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] ⛔♻️\"}','{\"en\": \"23 minutes\"}',1,1,0,NULL,NULL,0,0),
(8561,1,8561,'2','',212,22,'2','1','Instagram Likes [Refill: 30 Days] [Max: 500K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] ⛔','28 minutes',0.42,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30 Days] [Max: 500K] [Start Time: 0 - 1 Hour] [Speed: 10K/Day] ⛔\"}','{\"en\": \"28 minutes\"}',1,1,0,NULL,NULL,0,0),
(8562,1,8562,'2','',211,82,'2','1','Instagram Likes [FROM APP] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: Up to 5K/Day]','2 hours 20 minutes',0.36,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [FROM APP] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hour] [Speed: Up to 5K/Day]\"}','{\"en\": \"2 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(8563,1,8563,'2','',224,5,'2','1','Instagram Comments [Positive EMOJI] [Refill: No Refill] [Max: 200K] [Start Time: 0 - 3 Hours] [Speed: 2K/Day]','1 hour 15 minutes',3.9,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Positive EMOJI] [Refill: No Refill] [Max: 200K] [Start Time: 0 - 3 Hours] [Speed: 2K/Day]\"}','{\"en\": \"1 hour 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(8564,1,8564,'2','',224,6,'2','1','Instagram Comments [Negative EMOJI] [Refill: No Refill] [Max: 200K] [Start Time: 0 - 3 Hours] [Speed: 2K/Day]','72 hours 26 minutes',3.9,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [Negative EMOJI] [Refill: No Refill] [Max: 200K] [Start Time: 0 - 3 Hours] [Speed: 2K/Day]\"}','{\"en\": \"72 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(8566,1,8566,'2','',229,15,'2','1','Instagram Story Views [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧','Instagram Story Views [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧',1.125,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧\"}','{\"en\": \"Instagram Story Views [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧\"}',1,1,0,NULL,NULL,0,0),
(8567,1,8567,'2','',221,16,'2','1','IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 1M/Day]','4 minutes',1.0875,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 1M/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(8573,1,8573,'2','',221,3,'2','1','IGTV Views [Max: 5M] [Start Time: 0-6 Hour] [Speed: 1M/Day]','29 minutes',0.01,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"IGTV Views [Max: 5M] [Start Time: 0-6 Hour] [Speed: 1M/Day]\"}','{\"en\": \"29 minutes\"}',1,1,0,NULL,NULL,0,0),
(8574,1,8574,'2','',213,21,'2','1','🇮🇳 Instagram Likes [INDIA WOMEN] [Refill: 30 Days] [Max: 10K] [Start Time: Instant] [Speed: 10K/Day]','4 minutes',2.1875,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇳 Instagram Likes [INDIA WOMEN] [Refill: 30 Days] [Max: 10K] [Start Time: Instant] [Speed: 10K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(8575,1,8575,'2','',218,21,'2','1','Instagram Followers [ARAB - متابعين عرب متفاعلين ] [Refill: 60D] [Max: 1.5K] [Start Time: 12 - 24 Hrs] [Speed: 1K/D] 💧','193 hours 14 minutes',5.25,0,0,1000,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [ARAB - متابعين عرب متفاعلين ] [Refill: 60D] [Max: 1.5K] [Start Time: 12 - 24 Hrs] [Speed: 1K/D] 💧\"}','{\"en\": \"193 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(8576,1,8576,'2','',238,77,'2','1','Instagram Auto Likes [🇦🇪 🇸🇦 ARAB - GULF] [Refill: No] [Max: 3K] [Start Time: 0-1 Hour] [Speed: 3K/Day]','16 minutes',2.75,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [🇦🇪 🇸🇦 ARAB - GULF] [Refill: No] [Max: 3K] [Start Time: 0-1 Hour] [Speed: 3K/Day]\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(8577,1,8577,'2','',239,5,'2','1','Instagram Auto Views [Max: 5M] [Start Time: 0-3 Hours] [Speed: 500K/Day]','4 minutes',0.0015,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 5M] [Start Time: 0-3 Hours] [Speed: 500K/Day]\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(8578,1,8578,'2','',239,18,'2','1','Instagram Auto Reel Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','3 minutes',1.125,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Reel Views [Max: 5M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(8584,1,8584,'2','',238,58,'2','1','Instagram Auto Likes [R30] [Max: 100K] [Start Time: 0-1 Hours] [Speed: 20K/Day]','3 hours 13 minutes',0.1413,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [R30] [Max: 100K] [Start Time: 0-1 Hours] [Speed: 20K/Day]\"}','{\"en\": \"3 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(8586,1,8586,'2','',212,13,'2','1','Instagram Likes [BOTS] [Refill: No] [Max: 10K] [Start time: 1 Hour] [Speed: 10K/Day] 💧⛔️','6 hours 1 minute',0.1337,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [BOTS] [Refill: No] [Max: 10K] [Start time: 1 Hour] [Speed: 10K/Day] 💧⛔️\"}','{\"en\": \"6 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(8589,1,8589,'2','',241,9,'2','1','🇺🇸 Instagram Likes [USA] [Refill: 365 Days] [Start Time: 0 - 1 Hour] [Speed: Up to 2K/Day]','2 hours 42 minutes',7.68,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Refill: 365 Days] [Start Time: 0 - 1 Hour] [Speed: Up to 2K/Day]\"}','{\"en\": \"2 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(8590,1,8590,'2','',241,14,'2','1','🇺🇸 Instagram Followers [USA] [Refill: NO DROP] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]','24 hours 9 minutes',6.5,0,0,5,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill: NO DROP] [Start Time: 0 - 1 Hour] [Speed: 1K/Day]\"}','{\"en\": \"24 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8592,1,8592,'2','',241,15,'2','1','🇺🇸 Instagram Comments [USA] [Max: 1K] [Start Time: 0 - 1 Hour] [Speed: Up to 1K/Day]','87 hours 34 minutes',550,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Comments [USA] [Max: 1K] [Start Time: 0 - 1 Hour] [Speed: Up to 1K/Day]\"}','{\"en\": \"87 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8593,1,8593,'2','',241,16,'2','1','🇺🇸 Instagram Custom Comments [USA] [Max: 800] [Start Time: 0 - 1 Hour] [Speed: Up to 2K/Day]','109 hours 37 minutes',550,0,0,5,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Custom Comments [USA] [Max: 800] [Start Time: 0 - 1 Hour] [Speed: Up to 2K/Day]\"}','{\"en\": \"109 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(8606,1,8606,'2','',227,13,'2','1','🇪🇺 Instagram Likes [EUROPE] [Max: 2k] [Start Time: 0 - 1 Hour] [Speed: Up to 500/Day]','3 hours 9 minutes',65,0,0,5,0,800,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇺 Instagram Likes [EUROPE] [Max: 2k] [Start Time: 0 - 1 Hour] [Speed: Up to 500/Day]\"}','{\"en\": \"3 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8607,1,8607,'2','',227,15,'2','1','🇪🇺 Instagram Followers [EUROPE] [Max: 1.5k] [Start Time: 0 - 1 Hour] [Speed: Up to 500/Day]','20 hours 45 minutes',378,0,0,5,0,800,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇪🇺 Instagram Followers [EUROPE] [Max: 1.5k] [Start Time: 0 - 1 Hour] [Speed: Up to 500/Day]\"}','{\"en\": \"20 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(8608,1,8608,'2','',227,14,'2','1','🇳🇴 🇩🇰 🇫🇮 🇸🇪 Instagram Likes [SCANDINAVIA] [Max: 400] [Start Time: 0 - 1 Hour] [Speed: Up to 400/Day]','2 hours 55 minutes',65,0,0,5,0,400,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇴 🇩🇰 🇫🇮 🇸🇪 Instagram Likes [SCANDINAVIA] [Max: 400] [Start Time: 0 - 1 Hour] [Speed: Up to 400/Day]\"}','{\"en\": \"2 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(8609,1,8609,'2','',227,16,'2','1','🇳🇴 🇩🇰 🇫🇮 🇸🇪 Instagram Followers [SCANDINAVIA] [Max: 400] [Start Time: 0 - 1 Hour] [Speed: Up to 400/Day]','10 hours 19 minutes',378,0,0,5,0,400,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇳🇴 🇩🇰 🇫🇮 🇸🇪 Instagram Followers [SCANDINAVIA] [Max: 400] [Start Time: 0 - 1 Hour] [Speed: Up to 400/Day]\"}','{\"en\": \"10 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(8617,1,8617,'2','',239,4,'2','1','Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','9 minutes',0.07,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Views [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(8642,1,8642,'2','',216,26,'2','1','Instagram Followers [Refill: 15D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔ ♻️','2 hours 4 minutes',2.6719,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 15D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔ ♻️\"}','{\"en\": \"2 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(8650,1,8650,'2','',211,19,'2','1','Instagram Likes [Refill: No] [Max: 100K] [Start Time: 0-1 Hr] [Speed: 100K/Day] ⛔ 💧','16 minutes',0.13,0,0,100,0,2500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 100K] [Start Time: 0-1 Hr] [Speed: 100K/Day] ⛔ 💧\"}','{\"en\": \"16 minutes\"}',1,1,0,NULL,NULL,0,0),
(8693,1,8693,'2','',231,1,'2','1','Instagram Saves [HQ] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔','29 hours 34 minutes',0.0938,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [HQ] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔\"}','{\"en\": \"29 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8740,1,8740,'2','',218,50,'2','1','🇮🇩 Instagram Followers [INDONESIA] [Refill: 30D] [Max: 5K] [Start Time: 0 - 3 Hrs] [Speed: 5K/D] ⛔️💧♻️','2 hours 16 minutes',2.635,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇩 Instagram Followers [INDONESIA] [Refill: 30D] [Max: 5K] [Start Time: 0 - 3 Hrs] [Speed: 5K/D] ⛔️💧♻️\"}','{\"en\": \"2 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(8741,1,8741,'2','',218,51,'2','1','🇧🇷 Instagram Followers [BRAZIL] [Refill: NO] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ⛔️💧','231 hours 17 minutes',1.711,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Followers [BRAZIL] [Refill: NO] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ⛔️💧\"}','{\"en\": \"231 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(8742,1,8742,'2','',207,69,'2','1','🇺🇸 Instagram Followers [USA] [Refill 30 Days ~ Low Drop] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 2K/D] ⛔️','5 hours 24 minutes',8.125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill 30 Days ~ Low Drop] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 2K/D] ⛔️\"}','{\"en\": \"5 hours 24 minutes\"}',1,1,0,NULL,NULL,0,0),
(8744,1,8744,'2','',218,52,'2','1','🇧🇷 Instagram Followers [BRAZIL] [Refill: 30D] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ⛔️💧♻️','9 hours 46 minutes',1.9375,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Followers [BRAZIL] [Refill: 30D] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ⛔️💧♻️\"}','{\"en\": \"9 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(8746,1,8746,'2','',218,53,'2','1','🇺🇸 Instagram Followers [USA] [Refill: 30D] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ⛔️💧','34 hours 36 minutes',7.425,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill: 30D] [Max: 10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] ⛔️💧\"}','{\"en\": \"34 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(8751,1,8751,'2','',203,1,'2','1','Instagram 🇺🇸 AI Growth Package [MONTHLY PACKAGE] [STANDARD] [~1K Followers/Month]','116 hours 34 minutes',41.25,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram 🇺🇸 AI Growth Package [MONTHLY PACKAGE] [STANDARD] [~1K Followers/Month]\"}','{\"en\": \"116 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8752,1,8752,'2','',203,2,'2','1','Instagram 🇺🇸 AI Growth Package [MONTHLY PACKAGE] [PRO] [~3K Followers/Month]','119 hours 32 minutes',88.75,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram 🇺🇸 AI Growth Package [MONTHLY PACKAGE] [PRO] [~3K Followers/Month]\"}','{\"en\": \"119 hours 32 minutes\"}',1,1,0,NULL,NULL,0,0),
(8753,1,8753,'2','',203,3,'2','1','Instagram 🇺🇸 AI Growth Package [MONTHLY PACKAGE] [PREMIUM] [~5K Followers/Month]','61 hours',137.5,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram 🇺🇸 AI Growth Package [MONTHLY PACKAGE] [PREMIUM] [~5K Followers/Month]\"}','{\"en\": \"61 hours\"}',1,1,0,NULL,NULL,0,0),
(8782,1,8782,'2','',213,6,'2','1','Instagram Likes [ARAB] [Refill: 30D] [Max: 50K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔','Instagram Likes [ARAB] [Refill: 30D] [Max: 50K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔',2.325,0,0,50,0,300,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [ARAB] [Refill: 30D] [Max: 50K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔\"}','{\"en\": \"Instagram Likes [ARAB] [Refill: 30D] [Max: 50K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔\"}',1,1,0,NULL,NULL,0,0),
(8783,1,8783,'2','',218,32,'2','1','Instagram Followers [ARAB] [Refill: 30D] [Max: 100K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔','Instagram Followers [ARAB] [Refill: 30D] [Max: 100K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔',5.8125,0,0,50,0,300,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [ARAB] [Refill: 30D] [Max: 100K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔\"}','{\"en\": \"Instagram Followers [ARAB] [Refill: 30D] [Max: 100K] [Start Time: 0 - 12 Hrs] [Speed: Up to 10K/D] 💧⛔\"}',1,1,0,NULL,NULL,0,0),
(8784,1,8784,'2','',218,6,'2','1','Instagram Followers [🇸🇦 ARAB] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧','6 hours 37 minutes',2.5,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [🇸🇦 ARAB] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧\"}','{\"en\": \"6 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(8785,1,8785,'2','',213,15,'2','1','🇸🇦Instagram Likes [ARAB] [SUPER REAL] [Refill: No] [Max: 2K] [Start Time: 0-3 Hrs] [Speed: 500/Day]','10 minutes',0.96,0,0,5,0,2500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦Instagram Likes [ARAB] [SUPER REAL] [Refill: No] [Max: 2K] [Start Time: 0-3 Hrs] [Speed: 500/Day]\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(8786,1,8786,'2','',224,16,'2','1','Instagram Random Comments [RELEVENT COMMENT] [From 10k+ Followers] [Refill: No Drop] [Max: 2K] [Start Time: 0-3 Hrs] [Speed: 500/Day]','3 hours 15 minutes',100,0,0,1,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Random Comments [RELEVENT COMMENT] [From 10k+ Followers] [Refill: No Drop] [Max: 2K] [Start Time: 0-3 Hrs] [Speed: 500/Day]\"}','{\"en\": \"3 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(8787,1,8787,'2','',218,13,'2','1','Instagram Followers [🇸🇦 ARAB] [Refill: 30D] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 25K/D] 💧♻️','57 hours 57 minutes',6.25,0,0,100,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [🇸🇦 ARAB] [Refill: 30D] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 25K/D] 💧♻️\"}','{\"en\": \"57 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(8788,1,8788,'2','',213,18,'2','1','🇰🇷 Instagram Likes [KOREA] [Refill: No] [Max: 200K] [Start Time: 0-3 Hrs] [Speed: 2K/Day]','29 hours',1.6313,0,0,20,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Likes [KOREA] [Refill: No] [Max: 200K] [Start Time: 0-3 Hrs] [Speed: 2K/Day]\"}','{\"en\": \"29 hours\"}',1,1,0,NULL,NULL,0,0),
(8789,1,8789,'2','',224,15,'2','1','Instagram Custom Comments [RELEVENT COMMENT] [From 10k+ Followers] [Refill: No Drop] [Max: 2K] [Start Time: 0-3 Hrs] [Speed: 500/Day]','13 hours 44 minutes',75,0,0,1,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Custom Comments [RELEVENT COMMENT] [From 10k+ Followers] [Refill: No Drop] [Max: 2K] [Start Time: 0-3 Hrs] [Speed: 500/Day]\"}','{\"en\": \"13 hours 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(8791,1,8791,'2','',231,6,'2','1','Instagram Saves [Max: 50K] [Start Time: 0-1 Hr] [Speed: Up to 20K/D] 💧','43 hours 49 minutes',0.0938,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [Max: 50K] [Start Time: 0-1 Hr] [Speed: Up to 20K/D] 💧\"}','{\"en\": \"43 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(8792,1,8792,'2','',229,4,'2','1','Instagram Story Views [Max: 50K] [Start Time: 0-1 Hr] [Speed: 50K/D]','17 hours 47 minutes',0.0688,0,0,50,0,40000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 50K] [Start Time: 0-1 Hr] [Speed: 50K/D]\"}','{\"en\": \"17 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(8812,1,8812,'2','',238,17,'2','1','Instagram Auto Likes [Max: 150K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥','34 minutes',0.2375,0,0,10,0,150000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 150K] [Start Time: 0-1 Hour] [Speed: 2-5K/Day] 🔥\"}','{\"en\": \"34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8838,1,8838,'2','',216,41,'2','1','Instagram Followers [SPAM ON] [Refill: 365D] [Max: 7M] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔♻️','50 hours 16 minutes',4.725,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 365D] [Max: 7M] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔♻️\"}','{\"en\": \"50 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(8839,1,8839,'2','',216,39,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 7M] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔♻️','83 hours 35 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 7M] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔♻️\"}','{\"en\": \"83 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(8841,1,8841,'2','',217,56,'2','1','Instagram Followers [REAL USERS] [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 50K/Day] 💧⛔','8 hours 34 minutes',1.89,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [REAL USERS] [Max: 1M] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: 50K/Day] 💧⛔\"}','{\"en\": \"8 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(8851,1,8851,'2','',213,2,'2','1','Instagram Likes [USA 🇺🇸] [Max: 12K] [Refill: 120D] [Start Time: 0 - 1 Hr] [Speed: 10K/D] 💧⛔♻️','35 minutes',2.25,0,0,10,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [USA 🇺🇸] [Max: 12K] [Refill: 120D] [Start Time: 0 - 1 Hr] [Speed: 10K/D] 💧⛔♻️\"}','{\"en\": \"35 minutes\"}',1,1,0,NULL,NULL,0,0),
(8946,1,8946,'2','',217,34,'2','1','Instagram Followers [Max:20K] [Refill: No] [Speed: 20K/D] [Start Time: 0 - 1Hr] 💧','12 hours 14 minutes',2.1375,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max:20K] [Refill: No] [Speed: 20K/D] [Start Time: 0 - 1Hr] 💧\"}','{\"en\": \"12 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(8966,1,8966,'2','',211,26,'2','1','Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 500/D] 💧⛔️♻️','Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 500/D] 💧⛔️♻️',0.375,0,0,20,0,6000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 500/D] 💧⛔️♻️\"}','{\"en\": \"Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 500/D] 💧⛔️♻️\"}',1,1,0,NULL,NULL,0,0),
(8967,1,8967,'2','',229,16,'2','1','Instagram Story Views + Likes [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧','Instagram Story Views + Likes [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧',1.3125,0,0,100,0,800,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views + Likes [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧\"}','{\"en\": \"Instagram Story Views + Likes [Max: 800] [Start Time: 0 - 1 Hr] [Speed: INSTANT] ⛔️💧\"}',1,1,0,NULL,NULL,0,0),
(9044,1,9044,'2','',225,44,'2','1','Instagram FEMALE Comments [10K+ Followers] [Random 40 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]','3 hours 56 minutes',3.75,0,0,1000,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram FEMALE Comments [10K+ Followers] [Random 40 Comments] [Max: 40] [Start Time: 0-1 Hour] [Speed: 1 Hour Delivery]\"}','{\"en\": \"3 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(9093,1,9093,'2','',229,40,'2','1','Instagram Story Poll Votes [1st Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧','13 hours 33 minutes',2.75,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Poll Votes [1st Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧\"}','{\"en\": \"13 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(9094,1,9094,'2','',229,41,'2','1','Instagram Story Poll Votes [2nd Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧','13 hours 50 minutes',2.75,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Poll Votes [2nd Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧\"}','{\"en\": \"13 hours 50 minutes\"}',1,1,0,NULL,NULL,0,0),
(9095,1,9095,'2','',229,42,'2','1','Instagram Story Poll Votes [3rd Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧','1 hour 27 minutes',2.75,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Poll Votes [3rd Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧\"}','{\"en\": \"1 hour 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(9096,1,9096,'2','',229,43,'2','1','Instagram Story Poll Votes [4th Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧','38 hours 40 minutes',2.75,0,0,100,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Poll Votes [4th Option] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧\"}','{\"en\": \"38 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(9097,1,9097,'2','',229,37,'2','1','Instagram Story Reply [CUSTOM REPLY] [Max: 400] [Start Time: 0-1 Hr] [Speed: 400/D]💧','Instagram Story Reply [CUSTOM REPLY] [Max: 400] [Start Time: 0-1 Hr] [Speed: 400/D]💧',17.5,0,0,5,0,400,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Reply [CUSTOM REPLY] [Max: 400] [Start Time: 0-1 Hr] [Speed: 400/D]💧\"}','{\"en\": \"Instagram Story Reply [CUSTOM REPLY] [Max: 400] [Start Time: 0-1 Hr] [Speed: 400/D]💧\"}',1,1,0,NULL,NULL,0,0),
(9131,1,9131,'2','',207,14,'2','1','🇺🇸 Instagram Likes [USA] [Algorithm Tricking] [Refill: Auto - 30D] [Max: 1K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]','26 minutes',2.08,0,0,5,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Algorithm Tricking] [Refill: Auto - 30D] [Max: 1K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]\"}','{\"en\": \"26 minutes\"}',1,1,0,NULL,NULL,0,0),
(9132,1,9132,'2','',207,15,'2','1','🇺🇸 Instagram Followers [USA] [Algorithm Tricking] [Refill: NON DROP] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]','5 hours 20 minutes',7.5,0,0,5,0,1000000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Algorithm Tricking] [Refill: NON DROP] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]\"}','{\"en\": \"5 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(9134,1,9134,'2','',238,48,'2','1','🇺🇸 Instagram Auto Likes [USA] [Refill: 30D] [Max: 4K] [Start Time: 0 - 1 Hr] [Speed: 3K/D]','25 minutes',1.5,0,0,20,0,4000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Auto Likes [USA] [Refill: 30D] [Max: 4K] [Start Time: 0 - 1 Hr] [Speed: 3K/D]\"}','{\"en\": \"25 minutes\"}',1,1,0,NULL,NULL,0,0),
(9138,1,9138,'2','',217,102,'2','1','Instagram Followers [Refill: No] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔','22 hours 25 minutes',0.6875,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"22 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(9139,1,9139,'2','',217,103,'2','1','Instagram Followers [Refill: No] [HQ 15+ Posts] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔','3 hours 6 minutes',0.7425,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [HQ 15+ Posts] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"3 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(9140,1,9140,'2','',217,70,'2','1','Instagram Followers [Refill: No] [OLD Accs 15+ Posts] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔','4 hours 19 minutes',0.968,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [OLD Accs 15+ Posts] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"4 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(9141,1,9141,'2','',216,88,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [OLD Accs 15+ Posts] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 200K/D] 💧⛔♻️','15 hours 30 minutes',3.597,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [OLD Accs 15+ Posts] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 200K/D] 💧⛔♻️\"}','{\"en\": \"15 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(9142,1,9142,'2','',216,43,'2','1','Instagram Followers [Refill: 30] [SPAM ON] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','1 hour 48 minutes',1.56,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30] [SPAM ON] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"1 hour 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(9144,1,9144,'2','',216,29,'2','1','Instagram Followers [Refill: 365D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','28 hours 38 minutes',4.4532,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 365D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"28 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(9183,1,9183,'2','',212,16,'2','1','Instagram Likes [LQ] [Refill: 30D] [Max: 500K] [Start Time: 0 - 3 Hours] [Speed: 10K/Day] 💧⛔️','7 hours 11 minutes',0.075,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [LQ] [Refill: 30D] [Max: 500K] [Start Time: 0 - 3 Hours] [Speed: 10K/Day] 💧⛔️\"}','{\"en\": \"7 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(9200,1,9200,'2','',217,93,'2','1','Instagram Followers [Max 50K] [WORKING] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 1K/D] 💧⛔','21 hours 48 minutes',2.94,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 50K] [WORKING] [Start Time: 0 - 1Hr] [Refill: No] [Speed: 1K/D] 💧⛔\"}','{\"en\": \"21 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(9302,1,9302,'2','',217,73,'2','1','Instagram Followers [Refill: No] [Max: 350K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D] 💧⛔️','9 hours 5 minutes',1.875,0,0,100,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 350K] [Start Time: 0 - 2 Hrs] [Speed: 20K/D] 💧⛔️\"}','{\"en\": \"9 hours 5 minutes\"}',1,1,0,NULL,NULL,0,0),
(9316,1,9316,'2','',207,16,'2','1','Instagram RAF™ Followers [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hrs] [Speed: Up to 5K/Day] ⚡💧','1 hour 6 minutes',20.625,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAF™ Followers [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hrs] [Speed: Up to 5K/Day] ⚡💧\"}','{\"en\": \"1 hour 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(9317,1,9317,'2','',207,18,'2','1','Instagram RAL™ Likes [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hrs] [Speed: Up to 5K/D] ⚡💧','1 hour 36 minutes',6.75,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram RAL™ Likes [Refill: No Drop] [Max: 5K] [Start Time: 0-8 Hrs] [Speed: Up to 5K/D] ⚡💧\"}','{\"en\": \"1 hour 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(9332,1,9332,'2','',216,64,'2','1','Instagram Followers [SPAM ON] [Refill: 60D] [Max: 2M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','224 hours 27 minutes',2.015,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 60D] [Max: 2M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"224 hours 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(9333,1,9333,'2','',229,5,'2','1','Instagram Story Views [Max: 40K] [Start Time: 0-1 Hr] [Speed: 40K/D]💧⛔','19 hours 20 minutes',0.075,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [Max: 40K] [Start Time: 0-1 Hr] [Speed: 40K/D]💧⛔\"}','{\"en\": \"19 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(9334,1,9334,'2','',231,2,'2','1','Instagram Saves [HQ] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔','3 hours 49 minutes',0.1035,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [HQ] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔\"}','{\"en\": \"3 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(9335,1,9335,'2','',227,1,'2','1','🇺🇸 🇬🇧 Instagram Likes [USA/UK] [Refill: No Drop] [Max: 15K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧','3 hours 18 minutes',6.76,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 🇬🇧 Instagram Likes [USA/UK] [Refill: No Drop] [Max: 15K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧\"}','{\"en\": \"3 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(9336,1,9336,'2','',227,2,'2','1','🇺🇸 🇬🇧 Instagram Likes [Male] [USA/UK] [Refill: No Drop] [Max: 6K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧','1 hour 30 minutes',7.41,0,0,30,0,6050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 🇬🇧 Instagram Likes [Male] [USA/UK] [Refill: No Drop] [Max: 6K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧\"}','{\"en\": \"1 hour 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(9337,1,9337,'2','',227,3,'2','1','🇺🇸 🇬🇧 Instagram Likes [Female] [USA/UK] [Refill: No Drop] [Max: 9K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧','1 hour 37 minutes',7.41,0,0,50,0,9050,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 🇬🇧 Instagram Likes [Female] [USA/UK] [Refill: No Drop] [Max: 9K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧\"}','{\"en\": \"1 hour 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(9338,1,9338,'2','',227,4,'2','1','🇺🇸 🇬🇧 Instagram Followers [USA/UK] [Refill: No Drop] [Max: 10K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧','4 hours 7 minutes',21.45,0,0,50,0,12000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 🇬🇧 Instagram Followers [USA/UK] [Refill: No Drop] [Max: 10K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧\"}','{\"en\": \"4 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(9339,1,9339,'2','',227,6,'2','1','🇺🇸 🇬🇧 Instagram Followers [Female] [USA/UK] [Refill: No Drop] [Max: 9K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧','1 hour 18 minutes',27.794,0,0,50,0,9000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 🇬🇧 Instagram Followers [Female] [USA/UK] [Refill: No Drop] [Max: 9K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧\"}','{\"en\": \"1 hour 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(9340,1,9340,'2','',227,5,'2','1','🇺🇸 🇬🇧 Instagram Followers [Male] [USA/UK] [Refill: No Drop] [Max: 6K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧','7 hours 34 minutes',27.794,0,0,50,0,6000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 🇬🇧 Instagram Followers [Male] [USA/UK] [Refill: No Drop] [Max: 6K] [Start Time: 0 - 3 Hrs] [Speed: Up to 3K/D] 💧\"}','{\"en\": \"7 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(9341,1,9341,'2','',227,7,'2','1','🇺🇸 Instagram Likes [USA - AFRO] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 1K/D] 💧','2 hours 29 minutes',7.8,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA - AFRO] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 1K/D] 💧\"}','{\"en\": \"2 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(9342,1,9342,'2','',227,8,'2','1','🇺🇸 Instagram Followers [USA - AFRO] [Refill: No Drop] [Max: 2.5K] [Start Time: 0 - 3 Hrs] [Speed: Up to 1K/D] 💧','18 hours 8 minutes',21.45,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA - AFRO] [Refill: No Drop] [Max: 2.5K] [Start Time: 0 - 3 Hrs] [Speed: Up to 1K/D] 💧\"}','{\"en\": \"18 hours 8 minutes\"}',1,1,0,NULL,NULL,0,0),
(9343,1,9343,'2','',227,9,'2','1','🇩🇪 Instagram Followers [GERMANY] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧','6 hours',22.36,0,0,25,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Followers [GERMANY] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧\"}','{\"en\": \"6 hours\"}',1,1,0,NULL,NULL,0,0),
(9344,1,9344,'2','',227,10,'2','1','🇩🇪 Instagram Likes [GERMANY] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧','2 hours 46 minutes',7.566,0,0,25,0,3000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇩🇪 Instagram Likes [GERMANY] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧\"}','{\"en\": \"2 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(9345,1,9345,'2','',227,12,'2','1','🇫🇷 Instagram Followers [FRANCE] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧','25 hours 20 minutes',22.36,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Followers [FRANCE] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧\"}','{\"en\": \"25 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(9346,1,9346,'2','',227,11,'2','1','🇫🇷 Instagram Likes [FRANCE] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧','5 hours 14 minutes',7.566,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram Likes [FRANCE] [Refill: No Drop] [Max: 1K] [Start Time: 0 - 3 Hrs] [Speed: Up to 200/D] 💧\"}','{\"en\": \"5 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(9351,1,9351,'2','',216,69,'2','1','Instagram Followers [HQ] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 80K/D] 💧♻️','54 hours 19 minutes',2.4375,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 80K/D] 💧♻️\"}','{\"en\": \"54 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(9352,1,9352,'2','',216,70,'2','1','Instagram Followers [SPAM ON] [Refill: 90D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','2 hours 2 minutes',2.275,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 90D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"2 hours 2 minutes\"}',1,1,0,NULL,NULL,0,0),
(9373,1,9373,'2','',201,1,'2','1','SEO Starter Package [READ DESCRIPTION]','SEO Starter Package [READ DESCRIPTION]',50,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"SEO Starter Package [READ DESCRIPTION]\"}','{\"en\": \"SEO Starter Package [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(9374,1,9374,'2','',201,2,'2','1','SEO Growth Package [READ DESCRIPTION]','SEO Growth Package [READ DESCRIPTION]',87.5,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"SEO Growth Package [READ DESCRIPTION]\"}','{\"en\": \"SEO Growth Package [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(9375,1,9375,'2','',201,3,'2','1','SEO Premium Package [READ DESCRIPTION]','SEO Premium Package [READ DESCRIPTION]',125,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"SEO Premium Package [READ DESCRIPTION]\"}','{\"en\": \"SEO Premium Package [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(9376,1,9376,'2','',201,4,'2','1','SEO Authority Package [READ DESCRIPTION]','SEO Authority Package [READ DESCRIPTION]',250,0,0,1,0,1,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"SEO Authority Package [READ DESCRIPTION]\"}','{\"en\": \"SEO Authority Package [READ DESCRIPTION]\"}',1,1,0,NULL,NULL,0,0),
(9408,1,9408,'2','',216,58,'2','1','Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 20K/D] ♻️💧⛔','29 hours 21 minutes',3.375,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: 20K/D] ♻️💧⛔\"}','{\"en\": \"29 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(9412,1,9412,'2','',216,47,'2','1','Instagram Followers [SPAM ON] [Refill:30D] [Max: 200K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','39 hours 51 minutes',2.4375,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill:30D] [Max: 200K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"39 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(9420,1,9420,'2','',216,66,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔','86 hours 33 minutes',3.45,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"86 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(9421,1,9421,'2','',216,67,'2','1','Instagram Followers [SPAM ON] [Refill: 60D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔','116 hours 30 minutes',3.95,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 60D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"116 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(9422,1,9422,'2','',216,68,'2','1','Instagram Followers [SPAM ON] [Refill: 90D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔','93 hours 14 minutes',4.575,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 90D] [Max: 500K] [Start Time: 0-1 Hr] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"93 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(9428,1,9428,'2','',235,4,'2','1','Instagram Shares [Max: 500K] [Start Time: 0 - 24 Hrs] [Speed: Up to 20K/D]💧⛔','2 minutes',0.0375,0,0,100,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Shares [Max: 500K] [Start Time: 0 - 24 Hrs] [Speed: Up to 20K/D]💧⛔\"}','{\"en\": \"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(9429,1,9429,'2','',217,124,'2','1','Instagram Followers [SPAM ON] [Refill: No] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔','79 hours 14 minutes',0.715,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: No] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"79 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(9430,1,9430,'2','',216,23,'2','1','Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧♻️','5 hours 14 minutes',2.5258,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧♻️\"}','{\"en\": \"5 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(9431,1,9431,'2','',216,63,'2','1','Instagram Followers [SPAM ON] [Refill: 60D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔ ♻️','10 hours 49 minutes',1.65,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 60D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔ ♻️\"}','{\"en\": \"10 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(9435,1,9435,'2','',216,27,'2','1','Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔ ♻️','13 minutes',2.9094,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 100K/D] 💧⛔ ♻️\"}','{\"en\": \"13 minutes\"}',1,1,0,NULL,NULL,0,0),
(9436,1,9436,'2','',216,65,'2','1','Instagram Followers [HIGH DROPS] [Refill: 30] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 200K/D] 💧⛔ ♻️','24 minutes',1.56,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HIGH DROPS] [Refill: 30] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 200K/D] 💧⛔ ♻️\"}','{\"en\": \"24 minutes\"}',1,1,0,NULL,NULL,0,0),
(9437,1,9437,'2','',217,84,'2','1','Instagram Followers [SPAM OFF] [Refill: No] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 200K/D] 💧⛔','40 hours 52 minutes',0.935,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: No] [Max: 1M] [Start Time: 0 - 3 Hrs] [Speed: Up to 200K/D] 💧⛔\"}','{\"en\": \"40 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(9528,1,9528,'2','',217,32,'2','1','Instagram Followers [Refill: No] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 500K/D] 💧⛔️','15 hours 36 minutes',1.1125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 500K/D] 💧⛔️\"}','{\"en\": \"15 hours 36 minutes\"}',1,1,0,NULL,NULL,0,0),
(9529,1,9529,'2','',212,7,'2','1','Instagram Likes [HQ] [Refill: No] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 100K/D] 💧⛔️','1 hour 1 minute',0.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Refill: No] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"1 hour 1 minute\"}',1,1,0,NULL,NULL,0,0),
(9530,1,9530,'2','',212,8,'2','1','Instagram Likes [HQ] [Refill:NO] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 100K/D] 💧⛔️','15 minutes',0.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [HQ] [Refill:NO] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(9536,1,9536,'2','',217,85,'2','1','Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','2 hours 46 minutes',2.375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"2 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(9537,1,9537,'2','',217,125,'2','1','Instagram Followers [Max 1M] [SPAM OFF] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','1 hour 31 minutes',2.375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM OFF] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"1 hour 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(9553,1,9553,'2','',217,51,'2','1','Instagram Followers [SPAM OFF] [Refill: No] [Max: 5K] [Start Time: 0-1 Hr] [Speed: Up to 5K/D] 💧⛔','20 hours 26 minutes',2.1375,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: No] [Max: 5K] [Start Time: 0-1 Hr] [Speed: Up to 5K/D] 💧⛔\"}','{\"en\": \"20 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(9554,1,9554,'2','',217,75,'2','1','Instagram Followers [SPAM OFF] [Refill: No] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔','2 hours 26 minutes',2.375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: No] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"2 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(9555,1,9555,'2','',217,78,'2','1','Instagram Followers [SPAM OFF] [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔','2 hours 20 minutes',2.5532,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: No] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"2 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(9556,1,9556,'2','',216,75,'2','1','Instagram Followers [SPAM OFF] [Refill: 15D] [Max: 5K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','8 hours 1 minute',2.85,0,0,10,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: 15D] [Max: 5K] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"8 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(9557,1,9557,'2','',216,76,'2','1','Instagram Followers [SPAM OFF] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','5 hours 39 minutes',3.1238,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"5 hours 39 minutes\"}',1,1,0,NULL,NULL,0,0),
(9558,1,9558,'2','',216,55,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 30K/Day] ♻️ 💧 ⛔','2 hours 10 minutes',1.75,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 30K/Day] ♻️ 💧 ⛔\"}','{\"en\": \"2 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(9559,1,9559,'2','',216,54,'2','1','Instagram Followers [SPAM OFF] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 20K/Day] ♻️ 💧 ⛔','19 hours 38 minutes',1.5438,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: 20K/Day] ♻️ 💧 ⛔\"}','{\"en\": \"19 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(9563,1,9563,'2','',217,74,'2','1','Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔','8 hours 37 minutes',1.95,0,0,10,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"8 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(9564,1,9564,'2','',224,2,'2','1','Instagram Comment Likes [LINK OF COMMENT] [Refill: No] [Max: 20K] [Start Time: 0-1 Hr] [Speed: 20K/D]💧','5 minutes',2.5,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comment Likes [LINK OF COMMENT] [Refill: No] [Max: 20K] [Start Time: 0-1 Hr] [Speed: 20K/D]💧\"}','{\"en\": \"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(9566,1,9566,'2','',216,31,'2','1','Instagram Followers [Super HQ + Low Drop] [Refill: 30D] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: 300K/D] ♻️💧⛔️','13 hours 6 minutes',2.7313,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Super HQ + Low Drop] [Refill: 30D] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: 300K/D] ♻️💧⛔️\"}','{\"en\": \"13 hours 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(9569,1,9569,'2','',217,118,'2','1','Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔','2 hours 11 minutes',0.6875,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [SPAM ON] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"2 hours 11 minutes\"}',1,1,0,NULL,NULL,0,0),
(9570,1,9570,'2','',216,51,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧♻️','3 hours 7 minutes',2.7686,0,0,10,0,30000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧♻️\"}','{\"en\": \"3 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(9571,1,9571,'2','',216,44,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','1 hour 34 minutes',2.7468,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"1 hour 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(9573,1,9573,'2','',216,52,'2','1','Instagram Followers [SPAM ON] [Refill: 365D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧♻️','3 hours 25 minutes',4.375,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 365D] [Max: 1M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧♻️\"}','{\"en\": \"3 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(9574,1,9574,'2','',216,49,'2','1','Instagram Followers [SPAM OFF] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] ♻️⛔💧','33 hours 30 minutes',2.875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM OFF] [Max: 1M] [Refill: 30D] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] ♻️⛔💧\"}','{\"en\": \"33 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(9575,1,9575,'2','',238,7,'2','1','Instagram Auto Likes [HQ] [Refill: No] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 100K/D] 💧⛔️','5 hours 44 minutes',0.1,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [HQ] [Refill: No] [Max: 500K] [Start Time: 0-3 Hrs] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"5 hours 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(9584,1,9584,'2','',220,58,'2','1','Instagram Views [ALL VIDEOS / PRVT] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]','Instagram Views [ALL VIDEOS / PRVT] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]',1.5,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Views [ALL VIDEOS / PRVT] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}','{\"en\": \"Instagram Views [ALL VIDEOS / PRVT] [Max: 10M] [Start Time: 0-1 Hour] [Speed: 500K/Day]\"}',1,1,0,NULL,NULL,0,0),
(9585,1,9585,'2','',238,49,'2','1','🇺🇸 Instagram Auto Likes [USA] [Algorithm Tricking] [Refill: Auto - 30D] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]','5 hours 15 minutes',4,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Auto Likes [USA] [Algorithm Tricking] [Refill: Auto - 30D] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]\"}','{\"en\": \"5 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(9590,1,9590,'2','',235,2,'2','1','Instagram Shares [Max: 1M] [Start Time: 0 -1 Hr] [Speed: 100K/D]💧⛔','4 minutes',0.0125,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Shares [Max: 1M] [Start Time: 0 -1 Hr] [Speed: 100K/D]💧⛔\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(9605,1,9605,'2','',238,83,'2','1','🇰🇷 Instagram Auto Likes [KOREA] [Refill: No] [Max: 200K] [Start Time: 0-3 Hrs] [Speed: 2K/Day]','43 minutes',1.6313,0,0,20,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Auto Likes [KOREA] [Refill: No] [Max: 200K] [Start Time: 0-3 Hrs] [Speed: 2K/Day]\"}','{\"en\": \"43 minutes\"}',1,1,0,NULL,NULL,0,0),
(10006,1,10006,'2','',235,15,'2','1','Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔','4 minutes',9.875,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(10007,1,10007,'2','',235,18,'2','1','🇬🇧 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔','3 minutes',9.875,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇬🇧 Instagram REPOST [Max: 100K] [Start Time: 0 -1 Hr] [Speed: Up to 50K/D]💧⛔\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(10014,1,10014,'2','',216,40,'2','1','Instagram Followers [SPAM ON] [Refill: 30D] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧♻️','1 hour 53 minutes',1.875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: 30D] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧♻️\"}','{\"en\": \"1 hour 53 minutes\"}',1,1,0,NULL,NULL,0,0),
(10015,1,10015,'2','',217,47,'2','1','Instagram Followers [SPAM ON] [Refill: No] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧','5 hours 19 minutes',1.1475,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: No] [Max: 5M] [Start Time: 0-1 Hr] [Speed: Up to 100K/D] 💧\"}','{\"en\": \"5 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(10029,1,10029,'2','',217,52,'2','1','Instagram Followers [SPAM ON] [Refill: No] [Max: 10M] [Start Time: 0-2 Hrs] [Speed: Up to 500K/D] 💧⛔','33 hours 1 minute',1.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [SPAM ON] [Refill: No] [Max: 10M] [Start Time: 0-2 Hrs] [Speed: Up to 500K/D] 💧⛔\"}','{\"en\": \"33 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(10030,1,10030,'2','',216,24,'2','1','Instagram Followers [Refill: 30D] [Max: 500K] [Start Time: 0-2 Hrs] [Speed: Up to 100K/D] 💧','13 hours 37 minutes',2.625,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 500K] [Start Time: 0-2 Hrs] [Speed: Up to 100K/D] 💧\"}','{\"en\": \"13 hours 37 minutes\"}',1,1,0,NULL,NULL,0,0),
(10049,1,10049,'2','',235,13,'2','1','Instagram REPOST [Max: 50K] [Start Time: 0 -1 Hr] [Speed: Up to 10K/D]💧','3 minutes',11.218,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram REPOST [Max: 50K] [Start Time: 0 -1 Hr] [Speed: Up to 10K/D]💧\"}','{\"en\": \"3 minutes\"}',1,1,0,NULL,NULL,0,0),
(10050,1,10050,'2','',235,14,'2','1','Instagram REPOST [Max: 5K] [Start Time: 0 -1 Hr] [Speed: Up to 5K/D]💧','14 minutes',12.482,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram REPOST [Max: 5K] [Start Time: 0 -1 Hr] [Speed: Up to 5K/D]💧\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(10058,1,10058,'2','',235,1,'2','1','Instagram Shares [Refill: No] [Max: 10M] [Start Time: 0 - 1 Hr] [Speed: 200K/D] 💧⛔️','7 minutes',0.01,0,0,100,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Shares [Refill: No] [Max: 10M] [Start Time: 0 - 1 Hr] [Speed: 200K/D] 💧⛔️\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(10065,1,10065,'2','',211,8,'2','1','Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔♻️','11 minutes',0.2,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔♻️\"}','{\"en\": \"11 minutes\"}',1,1,0,NULL,NULL,0,0),
(10066,1,10066,'2','',211,17,'2','1','Instagram Real Likes [Refill: 365] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔♻️','22 minutes',0.286,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Real Likes [Refill: 365] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔♻️\"}','{\"en\": \"22 minutes\"}',1,1,0,NULL,NULL,0,0),
(10076,1,10076,'2','',238,84,'2','1','🇧🇷 Instagram Auto Likes [BRAZIL] [Refill: No] [Max: 40K] [Start Time: 0 - 1 Hours] [Speed: 10K/Day] 💧','21 hours 31 minutes',2.9625,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Auto Likes [BRAZIL] [Refill: No] [Max: 40K] [Start Time: 0 - 1 Hours] [Speed: 10K/Day] 💧\"}','{\"en\": \"21 hours 31 minutes\"}',1,1,0,NULL,NULL,0,0),
(10080,1,10080,'2','',217,42,'2','1','Instagram Followers [FLAG OFF] [Refill: No] [Max: 100K] [Start Time: 0-2 Hrs] [Speed: 100K/D] 💧⛔️','5 hours 20 minutes',1.1125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [FLAG OFF] [Refill: No] [Max: 100K] [Start Time: 0-2 Hrs] [Speed: 100K/D] 💧⛔️\"}','{\"en\": \"5 hours 20 minutes\"}',1,1,0,NULL,NULL,0,0),
(10083,1,10083,'2','',216,62,'2','1','🇧🇷 Instagram Followers [Max: 40K] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: Up to 10K/Day] ♻️💧⛔','5 hours 14 minutes',1.7341,0,0,10,0,56000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Followers [Max: 40K] [Refill: 30D] [Start Time: 0 - 1 Hour] [Speed: Up to 10K/Day] ♻️💧⛔\"}','{\"en\": \"5 hours 14 minutes\"}',1,1,0,NULL,NULL,0,0),
(10084,1,10084,'2','',217,113,'2','1','🇧🇷 Instagram Followers [Max: 40K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: Up to 10K/Day] 💧⛔','29 minutes',1.6782,0,0,10,0,55000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Followers [Max: 40K] [Refill: No] [Start Time: 0 - 1 Hour] [Speed: Up to 10K/Day] 💧⛔\"}','{\"en\": \"29 minutes\"}',1,1,0,NULL,NULL,0,0),
(10087,1,10087,'2','',213,19,'2','1','🇰🇷 Instagram Likes [KOREA] [HQ] [Refill: No] [Max: 50K] [Start Time: 0-3 Hrs] [Speed: 10K/D]💧','9 minutes',7.5525,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Likes [KOREA] [HQ] [Refill: No] [Max: 50K] [Start Time: 0-3 Hrs] [Speed: 10K/D]💧\"}','{\"en\": \"9 minutes\"}',1,1,0,NULL,NULL,0,0),
(10088,1,10088,'2','',213,20,'2','1','🇰🇷 Instagram Likes [KOREA] [HQ] [Refill: 30D] [Max: 50K] [Start Time: 0-3 Hrs] [Speed: 10K/D]💧','8 minutes',9.4288,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷 Instagram Likes [KOREA] [HQ] [Refill: 30D] [Max: 50K] [Start Time: 0-3 Hrs] [Speed: 10K/D]💧\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(10089,1,10089,'2','',218,22,'2','1','🇧🇷 Instagram Followers [BRAZIL] [Refill: 30D] [Max: 50K] [Start Time: 0 - 3 Hours] [Speed: 10K/D] 💧','24 hours 51 minutes',3.7763,0,0,10,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇧🇷 Instagram Followers [BRAZIL] [Refill: 30D] [Max: 50K] [Start Time: 0 - 3 Hours] [Speed: 10K/D] 💧\"}','{\"en\": \"24 hours 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(10121,1,10121,'2','',216,32,'2','1','Instagram Followers [HQ] [Max 250K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 10K/D] 💧⛔♻️','2 hours 48 minutes',2.3,0,0,50,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HQ] [Max 250K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 10K/D] 💧⛔♻️\"}','{\"en\": \"2 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(10126,1,10126,'2','',211,7,'2','1','Instagram Likes [Refill: 30D] [Max: 1.5M] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] ⛔💧','21 minutes',0.2375,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 1.5M] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] ⛔💧\"}','{\"en\": \"21 minutes\"}',1,1,0,NULL,NULL,0,0),
(10129,1,10129,'2','',202,2,'2','1','🇺🇸 Instagram Followers [USA] [Refill: 30D] [10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D]💧','21 hours 15 minutes',5.625,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill: 30D] [10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D]💧\"}','{\"en\": \"21 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10130,1,10130,'2','',202,4,'2','1','🇺🇸 Instagram Likes [USA] [Refill: 30D] [10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D]💧','6 hours 40 minutes',0.6875,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Likes [USA] [Refill: 30D] [10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D]💧\"}','{\"en\": \"6 hours 40 minutes\"}',1,1,0,NULL,NULL,0,0),
(10142,1,10142,'2','',216,21,'2','1','Instagram Followers [HIGH DROP] [Refill: 30D] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 500K/D] ♻️💧⛔','3 hours 52 minutes',2.5625,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HIGH DROP] [Refill: 30D] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 500K/D] ♻️💧⛔\"}','{\"en\": \"3 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(10143,1,10143,'2','',216,22,'2','1','Instagram Followers[Refill: 365D] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 500K/D] ♻️💧⛔','2 hours 44 minutes',4.375,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers[Refill: 365D] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 500K/D] ♻️💧⛔\"}','{\"en\": \"2 hours 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(10146,1,10146,'2','',217,28,'2','1','Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0 - 1Hr] [Speed: Up to 200K/D] 💧','1 hour 51 minutes',1.1875,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 1M] [Start Time: 0 - 1Hr] [Speed: Up to 200K/D] 💧\"}','{\"en\": \"1 hour 51 minutes\"}',1,1,0,NULL,NULL,0,0),
(10147,1,10147,'2','',216,15,'2','1','Instagram Followers [Refill: 30D] [Max: 5M] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧♻️⛔️','43 hours 48 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 5M] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧♻️⛔️\"}','{\"en\": \"43 hours 48 minutes\"}',1,1,0,NULL,NULL,0,0),
(10149,1,10149,'2','',212,5,'2','1','Instagram Likes [Refill: No] [Max: 5M] [Start Time: 0-3 Hrs] [Speed: Up to 20K/D] 💧⛔','4 hours 52 minutes',0.275,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 5M] [Start Time: 0-3 Hrs] [Speed: Up to 20K/D] 💧⛔\"}','{\"en\": \"4 hours 52 minutes\"}',1,1,0,NULL,NULL,0,0),
(10150,1,10150,'2','',212,12,'2','1','Instagram Likes [Refill: 30D] [Max: 5M] [Start Time: 0-3 Hrs] [Speed: Up to 20K/D] 💧⛔♻️','4 minutes',0.1013,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 5M] [Start Time: 0-3 Hrs] [Speed: Up to 20K/D] 💧⛔♻️\"}','{\"en\": \"4 minutes\"}',1,1,0,NULL,NULL,0,0),
(10152,1,10152,'2','',216,17,'2','1','Instagram Followers[Refill: 30D] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 20K/D] ♻️💧⛔','119 hours 49 minutes',2.728,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers[Refill: 30D] [Max: 5M] [Start Time: 0 - 2Hrs] [Speed: Up to 20K/D] ♻️💧⛔\"}','{\"en\": \"119 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(10156,1,10156,'2','',238,21,'2','1','Instagram Auto Likes [REAL LOOKING] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 20K/Day]','12 minutes',0.495,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [REAL LOOKING] [Max: 50K] [Start Time: 0-1 Hour] [Speed: 20K/Day]\"}','{\"en\": \"12 minutes\"}',1,1,0,NULL,NULL,0,0),
(10157,1,10157,'2','',238,3,'2','1','Instagram Auto Likes [Refill: No] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔','7 minutes',0.1375,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 500K] [Start Time: 0 - 1 Hr] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(10159,1,10159,'2','',217,22,'2','1','Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 20K/D] 💧⛔','11 hours 34 minutes',0.6875,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 20K/D] 💧⛔\"}','{\"en\": \"11 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(10160,1,10160,'2','',217,24,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 20K/D] 💧⛔','1 hour 27 minutes',2.125,0,0,50,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 20K/D] 💧⛔\"}','{\"en\": \"1 hour 27 minutes\"}',1,1,0,NULL,NULL,0,0),
(10175,1,10175,'2','',235,22,'2','1','Instagram Auto Reposts [10K] [Start Time : 0-1 Hour] [NO REFILL]','7 minutes',0.45,0,0,1,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Reposts [10K] [Start Time : 0-1 Hour] [NO REFILL]\"}','{\"en\": \"7 minutes\"}',1,1,0,NULL,NULL,0,0),
(10201,1,10201,'2','',218,7,'2','1','Instagram Followers [EG 🇪🇬] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','22 hours 55 minutes',3.3125,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [EG 🇪🇬] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"22 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(10202,1,10202,'2','',218,8,'2','1','Instagram Followers [EG 🇪🇬] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️♻️','15 hours 21 minutes',4,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [EG 🇪🇬] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️♻️\"}','{\"en\": \"15 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(10203,1,10203,'2','',218,10,'2','1','Instagram Followers [IRAQ 🇮🇶] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','480 hours 58 minutes',4,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [IRAQ 🇮🇶] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"480 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(10204,1,10204,'2','',218,12,'2','1','Instagram Followers [IRAQ 🇮🇶] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️♻️','129 hours 29 minutes',5,0,0,50,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [IRAQ 🇮🇶] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️♻️\"}','{\"en\": \"129 hours 29 minutes\"}',1,1,0,NULL,NULL,0,0),
(10205,1,10205,'2','',218,17,'2','1','Instagram Followers [KSA 🇸🇦] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','91 hours 56 minutes',2.5,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [KSA 🇸🇦] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"91 hours 56 minutes\"}',1,1,0,NULL,NULL,0,0),
(10206,1,10206,'2','',218,18,'2','1','Instagram Followers [KSA 🇸🇦] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','40 hours 13 minutes',4,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [KSA 🇸🇦] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"40 hours 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(10207,1,10207,'2','',218,19,'2','1','Instagram Followers [PAK 🇵🇰] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','52 hours 18 minutes',2.5,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [PAK 🇵🇰] [Refill: No] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"52 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(10208,1,10208,'2','',218,20,'2','1','Instagram Followers [PAK 🇵🇰] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','81 hours 59 minutes',3.1875,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [PAK 🇵🇰] [Refill: 30D] [Max: 20K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"81 hours 59 minutes\"}',1,1,0,NULL,NULL,0,0),
(10209,1,10209,'2','',213,3,'2','1','Instagram Likes [BR 🇧🇷] [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧⛔️','22 hours 4 minutes',0.525,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [BR 🇧🇷] [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D] 💧⛔️\"}','{\"en\": \"22 hours 4 minutes\"}',1,1,0,NULL,NULL,0,0),
(10210,1,10210,'2','',213,4,'2','1','Instagram Likes [BR 🇧🇷] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️','7 hours',0.6875,0,0,50,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [BR 🇧🇷] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️\"}','{\"en\": \"7 hours\"}',1,1,0,NULL,NULL,0,0),
(10211,1,10211,'2','',213,7,'2','1','Instagram Likes [EG 🇪🇬] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️','14 minutes',1.0625,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [EG 🇪🇬] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️\"}','{\"en\": \"14 minutes\"}',1,1,0,NULL,NULL,0,0),
(10212,1,10212,'2','',213,8,'2','1','Instagram Likes [KSA 🇸🇦] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️','10 minutes',1.7438,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [KSA 🇸🇦] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 50K/D] 💧⛔️\"}','{\"en\": \"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10215,1,10215,'2','',217,12,'2','1','Instagram Followers [Refill: NO] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 100K/D] 💧','2 hours 57 minutes',1.0163,0,0,50,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: NO] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 100K/D] 💧\"}','{\"en\": \"2 hours 57 minutes\"}',1,1,0,NULL,NULL,0,0),
(10216,1,10216,'2','',216,9,'2','1','Instagram Followers [Refill: 30D] [Max: 200K] [Start Time: 0 - 2 Hrs] [Speed: Up to 10K/D] 💧♻️','7 hours 26 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 200K] [Start Time: 0 - 2 Hrs] [Speed: Up to 10K/D] 💧♻️\"}','{\"en\": \"7 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(10233,1,10233,'2','',231,15,'2','1','Instagram Saves [HQ] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D] 💧','26 minutes',0.1338,0,0,100,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Saves [HQ] [Max: 50K] [Start Time: 0 - 1 Hr] [Speed: Up to 50K/D] 💧\"}','{\"en\": \"26 minutes\"}',1,1,0,NULL,NULL,0,0),
(10237,1,10237,'2','',211,3,'2','1','Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 200K/D] 💧','15 minutes',0.175,0,0,10,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 200K/D] 💧\"}','{\"en\": \"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10240,1,10240,'2','',217,18,'2','1','Instagram Followers [Refill: No] [Max: 300K] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧⛔️','66 hours 30 minutes',2.125,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: No] [Max: 300K] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧⛔️\"}','{\"en\": \"66 hours 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10241,1,10241,'2','',216,7,'2','1','🇺🇸 Instagram Followers [USA] [Refill 30 Days ~ Low Drop] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 2K/D] ⛔️','44 minutes',8.125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Followers [USA] [Refill 30 Days ~ Low Drop] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 2K/D] ⛔️\"}','{\"en\": \"44 minutes\"}',1,1,0,NULL,NULL,0,0),
(10242,1,10242,'2','',216,12,'2','1','Instagram Followers [Refill: 30D] [Max: 300K] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧♻️⛔️','51 hours 18 minutes',2.4375,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 300K] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧♻️⛔️\"}','{\"en\": \"51 hours 18 minutes\"}',1,1,0,NULL,NULL,0,0),
(10248,1,10248,'2','',218,1,'2','1','Instagram Followers [USA 🇺🇸][NO REFILL] [Max: 50K] [Start Time: 0 - 2 Hrs] [Speed: Up to 5K/D] 💧♻️⛔️','36 minutes',3.75,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [USA 🇺🇸][NO REFILL] [Max: 50K] [Start Time: 0 - 2 Hrs] [Speed: Up to 5K/D] 💧♻️⛔️\"}','{\"en\": \"36 minutes\"}',1,1,0,NULL,NULL,0,0),
(10249,1,10249,'2','',218,3,'2','1','Instagram Followers [LATIN AMERICA][NO REFILL] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 15K/D] 💧♻️⛔️','8 hours 22 minutes',3.125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LATIN AMERICA][NO REFILL] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 15K/D] 💧♻️⛔️\"}','{\"en\": \"8 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(10250,1,10250,'2','',229,34,'2','1','Instagram Story Likes [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]💧','23 hours 25 minutes',0.25,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Likes [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 5K/D]💧\"}','{\"en\": \"23 hours 25 minutes\"}',1,1,0,NULL,NULL,0,0),
(10251,1,10251,'2','',229,3,'2','1','Instagram Story Views [LAST POST] [Max: 5K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧','13 hours 34 minutes',0.15,0,0,50,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Story Views [LAST POST] [Max: 5K] [Start Time: 0-1 Hr] [Speed: 5K/D] 💧\"}','{\"en\": \"13 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(10253,1,10253,'2','',234,1,'2','1','Instagram Channel Comments [POSITIVE] [Max: 5K] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: Up to 5K/D]💧','19 hours 35 minutes',0.625,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Channel Comments [POSITIVE] [Max: 5K] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: Up to 5K/D]💧\"}','{\"en\": \"19 hours 35 minutes\"}',1,1,0,NULL,NULL,0,0),
(10254,1,10254,'2','',234,2,'2','1','Instagram Channel Member [WW 🌎] [Max: 5K] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: Up to 5K/D]💧','10 hours 55 minutes',0.8125,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Channel Member [WW 🌎] [Max: 5K] [Refill: No] [Start Time: 0 - 1 Hr] [Speed: Up to 5K/D]💧\"}','{\"en\": \"10 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(10255,1,10255,'2','',224,1,'2','1','Instagram Comment Likes [COMMENT LINK] [Refill: No] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧','22 hours 45 minutes',0.875,0,0,20,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comment Likes [COMMENT LINK] [Refill: No] [Max: 1K] [Start Time: 0-1 Hr] [Speed: 1K/D]💧\"}','{\"en\": \"22 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(10296,1,10296,'2','',211,6,'2','1','Instagram Likes [Refill: 30D] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 100K/D] 💧','18 hours 34 minutes',0.1625,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 100K/D] 💧\"}','{\"en\": \"18 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(10297,1,10297,'2','',238,37,'2','1','Instagram Auto RAL™ Likes [Refill: No Drop] [Max: 10K] [Start Time: 0-8 Hrs] [Speed: Up to 5K/D] ⚡💧','1 hour 26 minutes',6.75,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto RAL™ Likes [Refill: No Drop] [Max: 10K] [Start Time: 0-8 Hrs] [Speed: Up to 5K/D] ⚡💧\"}','{\"en\": \"1 hour 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(10311,1,10311,'2','',217,13,'2','1','Instagram Followers [Max 50K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔','56 minutes',1.2227,0,0,10,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 50K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"56 minutes\"}',1,1,0,NULL,NULL,0,0),
(10312,1,10312,'2','',217,17,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','18 minutes',1.625,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(10314,1,10314,'2','',224,4,'2','1','Instagram Comments [HYPE/THRILL] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 20k/D]💧','Instagram Comments [HYPE/THRILL] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 20k/D]💧',0.375,0,0,1,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Comments [HYPE/THRILL] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 20k/D]💧\"}','{\"en\": \"Instagram Comments [HYPE/THRILL] [Max: 100K] [Start Time: 0-1 Hr] [Speed: Up to 20k/D]💧\"}',1,1,0,NULL,NULL,0,0),
(10317,1,10317,'2','',217,14,'2','1','Instagram Followers [Max 50K] [Start Time: 0 - 1Hr] [NO Refill] [Speed: Up to 20K/D] 💧⛔','2 hours 22 minutes',3.6875,0,0,50,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 50K] [Start Time: 0 - 1Hr] [NO Refill] [Speed: Up to 20K/D] 💧⛔\"}','{\"en\": \"2 hours 22 minutes\"}',1,1,0,NULL,NULL,0,0),
(10319,1,10319,'2','',238,12,'2','1','🇺🇸 Instagram Auto Likes [USA] [Refill: 30D] [10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D]💧','3 hours 19 minutes',0.6875,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram Auto Likes [USA] [Refill: 30D] [10K] [Start Time: 0 - 1 Hr] [Speed: 10K/D]💧\"}','{\"en\": \"3 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(10320,1,10320,'2','',238,1,'2','1','Instagram Auto Likes [Refill: No] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 200K/D] 💧','18 minutes',0.175,0,0,10,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Refill: No] [Max: 1M] [Start Time: 0 - 1 Hr] [Speed: 200K/D] 💧\"}','{\"en\": \"18 minutes\"}',1,1,0,NULL,NULL,0,0),
(10321,1,10321,'2','',216,13,'2','1','Instagram Followers [HIGH DROP] [MAX : 50K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 50K/D] 💧⛔♻️','2 hours 10 minutes',1.1125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HIGH DROP] [MAX : 50K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 50K/D] 💧⛔♻️\"}','{\"en\": \"2 hours 10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10322,1,10322,'2','',217,15,'2','1','Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔','1 hour 6 minutes',0.675,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"1 hour 6 minutes\"}',1,1,0,NULL,NULL,0,0),
(10323,1,10323,'2','',216,14,'2','1','Instagram Followers [HIGH DROP] [Max 50K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 100K/D] 💧⛔','1 hour 44 minutes',1.1125,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [HIGH DROP] [Max 50K] [Start Time: 0 - 1Hr] [Refill: 30D] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"1 hour 44 minutes\"}',1,1,0,NULL,NULL,0,0),
(10324,1,10324,'2','',217,16,'2','1','Instagram Followers [Max 250K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔','5 hours 9 minutes',0.625,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 250K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 50K/D] 💧⛔\"}','{\"en\": \"5 hours 9 minutes\"}',1,1,0,NULL,NULL,0,0),
(10332,1,10332,'2','',238,5,'2','1','Instagram Auto Likes [NON DROP] [Refill: 1 Year] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️','3 hours 33 minutes',0.324,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [NON DROP] [Refill: 1 Year] [Max: 10K] [Start Time: 1 Hour] [Speed: 5K/Day] ♻️\"}','{\"en\": \"3 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(10349,1,10349,'2','',216,2,'2','1','Instagram Followers [Refill: 365D] [Max: 5M] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧♻️⛔️','32 minutes',4.375,0,0,20,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 365D] [Max: 5M] [Start Time: 0 - 2 Hrs] [Speed: Up to 200K/D] 💧♻️⛔️\"}','{\"en\": \"32 minutes\"}',1,1,0,NULL,NULL,0,0),
(10350,1,10350,'2','',217,2,'2','1','Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','9 hours 33 minutes',0.66,0,0,10,0,50000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 1M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"9 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(10352,1,10352,'2','',217,11,'2','1','Instagram Followers [Max 5M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 500K/D] 💧⛔','38 minutes',4.125,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 5M] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 500K/D] 💧⛔\"}','{\"en\": \"38 minutes\"}',1,1,0,NULL,NULL,0,0),
(10353,1,10353,'2','',216,8,'2','1','Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 10K/D] 💧♻️⛔️','4 hours 43 minutes',2.75,0,0,10,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Refill: 30D] [Max: 1M] [Start Time: 0 - 2 Hrs] [Speed: Up to 10K/D] 💧♻️⛔️\"}','{\"en\": \"4 hours 43 minutes\"}',1,1,0,NULL,NULL,0,0),
(10354,1,10354,'2','',217,3,'2','1','Instagram Followers [Max 5K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 5K/D] 💧⛔','2 hours 58 minutes',1.05,0,0,10,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 5K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 5K/D] 💧⛔\"}','{\"en\": \"2 hours 58 minutes\"}',1,1,0,NULL,NULL,0,0),
(10355,1,10355,'2','',217,9,'2','1','Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔','2 hours 7 minutes',1.4375,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Max 100K] [Start Time: 0 - 1Hr] [Refill: No] [Speed: Up to 100K/D] 💧⛔\"}','{\"en\": \"2 hours 7 minutes\"}',1,1,0,NULL,NULL,0,0),
(10356,1,10356,'2','',216,10,'2','1','Instagram Followers [LOW DROP] [Refill: 30D] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧♻️⛔️','5 hours 38 minutes',3.649,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: 30D] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧♻️⛔️\"}','{\"en\": \"5 hours 38 minutes\"}',1,1,0,NULL,NULL,0,0),
(10357,1,10357,'2','',216,11,'2','1','Instagram Followers [LOW DROP] [Refill: 365D] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧♻️⛔️','6 hours 33 minutes',4.3938,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: 365D] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧♻️⛔️\"}','{\"en\": \"6 hours 33 minutes\"}',1,1,0,NULL,NULL,0,0),
(10358,1,10358,'2','',217,7,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 10K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','6 hours 42 minutes',3.0038,0,0,10,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 10K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"6 hours 42 minutes\"}',1,1,0,NULL,NULL,0,0),
(10359,1,10359,'2','',217,8,'2','1','Instagram Followers [LOW DROP] [Refill: No] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️','4 hours 45 minutes',3.1707,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [LOW DROP] [Refill: No] [Max: 100K] [Start Time: 0 - 2 Hrs] [Speed: Up to 20K/D] 💧⛔️\"}','{\"en\": \"4 hours 45 minutes\"}',1,1,0,NULL,NULL,0,0),
(10362,1,10362,'2','',216,1,'2','1','Instagram Followers [VERY LOW DROP] [Refill: 30D] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: Up to 15K/D] 💧','3 hours 12 minutes',6,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [VERY LOW DROP] [Refill: 30D] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: Up to 15K/D] 💧\"}','{\"en\": \"3 hours 12 minutes\"}',1,1,0,NULL,NULL,0,0),
(10364,1,10364,'2','',217,1,'2','1','Instagram Followers [VERY LOW DROP] [Refill: NO] [Max: 1M] [Start Time: 1 - 3 Hrs] [Speed: Up to 2K/D] 💧⛔️','144 hours 16 minutes',3.75,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [VERY LOW DROP] [Refill: NO] [Max: 1M] [Start Time: 1 - 3 Hrs] [Speed: Up to 2K/D] 💧⛔️\"}','{\"en\": \"144 hours 16 minutes\"}',1,1,0,NULL,NULL,0,0),
(10365,1,10365,'2','',217,5,'2','1','Instagram Followers [Drop: Up to 30%] [Refill: No] [Max: 100K] [Start Time: 0 - 3 Hrs] [Speed: 30K/D] 💧⛔','53 hours 49 minutes',3.75,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Drop: Up to 30%] [Refill: No] [Max: 100K] [Start Time: 0 - 3 Hrs] [Speed: 30K/D] 💧⛔\"}','{\"en\": \"53 hours 49 minutes\"}',1,1,0,NULL,NULL,0,0),
(10366,1,10366,'2','',217,6,'2','1','Instagram Followers [Drop: Up to 30%] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 30K/D] 💧⛔','16 hours 55 minutes',4,0,0,10,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Drop: Up to 30%] [Refill: No] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 30K/D] 💧⛔\"}','{\"en\": \"16 hours 55 minutes\"}',1,1,0,NULL,NULL,0,0),
(10377,1,10377,'2','',211,13,'2','1','Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 500/D] 💧⛔️','41 hours 34 minutes',1.0625,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: No] [Max: 5K] [Start Time: 0 - 1 Hr] [Speed: 500/D] 💧⛔️\"}','{\"en\": \"41 hours 34 minutes\"}',1,1,0,NULL,NULL,0,0),
(10411,1,10411,'2','',238,13,'2','1','Instagram Auto Likes [Max: 15K] [USA 🇺🇸 ] [Refill: 90 Days] [Speed: 10K/Day] [Start Time: 0 - 1 Hours] 💧 ⛔️ ♻️','8 minutes',1.375,0,0,20,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Auto Likes [Max: 15K] [USA 🇺🇸 ] [Refill: 90 Days] [Speed: 10K/Day] [Start Time: 0 - 1 Hours] 💧 ⛔️ ♻️\"}','{\"en\": \"8 minutes\"}',1,1,0,NULL,NULL,0,0),
(10431,1,10431,'2','',218,27,'2','1','🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: 30D] [Max: 1K] [Start Time: 0 - 1 Hr] [Speed: Up To 1K/D]','3 hours 21 minutes',13.75,0,0,25,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇰🇷🇰🇵 Instagram Followers [Korea] [HQ] [Refill: 30D] [Max: 1K] [Start Time: 0 - 1 Hr] [Speed: Up To 1K/D]\"}','{\"en\": \"3 hours 21 minutes\"}',1,1,0,NULL,NULL,0,0),
(10434,1,10434,'2','',202,5,'2','1','🇸🇦 Instagram VIP Followers [ARAB] [Refill: 30D] [100K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] 💧⛔♻️','11 hours 46 minutes',10.1238,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇸🇦 Instagram VIP Followers [ARAB] [Refill: 30D] [100K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] 💧⛔♻️\"}','{\"en\": \"11 hours 46 minutes\"}',1,1,0,NULL,NULL,0,0),
(10435,1,10435,'2','',202,6,'2','1','🇺🇸 Instagram VIP Followers [USA] [Refill: 30D] [100K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔♻️','15 hours 15 minutes',10.1238,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram VIP Followers [USA] [Refill: 30D] [100K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔♻️\"}','{\"en\": \"15 hours 15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10436,1,10436,'2','',202,7,'2','1','🇺🇸 Instagram VIP Followers [USA] [Refill: 90D] [100K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] 💧⛔♻️','4 hours 17 minutes',14.4625,0,0,20,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇺🇸 Instagram VIP Followers [USA] [Refill: 90D] [100K] [Start Time: 0 - 1 Hr] [Speed: 10K/D] 💧⛔♻️\"}','{\"en\": \"4 hours 17 minutes\"}',1,1,0,NULL,NULL,0,0),
(10437,1,10437,'2','',202,8,'2','1','🌍 Instagram VIP Followers [WW] [Refill: 90D] [200K] [Start Time: 0 - 1 Hr] [Speed: Up To 20K/D] 💧⛔♻️','30 hours 26 minutes',10.1238,0,0,20,0,2000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🌍 Instagram VIP Followers [WW] [Refill: 90D] [200K] [Start Time: 0 - 1 Hr] [Speed: Up To 20K/D] 💧⛔♻️\"}','{\"en\": \"30 hours 26 minutes\"}',1,1,0,NULL,NULL,0,0),
(10438,1,10438,'2','',202,9,'2','1','🇫🇷 Instagram VIP Followers [FRANCE] [Refill: 30D] [20K] [Start Time: 0 - 1 Hr] [Speed: Up To 10K/D] 💧⛔♻️','3 hours 1 minute',10.1238,0,0,20,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇫🇷 Instagram VIP Followers [FRANCE] [Refill: 30D] [20K] [Start Time: 0 - 1 Hr] [Speed: Up To 10K/D] 💧⛔♻️\"}','{\"en\": \"3 hours 1 minute\"}',1,1,0,NULL,NULL,0,0),
(10439,1,10439,'2','',202,10,'2','1','🇮🇹 Instagram VIP Followers [ITALY] [Refill: 90D] [25K] [Start Time: 0 - 1 Hr] [Speed: Up To 10K/D] 💧⛔♻️','11 hours',10.1238,0,0,20,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"🇮🇹 Instagram VIP Followers [ITALY] [Refill: 90D] [25K] [Start Time: 0 - 1 Hr] [Speed: Up To 10K/D] 💧⛔♻️\"}','{\"en\": \"11 hours\"}',1,1,0,NULL,NULL,0,0),
(10440,1,10440,'2','',218,9,'2','1','Instagram Followers [ARAB - ADS] [Start Time: 0 - 72 Hrs] [Refill: No] [Max: 5K] [Speed: Up to 10K/D]','Instagram Followers [ARAB - ADS] [Start Time: 0 - 72 Hrs] [Refill: No] [Max: 5K] [Speed: Up to 10K/D]',7.276,0,0,1000,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [ARAB - ADS] [Start Time: 0 - 72 Hrs] [Refill: No] [Max: 5K] [Speed: Up to 10K/D]\"}','{\"en\": \"Instagram Followers [ARAB - ADS] [Start Time: 0 - 72 Hrs] [Refill: No] [Max: 5K] [Speed: Up to 10K/D]\"}',1,1,0,NULL,NULL,0,0),
(10441,1,10441,'2','',218,11,'2','1','Tiktok Followers [ARAB - ADS] [Start Time: 0 - 48 Hrs] [Refill: 30D] [Max: 5K] [Speed: Up to 10K/D]','Tiktok Followers [ARAB - ADS] [Start Time: 0 - 48 Hrs] [Refill: 30D] [Max: 5K] [Speed: Up to 10K/D]',8.735,0,0,1000,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Tiktok Followers [ARAB - ADS] [Start Time: 0 - 48 Hrs] [Refill: 30D] [Max: 5K] [Speed: Up to 10K/D]\"}','{\"en\": \"Tiktok Followers [ARAB - ADS] [Start Time: 0 - 48 Hrs] [Refill: 30D] [Max: 5K] [Speed: Up to 10K/D]\"}',1,1,0,NULL,NULL,0,0),
(10442,1,10442,'2','',211,14,'2','1','Instagram Likes [Refill: 30D - Auto] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔♻️','1 hour 13 minutes',0.125,0,0,10,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Likes [Refill: 30D - Auto] [Max: 100K] [Start Time: 0 - 1 Hr] [Speed: 20K/D] 💧⛔♻️\"}','{\"en\": \"1 hour 13 minutes\"}',1,1,0,NULL,NULL,0,0),
(10454,1,10454,'2','',216,4,'2','1','Instagram Followers [Up to 40% DROP] [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 4K/D] 💧⛔♻️','1 hour 30 minutes',3.75,0,0,10,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Up to 40% DROP] [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 4K/D] 💧⛔♻️\"}','{\"en\": \"1 hour 30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10455,1,10455,'2','',216,5,'2','1','Instagram Followers [Up to 40% DROP] [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 2K/D] 💧⛔♻️','4 hours 19 minutes',2.8125,0,0,10,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Up to 40% DROP] [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 2K/D] 💧⛔♻️\"}','{\"en\": \"4 hours 19 minutes\"}',1,1,0,NULL,NULL,0,0),
(10456,1,10456,'2','',216,6,'2','1','Instagram Followers [Up to 60% DROP] [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 1K/D] 💧⛔♻️','8 hours 47 minutes',2.25,0,0,10,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\": \"Instagram Followers [Up to 60% DROP] [Refill: 30D - AUTO] [Max: 1M] [Start Time: 0-1 Hour] [Speed: Up to 1K/D] 💧⛔♻️\"}','{\"en\": \"8 hours 47 minutes\"}',1,1,0,NULL,NULL,0,0),
(10457,1,10457,'2','',242,1,'2','1','Facebook Page Likes [Real & Active] [Fast 5K/D] [30 Days Refill] ♻️','15 minutes',1.85,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [Real & Active] [Fast 5K\\/D] [30 Days Refill] \\u267b\\ufe0f\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10458,1,10458,'2','',242,2,'2','1','Facebook Page Likes [Super Instant] [10K/D] [Non-Drop] ⚡','Instant',2.2,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [Super Instant] [10K\\/D] [Non-Drop] \\u26a1\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10459,1,10459,'2','',242,3,'2','1','Facebook Page Likes + Followers [Mixed Global] [Slow Natural] 🛡️','1 hour',1.95,0,0,100,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes + Followers [Mixed Global] [Slow Natural] \\ud83d\\udee1\\ufe0f\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10460,1,10460,'2','',242,4,'2','1','Facebook Page Likes [High Quality] [Lifetime Guaranteed] ⭐','30 minutes',3.1,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [High Quality] [Lifetime Guaranteed] \\u2b50\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10461,1,10461,'2','',243,1,'2','1','Facebook Page Likes [USA Real] 🇺🇸 [Refill: 30D] [High Retention]','1 hour',4.5,0,0,50,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [USA Real] \\ud83c\\uddfa\\ud83c\\uddf8 [Refill: 30D] [High Retention]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10462,1,10462,'2','',243,2,'2','1','Facebook Page Likes [Italy Targeted] 🇮🇹 [HQ Profiles]','2 hours',5.2,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [Italy Targeted] \\ud83c\\uddee\\ud83c\\uddf9 [HQ Profiles]\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10463,1,10463,'2','',243,3,'2','1','Facebook Page Likes [Western Europe] 🇪🇺 [UK/DE/FR]','1 hour',4.8,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [Western Europe] \\ud83c\\uddea\\ud83c\\uddfa [UK\\/DE\\/FR]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10464,1,10464,'2','',243,4,'2','1','Facebook Page Likes [Brazil Targeted] 🇧🇷 [High Speed]','30 minutes',3.2,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Page Likes [Brazil Targeted] \\ud83c\\udde7\\ud83c\\uddf7 [High Speed]\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10465,1,10465,'2','',244,1,'2','1','Facebook Post Likes [Instant] [Fast Speed: 50K/Day] [No Drop] ⚡','5 minutes',0.35,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Instant] [Fast Speed: 50K\\/Day] [No Drop] \\u26a1\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10466,1,10466,'2','',244,2,'2','1','Facebook Post Likes [Real Active Users] [30 Days Refill] ♻️','15 minutes',0.55,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Real Active Users] [30 Days Refill] \\u267b\\ufe0f\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10467,1,10467,'2','',244,3,'2','1','Facebook Post Likes [Super Cheap] [Emergency Server] 🔥','Instant',0.22,0,0,100,0,200000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Super Cheap] [Emergency Server] \\ud83d\\udd25\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10468,1,10468,'2','',245,1,'2','1','Facebook Post Likes [Love Emoji ❤️] [Instant Start]','5 minutes',0.48,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Love Emoji \\u2764\\ufe0f] [Instant Start]\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10469,1,10469,'2','',245,2,'2','1','Facebook Post Likes [Haha Emoji 😂] [Instant Start]','5 minutes',0.48,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Haha Emoji \\ud83d\\ude02] [Instant Start]\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10470,1,10470,'2','',245,3,'2','1','Facebook Post Likes [Care Emoji 🥰] [Instant Start]','5 minutes',0.48,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Care Emoji \\ud83e\\udd70] [Instant Start]\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10471,1,10471,'2','',245,4,'2','1','Facebook Post Likes [Wow Emoji 😮] [Instant Start]','5 minutes',0.48,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Post Likes [Wow Emoji \\ud83d\\ude2e] [Instant Start]\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10472,1,10472,'2','',246,1,'2','1','Facebook Video Views [Instant] [Speed: 1M/Day] [Low Drop] ⚡','2 minutes',0.08,0,0,100,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Video Views [Instant] [Speed: 1M\\/Day] [Low Drop] \\u26a1\"}','{\"en\":\"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(10473,1,10473,'2','',246,2,'2','1','Facebook Video Views [Monetizable Retention: 3+ Min] [HQ]','15 minutes',0.35,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Video Views [Monetizable Retention: 3+ Min] [HQ]\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10474,1,10474,'2','',246,3,'2','1','Facebook Reel Video Views [Super Fast: 500K/Day] 🚀','Instant',0.09,0,0,100,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Reel Video Views [Super Fast: 500K\\/Day] \\ud83d\\ude80\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10475,1,10475,'2','',247,1,'2','1','Facebook Profile Followers [Instant] [Speed 10K/Day] [30D Refill] ♻️','15 minutes',1.45,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Profile Followers [Instant] [Speed 10K\\/Day] [30D Refill] \\u267b\\ufe0f\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10476,1,10476,'2','',247,2,'2','1','Facebook Public Group Members [Instant Start] [No Drop] 👥','30 minutes',1.6,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Public Group Members [Instant Start] [No Drop] \\ud83d\\udc65\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10477,1,10477,'2','',247,3,'2','1','Facebook Private Group Members [High Quality Active]','1 hour',2.1,0,0,50,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Private Group Members [High Quality Active]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10478,1,10478,'2','',248,1,'2','1','Facebook Live Stream Views [30 Minutes] [Instant Delivery] 🔴','Instant',1.2,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Live Stream Views [30 Minutes] [Instant Delivery] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10479,1,10479,'2','',248,2,'2','1','Facebook Live Stream Views [60 Minutes] [Stable / No Drop] 🔴','Instant',2.1,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Live Stream Views [60 Minutes] [Stable \\/ No Drop] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10480,1,10480,'2','',248,3,'2','1','Facebook Live Stream Views [120 Minutes] [High Quality] 🔴','Instant',3.8,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Facebook Live Stream Views [120 Minutes] [High Quality] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10481,1,10481,'2','',249,1,'2','1','TikTok Video Views [Instant] [Speed: 100M/Day] [Cheapest] 🔥','Instant',0.0072,0,0,100,0,2147483647,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Video Views [Instant] [Speed: 100M\\/Day] [Cheapest] \\ud83d\\udd25\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10482,1,10482,'2','',249,2,'2','1','TikTok Video Views [HQ Guaranteed] [High Watch Time 90%+] ⚡','2 minutes',0.015,0,0,100,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Video Views [HQ Guaranteed] [High Watch Time 90%+] \\u26a1\"}','{\"en\":\"2 minutes\"}',1,1,0,NULL,NULL,0,0),
(10483,1,10483,'2','',249,3,'2','1','TikTok Video Views [USA Targeted IP] 🇺🇸 [Algorithm Booster]','15 minutes',0.045,0,0,500,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Video Views [USA Targeted IP] \\ud83c\\uddfa\\ud83c\\uddf8 [Algorithm Booster]\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10484,1,10484,'2','',249,4,'2','1','TikTok Video Views [Italy Targeted IP] 🇮🇹 [Real Italian Reach]','30 minutes',0.065,0,0,500,0,2000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Video Views [Italy Targeted IP] \\ud83c\\uddee\\ud83c\\uddf9 [Real Italian Reach]\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10485,1,10485,'2','',250,1,'2','1','TikTok Likes [Instant] [HQ Real Accounts] [30 Days Refill] ♻️','5 minutes',0.45,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Likes [Instant] [HQ Real Accounts] [30 Days Refill] \\u267b\\ufe0f\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10486,1,10486,'2','',250,2,'2','1','TikTok Likes [Super Fast 50K/Day] [No Drop Guarantee] ⚡','Instant',0.62,0,0,50,0,250000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Likes [Super Fast 50K\\/Day] [No Drop Guarantee] \\u26a1\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10487,1,10487,'2','',250,3,'2','1','TikTok Likes [USA Real Profiles] 🇺🇸 [Non-Drop]','30 minutes',1.15,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Likes [USA Real Profiles] \\ud83c\\uddfa\\ud83c\\uddf8 [Non-Drop]\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10488,1,10488,'2','',250,4,'2','1','TikTok Likes [Italy Active Profiles] 🇮🇹 [Targeted]','1 hour',1.45,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Likes [Italy Active Profiles] \\ud83c\\uddee\\ud83c\\uddf9 [Targeted]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10489,1,10489,'2','',251,1,'2','1','TikTok Followers [Real Look Accounts] [Speed 10K/Day] [30D Refill] ♻️','15 minutes',0.85,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Followers [Real Look Accounts] [Speed 10K\\/Day] [30D Refill] \\u267b\\ufe0f\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10490,1,10490,'2','',251,2,'2','1','TikTok Followers [Instant Start] [High Quality] [60 Days Refill] ⭐','10 minutes',1.25,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Followers [Instant Start] [High Quality] [60 Days Refill] \\u2b50\"}','{\"en\":\"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10491,1,10491,'2','',251,3,'2','1','TikTok Followers [Italy Targeted] 🇮🇹 [Real Looking Italian]','1 hour',2.8,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Followers [Italy Targeted] \\ud83c\\uddee\\ud83c\\uddf9 [Real Looking Italian]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10492,1,10492,'2','',251,4,'2','1','TikTok Followers [USA Targeted] 🇺🇸 [HQ Profiles With Bio]','45 minutes',2.4,0,0,50,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Followers [USA Targeted] \\ud83c\\uddfa\\ud83c\\uddf8 [HQ Profiles With Bio]\"}','{\"en\":\"45 minutes\"}',1,1,0,NULL,NULL,0,0),
(10493,1,10493,'2','',252,1,'2','1','TikTok Random Positive Comments [English/Global] [Instant]','10 minutes',1.8,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Random Positive Comments [English\\/Global] [Instant]\"}','{\"en\":\"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10494,1,10494,'2','',252,2,'2','1','TikTok Custom Comments [You write text - 1 line per comment]','15 minutes',2.9,0,0,5,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Custom Comments [You write text - 1 line per comment]\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10495,1,10495,'2','',252,3,'2','1','TikTok Italian Custom Comments 🇮🇹 [Personalizzati in Italiano]','30 minutes',4.2,0,0,5,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Italian Custom Comments \\ud83c\\uddee\\ud83c\\uddf9 [Personalizzati in Italiano]\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10496,1,10496,'2','',253,1,'2','1','TikTok Live Stream Viewers [30 Minutes Duration] [Instant] 🔴','Instant',1.4,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Live Stream Viewers [30 Minutes Duration] [Instant] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10497,1,10497,'2','',253,2,'2','1','TikTok Live Stream Viewers [60 Minutes Duration] [Stable] 🔴','Instant',2.6,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Live Stream Viewers [60 Minutes Duration] [Stable] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10498,1,10498,'2','',253,3,'2','1','TikTok Live Stream Viewers [120 Minutes Duration] [HQ Viewers] 🔴','Instant',4.8,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Live Stream Viewers [120 Minutes Duration] [HQ Viewers] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10499,1,10499,'2','',253,4,'2','1','TikTok Live Stream Likes + Shares Combo 💥','5 minutes',0.95,0,0,100,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Live Stream Likes + Shares Combo \\ud83d\\udca5\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10500,1,10500,'2','',254,1,'2','1','TikTok Shares [Boost FYP Algorithm] [Instant Speed] 🚀','Instant',0.08,0,0,100,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Shares [Boost FYP Algorithm] [Instant Speed] \\ud83d\\ude80\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10501,1,10501,'2','',254,2,'2','1','TikTok Saves / Favorites [Real Bookmarks] [Viral Push] 📌','Instant',0.095,0,0,100,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Saves \\/ Favorites [Real Bookmarks] [Viral Push] \\ud83d\\udccc\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10502,1,10502,'2','',254,3,'2','1','TikTok Video Downloads [Algorithm Ranking Metric]','5 minutes',0.12,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok Video Downloads [Algorithm Ranking Metric]\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10503,1,10503,'2','',254,4,'2','1','TikTok PK Battle Points [Instant Delivery]','Instant',3.5,0,0,100,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"TikTok PK Battle Points [Instant Delivery]\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10504,1,10504,'2','',255,1,'2','1','YouTube Views [Lifetime Refill] [Speed: 100K/D] [Monetizable] ♻️','1 hour',1.25,0,0,500,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Views [Lifetime Refill] [Speed: 100K\\/D] [Monetizable] \\u267b\\ufe0f\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10505,1,10505,'2','',255,2,'2','1','YouTube Views [High Retention 5-10 Min] [Google Ads Method] 🎯','2 hours',1.85,0,0,500,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Views [High Retention 5-10 Min] [Google Ads Method] \\ud83c\\udfaf\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10506,1,10506,'2','',255,3,'2','1','YouTube Views [Instant Start] [Real Suggested Video Traffic] ⚡','30 minutes',1.4,0,0,500,0,20000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Views [Instant Start] [Real Suggested Video Traffic] \\u26a1\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10507,1,10507,'2','',256,1,'2','1','YouTube Views [USA Targeted] 🇺🇸 [Monetizable Adsense Safe]','2 hours',2.8,0,0,500,0,2000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Views [USA Targeted] \\ud83c\\uddfa\\ud83c\\uddf8 [Monetizable Adsense Safe]\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10508,1,10508,'2','',256,2,'2','1','YouTube Views [Italy Targeted] 🇮🇹 [100% Italian IP Views]','3 hours',3.4,0,0,500,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Views [Italy Targeted] \\ud83c\\uddee\\ud83c\\uddf9 [100% Italian IP Views]\"}','{\"en\":\"3 hours\"}',1,1,0,NULL,NULL,0,0),
(10509,1,10509,'2','',256,3,'2','1','YouTube Views [UK / Germany / France] 🇪🇺 [Targeted Geo]','2 hours',2.95,0,0,500,0,2000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Views [UK \\/ Germany \\/ France] \\ud83c\\uddea\\ud83c\\uddfa [Targeted Geo]\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10510,1,10510,'2','',257,1,'2','1','YouTube Subscribers [Speed: 500-1K/Day] [30 Days Refill] ♻️','2 hours',8.5,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Subscribers [Speed: 500-1K\\/Day] [30 Days Refill] \\u267b\\ufe0f\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10511,1,10511,'2','',257,2,'2','1','YouTube Subscribers [Non-Drop] [Lifetime Guarantee] [HQ] ⭐','1 hour',12,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Subscribers [Non-Drop] [Lifetime Guarantee] [HQ] \\u2b50\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10512,1,10512,'2','',257,3,'2','1','YouTube Subscribers [Super Cheap Server] [Slow Speed]','6 hours',5.8,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Subscribers [Super Cheap Server] [Slow Speed]\"}','{\"en\":\"6 hours\"}',1,1,0,NULL,NULL,0,0),
(10513,1,10513,'2','',258,1,'2','1','YouTube Likes [Instant Start] [Speed: 20K/Day] [No Drop] ⚡','15 minutes',0.45,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Likes [Instant Start] [Speed: 20K\\/Day] [No Drop] \\u26a1\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10514,1,10514,'2','',258,2,'2','1','YouTube Custom Comments [English / Any Language] 💬','30 minutes',4.5,0,0,5,0,2000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Custom Comments [English \\/ Any Language] \\ud83d\\udcac\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10515,1,10515,'2','',258,3,'2','1','YouTube Italian Custom Comments 🇮🇹 [Testo a scelta]','1 hour',6.5,0,0,5,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Italian Custom Comments \\ud83c\\uddee\\ud83c\\uddf9 [Testo a scelta]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10516,1,10516,'2','',258,4,'2','1','YouTube Comment Upvotes / Likes [Thumbs Up]','15 minutes',1.8,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Comment Upvotes \\/ Likes [Thumbs Up]\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10517,1,10517,'2','',259,1,'2','1','YouTube Watch Hours [1000 Hours Package] [Video Length 60+ Min] ⏱️','12 hours',14.5,0,0,1000,0,4000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Watch Hours [1000 Hours Package] [Video Length 60+ Min] \\u23f1\\ufe0f\"}','{\"en\":\"12 hours\"}',1,1,0,NULL,NULL,0,0),
(10518,1,10518,'2','',259,2,'2','1','YouTube Watch Hours [4000 Hours Full Monetization Pack] [Guaranteed] 🏆','24 hours',48,0,0,4000,0,4000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Watch Hours [4000 Hours Full Monetization Pack] [Guaranteed] \\ud83c\\udfc6\"}','{\"en\":\"24 hours\"}',1,1,0,NULL,NULL,0,0),
(10519,1,10519,'2','',260,1,'2','1','YouTube Shorts Views [Instant] [Speed 1M/Day] [Viral Boost] ⚡','Instant',0.28,0,0,500,0,50000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Shorts Views [Instant] [Speed 1M\\/Day] [Viral Boost] \\u26a1\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10520,1,10520,'2','',260,2,'2','1','YouTube Shorts Likes [High Retention Real Accounts]','15 minutes',0.55,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Shorts Likes [High Retention Real Accounts]\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10521,1,10521,'2','',261,1,'2','1','YouTube Live Stream Views [60 Min Duration] [Instant Concurrent] 🔴','Instant',3.2,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Live Stream Views [60 Min Duration] [Instant Concurrent] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10522,1,10522,'2','',261,2,'2','1','YouTube Live Stream Views [120 Min Duration] [Concurrent Viewers] 🔴','Instant',5.8,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"YouTube Live Stream Views [120 Min Duration] [Concurrent Viewers] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10523,1,10523,'2','',262,1,'2','1','X (Twitter) Followers [Speed 5K/D] [Real Look Accounts] [30D Refill] ♻️','30 minutes',2.2,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Followers [Speed 5K\\/D] [Real Look Accounts] [30D Refill] \\u267b\\ufe0f\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10524,1,10524,'2','',262,2,'2','1','X (Twitter) Followers [Non-Drop Premium] [NFT/Crypto Niche] ⭐','1 hour',3.8,0,0,50,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Followers [Non-Drop Premium] [NFT\\/Crypto Niche] \\u2b50\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10525,1,10525,'2','',262,3,'2','1','X (Twitter) Followers [USA Profiles With Tweets & Bio] 🇺🇸','2 hours',4.9,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Followers [USA Profiles With Tweets & Bio] \\ud83c\\uddfa\\ud83c\\uddf8\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10526,1,10526,'2','',263,1,'2','1','X (Twitter) Likes [Instant] [Speed 20K/D] [Low Drop] ⚡','5 minutes',0.65,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Likes [Instant] [Speed 20K\\/D] [Low Drop] \\u26a1\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10527,1,10527,'2','',263,2,'2','1','X (Twitter) Likes [HQ Active Accounts] [30 Days Refill] ♻️','15 minutes',0.95,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Likes [HQ Active Accounts] [30 Days Refill] \\u267b\\ufe0f\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10528,1,10528,'2','',263,3,'2','1','X (Twitter) Likes [Crypto / NFT Verified-Looking Profiles]','30 minutes',1.45,0,0,20,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Likes [Crypto \\/ NFT Verified-Looking Profiles]\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10529,1,10529,'2','',264,1,'2','1','X (Twitter) Retweets [Instant Start] [Speed 10K/Day] 🔄','5 minutes',0.75,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Retweets [Instant Start] [Speed 10K\\/Day] \\ud83d\\udd04\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10530,1,10530,'2','',264,2,'2','1','X (Twitter) Quote Retweets [Custom Comments Included] 💬','30 minutes',3.8,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Quote Retweets [Custom Comments Included] \\ud83d\\udcac\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10531,1,10531,'2','',265,1,'2','1','X (Twitter) Video Views [Instant] [Speed 10M/Day] 👁️','Instant',0.045,0,0,500,0,100000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Video Views [Instant] [Speed 10M\\/Day] \\ud83d\\udc41\\ufe0f\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10532,1,10532,'2','',265,2,'2','1','X (Twitter) Impressions / Reach [Algorithm Ranking Booster] 📈','Instant',0.035,0,0,1000,0,50000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Impressions \\/ Reach [Algorithm Ranking Booster] \\ud83d\\udcc8\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10533,1,10533,'2','',265,3,'2','1','X (Twitter) Poll Votes [Choose Option 1/2/3/4] 🗳️','10 minutes',1.2,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"X (Twitter) Poll Votes [Choose Option 1\\/2\\/3\\/4] \\ud83d\\uddf3\\ufe0f\"}','{\"en\":\"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10534,1,10534,'2','',266,1,'2','1','Telegram Channel / Group Members [Instant] [30 Days Refill] ♻️','5 minutes',0.45,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Channel \\/ Group Members [Instant] [30 Days Refill] \\u267b\\ufe0f\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10535,1,10535,'2','',266,2,'2','1','Telegram Members [Zero Drop] [Lifetime Guaranteed] [HQ] ⭐','15 minutes',0.85,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Members [Zero Drop] [Lifetime Guaranteed] [HQ] \\u2b50\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10536,1,10536,'2','',266,3,'2','1','Telegram Members [Italian Real Names] 🇮🇹 [Channel & Group]','1 hour',2.4,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Members [Italian Real Names] \\ud83c\\uddee\\ud83c\\uddf9 [Channel & Group]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10537,1,10537,'2','',266,4,'2','1','Telegram Members [USA / UK Real Profiles] 🇺🇸 🇬🇧','45 minutes',1.95,0,0,50,0,30000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Members [USA \\/ UK Real Profiles] \\ud83c\\uddfa\\ud83c\\uddf8 \\ud83c\\uddec\\ud83c\\udde7\"}','{\"en\":\"45 minutes\"}',1,1,0,NULL,NULL,0,0),
(10538,1,10538,'2','',267,1,'2','1','Telegram Post Views [Instant] [Speed 500K/Day] [Cheapest] 👁️','Instant',0.008,0,0,50,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Post Views [Instant] [Speed 500K\\/Day] [Cheapest] \\ud83d\\udc41\\ufe0f\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10539,1,10539,'2','',267,2,'2','1','Telegram Post Views [Last 5 Posts Auto-Views Combo] ⚡','Instant',0.035,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Post Views [Last 5 Posts Auto-Views Combo] \\u26a1\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10540,1,10540,'2','',267,3,'2','1','Telegram Post Views [Last 10 Posts Auto-Views Combo] ⚡','Instant',0.065,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Post Views [Last 10 Posts Auto-Views Combo] \\u26a1\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10541,1,10541,'2','',268,1,'2','1','Telegram Reactions [Positive Combo: 👍 ❤️ 🔥 🎉] [Instant]','Instant',0.095,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Reactions [Positive Combo: \\ud83d\\udc4d \\u2764\\ufe0f \\ud83d\\udd25 \\ud83c\\udf89] [Instant]\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10542,1,10542,'2','',268,2,'2','1','Telegram Custom Reaction [Thumbs Up 👍 Only]','Instant',0.12,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Custom Reaction [Thumbs Up \\ud83d\\udc4d Only]\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10543,1,10543,'2','',268,3,'2','1','Telegram Custom Reaction [Heart ❤️ Only]','Instant',0.12,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Custom Reaction [Heart \\u2764\\ufe0f Only]\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10544,1,10544,'2','',268,4,'2','1','Telegram Custom Reaction [Fire 🔥 Only]','Instant',0.12,0,0,20,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Custom Reaction [Fire \\ud83d\\udd25 Only]\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10545,1,10545,'2','',269,1,'2','1','Telegram Channel Boosts [Level 1 to 10] [Instant Active]','15 minutes',4.5,0,0,1,0,100,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Channel Boosts [Level 1 to 10] [Instant Active]\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10546,1,10546,'2','',269,2,'2','1','Telegram Premium Account Members [Star Badge Accounts] ⭐','30 minutes',3.2,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Telegram Premium Account Members [Star Badge Accounts] \\u2b50\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10547,1,10547,'2','',270,1,'2','1','Spotify Track Plays [Global Mix] [Royalty Eligible] [100% Safe] 🎵','30 minutes',0.294,0,0,500,0,20000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Track Plays [Global Mix] [Royalty Eligible] [100% Safe] \\ud83c\\udfb5\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10548,1,10548,'2','',270,2,'2','1','Spotify Track Plays [High Retention 90-180 Secs] [Safe Algorithm]','1 hour',0.45,0,0,500,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Track Plays [High Retention 90-180 Secs] [Safe Algorithm]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10549,1,10549,'2','',270,3,'2','1','Spotify Playlist Plays [Plays Spread Across All Tracks]','1 hour',0.38,0,0,1000,0,50000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Playlist Plays [Plays Spread Across All Tracks]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10550,1,10550,'2','',271,1,'2','1','Spotify Plays [Italy Targeted] 🇮🇹 [Italian Charts Ranking]','2 hours',0.85,0,0,500,0,2000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Plays [Italy Targeted] \\ud83c\\uddee\\ud83c\\uddf9 [Italian Charts Ranking]\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10551,1,10551,'2','',271,2,'2','1','Spotify Plays [USA Targeted] 🇺🇸 [Billboard Eligible]','1 hour',0.65,0,0,500,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Plays [USA Targeted] \\ud83c\\uddfa\\ud83c\\uddf8 [Billboard Eligible]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10552,1,10552,'2','',271,3,'2','1','Spotify Plays [UK Targeted] 🇬🇧 [Official Charts Safe]','1 hour',0.75,0,0,500,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Plays [UK Targeted] \\ud83c\\uddec\\ud83c\\udde7 [Official Charts Safe]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10553,1,10553,'2','',271,4,'2','1','Spotify Plays [Germany Targeted] 🇩🇪 [German Stream Push]','1 hour',0.7,0,0,500,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Plays [Germany Targeted] \\ud83c\\udde9\\ud83c\\uddea [German Stream Push]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10554,1,10554,'2','',272,1,'2','1','Spotify Artist Followers [Real Accounts] [Speed 5K/D] [30D Refill] ♻️','1 hour',0.65,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Artist Followers [Real Accounts] [Speed 5K\\/D] [30D Refill] \\u267b\\ufe0f\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10555,1,10555,'2','',272,2,'2','1','Spotify Playlist Followers [High Retention Curators] 🎧','1 hour',0.58,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Playlist Followers [High Retention Curators] \\ud83c\\udfa7\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10556,1,10556,'2','',272,3,'2','1','Spotify Monthly Listeners [Global Active Listeners] 👥','2 hours',0.95,0,0,500,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Monthly Listeners [Global Active Listeners] \\ud83d\\udc65\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10557,1,10557,'2','',272,4,'2','1','Spotify Track Saves / Presaves [Saves Algorithm Trigger] 💾','30 minutes',0.48,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Spotify Track Saves \\/ Presaves [Saves Algorithm Trigger] \\ud83d\\udcbe\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10558,1,10558,'2','',273,1,'2','1','Discord Server Members [Offline] [Instant] [Never Drop] 👥','10 minutes',0.85,0,0,50,0,50000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Members [Offline] [Instant] [Never Drop] \\ud83d\\udc65\"}','{\"en\":\"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10559,1,10559,'2','',273,2,'2','1','Discord Server Members [Online with Realistic Activities] 🟢','20 minutes',1.65,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Members [Online with Realistic Activities] \\ud83d\\udfe2\"}','{\"en\":\"20 minutes\"}',1,1,0,NULL,NULL,0,0),
(10560,1,10560,'2','',273,3,'2','1','Discord Server Members [Real Looking + Avatars + Bio] ⭐','30 minutes',1.95,0,0,50,0,15000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Members [Real Looking + Avatars + Bio] \\u2b50\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10561,1,10561,'2','',274,1,'2','1','Discord Server Boost [Level 1 - 2 Boosts] [1 Month Duration] 🚀','Instant',3.2,0,0,2,0,2,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Boost [Level 1 - 2 Boosts] [1 Month Duration] \\ud83d\\ude80\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10562,1,10562,'2','',274,2,'2','1','Discord Server Boost [Level 2 - 7 Boosts] [1 Month Duration] 🚀','Instant',9.8,0,0,7,0,7,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Boost [Level 2 - 7 Boosts] [1 Month Duration] \\ud83d\\ude80\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10563,1,10563,'2','',274,3,'2','1','Discord Server Boost [Level 3 - 14 Boosts] [1 Month Duration] 🚀','Instant',18.5,0,0,14,0,14,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Boost [Level 3 - 14 Boosts] [1 Month Duration] \\ud83d\\ude80\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10564,1,10564,'2','',274,4,'2','1','Discord Server Boost [Level 3 - 14 Boosts] [3 Months Duration] 🚀','Instant',48,0,0,14,0,14,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Discord Server Boost [Level 3 - 14 Boosts] [3 Months Duration] \\ud83d\\ude80\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10565,1,10565,'2','',275,1,'2','1','LinkedIn Personal Connections [Real Profiles] [Speed 500/D] 🤝','2 hours',8.5,0,0,50,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"LinkedIn Personal Connections [Real Profiles] [Speed 500\\/D] \\ud83e\\udd1d\"}','{\"en\":\"2 hours\"}',1,1,0,NULL,NULL,0,0),
(10566,1,10566,'2','',275,2,'2','1','LinkedIn Company Page Followers [HQ Global Business Accounts] 🏢','1 hour',6.8,0,0,50,0,20000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"LinkedIn Company Page Followers [HQ Global Business Accounts] \\ud83c\\udfe2\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10567,1,10567,'2','',275,3,'2','1','LinkedIn Company Followers [USA / Europe Professionals] 🇺🇸 🇪🇺','3 hours',12,0,0,50,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"LinkedIn Company Followers [USA \\/ Europe Professionals] \\ud83c\\uddfa\\ud83c\\uddf8 \\ud83c\\uddea\\ud83c\\uddfa\"}','{\"en\":\"3 hours\"}',1,1,0,NULL,NULL,0,0),
(10568,1,10568,'2','',276,1,'2','1','LinkedIn Post Likes & Reactions [Mixed: Like, Celebrate, Love] 👍','30 minutes',3.2,0,0,20,0,10000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"LinkedIn Post Likes & Reactions [Mixed: Like, Celebrate, Love] \\ud83d\\udc4d\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10569,1,10569,'2','',276,2,'2','1','LinkedIn Custom Comments [Professional Corporate Tone] 💬','1 hour',14,0,0,5,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"LinkedIn Custom Comments [Professional Corporate Tone] \\ud83d\\udcac\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10570,1,10570,'2','',276,3,'2','1','LinkedIn Post Shares / Reposts [Expand Corporate Reach] 🔄','45 minutes',4.5,0,0,10,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"LinkedIn Post Shares \\/ Reposts [Expand Corporate Reach] \\ud83d\\udd04\"}','{\"en\":\"45 minutes\"}',1,1,0,NULL,NULL,0,0),
(10571,1,10571,'2','',277,1,'2','1','Google Maps Reviews [5 Stars] [Custom Italian Text] 🇮🇹 [Geo-Targeted]','24 hours',3.8,0,0,1,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Google Maps Reviews [5 Stars] [Custom Italian Text] \\ud83c\\uddee\\ud83c\\uddf9 [Geo-Targeted]\"}','{\"en\":\"24 hours\"}',1,1,0,NULL,NULL,0,0),
(10572,1,10572,'2','',277,2,'2','1','Google Maps Reviews [5 Stars] [Custom English Text] 🇺🇸 🇬🇧','24 hours',3.2,0,0,1,0,1000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Google Maps Reviews [5 Stars] [Custom English Text] \\ud83c\\uddfa\\ud83c\\uddf8 \\ud83c\\uddec\\ud83c\\udde7\"}','{\"en\":\"24 hours\"}',1,1,0,NULL,NULL,0,0),
(10573,1,10573,'2','',277,3,'2','1','Trustpilot Reviews [Verified Business Profile] [Custom Text] ⭐','24 hours',4.5,0,0,1,0,500,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Trustpilot Reviews [Verified Business Profile] [Custom Text] \\u2b50\"}','{\"en\":\"24 hours\"}',1,1,0,NULL,NULL,0,0),
(10574,1,10574,'2','',277,4,'2','1','Tripadvisor Reviews [5 Stars Quality] [Hotel & Restaurant] 🏨','24 hours',4.8,0,0,1,0,300,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Tripadvisor Reviews [5 Stars Quality] [Hotel & Restaurant] \\ud83c\\udfe8\"}','{\"en\":\"24 hours\"}',1,1,0,NULL,NULL,0,0),
(10575,1,10575,'2','',278,1,'2','1','Snapchat Profile Followers [Instant Start] [Speed 5K/Day] 👻','30 minutes',3.2,0,0,50,0,25000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Snapchat Profile Followers [Instant Start] [Speed 5K\\/Day] \\ud83d\\udc7b\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10576,1,10576,'2','',278,2,'2','1','Snapchat Story Views [Real Global Accounts] [Instant] 👁️','15 minutes',0.95,0,0,100,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Snapchat Story Views [Real Global Accounts] [Instant] \\ud83d\\udc41\\ufe0f\"}','{\"en\":\"15 minutes\"}',1,1,0,NULL,NULL,0,0),
(10577,1,10577,'2','',278,3,'2','1','Snapchat Spotlight Video Views [Speed 100K/Day] 🚀','10 minutes',0.45,0,0,500,0,500000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Snapchat Spotlight Video Views [Speed 100K\\/Day] \\ud83d\\ude80\"}','{\"en\":\"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10578,1,10578,'2','',279,1,'2','1','Twitch Channel Followers [Instant Delivery] [Speed 10K/Day] 💜','10 minutes',0.75,0,0,50,0,100000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Twitch Channel Followers [Instant Delivery] [Speed 10K\\/Day] \\ud83d\\udc9c\"}','{\"en\":\"10 minutes\"}',1,1,0,NULL,NULL,0,0),
(10579,1,10579,'2','',279,2,'2','1','Twitch Live Concurrent Viewers [1 Hour Duration] [Chatters included] 🔴','Instant',2.4,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Twitch Live Concurrent Viewers [1 Hour Duration] [Chatters included] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10580,1,10580,'2','',279,3,'2','1','Twitch Live Concurrent Viewers [2 Hours Duration] [Stable] 🔴','Instant',4.5,0,0,20,0,5000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Twitch Live Concurrent Viewers [2 Hours Duration] [Stable] \\ud83d\\udd34\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10581,1,10581,'2','',279,4,'2','1','Twitch Video Clip Views [Instant] [High Speed 50K/Day] ⚡','5 minutes',0.18,0,0,100,0,1000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Twitch Video Clip Views [Instant] [High Speed 50K\\/Day] \\u26a1\"}','{\"en\":\"5 minutes\"}',1,1,0,NULL,NULL,0,0),
(10582,1,10582,'2','',280,1,'2','1','Website Traffic [100% Organic Google Search Keywords] [Low Bounce Rate] 🌐','Instant',0.22,0,0,1000,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [100% Organic Google Search Keywords] [Low Bounce Rate] \\ud83c\\udf10\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10583,1,10583,'2','',280,2,'2','1','Website Traffic [Social Referral: Instagram / TikTok / Facebook] 📱','Instant',0.28,0,0,1000,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [Social Referral: Instagram \\/ TikTok \\/ Facebook] \\ud83d\\udcf1\"}','{\"en\":\"Instant\"}',1,1,0,NULL,NULL,0,0),
(10584,1,10584,'2','',280,3,'2','1','Website Traffic [High Duration 2-3 Minutes per Visit] [AdSense Safe] 🛡️','1 hour',0.45,0,0,1000,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [High Duration 2-3 Minutes per Visit] [AdSense Safe] \\ud83d\\udee1\\ufe0f\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10585,1,10585,'2','',281,1,'2','1','Website Traffic [Italy Targeted 🇮🇹] [Real Italian Residential IPs]','1 hour',0.65,0,0,1000,0,3000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [Italy Targeted \\ud83c\\uddee\\ud83c\\uddf9] [Real Italian Residential IPs]\"}','{\"en\":\"1 hour\"}',1,1,0,NULL,NULL,0,0),
(10586,1,10586,'2','',281,2,'2','1','Website Traffic [USA Targeted 🇺🇸] [Google Search Desktop/Mobile]','30 minutes',0.48,0,0,1000,0,10000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [USA Targeted \\ud83c\\uddfa\\ud83c\\uddf8] [Google Search Desktop\\/Mobile]\"}','{\"en\":\"30 minutes\"}',1,1,0,NULL,NULL,0,0),
(10587,1,10587,'2','',281,3,'2','1','Website Traffic [UK Targeted 🇬🇧] [Direct & Search]','45 minutes',0.52,0,0,1000,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [UK Targeted \\ud83c\\uddec\\ud83c\\udde7] [Direct & Search]\"}','{\"en\":\"45 minutes\"}',1,1,0,NULL,NULL,0,0),
(10588,1,10588,'2','',281,4,'2','1','Website Traffic [Germany Targeted 🇩🇪] [High Conversion Potential]','45 minutes',0.55,0,0,1000,0,5000000,0,'1',0,0,'1','1','2','normal','','none','1','{\"en\":\"Website Traffic [Germany Targeted \\ud83c\\udde9\\ud83c\\uddea] [High Conversion Potential]\"}','{\"en\":\"45 minutes\"}',1,1,0,NULL,NULL,0,0);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `site_logo` text DEFAULT NULL,
  `site_name` text DEFAULT NULL,
  `site_title` text NOT NULL,
  `site_description` text NOT NULL,
  `site_keywords` text NOT NULL,
  `site_currency` text NOT NULL,
  `favicon` text DEFAULT NULL,
  `site_language` varchar(225) NOT NULL DEFAULT 'tr',
  `site_theme` text NOT NULL,
  `site_timezone` int(11) NOT NULL,
  `max_ticket` int(11) NOT NULL DEFAULT 2,
  `skype_area` enum('1','2') NOT NULL DEFAULT '1',
  `name_secret` enum('1','2') NOT NULL DEFAULT '1',
  `recaptcha` enum('1','2') NOT NULL DEFAULT '1',
  `recaptcha_key` text DEFAULT NULL,
  `recaptcha_secret` text DEFAULT NULL,
  `custom_header` text DEFAULT NULL,
  `custom_footer` text DEFAULT NULL,
  `ticket_system` enum('1','2') NOT NULL DEFAULT '2',
  `register_page` enum('1','2') NOT NULL DEFAULT '2',
  `terms_checkbox` int(11) NOT NULL DEFAULT 1,
  `service_speed` enum('1','2') NOT NULL DEFAULT '2',
  `service_list` enum('1','2') NOT NULL DEFAULT '2',
  `dolar_charge` double NOT NULL,
  `euro_charge` double NOT NULL,
  `smtp_user` text NOT NULL,
  `smtp_pass` text NOT NULL,
  `smtp_server` text NOT NULL,
  `smtp_port` varchar(225) NOT NULL,
  `smtp_protocol` enum('0','ssl','tls') NOT NULL,
  `alert_type` enum('1','2','3') NOT NULL,
  `alert_newmanuelservice` enum('1','2') NOT NULL,
  `alert_newticket` enum('1','2') NOT NULL,
  `alert_apibalance` enum('1','2') NOT NULL,
  `alert_newpayment` enum('1','2') NOT NULL,
  `alert_newbankpayment` enum('1','2') NOT NULL DEFAULT '1',
  `alert_serviceapialert` enum('1','2') NOT NULL,
  `alert_failorder` enum('1','2') NOT NULL,
  `admin_mail` varchar(225) NOT NULL,
  `resetpass_page` enum('1','2') NOT NULL,
  `resetpass_email` enum('1','2') NOT NULL,
  `site_maintenance` enum('1','2') NOT NULL DEFAULT '2',
  `site_frozen` int(11) NOT NULL DEFAULT 1,
  `sms_provider` varchar(225) NOT NULL,
  `sms_title` varchar(225) NOT NULL,
  `sms_user` varchar(225) NOT NULL,
  `sms_pass` varchar(225) NOT NULL,
  `admin_telephone` varchar(225) NOT NULL,
  `resetpass_sms` enum('1','2') NOT NULL,
  `panel_selling` int(11) NOT NULL,
  `panel_price` int(11) NOT NULL,
  `free_balance` int(11) NOT NULL,
  `free_amount` int(11) NOT NULL,
  `referral` enum('1','2') NOT NULL DEFAULT '1',
  `ref_bonus` int(11) NOT NULL,
  `ref_max` int(11) NOT NULL,
  `ref_type` enum('0','1') NOT NULL DEFAULT '0',
  `cache` int(11) NOT NULL,
  `cache_time` int(11) NOT NULL,
  `guard_system_status` int(11) NOT NULL,
  `guard_services_status` int(11) NOT NULL,
  `guard_services_type` int(11) NOT NULL,
  `guard_notify_status` int(11) NOT NULL,
  `guard_notify_type` int(11) NOT NULL,
  `guard_roles_status` int(11) NOT NULL,
  `guard_roles_type` int(11) NOT NULL,
  `guard_apikey_type` int(11) NOT NULL,
  `neworder_terms` int(11) NOT NULL,
  `guard_cron_system` int(11) NOT NULL DEFAULT 1,
  `secret_key` varchar(225) NOT NULL,
  `avarage` int(11) NOT NULL,
  `sms_verify` int(11) NOT NULL DEFAULT 1,
  `mail_verify` int(11) NOT NULL DEFAULT 1,
  `ser_sync` int(11) NOT NULL,
  `auto_refill` varchar(225) DEFAULT NULL,
  `fundstransfer_fees` varchar(10) NOT NULL,
  `panner_confirmation` enum('1','2') NOT NULL DEFAULT '1' COMMENT '1 -> ON, 2 -> NO',
  `banner_text_ar` text DEFAULT NULL,
  `banner_text_en` text DEFAULT NULL,
  `banner_url` text DEFAULT NULL,
  `notifacon_popup` enum('1','2') NOT NULL DEFAULT '1',
  `notifications_message` varchar(225) NOT NULL,
  `notifications_url` varchar(225) NOT NULL,
  `notifications_url_text` varchar(225) NOT NULL,
  `enable_transfer_funds` int(11) NOT NULL DEFAULT 1,
  `music_url` text DEFAULT NULL,
  `demo_mode` int(11) NOT NULL DEFAULT 0,
  `oldadminname` varchar(255) DEFAULT 'admin',
  `pc_1` varchar(50) DEFAULT '#5b53ff',
  `pc_2` varchar(50) DEFAULT '#443df6',
  `ph` varchar(50) DEFAULT '#ffffff',
  `pd` varchar(50) DEFAULT '#f5f5f5',
  `sc_1` varchar(50) DEFAULT '#2b2b2b',
  `sc_2` varchar(50) DEFAULT '#1e1e1e',
  `sh` varchar(50) DEFAULT '#ffffff',
  `sd` varchar(50) DEFAULT '#333333',
  `admin_font` varchar(100) DEFAULT 'Inter',
  `admin_font_type` varchar(100) DEFAULT 'sans-serif',
  `admin_font_import` text DEFAULT NULL,
  `user_font` varchar(100) DEFAULT 'Nunito',
  `user_font_type` varchar(100) DEFAULT 'sans-serif',
  `user_font_import` text DEFAULT NULL,
  `adminbottoken` varchar(255) DEFAULT '',
  `adminbotusername` varchar(255) DEFAULT '',
  `telegramusertoken` varchar(255) DEFAULT '',
  `userbotusername` varchar(255) DEFAULT '',
  `chat_id` varchar(255) DEFAULT '',
  `snow_colour` varchar(50) DEFAULT '#ffffff',
  `snow_effect` tinyint(1) DEFAULT 0,
  `popup` text DEFAULT NULL,
  `site_base_currency` varchar(10) DEFAULT 'USD',
  `site_currency_converter` int(11) DEFAULT 1,
  `site_update_rates_automatically` int(11) DEFAULT 1,
  `last_updated_currency_rates` varchar(50) DEFAULT '',
  `inr_symbol` varchar(10) DEFAULT 'â‚¹',
  `inr_value` double DEFAULT 80,
  `childpanel_selling` int(11) DEFAULT 1,
  `childpanel_price` double DEFAULT 10,
  `ns1` varchar(255) DEFAULT 'ns1.example.com',
  `ns2` varchar(255) DEFAULT 'ns2.example.com',
  `neworder_type` int(11) DEFAULT 1,
  `googleclientid` text DEFAULT NULL,
  `googleclientsecret` text DEFAULT NULL,
  `google_login` text DEFAULT NULL,
  `fake_order_service_enabled` int(11) DEFAULT 0,
  `fake_order_min` int(11) DEFAULT 1,
  `fake_order_max` int(11) DEFAULT 100,
  `panel_orders_pattern` text DEFAULT '{"panel_orders_prefix":"","panel_orders_suffix":""}',
  `panel_orders` int(11) DEFAULT 0,
  `referral_status` int(11) DEFAULT 1,
  `promotion` int(11) DEFAULT 1,
  `freebalance` int(11) DEFAULT 0,
  `freeamount` double DEFAULT 0,
  `referral_commision` double DEFAULT 0,
  `referral_payout` double DEFAULT 0,
  `fav_services` text DEFAULT NULL,
  `services_average_time` int(11) DEFAULT 1,
  `admin_ip_protect` int(11) DEFAULT 1,
  `rank_display` int(11) DEFAULT 1,
  `homepage` varchar(50) DEFAULT 'default',
  `site_seo` text DEFAULT NULL,
  `site_favicon` text DEFAULT NULL,
  `whatsapp_status` int(11) DEFAULT 0,
  `whatsapp_number` varchar(50) DEFAULT '',
  `whatsapp_position` varchar(50) DEFAULT 'right',
  `whatsapp_welcome` text DEFAULT NULL,
  `telegram_status` int(11) DEFAULT 0,
  `telegram_username` varchar(100) DEFAULT '',
  `telegram_position` varchar(50) DEFAULT 'left',
  `auto_avg_time` int(11) DEFAULT 0,
  `auto_order_resend` int(11) DEFAULT 0,
  `resend_max` int(11) DEFAULT 3,
  `email_confirmation` int(11) DEFAULT 0,
  `tickets_per_user` int(11) DEFAULT 5,
  `order_completion_time` int(11) DEFAULT 0,
  `order_completion_visibility` int(11) DEFAULT 0,
  `otp_login` int(11) DEFAULT 0,
  `loss_protection` int(11) DEFAULT 0,
  `name_fields` int(11) DEFAULT 0,
  `skype_fields` int(11) DEFAULT 0,
  `alert_apimail` int(11) DEFAULT 0,
  `alert_newmessage` int(11) DEFAULT 0,
  `alert_orderfail` int(11) DEFAULT 0,
  `alert_welcomemail` int(11) DEFAULT 0,
  `auto_fail_to_cancel_delay_minutes` int(11) DEFAULT 0,
  `auto_fail_to_cancel_enabled` int(11) DEFAULT 0,
  `auto_fail_to_inprogress_delay_minutes` int(11) DEFAULT 0,
  `auto_fail_to_inprogress_enabled` int(11) DEFAULT 0,
  `permissions` text DEFAULT NULL,
  `site_theme_alt` varchar(50) DEFAULT 'pink',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES
(1,'','DeepSMM','DeepSMM · Pannello SMM Ufficiale','SMMSpot Â - \nGrow Your Business','SMMSpotÂ - Top SMM Panel Script','12','','EN','Eternity',9000,1,'1','2','1','','','','','2','2',2,'1','2',1,1,'','','','587','tls','2','2','2','2','2','2','2','2','','2','2','2',2,'netgsm','','','','','1',2,10,2,0,'2',10,100,'0',2,1,1,1,1,1,2,1,1,2,2,1,'',2,1,1,1,'2','3','2','Angular SMM','Angular SMM','','2','','','',1,'',986,'admin','#5b53ff','#443df6','#ffffff','#f5f5f5','#2b2b2b','#1e1e1e','#ffffff','#333333','Inter','sans-serif',NULL,'Nunito','sans-serif',NULL,'','','','','','#ffffff',0,NULL,'USD',1,1,'','â‚¹',80,2,10,'ns1.example.com','ns2.example.com',1,NULL,NULL,NULL,0,1,100,'{\"panel_orders_prefix\":\"\",\"panel_orders_suffix\":\"\"}',299,2,1,0,0,0,0,NULL,1,1,1,'default','DeepSMM',NULL,0,'','right',NULL,0,'','left',0,0,3,0,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'pink');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sync_logs`
--

DROP TABLE IF EXISTS `sync_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sync_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `message` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sync_logs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sync_logs` WRITE;
/*!40000 ALTER TABLE `sync_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `sync_logs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `task_id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `task_type` varchar(225) DEFAULT NULL,
  `task_status` varchar(225) DEFAULT 'pending',
  `task_date` datetime DEFAULT NULL,
  `refill_orderid` varchar(225) DEFAULT NULL,
  PRIMARY KEY (`task_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `themes`
--

DROP TABLE IF EXISTS `themes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `themes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `theme_name` text NOT NULL,
  `theme_dirname` text NOT NULL,
  `theme_extras` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `themes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `themes` WRITE;
/*!40000 ALTER TABLE `themes` DISABLE KEYS */;
INSERT INTO `themes` VALUES
(1,'Eternity','Eternity','{\"stylesheets\":[\"public/Eternity/bootstrap.css\",\"public/Eternity/pink.css\"],\"scripts\":[\"public/Eternity/js/bundle.js\",\"public/Eternity/js/main.js\"]}'),
(2,'Simplify','Simplify','{\"stylesheets\":[\"public/Simplify/bootstrap.css\",\"public/Simplify/Grapes.css\"],\"scripts\":[\"public/Simplify/js/ajax.js\"]}');
/*!40000 ALTER TABLE `themes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ticket_reply`
--

DROP TABLE IF EXISTS `ticket_reply`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_reply` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ticket_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL DEFAULT 0,
  `support_team` varchar(225) NOT NULL DEFAULT '',
  `time` datetime NOT NULL,
  `support` enum('1','2') NOT NULL DEFAULT '1',
  `message` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_reply`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ticket_reply` WRITE;
/*!40000 ALTER TABLE `ticket_reply` DISABLE KEYS */;
INSERT INTO `ticket_reply` VALUES
(118,62,0,'','2022-10-31 18:53:08','1','test account speed'),
(119,64,20,'','2026-11-13 19:22:01','1','Questo è un messaggio di test per verificare che il ticket si apra senza errori.'),
(120,65,20,'','2026-11-13 19:46:21','1','awdwad');
/*!40000 ALTER TABLE `ticket_reply` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `ticket_subjects`
--

DROP TABLE IF EXISTS `ticket_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_subjects` (
  `subject_id` int(11) NOT NULL AUTO_INCREMENT,
  `subject` varchar(225) NOT NULL,
  `content` text DEFAULT NULL,
  `auto_reply` enum('0','1') NOT NULL DEFAULT '0',
  PRIMARY KEY (`subject_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=COMPACT;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_subjects`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `ticket_subjects` WRITE;
/*!40000 ALTER TABLE `ticket_subjects` DISABLE KEYS */;
INSERT INTO `ticket_subjects` VALUES
(11,'order','test','1');
/*!40000 ALTER TABLE `ticket_subjects` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `ticket_id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `subject` varchar(225) NOT NULL,
  `time` datetime NOT NULL,
  `lastupdate_time` datetime NOT NULL,
  `client_new` enum('1','2') NOT NULL DEFAULT '2',
  `status` enum('pending','answered','closed') NOT NULL DEFAULT 'pending',
  `support_new` enum('1','2') NOT NULL DEFAULT '1',
  `canmessage` enum('1','2') NOT NULL DEFAULT '2',
  PRIMARY KEY (`ticket_id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES
(64,20,'Test ticket assistenza 620','2026-11-13 19:22:01','2026-11-13 19:22:01','2','pending','1','2'),
(65,20,'awd','2026-11-13 19:46:21','2026-11-13 19:46:21','1','pending','1','1');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `units_per_page`
--

DROP TABLE IF EXISTS `units_per_page`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `units_per_page` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `page` varchar(100) NOT NULL,
  `unit` int(11) NOT NULL DEFAULT 25,
  PRIMARY KEY (`id`),
  UNIQUE KEY `page_unique` (`page`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `units_per_page`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `units_per_page` WRITE;
/*!40000 ALTER TABLE `units_per_page` DISABLE KEYS */;
INSERT INTO `units_per_page` VALUES
(1,'clients',25),
(2,'orders',25),
(3,'payments',25),
(4,'services',25);
/*!40000 ALTER TABLE `units_per_page` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `updates`
--

DROP TABLE IF EXISTS `updates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `updates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `service_id` int(11) DEFAULT 0,
  `description` text DEFAULT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `updates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `updates` WRITE;
/*!40000 ALTER TABLE `updates` DISABLE KEYS */;
/*!40000 ALTER TABLE `updates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `verify_log`
--

DROP TABLE IF EXISTS `verify_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `verify_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `token` varchar(225) NOT NULL,
  `type` int(11) NOT NULL,
  `verify` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verify_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `verify_log` WRITE;
/*!40000 ALTER TABLE `verify_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `verify_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-13 20:26:11
