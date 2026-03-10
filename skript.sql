-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: cfif31.ru    Database: ISPr25-21_ZhabolbaevaAK_prak5
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `InputDataUsers`
--

DROP TABLE IF EXISTS `InputDataUsers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `InputDataUsers` (
  `idInputDataUsers` int NOT NULL AUTO_INCREMENT,
  `fio` varchar(45) NOT NULL,
  `phone` bigint NOT NULL,
  `login` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `typeID` int NOT NULL,
  PRIMARY KEY (`idInputDataUsers`),
  KEY `in_type_idx` (`typeID`),
  CONSTRAINT `in_type` FOREIGN KEY (`typeID`) REFERENCES `type` (`idtype`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `InputDataUsers`
--

LOCK TABLES `InputDataUsers` WRITE;
/*!40000 ALTER TABLE `InputDataUsers` DISABLE KEYS */;
INSERT INTO `InputDataUsers` VALUES (1,'Носов Иван Михайлович',89210563128,'login1','pass1',1),(2,'Ильин Александр Андреевич',89535078985,'login2','pass2',2),(3,'Никифоров Иван Дмитриевич',89210673849,'login3','pass3',2),(4,'Елисеев Артём Леонидович',89990563748,'login4','pass4',3),(5,'Титов Сергей Кириллович',89994563847,'login5','pass5',3),(6,'Григорьев Семён Викторович',89219567849,'login11','pass11',4),(7,'Сорокин Дмитрий Ильич',89219567841,'login12','pass12',4),(8,'Белоусов Егор Ярославович',89219567842,'login13','pass13',4),(9,'Суслов Михаил Александрович',89219567843,'login14','pass14',4),(10,'Васильев Вячеслав Александрович',89219567844,'login15','pass15',5);
/*!40000 ALTER TABLE `InputDataUsers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `InputDatatComments`
--

DROP TABLE IF EXISTS `InputDatatComments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `InputDatatComments` (
  `idInputDatatComments` int NOT NULL AUTO_INCREMENT,
  `message` varchar(45) NOT NULL,
  `masterID` int NOT NULL,
  `requestID` int NOT NULL,
  PRIMARY KEY (`idInputDatatComments`),
  KEY `input_master_idx` (`masterID`),
  KEY `IN_REQ_idx` (`requestID`),
  CONSTRAINT `IN_MASTER` FOREIGN KEY (`masterID`) REFERENCES `InputDataUsers` (`idInputDataUsers`),
  CONSTRAINT `IN_REQ` FOREIGN KEY (`requestID`) REFERENCES `imputDataRequests` (`idimputDataRequests`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `InputDatatComments`
--

LOCK TABLES `InputDatatComments` WRITE;
/*!40000 ALTER TABLE `InputDatatComments` DISABLE KEYS */;
INSERT INTO `InputDatatComments` VALUES (1,'Интересно...',2,1),(2,'Будем разбираться!',3,2),(3,'Сделаем всё на высшем уровне!',3,3);
/*!40000 ALTER TABLE `InputDatatComments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imputDataRequests`
--

DROP TABLE IF EXISTS `imputDataRequests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imputDataRequests` (
  `idimputDataRequests` int NOT NULL AUTO_INCREMENT,
  `startDate` date NOT NULL,
  `orgTechTypeID` int NOT NULL,
  `orgTechModel` varchar(60) NOT NULL,
  `problemDescryptionID` int NOT NULL,
  `requestStatusID` int NOT NULL,
  `completionDate` date DEFAULT NULL,
  `repairParts` varchar(45) DEFAULT NULL,
  `masterID` int DEFAULT NULL,
  `clientID` int NOT NULL,
  PRIMARY KEY (`idimputDataRequests`),
  KEY `input_org_idx` (`orgTechTypeID`),
  KEY `input_prob_idx` (`problemDescryptionID`),
  KEY `input_req_idx` (`requestStatusID`),
  KEY `input_user_idx` (`masterID`),
  KEY `input_user_idx1` (`clientID`),
  CONSTRAINT `IN_CLIENT` FOREIGN KEY (`clientID`) REFERENCES `InputDataUsers` (`idInputDataUsers`),
  CONSTRAINT `input_org` FOREIGN KEY (`orgTechTypeID`) REFERENCES `orgTechType` (`idorgTechType`),
  CONSTRAINT `input_prob` FOREIGN KEY (`problemDescryptionID`) REFERENCES `problemDescryption` (`idproblemDescryption`),
  CONSTRAINT `input_req` FOREIGN KEY (`requestStatusID`) REFERENCES `requestStatus` (`idrequestStatus`),
  CONSTRAINT `input_user` FOREIGN KEY (`masterID`) REFERENCES `InputDataUsers` (`idInputDataUsers`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imputDataRequests`
--

LOCK TABLES `imputDataRequests` WRITE;
/*!40000 ALTER TABLE `imputDataRequests` DISABLE KEYS */;
INSERT INTO `imputDataRequests` VALUES (1,'2023-06-06',1,'DEXP Aquilon O286',1,1,NULL,NULL,2,7),(2,'2023-05-05',1,'DEXP Atlas H388',1,1,NULL,NULL,3,8),(3,'2022-07-07',2,'MSI GF76 Katana 11UC-879XRU черный',2,2,'2023-01-01',NULL,3,9),(4,'2023-08-02',2,'MSI Modern 15 B12M-211RU черный',2,3,NULL,NULL,NULL,8),(5,'2023-08-02',3,'HP LaserJet Pro M404dn',3,3,NULL,NULL,NULL,9);
/*!40000 ALTER TABLE `imputDataRequests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orgTechType`
--

DROP TABLE IF EXISTS `orgTechType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orgTechType` (
  `idorgTechType` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  PRIMARY KEY (`idorgTechType`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orgTechType`
--

LOCK TABLES `orgTechType` WRITE;
/*!40000 ALTER TABLE `orgTechType` DISABLE KEYS */;
INSERT INTO `orgTechType` VALUES (1,'комп'),(2,'ноут'),(3,'принтер');
/*!40000 ALTER TABLE `orgTechType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `problemDescryption`
--

DROP TABLE IF EXISTS `problemDescryption`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problemDescryption` (
  `idproblemDescryption` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  PRIMARY KEY (`idproblemDescryption`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problemDescryption`
--

LOCK TABLES `problemDescryption` WRITE;
/*!40000 ALTER TABLE `problemDescryption` DISABLE KEYS */;
INSERT INTO `problemDescryption` VALUES (1,'Перестал работать'),(2,'Выключается'),(3,'Перестала включаться');
/*!40000 ALTER TABLE `problemDescryption` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requestStatus`
--

DROP TABLE IF EXISTS `requestStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requestStatus` (
  `idrequestStatus` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  PRIMARY KEY (`idrequestStatus`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requestStatus`
--

LOCK TABLES `requestStatus` WRITE;
/*!40000 ALTER TABLE `requestStatus` DISABLE KEYS */;
INSERT INTO `requestStatus` VALUES (1,'В процессе ремонта'),(2,'Готова к выдаче'),(3,'Новая заявка');
/*!40000 ALTER TABLE `requestStatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `type`
--

DROP TABLE IF EXISTS `type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `type` (
  `idtype` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  PRIMARY KEY (`idtype`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type`
--

LOCK TABLES `type` WRITE;
/*!40000 ALTER TABLE `type` DISABLE KEYS */;
INSERT INTO `type` VALUES (1,'Менеджер'),(2,'Мастер'),(3,'Оператор'),(4,'Заказчик'),(5,'Мастер');
/*!40000 ALTER TABLE `type` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-05 14:31:38
