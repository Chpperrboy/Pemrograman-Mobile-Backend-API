-- MySQL dump 10.13  Distrib 8.4.0, for macos13.2 (x86_64)
--
-- Host: localhost    Database: db_asset_management
-- ------------------------------------------------------
-- Server version	9.3.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `asset_activity_log`
--

DROP TABLE IF EXISTS `asset_activity_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asset_activity_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `asset_id` bigint NOT NULL,
  `location_id` int NOT NULL,
  `condition` enum('Baik','Cukup','Rusak','Usang') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Baik',
  `photo` longtext COLLATE utf8mb4_general_ci,
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_asset_activity_log_1_idx` (`asset_id`),
  KEY `fk_asset_activity_log_2_idx` (`location_id`),
  KEY `fk_asset_activity_log_3_idx` (`created_by`),
  KEY `fk_asset_activity_log_4_idx` (`updated_by`),
  KEY `fk_asset_activity_log_5_idx` (`deleted_by`),
  CONSTRAINT `fk_asset_activity_log_1` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`id`),
  CONSTRAINT `fk_asset_activity_log_2` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`),
  CONSTRAINT `fk_asset_activity_log_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_asset_activity_log_4` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_asset_activity_log_5` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asset_activity_log`
--

LOCK TABLES `asset_activity_log` WRITE;
/*!40000 ALTER TABLE `asset_activity_log` DISABLE KEYS */;
INSERT INTO `asset_activity_log` VALUES (1,3,1,'Rusak','asset_move_2025.jpg',1,'2025-10-22 16:15:50',NULL,'2025-10-22 16:27:44',NULL,NULL),(2,3,1,'','asset_move_2025.jpg',1,'2025-10-22 16:18:22',NULL,NULL,NULL,NULL),(3,3,1,'','asset_move_2025.jpg',1,'2025-10-22 16:24:25',NULL,NULL,NULL,NULL),(4,3,1,'','asset_move_2025.jpg',1,'2025-10-22 16:26:06',NULL,NULL,NULL,NULL),(5,3,1,'Baik','asset_move_2025.jpg',1,'2025-10-22 16:26:59',NULL,NULL,NULL,NULL),(6,21,1,'Baik',NULL,1,'2025-12-15 04:41:08',NULL,NULL,NULL,NULL),(7,17,1,'Rusak',NULL,1,'2025-12-15 04:44:02',NULL,NULL,NULL,NULL),(8,17,1,'Baik',NULL,1,'2025-12-15 04:44:29',NULL,NULL,NULL,NULL),(9,17,1,'Rusak',NULL,1,'2025-12-15 04:55:22',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `asset_activity_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asset_categories`
--

DROP TABLE IF EXISTS `asset_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asset_categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(15) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` enum('Y','N') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_asset_categories_1_idx` (`created_by`),
  KEY `fk_asset_categories_2_idx` (`updated_by`),
  KEY `fk_asset_categories_3_idx` (`deleted_by`),
  CONSTRAINT `fk_asset_categories_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_asset_categories_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_asset_categories_3` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asset_categories`
--

LOCK TABLES `asset_categories` WRITE;
/*!40000 ALTER TABLE `asset_categories` DISABLE KEYS */;
INSERT INTO `asset_categories` VALUES (1,'CAT-001','Samsung','Y',1,'2025-10-22 16:02:27',1,'2025-12-08 16:26:46',NULL,NULL),(2,'4','samsung ','Y',1,'2025-12-08 16:25:51',NULL,NULL,NULL,'2025-12-08 16:26:03');
/*!40000 ALTER TABLE `asset_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assets`
--

DROP TABLE IF EXISTS `assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `departement_id` int NOT NULL,
  `asset_category_id` int DEFAULT NULL,
  `code` varchar(25) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `serial_number` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `brand_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `price` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `photo` longtext COLLATE utf8mb4_general_ci,
  `current_location_id` int NOT NULL,
  `current_condition` enum('Baik','Cukup','Rusak','Usang') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Baik',
  `is_active` enum('Y','N') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_assets_1_idx` (`departement_id`),
  KEY `fk_assets_2_idx` (`asset_category_id`),
  KEY `fk_assets_3_idx` (`current_location_id`),
  KEY `fk_assets_4_idx` (`created_by`),
  KEY `fk_assets_5_idx` (`updated_by`),
  KEY `fk_assets_6_idx` (`deleted_by`),
  CONSTRAINT `fk_assets_1` FOREIGN KEY (`departement_id`) REFERENCES `departements` (`id`),
  CONSTRAINT `fk_assets_2` FOREIGN KEY (`asset_category_id`) REFERENCES `asset_categories` (`id`),
  CONSTRAINT `fk_assets_3` FOREIGN KEY (`current_location_id`) REFERENCES `locations` (`id`),
  CONSTRAINT `fk_assets_4` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_assets_5` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_assets_6` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assets`
--

LOCK TABLES `assets` WRITE;
/*!40000 ALTER TABLE `assets` DISABLE KEYS */;
INSERT INTO `assets` VALUES (3,1,1,'AST-001','Laptop Lenovo X1','SN-LNX1-2025','Lenovo','2024-05-10','18500000','laptop_lenovo.jpg',1,'Baik','Y',1,'2025-10-22 16:05:25',NULL,'2025-10-22 16:06:36',NULL,'2025-12-08 11:03:48'),(4,1,1,'AST-001','Laptop Lenovo ThinkPad X1','SN-LNX1-2025','Lenovo','2024-05-10','18500000','laptop_lenovo.jpg',1,'Baik','Y',1,'2025-10-23 07:28:07',NULL,NULL,NULL,'2025-12-08 11:03:54'),(5,1,1,'ASS-001','Laptop Lenovo VivoBook','SN-LNX1-2023','Lenovo','2024-05-10','17500000','laptop_lenovo.jpg',1,'Baik','Y',1,'2025-10-23 07:30:50',NULL,'2025-10-23 07:32:38',NULL,'2025-10-23 07:33:16'),(6,1,1,'AST-001','Laptop Lenovo ThinkPad X1','SN-LNX1-2025','Lenovo','2024-05-10','18500000','laptop_lenovo.jpg',1,'Baik','Y',1,'2025-10-23 07:40:52',NULL,NULL,NULL,'2025-12-08 11:03:59'),(7,1,1,'001','laptop','kl123','asus','2025-12-09','100000',NULL,1,'Baik','Y',1,'2025-12-08 14:36:47',1,'2025-12-08 15:03:56',NULL,'2025-12-08 15:04:33'),(8,1,1,'001','laptop','kl123','asus','2025-12-09','900000',NULL,1,'Baik','Y',1,'2025-12-08 14:40:35',NULL,NULL,NULL,'2025-12-11 09:56:28'),(9,1,1,'slo 098','oppo f9','0987','oppo','2025-12-09','1000',NULL,1,'Baik','Y',1,'2025-12-08 16:49:41',NULL,NULL,NULL,'2025-12-10 00:52:43'),(10,1,1,'1','hp','s23','samsung','2025-12-10','10000000',NULL,1,'Baik','Y',1,'2025-12-10 03:05:49',NULL,NULL,NULL,'2025-12-10 06:42:07'),(11,1,1,'003','Buku','1234','sinardunia ','2025-12-11','2500',NULL,1,'Baik','Y',1,'2025-12-10 04:56:03',NULL,NULL,NULL,'2025-12-10 06:42:14'),(12,1,1,'001','hp','a23','samsung','2025-12-11','10000000',NULL,1,'Baik','Y',1,'2025-12-10 06:27:12',NULL,NULL,NULL,'2025-12-11 11:42:21'),(13,1,1,'sgdgasgd','sdfds','sdcsdc','csdc','2025-12-11','1000000',NULL,1,'Baik','Y',1,'2025-12-10 09:32:54',NULL,NULL,NULL,'2025-12-10 09:33:04'),(14,1,1,'001','sepatu','k23','puma','2025-12-12','10000',NULL,1,'Baik','Y',1,'2025-12-11 09:49:44',NULL,NULL,NULL,'2025-12-11 11:48:42'),(15,1,1,'012341','laptop','000990','asus','2025-12-03','1',NULL,1,'Baik','Y',1,'2025-12-11 11:43:26',NULL,NULL,NULL,'2025-12-11 11:52:25'),(16,1,1,'001','Sepatu','AS012','Asics','2025-12-17','1000',NULL,1,'Baik','Y',1,'2025-12-11 11:55:26',NULL,NULL,NULL,'2025-12-12 10:04:24'),(17,1,1,'001','Laptop','Ass32','Asus','2025-12-13','9000',NULL,1,'Rusak','Y',1,'2025-12-11 11:56:16',1,'2025-12-15 04:55:22',NULL,'2025-12-15 05:23:02'),(18,1,1,'002','Sepatu','001','Puma','2025-12-11','200000',NULL,1,'Cukup','Y',1,'2025-12-12 10:10:58',1,'2025-12-15 07:27:12',NULL,NULL),(19,1,1,'002','leptop','SN00090','del','2025-12-12','7000000',NULL,1,'Baik','Y',1,'2025-12-12 11:46:12',1,'2025-12-12 11:46:32',NULL,'2025-12-14 06:48:55'),(20,1,1,'0001','leptop','SN000999','Dell','2025-12-11','50000',NULL,1,'Usang','Y',1,'2025-12-12 11:52:44',1,'2025-12-15 07:27:27',NULL,NULL),(21,1,1,'asset-001','Komputer',NULL,NULL,NULL,NULL,NULL,1,'Baik','Y',1,'2025-12-15 04:41:08',NULL,NULL,NULL,'2025-12-15 05:23:16');
/*!40000 ALTER TABLE `assets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `companies` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` enum('Y','N') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_companies_1_idx` (`created_by`),
  KEY `fk_companies_2_idx` (`updated_by`),
  KEY `fk_companies_3_idx` (`deleted_by`),
  CONSTRAINT `fk_companies_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_companies_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_companies_3` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` VALUES (1,'PT Upitra','Jl. Merdeka No. 123, Bandung','0221234567','Y',1,'2025-10-22 15:51:30',NULL,'2025-10-22 15:52:04',NULL,'2025-10-22 15:52:26'),(2,'selvia','Jl. Merdeka No. 123, Bandung','0221234567','Y',1,'2025-10-23 07:03:22',NULL,'2025-10-23 07:04:44',NULL,'2025-10-23 07:05:17'),(3,'Factory Cimahi','Jl. Industri No. 7, Cimahi','0226543210','Y',1,'2025-10-23 08:33:20',NULL,'2025-10-23 08:33:57',NULL,'2025-10-23 08:34:20'),(4,'PT Nusantara Jaya solo','Jl. Merdeka No. 123, Bandung','0221234567','Y',1,'2025-10-30 07:48:30',NULL,'2025-10-30 07:50:45',NULL,'2025-10-30 07:51:10'),(5,'PT Nusantara Jaya','Jl. Merdeka No. 123, Solo','0221234567','Y',1,'2025-10-30 07:48:49',1,'2025-12-14 07:26:59',NULL,'2025-12-15 04:40:13'),(6,'','','','Y',1,'2025-12-03 06:30:59',NULL,NULL,NULL,'2025-12-08 15:14:30'),(7,'larman yosef compant','balablabla','0876543245','Y',1,'2025-12-03 06:31:21',1,'2025-12-08 15:31:57',NULL,NULL),(8,'larman yosef compant','balablabla','08765432','Y',1,'2025-12-03 06:34:36',NULL,NULL,NULL,'2025-12-08 15:14:38'),(9,'larman yosef somunity','jl mendungan','082376796288','Y',1,'2025-12-08 15:15:12',NULL,NULL,NULL,'2025-12-08 15:15:25'),(10,'PT mencari cinta sejati','Jl khayalan. no 1','087654321','Y',1,'2025-12-15 06:14:45',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departements`
--

DROP TABLE IF EXISTS `departements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `factory_id` int NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` enum('Y','N') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_departements_1_idx` (`factory_id`),
  KEY `fk_departements_2_idx` (`created_by`),
  KEY `fk_departements_3_idx` (`updated_by`),
  KEY `fk_departements_4_idx` (`deleted_by`),
  CONSTRAINT `fk_departements_1` FOREIGN KEY (`factory_id`) REFERENCES `factories` (`id`),
  CONSTRAINT `fk_departements_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_departements_3` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_departements_4` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departements`
--

LOCK TABLES `departements` WRITE;
/*!40000 ALTER TABLE `departements` DISABLE KEYS */;
INSERT INTO `departements` VALUES (1,1,'Departemen Pasaran','Gedung A, Lantai 2','0211234567','Y',1,'2025-10-22 15:58:12',NULL,'2025-10-23 07:18:30',NULL,'2025-10-23 07:20:16'),(2,2,'Departemen Produksi','Gedung A, Lantai 2','0211234567','Y',1,'2025-10-23 07:16:32',1,'2025-12-08 15:58:28',NULL,NULL),(3,1,'Departemen Produksi','Gedung A, Lantai 2','0211234567','Y',1,'2025-10-23 07:18:35',NULL,NULL,NULL,NULL),(4,1,'Departemen Produksi','Gedung A, Lantai 2','0211234567','Y',1,'2025-10-23 07:19:06',NULL,NULL,NULL,NULL),(5,1,'Departemen Produksi','Gedung A, Lantai 2','0211234567','Y',1,'2025-10-30 08:11:37',NULL,NULL,NULL,'2025-12-08 15:51:38'),(6,1,'Percetakan','Gedung z, Lantai 1','0211234567','Y',1,'2025-10-30 08:12:30',NULL,NULL,NULL,'2025-10-30 08:13:10'),(7,3,'apaaja','ituaja','0000','Y',1,'2025-12-08 15:51:59',NULL,NULL,NULL,'2025-12-08 15:52:09');
/*!40000 ALTER TABLE `departements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factories`
--

DROP TABLE IF EXISTS `factories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `company_id` int NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` enum('Y','N') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_factories_1_idx` (`company_id`),
  KEY `fk_factories_2_idx` (`created_by`),
  KEY `fk_factories_3_idx` (`updated_by`),
  KEY `fk_factories_4_idx` (`deleted_by`),
  CONSTRAINT `fk_factories_1` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`),
  CONSTRAINT `fk_factories_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_factories_3` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_factories_4` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factories`
--

LOCK TABLES `factories` WRITE;
/*!40000 ALTER TABLE `factories` DISABLE KEYS */;
INSERT INTO `factories` VALUES (1,1,'Factory Upitra','Jl. Industri No. 7, Cimahi','0226543210','Y',1,'2025-10-22 15:54:32',NULL,'2025-10-22 15:55:10',NULL,'2025-10-23 08:06:43'),(2,1,'Factory Surakarta','Jl. Industri No. 8','0226543210','Y',1,'2025-10-23 08:02:01',NULL,'2025-10-23 08:05:56',NULL,'2025-10-23 08:06:58'),(3,1,'Factory Cimahi','Jl. Industri No. 7, Cimahi','0226543210','Y',1,'2025-10-23 08:28:14',NULL,'2025-10-23 08:30:54',NULL,'2025-10-30 08:06:04'),(4,1,'nando','mentawai','0226543210','Y',1,'2025-10-30 08:04:50',NULL,NULL,NULL,'2025-12-08 15:39:15'),(5,1,'pernando','mentawai','0226543210','Y',1,'2025-10-30 08:05:32',NULL,NULL,NULL,'2025-10-30 08:06:52'),(6,1,'larman yosef simarmata','sumatra barat','082376796288','Y',1,'2025-12-08 15:38:56',1,'2025-12-08 15:44:37',NULL,NULL);
/*!40000 ALTER TABLE `factories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `departement_id` int NOT NULL,
  `code` varchar(25) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` enum('Y','N') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_locations_1_idx` (`departement_id`),
  KEY `fk_locations_2_idx` (`created_by`),
  KEY `fk_locations_3_idx` (`updated_by`),
  KEY `fk_locations_4_idx` (`deleted_by`),
  CONSTRAINT `fk_locations_1` FOREIGN KEY (`departement_id`) REFERENCES `departements` (`id`),
  CONSTRAINT `fk_locations_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_locations_3` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_locations_4` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,2,'LOC-001','Gudang tengah','Y',1,'2025-10-22 16:00:27',1,'2025-12-08 16:10:21',NULL,NULL),(2,1,'LOC-001','Gedung timur','Y',1,'2025-10-23 07:10:42',NULL,'2025-10-23 07:12:06',NULL,'2025-10-23 07:12:33'),(3,2,'001','gudang depan','Y',1,'2025-12-08 16:05:08',NULL,NULL,NULL,NULL),(9,1,'ab12','gudang atas','Y',1,'2025-12-10 07:47:28',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `company_id` int NOT NULL,
  `factory_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_UNIQUE` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'fauzan_update','78910','fauzan_update@example.com',1,3,1,1,'2025-10-22 15:43:38',2,'2025-10-22 15:45:20',NULL,'2025-10-22 15:45:51'),(2,'larmanyosef','123456','larman@example.com',1,2,1,1,'2025-10-22 17:14:04',NULL,'2025-10-22 17:17:25',NULL,'2025-10-22 17:17:36'),(3,'selvia','123456','selvia@example.com',1,2,1,1,'2025-10-23 06:57:42',NULL,'2025-10-23 06:58:32',NULL,'2025-12-12 10:52:48'),(4,'nailong','1234','nailong@upitra.com',1,2,1,1,'2025-10-30 07:59:06',NULL,'2025-10-30 08:00:03',NULL,'2025-10-30 08:00:18'),(5,'larman','$2b$10$Y81m2UXVBAQgzdjv4Ieubeiu1dVdnT5q9nRlgvPOKne2YVrmz70fW','larman@example.com',1,2,1,1,'2025-12-12 11:17:00',NULL,NULL,NULL,NULL),(6,'kamu','$2b$10$531zDi4TmdTGJh1e4CDabuVvoq1X.pSmstR7ybB7xV36lLxXNbpYe','aku@gmail.com',1,1,1,NULL,'2025-12-15 04:07:42',NULL,NULL,NULL,NULL),(7,'kmuaja','$2b$10$LkV36EHfF2zzLbvc9qV4SOZAxSA/OUCw.PfMMyb6VwiKbwPyrYcEW','kmuaja1234@gmail.com',1,1,1,NULL,'2025-12-15 09:58:13',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-15 17:49:55
