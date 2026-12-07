-- MySQL dump 10.13  Distrib 8.4.13, for Linux (aarch64)
--
-- Host: localhost    Database: grade_keeping
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Current Database: `grade_keeping`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `grade_keeping` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `grade_keeping`;

--
-- Table structure for table `absence`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `absence` (
  `student_id` int unsigned NOT NULL,
  `date` date NOT NULL,
  PRIMARY KEY (`student_id`,`date`),
  CONSTRAINT `absence_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `absence`
--

LOCK TABLES `absence` WRITE;
/*!40000 ALTER TABLE `absence` DISABLE KEYS */;
INSERT INTO `absence` VALUES (3,'2012-09-03'),(5,'2012-09-03'),(10,'2012-09-06'),(10,'2012-09-09'),(17,'2012-09-07'),(20,'2012-09-07');
/*!40000 ALTER TABLE `absence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade_event`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade_event` (
  `event_id` int unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `category` enum('T','Q') NOT NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade_event`
--

LOCK TABLES `grade_event` WRITE;
/*!40000 ALTER TABLE `grade_event` DISABLE KEYS */;
INSERT INTO `grade_event` VALUES (1,'2012-09-03','Q'),(2,'2012-09-06','Q'),(3,'2012-09-09','T'),(4,'2012-09-16','Q'),(5,'2012-09-23','Q'),(6,'2012-10-01','T');
/*!40000 ALTER TABLE `grade_event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `score`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `score` (
  `student_id` int unsigned NOT NULL,
  `event_id` int unsigned NOT NULL,
  `score` int NOT NULL,
  PRIMARY KEY (`student_id`,`event_id`),
  KEY `score_ibfk_2` (`event_id`),
  CONSTRAINT `score_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`),
  CONSTRAINT `score_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `grade_event` (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `score`
--

LOCK TABLES `score` WRITE;
/*!40000 ALTER TABLE `score` DISABLE KEYS */;
INSERT INTO `score` VALUES (1,1,20),(1,2,17),(1,3,88),(1,5,15),(1,6,100),(2,2,8),(2,3,84),(2,4,7),(2,5,12),(2,6,91),(3,1,20),(3,2,13),(3,3,69),(3,4,17),(3,5,11),(3,6,94),(4,1,18),(4,2,13),(4,3,71),(4,4,16),(4,6,74),(5,1,13),(5,2,17),(5,3,97),(5,4,20),(5,5,13),(5,6,97),(6,1,18),(6,2,13),(6,3,83),(6,4,9),(6,5,18),(6,6,89),(7,1,14),(7,2,17),(7,3,88),(7,4,19),(7,5,14),(7,6,76),(8,1,14),(8,2,8),(8,3,75),(8,4,12),(8,5,18),(8,6,65),(9,1,11),(9,2,19),(9,3,83),(9,4,17),(9,5,13),(9,6,73),(10,1,19),(10,2,18),(10,3,72),(10,4,12),(10,5,14),(10,6,63),(11,1,18),(11,2,15),(11,3,74),(11,4,16),(11,5,18),(11,6,98),(12,1,19),(12,2,19),(12,3,77),(12,4,13),(12,5,8),(12,6,75),(13,2,18),(13,3,67),(13,4,8),(13,5,8),(14,1,11),(14,2,18),(14,3,68),(14,4,11),(14,5,16),(14,6,77),(15,1,20),(15,2,16),(15,3,75),(15,4,9),(15,5,13),(15,6,62),(16,1,18),(16,2,9),(16,3,60),(16,4,20),(16,5,15),(16,6,98),(17,1,9),(17,2,13),(17,3,79),(17,5,11),(17,6,94),(18,1,20),(18,2,9),(18,3,96),(18,4,11),(18,5,18),(18,6,94),(19,1,9),(19,2,11),(19,3,79),(19,4,15),(19,5,18),(19,6,74),(20,1,9),(20,3,76),(20,4,17),(20,5,14),(20,6,62),(21,1,13),(21,2,12),(21,3,91),(21,4,13),(21,5,17),(21,6,73),(22,1,13),(22,2,10),(22,3,81),(22,4,20),(22,5,17),(22,6,95),(23,1,16),(23,2,17),(23,3,81),(23,4,13),(23,5,15),(24,1,11),(24,2,19),(24,3,62),(24,4,12),(24,6,68),(25,1,19),(25,2,10),(25,3,79),(25,4,10),(25,5,14),(25,6,85),(26,1,10),(26,2,18),(26,3,86),(26,4,15),(26,5,8),(26,6,91),(27,1,15),(27,2,8),(27,3,90),(27,6,70),(28,1,15),(28,2,13),(28,3,68),(28,4,17),(28,5,20),(28,6,77),(29,1,19),(29,2,16),(29,3,66),(29,5,16),(29,6,66),(30,1,17),(30,2,12),(30,3,79),(30,4,11),(30,6,68),(31,1,11),(31,2,19),(31,3,81),(31,4,19),(31,5,9),(31,6,76);
/*!40000 ALTER TABLE `score` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `student_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `sex` enum('F','M') NOT NULL,
  PRIMARY KEY (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'Megan','F'),(2,'Joseph','M'),(3,'Kyle','M'),(4,'Katie','F'),(5,'Abby','F'),(6,'Nathan','M'),(7,'Liesl','F'),(8,'Ian','M'),(9,'Colin','M'),(10,'Peter','M'),(11,'Michael','M'),(12,'Thomas','M'),(13,'Devri','F'),(14,'Ben','M'),(15,'Aubrey','F'),(16,'Rebecca','F'),(17,'Will','M'),(18,'Max','M'),(19,'Rianne','F'),(20,'Avery','F'),(21,'Lauren','F'),(22,'Becca','F'),(23,'Gregory','M'),(24,'Sarah','F'),(25,'Robbie','M'),(26,'Keaton','M'),(27,'Carter','M'),(28,'Teddy','M'),(29,'Gabrielle','F'),(30,'Grace','F'),(31,'Emily','F');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 15:46:36
