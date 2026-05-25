-- MySQL dump 10.13  Distrib 9.1.0, for macos14 (x86_64)
--
-- Host: localhost    Database: MDA_CPSC_500_1
-- ------------------------------------------------------
-- Server version	9.1.0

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
DROP DATABASE IF EXISTS easy_car_rental;
CREATE DATABASE easy_car_rental;
USE easy_car_rental;
--
-- Table structure for table `car`
--

DROP TABLE IF EXISTS `car`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car` (
  `car_id` int NOT NULL AUTO_INCREMENT,
  `brand` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `year` int DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `daily_rate` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'Available',
  `type_id` int DEFAULT NULL,
  PRIMARY KEY (`car_id`),
  KEY `type_id` (`type_id`),
  CONSTRAINT `car_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `car_type` (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car`
--

LOCK TABLES `car` WRITE;
/*!40000 ALTER TABLE `car` DISABLE KEYS */;
INSERT INTO `car` VALUES (1,'Ford','Altima',2022,'MediumPurple',84.86,'Available',2),(2,'Nissan','Camry',2020,'MistyRose',61.41,'Available',3),(3,'Nissan','Silverado',2018,'CadetBlue',75.00,'Rented',2),(4,'Honda','Silverado',2022,'Khaki',112.32,'Available',1),(5,'Ford','F-150',2022,'SteelBlue',128.13,'Available',1),(6,'Honda','Camry',2022,'Chocolate',133.32,'Rented',2),(7,'Ford','Camry',2022,'PaleTurquoise',129.80,'Rented',2),(8,'Nissan','F-150',2018,'Cyan',67.49,'Rented',3),(9,'Honda','Silverado',2023,'OrangeRed',107.27,'Rented',2),(10,'Honda','Altima',2020,'Gold',130.90,'Maintenance',2),(11,'Honda','Silverado',2023,'HoneyDew',111.57,'Available',1),(12,'Nissan','Camry',2019,'DarkRed',97.00,'Maintenance',1),(13,'Toyota','Altima',2021,'LightSkyBlue',56.87,'Available',2),(14,'Chevrolet','CR-V',2022,'Olive',87.02,'Maintenance',1),(15,'Ford','Altima',2021,'Green',117.13,'Maintenance',3),(16,'Chevrolet','F-150',2018,'PaleGreen',126.97,'Rented',2),(17,'Honda','CR-V',2020,'Aqua',102.44,'Rented',2),(18,'Ford','Silverado',2023,'MintCream',146.96,'Available',2),(19,'Toyota','CR-V',2019,'PaleTurquoise',78.17,'Available',3),(20,'Toyota','Silverado',2022,'Maroon',108.61,'Available',3),(21,'Ford','Silverado',2020,'LightCyan',130.31,'Maintenance',1),(22,'Toyota','Silverado',2023,'Aqua',73.29,'Available',2),(23,'Chevrolet','Silverado',2022,'OrangeRed',114.21,'Maintenance',2),(24,'Ford','CR-V',2021,'Green',91.09,'Available',1),(25,'Chevrolet','CR-V',2023,'Violet',103.06,'Available',2),(26,'Nissan','Silverado',2022,'GoldenRod',73.43,'Maintenance',3),(27,'Nissan','Altima',2020,'Sienna',114.01,'Available',3),(28,'Nissan','CR-V',2020,'DarkSeaGreen',63.24,'Maintenance',3),(29,'Chevrolet','Silverado',2020,'SkyBlue',81.82,'Rented',3),(30,'Ford','Camry',2020,'Peru',136.63,'Available',1),(31,'Toyota','Silverado',2020,'SlateGray',139.85,'Rented',1),(32,'Chevrolet','Silverado',2023,'LightSkyBlue',63.92,'Maintenance',2),(33,'Honda','CR-V',2023,'AntiqueWhite',116.98,'Available',2),(34,'Toyota','Silverado',2018,'DarkSlateGray',117.22,'Available',1),(35,'Honda','F-150',2022,'MistyRose',123.80,'Maintenance',3),(36,'Toyota','CR-V',2019,'DarkKhaki',137.57,'Maintenance',1),(37,'Chevrolet','Silverado',2018,'DarkOrchid',90.31,'Available',3),(38,'Nissan','Silverado',2019,'SteelBlue',83.21,'Maintenance',3),(39,'Chevrolet','Altima',2023,'DarkOliveGreen',51.74,'Rented',1),(40,'Chevrolet','F-150',2022,'Coral',143.82,'Available',1),(41,'Nissan','F-150',2018,'PowderBlue',58.92,'Available',1),(42,'Ford','Camry',2022,'Yellow',60.10,'Rented',2),(43,'Honda','CR-V',2022,'OliveDrab',91.35,'Rented',2),(44,'Nissan','Altima',2020,'SteelBlue',72.30,'Available',1),(45,'Ford','Camry',2023,'LightSteelBlue',132.72,'Rented',2),(46,'Toyota','Camry',2023,'Teal',113.98,'Rented',1),(47,'Chevrolet','Camry',2020,'Aquamarine',147.17,'Maintenance',3),(48,'Toyota','Altima',2023,'DarkCyan',62.26,'Rented',2),(49,'Chevrolet','CR-V',2018,'DarkSalmon',145.91,'Rented',2),(50,'Honda','Silverado',2022,'LightYellow',66.07,'Rented',3);
/*!40000 ALTER TABLE `car` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car_type`
--

DROP TABLE IF EXISTS `car_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car_type` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) NOT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car_type`
--

LOCK TABLES `car_type` WRITE;
/*!40000 ALTER TABLE `car_type` DISABLE KEYS */;
INSERT INTO `car_type` VALUES (1,'Sedan'),(2,'SUV'),(3,'Truck');
/*!40000 ALTER TABLE `car_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company_info`
--

DROP TABLE IF EXISTS `company_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `company_info` (
  `company_id` int NOT NULL AUTO_INCREMENT,
  `company_name` varchar(100) NOT NULL,
  `opening_hours` varchar(50) DEFAULT NULL,
  `opening_days` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `website` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company_info`
--

LOCK TABLES `company_info` WRITE;
/*!40000 ALTER TABLE `company_info` DISABLE KEYS */;
INSERT INTO `company_info` VALUES (1,'Easy Car Rentals','9 AM - 6 PM','Mon-Fri','4342 Queen St, Niagara Falls, ON L2E 7J7','123456789','easy_car_rent@gmail.com','www.easycarrent.com');
/*!40000 ALTER TABLE `company_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `join_date` date DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'John Doe','john.doe@example.com','123-456-7890','123 Main St, Springfield, Ontario, Canada','2022-01-15'),(2,'Jane Smith','jane.smith@example.com','234-567-8901','456 Elm St, Shelbyville, Ontario, Canada','2022-02-20'),(3,'Alice Johnson','alice.johnson@example.com','345-678-9012','789 Oak St, Capital City, Ontario, Canada','2022-03-25'),(4,'Bob Brown','bob.brown@example.com','456-789-0123','101 Pine St, Ogdenville, Ontario, Canada','2022-04-10'),(5,'Charlie Davis','charlie.davis@example.com','567-890-1234','202 Maple St, North Haverbrook, Ontario, Canada','2022-05-05'),(6,'Diana Evans','diana.evans@example.com','678-901-2345','303 Birch St, Springfield, Ontario, Canada','2022-06-12'),(7,'Ethan Harris','ethan.harris@example.com','789-012-3456','404 Cedar St, Shelbyville, Ontario, Canada','2022-07-18'),(8,'Fiona Clark','fiona.clark@example.com','890-123-4567','505 Walnut St, Capital City, Ontario, Canada','2022-08-22'),(9,'George Lewis','george.lewis@example.com','901-234-5678','606 Spruce St, Ogdenville, Ontario, Canada','2022-09-30'),(10,'Hannah Walker','hannah.walker@example.com','012-345-6789','707 Fir St, North Haverbrook, Ontario, Canada','2022-10-05'),(11,'Ian Hall','ian.hall@example.com','123-456-7891','808 Ash St, Springfield, Ontario, Canada','2022-11-11'),(12,'Julia Young','julia.young@example.com','234-567-8902','909 Beech St, Shelbyville, Ontario, Canada','2022-12-15'),(13,'Kevin King','kevin.king@example.com','345-678-9013','111 Cherry St, Capital City, Ontario, Canada','2023-01-20'),(14,'Laura Wright','laura.wright@example.com','456-789-0124','222 Dogwood St, Ogdenville, Ontario, Canada','2023-02-25'),(15,'Michael Scott','michael.scott@example.com','567-890-1235','333 Elm St, North Haverbrook, Ontario, Canada','2023-03-30'),(16,'Nancy Adams','nancy.adams@example.com','678-901-2346','444 Fir St, Springfield, Ontario, Canada','2023-04-05'),(17,'Oscar Green','oscar.green@example.com','789-012-3457','555 Maple St, Shelbyville, Ontario, Canada','2023-05-10'),(18,'Pamela Baker','pamela.baker@example.com','890-123-4568','666 Oak St, Capital City, Ontario, Canada','2023-06-15'),(19,'Quincy Carter','quincy.carter@example.com','901-234-5679','777 Pine St, Ogdenville, Ontario, Canada','2023-07-20'),(20,'Rachel Diaz','rachel.diaz@example.com','012-345-6780','888 Birch St, North Haverbrook, Ontario, Canada','2023-08-25'),(21,'Steve Evans','steve.evans@example.com','123-456-7892','999 Cedar St, Springfield, Ontario, Canada','2023-09-30'),(22,'Tina Foster','tina.foster@example.com','234-567-8903','1010 Walnut St, Shelbyville, Ontario, Canada','2023-10-05'),(23,'Uma Garcia','uma.garcia@example.com','345-678-9014','1111 Spruce St, Capital City, Ontario, Canada','2023-11-10'),(24,'Victor Hill','victor.hill@example.com','456-789-0125','1212 Ash St, Ogdenville, Ontario, Canada','2023-12-15'),(25,'Wendy Irwin','wendy.irwin@example.com','567-890-1236','1313 Beech St, North Haverbrook, Ontario, Canada','2024-01-20'),(26,'Xander Jensen','xander.jensen@example.com','678-901-2347','1414 Cherry St, Springfield, Ontario, Canada','2024-02-25'),(27,'Yara Knight','yara.knight@example.com','789-012-3458','1515 Dogwood St, Shelbyville, Ontario, Canada','2024-03-30'),(28,'Zack Lopez','zack.lopez@example.com','890-123-4569','1616 Elm St, Capital City, Ontario, Canada','2024-04-05'),(29,'Amy Martinez','amy.martinez@example.com','901-234-5670','1717 Fir St, Ogdenville, Ontario, Canada','2024-05-10'),(30,'Brian Nelson','brian.nelson@example.com','012-345-6781','1818 Maple St, North Haverbrook, Ontario, Canada','2024-06-15'),(31,'Cathy Owens','cathy.owens@example.com','123-456-7893','1919 Oak St, Springfield, Ontario, Canada','2024-07-20'),(32,'David Perez','david.perez@example.com','234-567-8904','2020 Pine St, Shelbyville, Ontario, Canada','2024-08-25'),(33,'Eva Quinn','eva.quinn@example.com','345-678-9015','2121 Birch St, Capital City, Ontario, Canada','2024-09-30'),(34,'Frank Rivera','frank.rivera@example.com','456-789-0126','2222 Cedar St, Ogdenville, Ontario, Canada','2024-10-05'),(35,'Grace Soto','grace.soto@example.com','567-890-1237','2323 Walnut St, North Haverbrook, Ontario, Canada','2024-11-10'),(36,'Henry Torres','henry.torres@example.com','678-901-2348','2424 Spruce St, Springfield, Ontario, Canada','2024-12-15'),(37,'Ivy Underwood','ivy.underwood@example.com','789-012-3459','2525 Ash St, Shelbyville, Ontario, Canada','2025-01-20'),(38,'Jack Vaughn','jack.vaughn@example.com','890-123-4560','2626 Beech St, Capital City, Ontario, Canada','2025-02-25'),(39,'Karen Watson','karen.watson@example.com','901-234-5671','2727 Cherry St, Ogdenville, Ontario, Canada','2025-03-30'),(40,'Liam Xavier','liam.xavier@example.com','012-345-6782','2828 Dogwood St, North Haverbrook, Ontario, Canada','2025-04-05'),(41,'Mia Young','mia.young@example.com','123-456-7894','2929 Elm St, Springfield, Ontario, Canada','2025-05-10'),(42,'Noah Zimmerman','noah.zimmerman@example.com','234-567-8905','3030 Fir St, Shelbyville, Ontario, Canada','2025-06-15');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance`
--

DROP TABLE IF EXISTS `insurance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance` (
  `insurance_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `daily_cost` decimal(10,2) NOT NULL,
  PRIMARY KEY (`insurance_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance`
--

LOCK TABLES `insurance` WRITE;
/*!40000 ALTER TABLE `insurance` DISABLE KEYS */;
INSERT INTO `insurance` VALUES (1,'Basic',8.13),(2,'Pro',12.00),(3,'Premium',18.17),(4,'Gold',25.00),(5,'Platinum',30.50);
/*!40000 ALTER TABLE `insurance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice`
--

DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `invoice_id` int NOT NULL AUTO_INCREMENT,
  `rental_id` int DEFAULT NULL,
  `maintenance_id` int DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `tax_amount` decimal(10,2) DEFAULT NULL,
  `final_amount` decimal(10,2) DEFAULT NULL,
  `status` enum('Paid','Pending','Cancelled') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`invoice_id`),
  KEY `rental_id` (`rental_id`),
  KEY `maintenance_id` (`maintenance_id`),
  CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`rental_id`) REFERENCES `rental` (`rental_id`),
  CONSTRAINT `invoice_ibfk_2` FOREIGN KEY (`maintenance_id`) REFERENCES `maintenance` (`maintenance_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1075 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice`
--

LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
INSERT INTO `invoice` VALUES (1,NULL,1,'2025-01-15',110.50,0.00,5.26,110.50,'Pending'),(2,NULL,2,'2024-12-27',481.79,0.00,22.94,481.79,'Pending'),(3,NULL,3,'2024-09-15',444.79,0.00,21.18,444.79,'Pending'),(4,NULL,4,'2025-03-12',156.48,0.00,7.45,156.48,'Pending'),(5,NULL,5,'2024-07-12',157.96,0.00,7.52,157.96,'Pending'),(6,NULL,6,'2025-02-15',357.99,0.00,17.05,357.99,'Pending'),(7,NULL,7,'2025-03-02',494.61,0.00,23.55,494.61,'Pending'),(8,NULL,8,'2025-02-10',455.67,0.00,21.70,455.67,'Pending'),(9,NULL,9,'2024-11-19',290.81,0.00,13.85,290.81,'Pending'),(10,NULL,10,'2024-10-06',156.52,0.00,7.45,156.52,'Pending'),(11,NULL,11,'2024-08-30',243.67,0.00,11.60,243.67,'Pending'),(12,NULL,12,'2024-10-01',379.53,0.00,18.07,379.53,'Pending'),(13,NULL,13,'2024-04-18',119.71,0.00,5.70,119.71,'Pending'),(14,NULL,14,'2024-05-27',262.50,0.00,12.50,262.50,'Pending'),(15,NULL,15,'2024-10-07',399.08,0.00,19.00,399.08,'Pending'),(16,NULL,16,'2025-03-03',438.04,0.00,20.86,438.04,'Pending'),(17,NULL,17,'2024-12-07',115.03,0.00,5.48,115.03,'Pending'),(18,NULL,18,'2024-07-23',316.11,0.00,15.05,316.11,'Pending'),(19,NULL,19,'2024-07-18',254.71,0.00,12.13,254.71,'Pending'),(20,NULL,20,'2025-02-16',132.74,0.00,6.32,132.74,'Pending'),(21,NULL,21,'2024-12-04',311.26,0.00,14.82,311.26,'Pending'),(22,NULL,22,'2024-03-15',111.53,0.00,5.31,111.53,'Pending'),(23,NULL,23,'2024-04-13',197.53,0.00,9.41,197.53,'Pending'),(24,NULL,24,'2024-12-21',232.32,0.00,11.06,232.32,'Pending'),(25,NULL,25,'2024-09-23',208.45,0.00,9.93,208.45,'Pending'),(26,NULL,26,'2024-07-16',411.11,0.00,19.58,411.11,'Pending'),(27,NULL,27,'2024-10-03',149.43,0.00,7.12,149.43,'Pending'),(28,NULL,28,'2024-05-05',209.52,0.00,9.98,209.52,'Pending'),(29,NULL,29,'2024-09-30',155.17,0.00,7.39,155.17,'Pending'),(30,NULL,30,'2024-05-23',416.88,0.00,19.85,416.88,'Pending'),(31,NULL,31,'2024-07-05',223.81,0.00,10.66,223.81,'Pending'),(32,NULL,32,'2024-08-30',284.12,0.00,13.53,284.12,'Pending'),(33,NULL,33,'2025-01-01',519.33,0.00,24.73,519.33,'Pending'),(34,NULL,34,'2024-07-01',140.78,0.00,6.70,140.78,'Pending'),(35,NULL,35,'2024-08-04',156.61,0.00,7.46,156.61,'Pending'),(36,NULL,36,'2024-04-16',372.63,0.00,17.74,372.63,'Pending'),(37,NULL,37,'2024-10-06',479.06,0.00,22.81,479.06,'Pending'),(38,NULL,38,'2024-05-31',318.38,0.00,15.16,318.38,'Pending'),(39,NULL,39,'2025-03-05',193.60,0.00,9.22,193.60,'Pending'),(40,NULL,40,'2024-10-29',521.75,0.00,24.85,521.75,'Pending'),(41,NULL,41,'2024-09-22',131.37,0.00,6.26,131.37,'Pending'),(42,NULL,42,'2024-06-26',385.42,0.00,18.35,385.42,'Pending'),(43,NULL,43,'2024-04-16',322.53,0.00,15.36,322.53,'Pending'),(44,NULL,44,'2024-07-25',507.90,0.00,24.19,507.90,'Pending'),(45,NULL,45,'2024-06-13',492.82,0.00,23.47,492.82,'Pending'),(46,NULL,46,'2025-03-04',230.64,0.00,10.98,230.64,'Pending'),(47,NULL,47,'2024-11-15',350.20,0.00,16.68,350.20,'Pending'),(48,NULL,48,'2024-05-11',462.64,0.00,22.03,462.64,'Pending'),(49,NULL,49,'2025-02-28',182.67,0.00,8.70,182.67,'Pending'),(50,NULL,50,'2024-07-10',439.72,0.00,20.94,439.72,'Pending'),(51,NULL,51,'2024-03-13',366.87,0.00,17.47,366.87,'Pending'),(52,NULL,52,'2024-07-10',287.39,0.00,13.69,287.39,'Pending'),(53,NULL,53,'2024-04-27',244.48,0.00,11.64,244.48,'Pending'),(54,NULL,54,'2024-11-07',171.30,0.00,8.16,171.30,'Pending'),(55,NULL,55,'2024-07-30',414.27,0.00,19.73,414.27,'Pending'),(56,NULL,56,'2024-06-23',373.05,0.00,16.81,373.05,'Pending'),(57,NULL,57,'2024-03-12',385.34,0.00,18.35,385.34,'Pending'),(58,NULL,58,'2025-03-03',501.12,0.00,23.86,501.12,'Pending'),(59,NULL,59,'2024-12-23',307.60,0.00,14.65,307.60,'Pending'),(60,NULL,60,'2024-12-30',514.96,0.00,24.52,514.96,'Pending'),(61,NULL,61,'2024-09-13',407.31,0.00,19.40,407.31,'Pending'),(62,NULL,62,'2024-11-20',433.60,0.00,20.65,433.60,'Pending'),(63,NULL,63,'2024-06-20',224.50,0.00,10.69,224.50,'Pending'),(64,NULL,64,'2024-11-18',116.46,0.00,5.55,116.46,'Pending'),(65,NULL,65,'2024-04-09',248.97,0.00,11.86,248.97,'Pending'),(66,NULL,66,'2025-01-13',163.98,0.00,7.79,163.98,'Pending'),(67,NULL,67,'2025-02-10',517.19,0.00,24.63,517.19,'Pending'),(68,NULL,68,'2024-10-29',115.76,0.00,5.51,115.76,'Pending'),(69,NULL,69,'2024-10-10',307.32,0.00,14.63,307.32,'Pending'),(70,NULL,70,'2024-04-04',365.28,0.00,17.39,365.28,'Pending'),(71,NULL,71,'2025-02-13',332.81,0.00,15.85,332.81,'Pending'),(72,NULL,72,'2024-08-20',480.50,0.00,22.88,480.50,'Pending'),(73,NULL,73,'2024-06-18',414.12,0.00,19.72,414.12,'Pending'),(74,NULL,74,'2024-04-16',415.26,0.00,19.77,415.26,'Pending'),(75,NULL,75,'2024-07-02',302.64,0.00,14.41,302.64,'Pending'),(76,NULL,76,'2025-02-08',258.97,0.00,13.28,258.97,'Pending'),(77,NULL,77,'2025-03-04',504.22,0.00,24.01,504.22,'Pending'),(78,NULL,78,'2024-11-24',144.23,0.00,6.87,144.23,'Pending'),(79,NULL,79,'2024-10-24',348.68,0.00,16.60,348.68,'Pending'),(80,NULL,80,'2024-09-07',246.30,0.00,11.73,246.30,'Pending'),(81,NULL,81,'2024-12-15',270.25,0.00,12.87,270.25,'Pending'),(82,NULL,82,'2025-03-06',244.68,0.00,11.65,244.68,'Pending'),(83,NULL,83,'2024-10-13',354.40,0.00,16.88,354.40,'Pending'),(1001,1,NULL,'2025-04-08',11578.56,3010.43,578.93,9147.06,'Pending'),(1002,1,NULL,'2025-04-08',11578.56,2315.71,578.93,9841.78,'Pending'),(1003,1,NULL,'2025-04-08',12170.88,3164.43,608.54,9615.00,'Pending'),(1004,1,NULL,'2025-04-08',12170.88,2434.18,608.54,10345.25,'Pending'),(1005,4,NULL,'2025-04-08',34895.25,0.00,1744.76,36640.01,'Pending'),(1006,4,NULL,'2025-04-08',34895.25,6979.05,1744.76,29660.96,'Pending'),(1007,4,NULL,'2025-04-08',37154.25,0.00,1857.71,39011.96,'Pending'),(1008,4,NULL,'2025-04-08',37154.25,7430.85,1857.71,31581.11,'Pending'),(1009,5,NULL,'2025-03-28',4548.31,0.00,227.42,4775.73,'Pending'),(1010,10,NULL,'2025-03-14',6072.47,0.00,303.62,6376.09,'Pending'),(1011,11,NULL,'2025-03-21',33319.16,0.00,1665.96,34985.12,'Pending'),(1012,13,NULL,'2025-03-29',13308.36,0.00,665.42,13973.78,'Pending'),(1013,17,NULL,'2025-03-16',29552.40,0.00,1477.62,31030.02,'Pending'),(1014,18,NULL,'2025-04-10',24156.12,5797.47,1207.81,19566.46,'Pending'),(1015,22,NULL,'2025-04-10',3275.56,0.00,163.78,3439.34,'Pending'),(1016,24,NULL,'2025-04-11',21573.68,0.00,1078.68,22652.36,'Pending'),(1017,27,NULL,'2025-03-27',30305.60,0.00,1515.28,31820.88,'Pending'),(1018,28,NULL,'2025-04-07',8511.30,0.00,425.56,8936.86,'Pending'),(1019,29,NULL,'2025-03-28',22169.95,4433.99,1108.50,18844.46,'Pending'),(1020,30,NULL,'2025-04-06',8795.13,0.00,439.76,9234.89,'Pending'),(1021,33,NULL,'2025-03-13',14486.12,2897.22,724.31,12313.20,'Pending'),(1022,35,NULL,'2025-03-23',21965.52,0.00,1098.28,23063.80,'Pending'),(1023,37,NULL,'2025-03-22',12435.50,0.00,621.78,13057.27,'Pending'),(1024,38,NULL,'2025-03-31',3692.80,0.00,184.64,3877.44,'Pending'),(1025,40,NULL,'2025-04-11',26306.91,6313.66,1315.35,21308.60,'Pending'),(1026,43,NULL,'2025-03-23',12784.66,3068.32,639.23,10355.57,'Pending'),(1027,44,NULL,'2025-04-01',15597.10,0.00,779.86,16376.96,'Pending'),(1028,46,NULL,'2025-03-13',7321.36,1903.55,366.07,5783.87,'Pending'),(1029,48,NULL,'2025-03-18',15145.00,0.00,757.25,15902.25,'Pending'),(1030,49,NULL,'2025-03-29',42351.80,8470.36,2117.59,35999.03,'Pending'),(1031,53,NULL,'2025-04-02',58290.89,15155.63,2914.54,46049.80,'Pending'),(1032,55,NULL,'2025-03-16',44968.34,0.00,2248.42,47216.76,'Pending'),(1033,56,NULL,'2025-03-21',23794.08,0.00,1189.70,24983.78,'Pending'),(1034,59,NULL,'2025-04-05',28137.72,7315.81,1406.89,22228.80,'Pending'),(1035,66,NULL,'2025-03-18',11310.26,2714.46,565.51,9161.31,'Pending'),(1036,68,NULL,'2025-03-26',23442.66,0.00,1172.13,24614.79,'Pending'),(1037,72,NULL,'2025-04-05',22672.06,0.00,1133.60,23805.66,'Pending'),(1038,74,NULL,'2025-04-08',24263.25,0.00,1213.16,25476.41,'Pending'),(1039,75,NULL,'2025-04-01',15649.27,0.00,782.46,16431.73,'Pending'),(1040,76,NULL,'2025-03-22',34366.80,0.00,1718.34,36085.14,'Pending'),(1041,79,NULL,'2025-03-13',32824.22,0.00,1641.21,34465.43,'Pending'),(1042,82,NULL,'2025-03-20',1570.14,0.00,78.51,1648.65,'Pending'),(1043,85,NULL,'2025-04-09',10933.52,2186.70,546.68,9293.49,'Pending'),(1044,87,NULL,'2025-03-14',20125.28,4025.06,1006.26,17106.49,'Pending'),(1045,91,NULL,'2025-03-28',26763.75,5352.75,1338.19,22749.19,'Pending'),(1046,94,NULL,'2025-04-01',40238.08,0.00,2011.90,42249.98,'Pending'),(1047,97,NULL,'2025-03-20',20166.48,4839.96,1008.32,16334.85,'Pending'),(1048,99,NULL,'2025-03-19',7121.14,0.00,356.06,7477.20,'Pending'),(1049,102,NULL,'2025-03-18',32996.70,6599.34,1649.84,28047.19,'Pending'),(1050,104,NULL,'2025-04-03',15180.66,0.00,759.03,15939.69,'Pending'),(1051,106,NULL,'2025-03-19',15117.40,0.00,755.87,15873.27,'Pending'),(1052,107,NULL,'2025-03-25',10506.60,2101.32,525.33,8930.61,'Pending'),(1053,110,NULL,'2025-03-20',32976.60,0.00,1648.83,34625.43,'Pending'),(1054,112,NULL,'2025-04-07',27811.40,0.00,1390.57,29201.97,'Pending'),(1055,115,NULL,'2025-04-03',13631.67,0.00,681.58,14313.25,'Pending'),(1056,118,NULL,'2025-03-31',21136.64,0.00,1056.83,22193.47,'Pending'),(1057,120,NULL,'2025-03-20',27811.96,0.00,1390.60,29202.56,'Pending'),(1058,122,NULL,'2025-04-02',24122.78,4824.56,1206.14,20504.36,'Pending'),(1059,123,NULL,'2025-04-07',44543.31,0.00,2227.17,46770.48,'Pending'),(1060,124,NULL,'2025-03-23',19072.30,0.00,953.62,20025.92,'Pending'),(1061,125,NULL,'2025-03-27',19369.29,0.00,968.46,20337.75,'Pending'),(1062,128,NULL,'2025-04-03',9946.98,2387.28,497.35,8057.05,'Pending'),(1063,132,NULL,'2025-03-19',41654.86,0.00,2082.74,43737.60,'Pending'),(1064,135,NULL,'2025-04-01',30977.55,8054.16,1548.88,24472.26,'Pending'),(1065,136,NULL,'2025-04-02',27291.60,6549.98,1364.58,22106.20,'Pending'),(1066,143,NULL,'2025-03-18',32368.41,0.00,1618.42,33986.83,'Pending'),(1067,144,NULL,'2025-03-23',44230.16,0.00,2211.51,46441.67,'Pending'),(1068,147,NULL,'2025-03-29',43883.76,0.00,2194.19,46077.95,'Pending'),(1069,148,NULL,'2025-04-08',8310.01,0.00,415.50,8725.51,'Pending'),(1070,152,NULL,'2025-03-30',32503.71,0.00,1625.19,34128.90,'Pending'),(1071,153,NULL,'2025-03-27',12672.50,0.00,633.62,13306.12,'Pending'),(1072,162,NULL,'2025-04-05',15220.35,0.00,761.02,15981.37,'Pending'),(1073,163,NULL,'2025-04-01',12970.28,0.00,648.51,13618.79,'Pending'),(1074,165,NULL,'2025-03-18',19657.57,0.00,982.88,20640.45,'Pending');
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maintenance`
--

DROP TABLE IF EXISTS `maintenance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maintenance` (
  `maintenance_id` int NOT NULL AUTO_INCREMENT,
  `car_id` int DEFAULT NULL,
  `maintenance_date` date DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`maintenance_id`),
  KEY `car_id` (`car_id`),
  CONSTRAINT `maintenance_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `car` (`car_id`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maintenance`
--

LOCK TABLES `maintenance` WRITE;
/*!40000 ALTER TABLE `maintenance` DISABLE KEYS */;
INSERT INTO `maintenance` VALUES (1,3,'2025-01-15','Wheel 1 came off',105.24),(2,3,'2024-12-27','Wheel 2 came off',458.85),(3,3,'2024-09-15','Wheel 3 came off',423.61),(4,4,'2025-03-12','Wheel 4 came off',149.03),(5,4,'2024-07-12','Tire 1 needs replacement',150.44),(6,5,'2025-02-15','Tire 2 needs replacement',340.94),(7,5,'2025-03-02','Tire 3 needs replacement',471.06),(8,6,'2025-02-10','Mean crime and director gas care we response.',433.97),(9,7,'2024-11-19','Replaced spark plugs',276.96),(10,7,'2024-10-06','Changed engine oil and filter',149.07),(11,8,'2024-08-30','Changed engine oil and filter',232.07),(12,8,'2024-10-01','Replaced air filter',361.46),(13,8,'2024-04-18','Cleaned throttle body',114.01),(14,9,'2024-05-27','Replaced fuel filter',250.00),(15,9,'2024-10-07','Flushed and replaced coolant',380.08),(16,9,'2025-03-03','Replaced timing belt',417.18),(17,10,'2024-12-07','Changed serpentine belt',109.55),(18,10,'2024-07-23','Replaced water pump',301.06),(19,10,'2024-07-18','Fixed oil leak from engine',242.58),(20,11,'2025-02-16','Replaced engine mounts',126.42),(21,11,'2024-12-04','Cleaned fuel injectors',296.44),(22,11,'2024-03-15','Adjusted idle speed',106.22),(23,12,'2024-04-13','Replaced oxygen sensor',188.12),(24,12,'2024-12-21','Repaired exhaust manifold leak',221.26),(25,12,'2024-09-23','Replaced car battery',198.52),(26,13,'2024-07-16','Cleaned battery terminals',391.53),(27,13,'2024-10-03','Replaced alternator',142.31),(28,14,'2024-05-05','Installed new starter motor',199.54),(29,14,'2024-09-30','Repaired faulty headlight wiring',147.78),(30,15,'2024-05-23','Replaced interior cabin lights',397.03),(31,15,'2024-07-05','Repaired dashboard instrument cluster',213.15),(32,16,'2024-08-30','Fixed power window motor',270.59),(33,16,'2025-01-01','Installed new fuse for radio',494.60),(34,17,'2024-07-01','Repaired horn wiring',134.08),(35,19,'2024-08-04','Fixed turn signal malfunction',149.15),(36,19,'2024-04-16','Replaced windshield wiper motor',354.89),(37,19,'2024-10-06','Installed new power seat controls',456.25),(38,23,'2024-05-31','Replaced key fob battery',303.22),(39,23,'2025-03-05','Diagnosed and fixed short circuit',184.38),(40,23,'2024-10-29','Changed transmission fluid',496.90),(41,24,'2024-09-22','Replaced transmission filter',125.11),(42,24,'2024-06-26','Adjusted clutch cable',367.07),(43,24,'2024-04-16','Installed new clutch assembly',307.17),(44,25,'2024-07-25','Repaired automatic transmission slipping issue',483.71),(45,26,'2024-06-13','Replaced CV joint boot',469.35),(46,26,'2025-03-04','Changed differential fluid',219.66),(47,27,'2024-11-15','Installed new gearbox mount',333.52),(48,27,'2024-05-11','Fixed transmission fluid leak',440.61),(49,27,'2025-02-28','Replaced flywheel',173.97),(50,29,'2024-07-10','Rotated tires',418.78),(51,29,'2024-03-13','Replaced front brake pads',349.40),(52,31,'2024-07-10','Installed new rear brake discs',273.70),(53,31,'2024-04-27','Replaced power steering fluid',232.84),(54,31,'2024-11-07','Repaired power steering leak',163.14),(55,32,'2024-07-30','Installed new tie rods',394.54),(56,33,'2024-06-23','Aligned front wheels',356.24),(57,33,'2024-03-12','Replaced worn-out ball joints',366.99),(58,34,'2025-03-03','Fixed noisy suspension bushings',477.26),(59,34,'2024-12-23','Replaced shock absorbers',292.95),(60,34,'2024-12-30','Installed new sway bar links',490.44),(61,35,'2024-09-13','Repaired ABS system',387.91),(62,36,'2024-11-20','Replaced master brake cylinder',412.95),(63,36,'2024-06-20','Replaced brake calipers',213.81),(64,36,'2024-11-18','Repaired parking brake',110.91),(65,37,'2024-04-09','Front tire needs replacement',237.11),(66,37,'2025-01-13','Rear tires rotated for even wear',155.22),(67,39,'2025-02-10','Repaired tire puncture',492.56),(68,39,'2024-10-29','Installed new valve stem',110.25),(69,40,'2024-10-10','Balanced all four tires',292.69),(70,41,'2024-04-04','Replaced all-season tires',347.89),(71,41,'2025-02-13','Installed new spare tire',316.96),(72,43,'2024-08-20','Adjusted tire pressure',457.62),(73,43,'2024-06-18','Repaired TPMS sensor',394.40),(74,44,'2024-04-16','Fixed loose lug nuts',395.49),(75,44,'2024-07-02','Replaced radiator',288.23),(76,45,'2025-02-08','Installed new thermostat',245.69),(77,47,'2025-03-04','Flushed heater core',480.21),(78,49,'2024-11-24','Replaced radiator hose',137.36),(79,49,'2024-10-24','Fixed coolant leak',332.08),(80,49,'2024-09-07','Refilled and bled cooling system',234.57),(81,50,'2024-12-15','Repaired A/C compressor',257.38),(82,50,'2025-03-06','Installed new condenser fan',233.03),(83,50,'2024-10-13','Replaced heater blower motor',337.52);
/*!40000 ALTER TABLE `maintenance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotion`
--

DROP TABLE IF EXISTS `promotion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotion` (
  `promotion_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `discount_percentage` decimal(5,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `car_id` int DEFAULT NULL,
  `car_type_id` int DEFAULT NULL,
  PRIMARY KEY (`promotion_id`),
  UNIQUE KEY `code` (`code`),
  KEY `car_id` (`car_id`),
  KEY `car_type_id` (`car_type_id`),
  CONSTRAINT `promotion_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `car` (`car_id`),
  CONSTRAINT `promotion_ibfk_2` FOREIGN KEY (`car_type_id`) REFERENCES `car_type` (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotion`
--

LOCK TABLES `promotion` WRITE;
/*!40000 ALTER TABLE `promotion` DISABLE KEYS */;
INSERT INTO `promotion` VALUES (2,'PROMO77667',20.00,'2001-12-24','2030-12-24',38,3),(3,'PROMO71781',11.00,'2025-12-24','2026-12-24',10,2),(4,'PROMO98369',6.00,'2019-03-24','2022-07-25',39,1),(5,'PROMO43803',10.00,'2026-02-25','2034-09-25',6,2),(7,'PROMO97035',12.00,'2029-05-24','2030-02-26',16,2),(8,'PROMO43011',24.00,'2021-04-24','2025-09-25',28,3),(9,'PROMO50550',23.00,'2019-02-25','2021-11-25',8,2),(11,'PROMO79599',26.00,'2031-03-24','2034-06-25',40,1),(12,'PROMO01358',11.00,'2026-10-24','2030-06-25',25,2),(13,'PROMO75109',12.00,'2011-06-24','2023-06-25',39,2),(14,'PROMO23654',26.00,'2018-12-24','2025-11-25',16,3),(15,'PROMO66925',9.00,'2001-02-25','2002-11-25',11,2),(17,'PROMO98593',30.00,'2026-07-24','2027-07-25',3,2),(19,'PROMO42719',23.00,'2019-09-24','2020-08-25',45,1);
/*!40000 ALTER TABLE `promotion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental`
--

DROP TABLE IF EXISTS `rental`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental` (
  `rental_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `car_id` int DEFAULT NULL,
  `rental_date` date DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `status` enum('Active','Completed','Cancelled') DEFAULT 'Active',
  `staff_id` int DEFAULT NULL,
  PRIMARY KEY (`rental_id`),
  KEY `customer_id` (`customer_id`),
  KEY `car_id` (`car_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `rental_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `rental_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `car` (`car_id`),
  CONSTRAINT `rental_ibfk_3` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental`
--

LOCK TABLES `rental` WRITE;
/*!40000 ALTER TABLE `rental` DISABLE KEYS */;
INSERT INTO `rental` VALUES (1,20,37,'2025-01-02','2025-04-08','Active',3),(4,18,47,'2024-08-26','2025-04-08','Completed',6),(5,41,27,'2025-01-28','2025-03-28','Active',9),(10,42,25,'2024-12-15','2025-03-14','Completed',8),(11,15,41,'2024-06-28','2025-03-21','Completed',10),(13,20,28,'2024-12-05','2025-03-29','Completed',7),(17,32,10,'2024-03-21','2025-03-16','Active',6),(18,8,15,'2024-07-02','2025-04-10','Active',10),(22,19,41,'2025-03-07','2025-04-10','Active',9),(24,1,25,'2024-08-22','2025-04-11','Active',2),(27,36,31,'2024-08-31','2025-03-27','Completed',4),(28,16,24,'2025-02-03','2025-04-07','Completed',7),(29,14,5,'2024-08-07','2025-03-28','Completed',10),(30,10,30,'2025-02-06','2025-04-06','Active',2),(33,24,2,'2024-10-18','2025-03-13','Completed',1),(35,19,27,'2024-08-07','2025-03-23','Active',3),(37,5,30,'2024-12-27','2025-03-22','Active',1),(38,9,37,'2025-02-27','2025-03-31','Completed',10),(40,25,17,'2024-09-06','2025-04-11','Active',3),(43,17,16,'2024-12-07','2025-03-23','Active',10),(44,32,49,'2024-09-23','2025-04-01','Active',10),(46,2,34,'2024-12-11','2025-03-13','Active',7),(48,13,49,'2024-07-28','2025-03-18','Completed',6),(49,9,44,'2024-03-27','2025-03-29','Completed',3),(53,18,35,'2024-04-14','2025-04-02','Active',7),(55,15,31,'2024-03-22','2025-03-16','Completed',6),(56,42,16,'2024-05-21','2025-03-21','Active',5),(59,7,35,'2024-09-13','2025-04-05','Completed',9),(66,7,12,'2024-12-26','2025-03-18','Completed',4),(68,3,2,'2024-06-17','2025-03-26','Completed',5),(72,15,24,'2024-10-06','2025-04-05','Completed',3),(74,14,8,'2024-07-27','2025-04-08','Completed',9),(75,41,25,'2024-09-10','2025-04-01','Active',8),(76,27,7,'2024-07-05','2025-03-22','Active',10),(79,11,41,'2024-07-03','2025-03-13','Active',7),(82,28,35,'2025-02-26','2025-03-20','Completed',4),(85,12,34,'2024-12-26','2025-04-09','Completed',2),(87,31,49,'2024-10-29','2025-03-14','Completed',3),(91,28,3,'2024-03-18','2025-03-28','Completed',1),(94,21,50,'2024-07-04','2025-04-01','Active',4),(97,5,14,'2024-10-23','2025-03-20','Completed',5),(99,20,39,'2025-01-17','2025-03-19','Completed',9),(102,29,14,'2024-04-22','2025-03-18','Active',10),(104,24,15,'2024-11-01','2025-04-03','Completed',5),(106,9,11,'2024-11-08','2025-03-19','Completed',5),(107,20,21,'2024-12-25','2025-03-25','Completed',7),(110,33,48,'2024-07-19','2025-03-20','Active',9),(112,9,17,'2024-08-09','2025-04-07','Active',2),(115,28,15,'2024-09-24','2025-04-03','Completed',10),(118,18,4,'2024-11-23','2025-03-31','Active',5),(120,26,39,'2024-04-13','2025-03-20','Completed',10),(122,8,36,'2024-05-18','2025-04-02','Completed',3),(123,34,38,'2024-05-13','2025-04-07','Active',6),(124,19,14,'2024-08-14','2025-03-23','Completed',9),(125,3,3,'2024-08-06','2025-03-27','Completed',10),(128,5,12,'2025-01-20','2025-04-03','Completed',2),(132,7,4,'2024-05-21','2025-03-19','Completed',6),(135,6,24,'2024-08-25','2025-04-01','Completed',10),(136,11,12,'2024-08-17','2025-04-02','Completed',8),(143,25,33,'2024-06-24','2025-03-18','Active',1),(144,36,48,'2024-06-12','2025-03-23','Active',7),(147,27,1,'2024-05-01','2025-03-29','Active',8),(148,14,36,'2025-01-19','2025-04-08','Active',3),(152,14,32,'2024-05-25','2025-03-30','Active',3),(153,38,38,'2024-11-22','2025-03-27','Active',7),(162,41,49,'2024-08-21','2025-04-05','Completed',7),(163,38,40,'2024-11-10','2025-04-01','Completed',10),(165,35,8,'2024-10-20','2025-03-18','Completed',7),(168,40,26,'2025-02-06','2025-03-23','Active',5),(170,40,35,'2024-10-22','2025-04-01','Completed',2),(172,26,26,'2024-04-02','2025-03-28','Completed',7),(173,20,43,'2024-12-10','2025-04-02','Completed',5),(174,31,48,'2024-08-03','2025-03-28','Completed',8),(177,6,21,'2025-02-13','2025-04-08','Active',1),(178,34,45,'2024-03-17','2025-04-01','Completed',9),(179,15,15,'2024-06-25','2025-04-04','Active',5),(180,23,24,'2024-09-03','2025-03-24','Completed',5),(181,30,29,'2025-01-18','2025-04-09','Completed',1),(182,28,31,'2025-02-28','2025-03-14','Active',1),(185,5,43,'2024-11-23','2025-04-10','Completed',7),(189,29,11,'2025-01-15','2025-04-09','Active',7),(193,20,22,'2025-03-07','2025-03-16','Active',7),(194,41,33,'2025-03-03','2025-04-09','Completed',8),(195,28,32,'2024-05-24','2025-03-25','Completed',9),(197,5,24,'2024-03-18','2025-03-24','Active',3),(198,38,3,'2024-10-28','2025-04-10','Active',2),(200,1,2,'2024-12-03','2025-04-03','Completed',8);
/*!40000 ALTER TABLE `rental` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_insurance`
--

DROP TABLE IF EXISTS `rental_insurance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_insurance` (
  `rental_id` int NOT NULL,
  `insurance_id` int NOT NULL,
  PRIMARY KEY (`rental_id`,`insurance_id`),
  KEY `insurance_id` (`insurance_id`),
  CONSTRAINT `rental_insurance_ibfk_1` FOREIGN KEY (`rental_id`) REFERENCES `rental` (`rental_id`),
  CONSTRAINT `rental_insurance_ibfk_2` FOREIGN KEY (`insurance_id`) REFERENCES `insurance` (`insurance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_insurance`
--

LOCK TABLES `rental_insurance` WRITE;
/*!40000 ALTER TABLE `rental_insurance` DISABLE KEYS */;
INSERT INTO `rental_insurance` VALUES (4,1),(10,1),(11,1),(13,1),(24,1),(27,1),(28,1),(29,1),(33,1),(38,1),(48,1),(49,1),(55,1),(59,1),(66,1),(68,1),(72,1),(74,1),(82,1),(85,1),(87,1),(91,1),(97,1),(99,1),(104,1),(106,1),(107,1),(112,1),(115,1),(120,1),(122,1),(124,1),(125,1),(128,1),(132,1),(135,1),(136,1),(162,1),(163,1),(165,1),(1,2),(1,3),(4,3),(5,3),(17,3),(18,3),(22,3),(30,3),(35,3),(37,3),(40,3),(43,3),(44,3),(46,3),(53,3),(56,3),(75,3),(76,3),(79,3),(94,3),(102,3),(110,3),(118,3),(123,3),(143,3),(144,3),(147,3),(148,3),(152,3),(153,3);
/*!40000 ALTER TABLE `rental_insurance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `role` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `join_date` date NOT NULL,
  `login_time` datetime DEFAULT NULL,
  `logout_time` datetime DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Jenna Butler','Rental Agent','timothymartin@example.net','524-1444','$2b$12$vAScEj59GcN4qXNAA9Y8fu6dv.ZJpbinWo3VSkmCWUKbSQ0v2kUc.','2010-03-24',NULL,NULL,'Active'),(2,'William Lawson','Maintenance Technician','tracylester@example.com','779-713-2658','$2b$12$pCrghtgcZHIjbcrmVA3G2OxmgwbVuep0rn01aFhrz117OYMsG0zRC','2008-05-23',NULL,NULL,'Active'),(3,'Melissa Kelly','Rental Agent','rodriguezmichael@example.org','711-0260','$2b$12$wm1p5lJXXpDiMFYtj49O8.b6RoKmmD.UzCl.UwDZNE1O0vIMDbm6i','2011-07-24',NULL,NULL,'Active'),(4,'Kenneth Blackburn','Maintenance Technician','michaelellis@example.net','503-1911','$2b$12$2dNYR/8Ndv9NbZj9UnNHkegbumVfqsJmsRYwoaivJdJao3gFZYY6e','2007-07-24',NULL,NULL,'Active'),(5,'Michelle Gillespie','Manager','zyork@example.net','777-2084','$2b$12$euUULZfari6y3KHzawlnAeMHRCzMfeJvowPL1BUirTM5eMupZsfGi','2014-12-23',NULL,NULL,'Active'),(6,'Leslie Callahan','Maintenance Technician','valdezrose@example.com','411-6390','$2b$12$rwC53s9d4C0TcFjiXMve1ezW3pCqyRiuPJtyrULyWQIYyu3xMZDea','2018-03-24',NULL,NULL,'Active'),(7,'Deborah Mclean','Manager','jaybowen@example.com','704-291-9473','$2b$12$kMDmquMF1qg/feMXyleR5uXLxZICcIOnEqZASzi9Uk2DYDK3lZrlC','2006-07-23',NULL,NULL,'Active'),(8,'Miss Donna Bradley','Maintenance Technician','dsmith@example.net','515-711-6447','$2b$12$lo/n6gErNqtPUFVX.JholuxmG3MQm0xpQBErw78CASlnQZGV41FQO','2011-07-23',NULL,NULL,'Active'),(9,'Dr. Ryan Williamson','Manager','michael42@example.com','66-499-5476','$2b$12$0zp/DRII1uKiMyPNTJjvmOXmClH5mHjdPkqEZCPSjA5YZzqnyT2ay','2022-07-23',NULL,NULL,'Active'),(10,'Shannon Sullivan','Maintenance Technician','carolineharris@example.net','438.483.2226','$2b$12$ucAdq.5g04UbgThqWtOh4e/OP4zUjmVwGb2gL/rTCwnV7tSHs3jMq','2022-06-23',NULL,NULL,'Active');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'MDA_CPSC_500_1'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-21  2:16:30

-- Operations

-- DAILY OPERATIONS: CHECK ACTIVE PROMOTIONS AND ASSOCIATED CARS
SELECT p.code, p.discount_percentage, c.brand , c.model
FROM promotion p
JOIN car c ON p.car_id = c.car_id
WHERE CURDATE() BETWEEN p.start_date AND p.end_date;

-- DAILY OPERATIONS: CHECK CARS TO BE RETURNED TODAY
SELECT r.rental_id, c.car_id, c.brand, c.model, r.return_date, cu.name
FROM rental r
JOIN car c ON r.car_id = c.car_id
JOIN customer cu ON r.customer_id = cu.customer_id
WHERE r.return_date = CURDATE();

 -- DAILY OPERATIONS: SHOW CURRENT RENTED CARS
 SELECT c.car_id, c.brand, c.model, r.rental_date, r.return_date, cu.name
FROM rental r
JOIN car c ON r.car_id = c.car_id
JOIN customer cu ON r.customer_id = cu.customer_id
WHERE r.status = 'Active';

-- DAILY OPERATIONS: CHECK AVAILABLE CARS FOR RENT
SELECT * FROM car
WHERE status = 'Available';

-- OPERATIONS: ADDING NEW CAR
INSERT INTO car (brand, model, year, color, daily_rate, status, type_id)
VALUES ('Toyota', 'Corolla', 2023, 'Blue', 89.99, 'Available', 1);

-- OPERATIONS: ADDING A PROMOTION
INSERT INTO promotion (code, discount_percentage, start_date, end_date, car_id, car_type_id)
VALUES ('PROMO2025', 15.00, '2025-04-01', '2025-06-30', 5, 2);



-- REPORTS: REVENUE GENERATED IN MONTH
SELECT SUM(final_amount) AS total_revenue
FROM invoice
WHERE MONTH(issue_date) = MONTH(CURDATE()) AND YEAR(issue_date) = YEAR(CURDATE());

-- REPORTS: Most Rented Cars This Month
SELECT c.car_id, c.BRAND, c.model, COUNT(*) AS rental_count
FROM rental r
JOIN car c ON r.car_id = c.car_id
WHERE MONTH(r.rental_date) = MONTH(CURDATE()) AND YEAR(r.rental_date) = YEAR(CURDATE())
GROUP BY c.car_id
ORDER BY rental_count DESC;


-- REPORT: FIND MOST RENTED CAR OF ALL TIME
SELECT c.car_id, c.brand, c.model, COUNT(r.rental_id) AS rental_count
FROM car c
JOIN rental r ON c.car_id = r.car_id
GROUP BY c.car_id
ORDER BY rental_count DESC
LIMIT 10;

-- REPORT: Customers with Most Rentals
SELECT cu.customer_id, cu.name, COUNT(*) AS total_rentals
FROM rental r
JOIN customer cu ON r.customer_id = cu.customer_id
GROUP BY cu.customer_id
ORDER BY total_rentals DESC
LIMIT 10;


-- FINANCE/BILLING: Unpaid Invoices
SELECT * FROM invoice
WHERE status = 'Pending';

-- FINANCE/BILLING: Daily Income Report
SELECT DATE(issue_date) AS date, SUM(final_amount) AS daily_total
FROM invoice
WHERE issue_date >= CURDATE() - INTERVAL 7 DAY
GROUP BY DATE(issue_date)
ORDER BY DATE(issue_date);
