-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: localhost    Database: Myoffice_ACPD
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `myoffice_acpd`
--

DROP TABLE IF EXISTS `myoffice_acpd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `myoffice_acpd` (
  `ACPD_SID` char(20) NOT NULL,
  `ACPD_Cname` varchar(60) DEFAULT NULL,
  `ACPD_Ename` varchar(40) DEFAULT NULL,
  `ACPD_Sname` varchar(40) DEFAULT NULL,
  `ACPD_Email` varchar(60) DEFAULT NULL,
  `ACPD_Status` tinyint DEFAULT '0',
  `ACPD_Stop` tinyint(1) DEFAULT '0',
  `ACPD_StopMemo` varchar(60) DEFAULT NULL,
  `ACPD_LoginID` varchar(30) DEFAULT NULL,
  `ACPD_LoginPWD` varchar(60) DEFAULT NULL,
  `ACPD_Memo` varchar(600) DEFAULT NULL,
  `ACPD_NowDateTime` datetime DEFAULT CURRENT_TIMESTAMP,
  `ACPD_NowID` varchar(20) DEFAULT NULL,
  `ACPD_UPDDateTime` datetime DEFAULT CURRENT_TIMESTAMP,
  `ACPD_UPDID` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ACPD_SID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `myoffice_acpd`
--

LOCK TABLES `myoffice_acpd` WRITE;
/*!40000 ALTER TABLE `myoffice_acpd` DISABLE KEYS */;
INSERT INTO `myoffice_acpd` VALUES ('A0001001000000000001','王小明','Wang Ming','小明','wangming@example.com',0,0,NULL,'wangming','Password123!','正常狀態的一般用戶','2026-03-14 15:14:06','SYSTEM','2026-03-14 15:14:06','SYSTEM'),('A0001001000000000002','李美麗','Lee Beauty','美麗','leebeauty@example.com',1,0,NULL,'leebeauty','VipPass456!','VIP會員，享有進階功能','2026-03-14 15:14:06','SYSTEM','2026-03-14 15:14:06','SYSTEM'),('A0001001000000000003','陳管理','Chen Admin','管理','admin@example.com',2,0,NULL,'admin','Admin789!','系統管理員帳號','2026-03-14 15:14:06','SYSTEM','2026-03-14 15:14:06','SYSTEM'),('A0001001000000000004','張三','Zhang San','三哥','zhangsan@example.com',0,1,'用戶主動申請停用','zhangsan','Pass123!','已停用的帳號 - 主動停用','2026-03-14 15:14:06','SYSTEM','2026-03-14 15:14:06','ADMIN001'),('A0001001000000000005','趙四','Zhao Si','四爺','zhaosi@example.com',0,1,'違反使用條款，強制停用','zhaosi','Pass456!','因違規行為被停用','2026-03-14 15:14:06','SYSTEM','2026-03-14 15:14:06','ADMIN001');
/*!40000 ALTER TABLE `myoffice_acpd` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-14 16:15:17
