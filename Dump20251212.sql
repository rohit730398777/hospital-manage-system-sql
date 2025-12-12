-- MySQL dump 10.13  Distrib 8.0.32, for Win64 (x86_64)
--
-- Host: localhost    Database: hospital_manag_project
-- ------------------------------------------------------
-- Server version	9.0.1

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
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'William','Harris','Cardiologist','555-1001','wharris@example.com'),(2,'Olivia','Rodriguez','Neurologist','555-1002','orodriguez@example.com'),(3,'Liam','Lee','Pediatrician','555-1003','llee@example.com'),(4,'Emma','Walker','Dermatologist','555-1004','ewalker@example.com'),(5,'James','Hall','Orthopedic Surgeon','555-1005','jhall@example.com'),(6,'Ava','Young','Gastroenterologist','555-1006','ayoung@example.com'),(7,'Benjamin','King','Psychiatrist','555-1007','bking@example.com'),(8,'Sophia','Wright','Endocrinologist','555-1008','swright@example.com'),(9,'Lucas','Lopez','Radiologist','555-1009','llopez@example.com'),(10,'David','Hill','Ophthalmologist','555-1010','mhill@example.com');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospital_rooms`
--

DROP TABLE IF EXISTS `hospital_rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospital_rooms` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `room_number` varchar(10) DEFAULT NULL,
  `room_type` varchar(20) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `available_beds` int DEFAULT NULL,
  PRIMARY KEY (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospital_rooms`
--

LOCK TABLES `hospital_rooms` WRITE;
/*!40000 ALTER TABLE `hospital_rooms` DISABLE KEYS */;
INSERT INTO `hospital_rooms` VALUES (1,'101','General',4,3),(2,'102','General',4,2),(3,'103','General',4,1),(4,'104','Semi-Private',2,1),(5,'105','Semi-Private',2,2),(6,'106','Private',1,1),(7,'107','Private',1,0),(8,'108','General',4,4),(9,'109','General',4,2),(10,'110','Semi-Private',2,1),(11,'111','Private',1,1),(12,'112','General',4,3);
/*!40000 ALTER TABLE `hospital_rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicines_allocated`
--

DROP TABLE IF EXISTS `medicines_allocated`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicines_allocated` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `medicine_name` varchar(100) DEFAULT NULL,
  `dosage` varchar(50) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`allocation_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `medicines_allocated_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicines_allocated`
--

LOCK TABLES `medicines_allocated` WRITE;
/*!40000 ALTER TABLE `medicines_allocated` DISABLE KEYS */;
/*!40000 ALTER TABLE `medicines_allocated` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_doctor`
--

DROP TABLE IF EXISTS `patient_doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_doctor` (
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  PRIMARY KEY (`patient_id`,`doctor_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `patient_doctor_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `patient_doctor_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_doctor`
--

LOCK TABLES `patient_doctor` WRITE;
/*!40000 ALTER TABLE `patient_doctor` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_receptionist`
--

DROP TABLE IF EXISTS `patient_receptionist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_receptionist` (
  `patient_id` int NOT NULL,
  `receptionist_id` int NOT NULL,
  PRIMARY KEY (`patient_id`,`receptionist_id`),
  KEY `receptionist_id` (`receptionist_id`),
  CONSTRAINT `patient_receptionist_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `patient_receptionist_ibfk_2` FOREIGN KEY (`receptionist_id`) REFERENCES `receptionists` (`receptionist_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_receptionist`
--

LOCK TABLES `patient_receptionist` WRITE;
/*!40000 ALTER TABLE `patient_receptionist` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_receptionist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_room_allocation`
--

DROP TABLE IF EXISTS `patient_room_allocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_room_allocation` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `room_id` int DEFAULT NULL,
  `allocation_date` date DEFAULT NULL,
  `release_date` date DEFAULT NULL,
  PRIMARY KEY (`allocation_id`),
  KEY `patient_id` (`patient_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `patient_room_allocation_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `patient_room_allocation_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `hospital_rooms` (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_room_allocation`
--

LOCK TABLES `patient_room_allocation` WRITE;
/*!40000 ALTER TABLE `patient_room_allocation` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_room_allocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'John','Doe','1985-06-15','Male','123 Elm Street','555-1234','johndoe@example.com'),(2,'Jane','Smith','1990-11-20','Female','456 Oak Avenue','555-5678','janesmith@example.com'),(3,'Michael','Johnson','1978-09-12','Male','789 Pine Road','555-8765','mjohnson@example.com'),(4,'Emily','Davis','1983-03-30','Female','101 Maple Lane','555-4321','edavis@example.com'),(5,'William','Brown','1967-07-19','Male','202 Cedar Blvd','555-6789','wbrown@example.com'),(6,'Olivia','Wilson','1995-12-22','Female','303 Birch Court','555-3456','owilson@example.com'),(7,'Liam','Miller','1988-04-25','Male','404 Spruce Street','555-7890','lmiller@example.com'),(8,'Sophia','Moore','1975-08-14','Female','505 Aspen Avenue','555-9876','smoore@example.com'),(9,'James','Taylor','1992-10-05','Male','606 Walnut Drive','555-5432','jtaylor@example.com'),(10,'Ava','Anderson','1980-01-17','Female','707 Chestnut Road','555-1230','aanderson@example.com');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receptionists`
--

DROP TABLE IF EXISTS `receptionists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receptionists` (
  `receptionist_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`receptionist_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receptionists`
--

LOCK TABLES `receptionists` WRITE;
/*!40000 ALTER TABLE `receptionists` DISABLE KEYS */;
INSERT INTO `receptionists` VALUES (1,'Sarah','Miller','555-1010','smiller@example.com'),(2,'David','Taylor','555-2020','dtaylor@example.com'),(3,'Laura','Brown','555-3030','lbrown@example.com'),(4,'James','Anderson','555-4040','janderson@example.com'),(5,'Emily','Clark','555-5050','eclark@example.com'),(6,'Michael','Martinez','555-6060','mmartinez@example.com'),(7,'Sophia','Davis','555-7070','sdavis@example.com');
/*!40000 ALTER TABLE `receptionists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tests_results_cases`
--

DROP TABLE IF EXISTS `tests_results_cases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tests_results_cases` (
  `test_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `test_type` varchar(50) NOT NULL,
  `test_date` date DEFAULT NULL,
  `result` text,
  PRIMARY KEY (`test_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `tests_results_cases_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tests_results_cases`
--

LOCK TABLES `tests_results_cases` WRITE;
/*!40000 ALTER TABLE `tests_results_cases` DISABLE KEYS */;
INSERT INTO `tests_results_cases` VALUES (1,1,'Blood Test','2024-08-01','Normal'),(2,2,'X-Ray','2024-08-02','Fracture in left arm'),(3,3,'MRI Scan','2024-08-03','Normal'),(4,4,'Blood Test','2024-08-04','High cholesterol'),(5,5,'CT Scan','2024-08-05','Mild concussion'),(6,6,'Urine Test','2024-08-06','Normal'),(7,7,'COVID-19 Test','2024-08-07','Negative'),(8,8,'EKG','2024-08-08','Pending');
/*!40000 ALTER TABLE `tests_results_cases` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-12 15:22:21
