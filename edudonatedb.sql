-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: edudonatedb
-- ------------------------------------------------------
-- Server version	8.0.37

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `aname` varchar(45) DEFAULT 'admin',
  `aemail` varchar(45) DEFAULT 'admin@gmail.com',
  `apassword` varchar(45) DEFAULT '1234'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES ('prashant','prashant@gmail.com','prashant123');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donation_logs`
--

DROP TABLE IF EXISTS `donation_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donation_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `did` int NOT NULL,
  `sid` int NOT NULL,
  `rid` int NOT NULL,
  `dname` varchar(100) NOT NULL,
  `dcontact` varchar(100) DEFAULT NULL,
  `demail` varchar(100) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `itemType` varchar(100) NOT NULL,
  `quantity` int NOT NULL,
  `donation_date` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donation_logs`
--

LOCK TABLES `donation_logs` WRITE;
/*!40000 ALTER TABLE `donation_logs` DISABLE KEYS */;
INSERT INTO `donation_logs` VALUES (1,1,1,1,'nikesh','456123','nikesh@gmail.com',500,'Notebook',50,'2025-07-17'),(2,2,1,2,'vinod','7894561220','vinod@gmail.com',500,'books',50,'2025-07-17'),(3,2,2,3,'vinod','7894561220','vinod@gmail.com',500,'books',30,'2025-07-17');
/*!40000 ALTER TABLE `donation_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donation_requests`
--

DROP TABLE IF EXISTS `donation_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donation_requests` (
  `rid` int NOT NULL AUTO_INCREMENT,
  `sid` int NOT NULL,
  `sname` varchar(100) DEFAULT NULL,
  `itemType` varchar(100) NOT NULL,
  `quantity` int NOT NULL,
  `description` text,
  `udise_code` varchar(20) DEFAULT NULL,
  `head_name` varchar(100) DEFAULT NULL,
  `head_contact` varchar(15) DEFAULT NULL,
  `bank_account_name` varchar(100) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `account_number` varchar(30) DEFAULT NULL,
  `ifsc_code` varchar(15) DEFAULT NULL,
  `request_date` date DEFAULT NULL,
  PRIMARY KEY (`rid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donation_requests`
--

LOCK TABLES `donation_requests` WRITE;
/*!40000 ALTER TABLE `donation_requests` DISABLE KEYS */;
INSERT INTO `donation_requests` VALUES (1,1,'Shanti Vidyalaya','Notebook',50,'for student','4561','Mr.lokesh','9875412410','Mr.lokesh','sbi','4789512332','7894','2025-07-17'),(2,1,'Shanti Vidyalaya','Notebook',20,'for student','4561','Mr.lokesh','9875412410','Mr.lokesh','sbi','4789512332','7894','2025-07-17'),(3,2,'Sindhutai Sapkal Orphanage','books',100,'for student','1456','Mr.Prashant','9875412410','Mr.Prashant','HDFC','78945612','78466','2025-07-17');
/*!40000 ALTER TABLE `donation_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donor`
--

DROP TABLE IF EXISTS `donor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor` (
  `did` int NOT NULL AUTO_INCREMENT,
  `dname` varchar(100) NOT NULL,
  `dcontact` varchar(100) DEFAULT NULL,
  `demail` varchar(100) DEFAULT NULL,
  `dpassword` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`did`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donor`
--

LOCK TABLES `donor` WRITE;
/*!40000 ALTER TABLE `donor` DISABLE KEYS */;
INSERT INTO `donor` VALUES (1,'nikesh','456123','nikesh@gmail.com','123'),(2,'vinod','7894561220','vinod@gmail.com','123');
/*!40000 ALTER TABLE `donor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `school`
--

DROP TABLE IF EXISTS `school`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school` (
  `sid` int NOT NULL AUTO_INCREMENT,
  `sname` varchar(100) NOT NULL,
  `sudis_code` varchar(100) NOT NULL,
  `slocation` text NOT NULL,
  `scontact` varchar(15) NOT NULL,
  `semail` varchar(100) NOT NULL,
  `spassword` varchar(100) NOT NULL,
  `s_status` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`sid`),
  UNIQUE KEY `semail` (`semail`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school`
--

LOCK TABLES `school` WRITE;
/*!40000 ALTER TABLE `school` DISABLE KEYS */;
INSERT INTO `school` VALUES (1,'Shanti Vidyalaya','4561','Nashik,Maharashtra','9876543210','shanti_school@gmail.com','123','reject'),(2,'Sindhutai Sapkal Orphanage','1456','pune','8951245610','sindhutai@gmail.com','123','approved');
/*!40000 ALTER TABLE `school` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-29 10:30:17
