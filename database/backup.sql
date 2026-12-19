-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: espor_turnuva
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `espor_turnuva`
--

/*!40000 DROP DATABASE IF EXISTS `espor_turnuva`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `espor_turnuva` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */;

USE `espor_turnuva`;

--
-- Table structure for table `mac_sonuclari`
--

DROP TABLE IF EXISTS `mac_sonuclari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mac_sonuclari` (
  `mac_id` int(11) NOT NULL,
  `skor1` int(11) NOT NULL,
  `skor2` int(11) NOT NULL,
  `giris_zamani` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`mac_id`),
  CONSTRAINT `mac_sonuclari_ibfk_1` FOREIGN KEY (`mac_id`) REFERENCES `maclar` (`mac_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mac_sonuclari`
--

LOCK TABLES `mac_sonuclari` WRITE;
/*!40000 ALTER TABLE `mac_sonuclari` DISABLE KEYS */;
INSERT INTO `mac_sonuclari` VALUES (1,2,1,'2026-10-03 22:15:00'),(2,2,0,'2026-10-04 22:15:00'),(3,2,1,'2026-10-10 22:15:00'),(4,0,2,'2026-10-11 22:15:00'),(5,1,1,'2026-10-17 22:15:00'),(6,2,0,'2026-10-25 22:15:00'),(7,2,0,'2026-11-02 22:15:00'),(8,1,1,'2026-11-08 22:15:00'),(9,2,1,'2026-11-14 22:15:00'),(10,0,2,'2026-11-15 22:15:00'),(11,1,2,'2026-11-22 22:15:00'),(12,2,0,'2026-11-29 22:15:00'),(13,2,1,'2026-12-05 22:15:00'),(14,1,1,'2026-12-12 22:15:00'),(15,0,2,'2026-12-13 22:15:00'),(19,1,3,'2026-12-12 22:15:00'),(20,3,2,'2026-12-13 22:15:00'),(21,3,0,'2026-12-18 22:15:00');
/*!40000 ALTER TABLE `mac_sonuclari` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_sonuc_eklendi
AFTER INSERT ON mac_sonuclari
FOR EACH ROW
BEGIN
    CALL sp_puan_isle(NEW.mac_id, NEW.skor1, NEW.skor2, 1);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_sonuc_guncellendi
AFTER UPDATE ON mac_sonuclari
FOR EACH ROW
BEGIN
    CALL sp_puan_isle(OLD.mac_id, OLD.skor1, OLD.skor2, -1);
    CALL sp_puan_isle(NEW.mac_id, NEW.skor1, NEW.skor2, 1);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_sonuc_silindi
AFTER DELETE ON mac_sonuclari
FOR EACH ROW
BEGIN
    CALL sp_puan_isle(OLD.mac_id, OLD.skor1, OLD.skor2, -1);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `maclar`
--

DROP TABLE IF EXISTS `maclar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `maclar` (
  `mac_id` int(11) NOT NULL AUTO_INCREMENT,
  `turnuva_id` int(11) NOT NULL,
  `takim1_id` int(11) NOT NULL,
  `takim2_id` int(11) NOT NULL,
  `mac_tarihi` datetime NOT NULL,
  PRIMARY KEY (`mac_id`),
  KEY `takim1_id` (`takim1_id`),
  KEY `takim2_id` (`takim2_id`),
  KEY `idx_mac_turnuva_tarih` (`turnuva_id`,`mac_tarihi`),
  CONSTRAINT `maclar_ibfk_1` FOREIGN KEY (`turnuva_id`) REFERENCES `turnuvalar` (`turnuva_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `maclar_ibfk_2` FOREIGN KEY (`takim1_id`) REFERENCES `takimlar` (`takim_id`) ON UPDATE CASCADE,
  CONSTRAINT `maclar_ibfk_3` FOREIGN KEY (`takim2_id`) REFERENCES `takimlar` (`takim_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maclar`
--

LOCK TABLES `maclar` WRITE;
/*!40000 ALTER TABLE `maclar` DISABLE KEYS */;
INSERT INTO `maclar` VALUES (1,1,1,2,'2026-10-03 20:00:00'),(2,1,3,4,'2026-10-04 18:00:00'),(3,1,1,3,'2026-10-10 20:00:00'),(4,1,2,4,'2026-10-11 18:00:00'),(5,1,1,4,'2026-10-17 20:00:00'),(6,1,2,3,'2026-10-25 18:00:00'),(7,2,2,3,'2026-11-02 20:00:00'),(8,2,5,6,'2026-11-08 18:00:00'),(9,2,2,5,'2026-11-14 20:00:00'),(10,2,3,6,'2026-11-15 18:00:00'),(11,2,2,6,'2026-11-22 20:00:00'),(12,2,3,5,'2026-11-29 18:00:00'),(13,3,1,2,'2026-12-05 20:00:00'),(14,3,6,9,'2026-12-12 18:00:00'),(15,3,1,6,'2026-12-13 20:00:00'),(16,3,2,9,'2026-12-26 18:00:00'),(17,3,1,9,'2026-12-27 20:00:00'),(18,3,2,6,'2027-01-09 18:00:00'),(19,4,4,7,'2026-12-12 20:00:00'),(20,4,8,10,'2026-12-13 18:00:00'),(21,4,4,8,'2026-12-18 20:00:00'),(22,4,7,10,'2026-12-27 18:00:00'),(23,4,4,10,'2026-12-28 20:00:00'),(24,4,7,8,'2026-12-30 18:00:00'),(25,5,1,3,'2027-01-08 20:00:00'),(26,5,1,5,'2027-01-16 18:00:00'),(27,5,3,5,'2027-01-23 20:00:00');
/*!40000 ALTER TABLE `maclar` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_mac_kontrol
BEFORE INSERT ON maclar
FOR EACH ROW
BEGIN
    DECLARE v_kayitli INT;

    IF NEW.takim1_id = NEW.takim2_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bir takım kendisiyle maç yapamaz.';
    END IF;

    SELECT COUNT(*) INTO v_kayitli
    FROM turnuva_takimlari
    WHERE turnuva_id = NEW.turnuva_id AND takim_id IN (NEW.takim1_id, NEW.takim2_id);

    IF v_kayitli < 2 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'İki takım da bu turnuvaya kayıtlı olmalı.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM turnuvalar
                   WHERE turnuva_id = NEW.turnuva_id
                     AND DATE(NEW.mac_tarihi) BETWEEN baslangic_tarihi AND bitis_tarihi) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Maç tarihi turnuva tarihleri arasında olmalı.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_mac_guncelle_kontrol
BEFORE UPDATE ON maclar
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM mac_sonuclari WHERE mac_id = OLD.mac_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sonucu girilmiş maç değiştirilemez.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM turnuvalar
                   WHERE turnuva_id = NEW.turnuva_id
                     AND DATE(NEW.mac_tarihi) BETWEEN baslangic_tarihi AND bitis_tarihi) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Maç tarihi turnuva tarihleri arasında olmalı.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `oyuncu_arsiv`
--

DROP TABLE IF EXISTS `oyuncu_arsiv`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oyuncu_arsiv` (
  `arsiv_id` int(11) NOT NULL AUTO_INCREMENT,
  `oyuncu_id` int(11) NOT NULL,
  `kullanici_adi` varchar(30) NOT NULL,
  `ad_soyad` varchar(101) NOT NULL,
  `son_takim` varchar(60) DEFAULT NULL,
  `silinme_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`arsiv_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oyuncu_arsiv`
--

LOCK TABLES `oyuncu_arsiv` WRITE;
/*!40000 ALTER TABLE `oyuncu_arsiv` DISABLE KEYS */;
INSERT INTO `oyuncu_arsiv` VALUES (1,33,'GhostTR','Volkan Er','Toros Gaming','2026-09-20 11:05:00'),(2,34,'Mavis','Buse Tekin',NULL,'2026-10-01 16:40:00');
/*!40000 ALTER TABLE `oyuncu_arsiv` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oyuncular`
--

DROP TABLE IF EXISTS `oyuncular`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oyuncular` (
  `oyuncu_id` int(11) NOT NULL AUTO_INCREMENT,
  `takim_id` int(11) DEFAULT NULL,
  `kullanici_adi` varchar(30) NOT NULL,
  `ad` varchar(50) NOT NULL,
  `soyad` varchar(50) NOT NULL,
  `dogum_tarihi` date NOT NULL,
  `rol` varchar(30) NOT NULL DEFAULT 'Yedek',
  PRIMARY KEY (`oyuncu_id`),
  UNIQUE KEY `kullanici_adi` (`kullanici_adi`),
  KEY `takim_id` (`takim_id`),
  CONSTRAINT `oyuncular_ibfk_1` FOREIGN KEY (`takim_id`) REFERENCES `takimlar` (`takim_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oyuncular`
--

LOCK TABLES `oyuncular` WRITE;
/*!40000 ALTER TABLE `oyuncular` DISABLE KEYS */;
INSERT INTO `oyuncular` VALUES (1,1,'Kero','Kerem','Aslan','1998-01-01','Kaptan'),(2,1,'Emirhan35','Emir','Tunç','2005-06-12','Nişancı'),(3,1,'BaranX','Baran','Yıldız','2002-11-23','Destek'),(4,2,'Ardaflash','Arda','Keskin','1999-04-06','Kaptan'),(5,2,'Mertcan7','Mert','Uysal','2006-09-17','Nişancı'),(6,2,'Kaanon','Kaan','Erdem','2003-02-28','Destek'),(7,3,'Ecelia','Ece','Sönmez','2000-07-11','Kaptan'),(8,3,'YigitGG','Yiğit','Bulut','2007-12-22','Nişancı'),(9,3,'Tolgahan','Tolga','Işık','2004-05-05','Destek'),(10,4,'Selinight','Selin','Aksoy','2001-10-16','Kaptan'),(11,4,'Onurus','Onur','Çetin','1998-03-27','Nişancı'),(12,4,'Berkster','Berk','Güneş','2005-08-10','Destek'),(13,5,'Doruk1','Doruk','Şen','2002-01-21','Kaptan'),(14,5,'AlpWolf','Alp','Kurt','1999-06-04','Nişancı'),(15,5,'Melisma','Melis','Duran','2006-11-15','Destek'),(16,6,'Erenity','Eren','Taş','2003-04-26','Kaptan'),(17,6,'Batuflame','Batuhan','Ateş','2000-09-09','Nişancı'),(18,6,'Cemo','Cem','Yalçın','2007-02-20','Destek'),(19,7,'Iremix','İrem','Doğan','2004-07-03','Kaptan'),(20,7,'Furki','Furkan','Avcı','2001-12-14','Nişancı'),(21,7,'OguzK','Oğuz','Kaplan','1998-05-25','Destek'),(22,8,'Sarpedon','Sarp','Özkan','2005-10-08','Kaptan'),(23,8,'Defnella','Defne','Korkmaz','2002-03-19','Nişancı'),(24,8,'UmutR6','Umut','Sezer','1999-08-02','Destek'),(25,9,'KorayTR','Koray','Bozkurt','2006-01-13','Kaptan'),(26,9,'Tunax','Tuna','Acar','2003-06-24','Nişancı'),(27,9,'Burcu9','Burcu','Ekinci','2000-11-07','Destek'),(28,10,'Haliloji','Halil','Toprak','2007-04-18','Kaptan'),(29,10,'SerkoPro','Serkan','Polat','2004-09-01','Nişancı'),(30,10,'Nazgul','Naz','Yavuz','2001-02-12','Destek'),(31,NULL,'LeventG','Levent','Güler','1998-07-23','Yedek'),(32,NULL,'Pelinka','Pelin','Arı','2005-12-06','Yedek');
/*!40000 ALTER TABLE `oyuncular` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_oyuncu_arsivle
AFTER DELETE ON oyuncular
FOR EACH ROW
BEGIN
    INSERT INTO oyuncu_arsiv (oyuncu_id, kullanici_adi, ad_soyad, son_takim)
    VALUES (OLD.oyuncu_id, OLD.kullanici_adi, CONCAT(OLD.ad, ' ', OLD.soyad),
            (SELECT takim_adi FROM takimlar WHERE takim_id = OLD.takim_id));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `oyunlar`
--

DROP TABLE IF EXISTS `oyunlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oyunlar` (
  `oyun_id` int(11) NOT NULL AUTO_INCREMENT,
  `oyun_adi` varchar(50) NOT NULL,
  `tur` varchar(30) NOT NULL,
  PRIMARY KEY (`oyun_id`),
  UNIQUE KEY `oyun_adi` (`oyun_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oyunlar`
--

LOCK TABLES `oyunlar` WRITE;
/*!40000 ALTER TABLE `oyunlar` DISABLE KEYS */;
INSERT INTO `oyunlar` VALUES (1,'Valorant','FPS'),(2,'Counter-Strike 2','FPS'),(3,'League of Legends','MOBA'),(4,'Dota 2','MOBA'),(5,'Rocket League','Spor'),(6,'EA FC 26','Spor'),(7,'PUBG Mobile','Battle Royale'),(8,'Rainbow Six Siege','FPS'),(9,'Overwatch 2','FPS'),(10,'Tekken 8','Dövüş');
/*!40000 ALTER TABLE `oyunlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `puan_durumu`
--

DROP TABLE IF EXISTS `puan_durumu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `puan_durumu` (
  `turnuva_id` int(11) NOT NULL,
  `takim_id` int(11) NOT NULL,
  `galibiyet` int(11) NOT NULL DEFAULT 0,
  `beraberlik` int(11) NOT NULL DEFAULT 0,
  `maglubiyet` int(11) NOT NULL DEFAULT 0,
  `alinan_skor` int(11) NOT NULL DEFAULT 0,
  `verilen_skor` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`turnuva_id`,`takim_id`),
  CONSTRAINT `puan_durumu_ibfk_1` FOREIGN KEY (`turnuva_id`, `takim_id`) REFERENCES `turnuva_takimlari` (`turnuva_id`, `takim_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `puan_durumu`
--

LOCK TABLES `puan_durumu` WRITE;
/*!40000 ALTER TABLE `puan_durumu` DISABLE KEYS */;
INSERT INTO `puan_durumu` VALUES (1,1,2,1,0,5,3),(1,2,1,0,2,3,4),(1,3,1,0,2,3,4),(1,4,1,1,1,3,3),(2,2,2,0,1,5,3),(2,3,1,0,2,2,4),(2,5,0,1,2,2,5),(2,6,2,1,0,5,2),(3,1,1,0,1,2,3),(3,2,0,0,1,1,2),(3,6,1,1,0,3,1),(3,9,0,1,0,1,1),(4,4,1,0,1,4,3),(4,7,1,0,0,3,1),(4,8,1,0,1,3,5),(4,10,0,0,1,2,3),(5,1,0,0,0,0,0),(5,3,0,0,0,0,0),(5,5,0,0,0,0,0),(6,2,0,0,0,0,0),(6,9,0,0,0,0,0),(7,7,0,0,0,0,0),(7,8,0,0,0,0,0),(8,5,0,0,0,0,0),(8,10,0,0,0,0,0),(9,1,0,0,0,0,0),(9,2,0,0,0,0,0),(9,6,0,0,0,0,0),(9,9,0,0,0,0,0),(10,3,0,0,0,0,0);
/*!40000 ALTER TABLE `puan_durumu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `takimlar`
--

DROP TABLE IF EXISTS `takimlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `takimlar` (
  `takim_id` int(11) NOT NULL AUTO_INCREMENT,
  `takim_adi` varchar(60) NOT NULL,
  `kisa_ad` varchar(5) NOT NULL,
  `sehir` varchar(50) NOT NULL,
  `kurulus_yili` int(11) NOT NULL,
  `butce` decimal(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`takim_id`),
  UNIQUE KEY `takim_adi` (`takim_adi`),
  UNIQUE KEY `kisa_ad` (`kisa_ad`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `takimlar`
--

LOCK TABLES `takimlar` WRITE;
/*!40000 ALTER TABLE `takimlar` DISABLE KEYS */;
INSERT INTO `takimlar` VALUES (1,'Ege Kartalları','EGK','İzmir',2018,850000.00),(2,'Boğaz Esports','BGZ','İstanbul',2016,1200000.00),(3,'Ankara Bozkurtlar','ABK','Ankara',2017,640000.00),(4,'Karadeniz Fırtınası','KRF','Trabzon',2019,420000.00),(5,'Toros Gaming','TRS','Adana',2020,380000.00),(6,'Uludağ Wolves','ULW','Bursa',2018,510000.00),(7,'Akdeniz Sharks','AKS','Antalya',2021,295000.00),(8,'Kapadokya Esports','KPD','Nevşehir',2022,150000.00),(9,'Anadolu Phoenix','ANP','Eskişehir',2019,460000.00),(10,'Marmara Titans','MRT','Kocaeli',2020,330000.00),(11,'Van Gölü Gaming','VGG','Van',2023,90000.00);
/*!40000 ALTER TABLE `takimlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transferler`
--

DROP TABLE IF EXISTS `transferler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `transferler` (
  `transfer_id` int(11) NOT NULL AUTO_INCREMENT,
  `oyuncu_id` int(11) NOT NULL,
  `eski_takim_id` int(11) DEFAULT NULL,
  `yeni_takim_id` int(11) DEFAULT NULL,
  `ucret` decimal(12,2) NOT NULL DEFAULT 0.00,
  `transfer_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`transfer_id`),
  KEY `oyuncu_id` (`oyuncu_id`),
  KEY `eski_takim_id` (`eski_takim_id`),
  KEY `yeni_takim_id` (`yeni_takim_id`),
  KEY `idx_transfer_tarih` (`transfer_tarihi`),
  CONSTRAINT `transferler_ibfk_1` FOREIGN KEY (`oyuncu_id`) REFERENCES `oyuncular` (`oyuncu_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `transferler_ibfk_2` FOREIGN KEY (`eski_takim_id`) REFERENCES `takimlar` (`takim_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `transferler_ibfk_3` FOREIGN KEY (`yeni_takim_id`) REFERENCES `takimlar` (`takim_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transferler`
--

LOCK TABLES `transferler` WRITE;
/*!40000 ALTER TABLE `transferler` DISABLE KEYS */;
INSERT INTO `transferler` VALUES (1,4,NULL,1,10000.00,'2026-07-15 14:00:00'),(2,1,3,1,75000.00,'2026-08-02 14:00:00'),(3,5,NULL,2,0.00,'2026-08-05 14:00:00'),(4,8,1,3,60000.00,'2026-08-11 14:00:00'),(5,12,7,4,45000.00,'2026-08-14 14:00:00'),(6,13,NULL,5,15000.00,'2026-08-20 14:00:00'),(7,16,2,6,110000.00,'2026-08-27 14:00:00'),(8,19,5,7,30000.00,'2026-09-01 14:00:00'),(9,22,6,8,25000.00,'2026-09-03 14:00:00'),(10,25,10,9,52000.00,'2026-09-08 14:00:00'),(11,28,9,10,38000.00,'2026-09-09 14:00:00'),(12,4,1,2,95000.00,'2026-09-10 14:00:00');
/*!40000 ALTER TABLE `transferler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_transfer_kontrol
BEFORE INSERT ON transferler
FOR EACH ROW
BEGIN
    DECLARE v_takim INT;

    SELECT takim_id INTO v_takim FROM oyuncular WHERE oyuncu_id = NEW.oyuncu_id;

    
    IF v_takim <=> NEW.yeni_takim_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Oyuncu zaten bu durumda, transfer yapılamaz.';
    END IF;

    SET NEW.eski_takim_id = v_takim;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_transfer_yapildi
AFTER INSERT ON transferler
FOR EACH ROW
BEGIN
    UPDATE oyuncular SET takim_id = NEW.yeni_takim_id WHERE oyuncu_id = NEW.oyuncu_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `turnuva_takimlari`
--

DROP TABLE IF EXISTS `turnuva_takimlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `turnuva_takimlari` (
  `turnuva_id` int(11) NOT NULL,
  `takim_id` int(11) NOT NULL,
  `kayit_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`turnuva_id`,`takim_id`),
  KEY `takim_id` (`takim_id`),
  CONSTRAINT `turnuva_takimlari_ibfk_1` FOREIGN KEY (`turnuva_id`) REFERENCES `turnuvalar` (`turnuva_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `turnuva_takimlari_ibfk_2` FOREIGN KEY (`takim_id`) REFERENCES `takimlar` (`takim_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turnuva_takimlari`
--

LOCK TABLES `turnuva_takimlari` WRITE;
/*!40000 ALTER TABLE `turnuva_takimlari` DISABLE KEYS */;
INSERT INTO `turnuva_takimlari` VALUES (1,1,'2026-09-11 10:30:00'),(1,2,'2026-09-12 11:30:00'),(1,3,'2026-09-13 12:30:00'),(1,4,'2026-09-14 13:30:00'),(2,2,'2026-10-11 10:30:00'),(2,3,'2026-10-12 11:30:00'),(2,5,'2026-10-13 12:30:00'),(2,6,'2026-10-14 13:30:00'),(3,1,'2026-11-11 10:30:00'),(3,2,'2026-11-12 11:30:00'),(3,6,'2026-11-13 12:30:00'),(3,9,'2026-11-14 13:30:00'),(4,4,'2026-11-11 10:30:00'),(4,7,'2026-11-12 11:30:00'),(4,8,'2026-11-13 12:30:00'),(4,10,'2026-11-14 13:30:00'),(5,1,'2026-12-01 10:30:00'),(5,3,'2026-12-02 11:30:00'),(5,5,'2026-12-03 12:30:00'),(6,2,'2026-12-01 10:30:00'),(6,9,'2026-12-02 11:30:00'),(7,7,'2026-12-01 10:30:00'),(7,8,'2026-12-02 11:30:00'),(8,5,'2026-12-01 10:30:00'),(8,10,'2026-12-02 11:30:00'),(9,1,'2026-12-01 10:30:00'),(9,2,'2026-12-02 11:30:00'),(9,6,'2026-12-03 12:30:00'),(9,9,'2026-12-04 13:30:00'),(10,3,'2026-12-01 10:30:00');
/*!40000 ALTER TABLE `turnuva_takimlari` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_kayit_kontrol
BEFORE INSERT ON turnuva_takimlari
FOR EACH ROW
BEGIN
    DECLARE v_kontenjan INT;
    DECLARE v_bitis DATE;
    DECLARE v_kayitli INT;

    SELECT kontenjan, bitis_tarihi INTO v_kontenjan, v_bitis
    FROM turnuvalar WHERE turnuva_id = NEW.turnuva_id;

    SELECT COUNT(*) INTO v_kayitli
    FROM turnuva_takimlari WHERE turnuva_id = NEW.turnuva_id;

    IF v_bitis < CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bitmiş turnuvaya takım kaydedilemez.';
    END IF;
    IF v_kayitli >= v_kontenjan THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Turnuvanın kontenjanı dolu.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_kayit_puan_ac
AFTER INSERT ON turnuva_takimlari
FOR EACH ROW
BEGIN
    INSERT INTO puan_durumu (turnuva_id, takim_id) VALUES (NEW.turnuva_id, NEW.takim_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_kayit_sil_kontrol
BEFORE DELETE ON turnuva_takimlari
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM maclar
               WHERE turnuva_id = OLD.turnuva_id
                 AND (takim1_id = OLD.takim_id OR takim2_id = OLD.takim_id)) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bu takımın turnuvada maçı var, kaydı silinemez.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `turnuvalar`
--

DROP TABLE IF EXISTS `turnuvalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `turnuvalar` (
  `turnuva_id` int(11) NOT NULL AUTO_INCREMENT,
  `oyun_id` int(11) NOT NULL,
  `turnuva_adi` varchar(80) NOT NULL,
  `baslangic_tarihi` date NOT NULL,
  `bitis_tarihi` date NOT NULL,
  `odul` decimal(12,2) NOT NULL DEFAULT 0.00,
  `kontenjan` int(11) NOT NULL DEFAULT 8,
  PRIMARY KEY (`turnuva_id`),
  UNIQUE KEY `turnuva_adi` (`turnuva_adi`),
  KEY `oyun_id` (`oyun_id`),
  CONSTRAINT `turnuvalar_ibfk_1` FOREIGN KEY (`oyun_id`) REFERENCES `oyunlar` (`oyun_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turnuvalar`
--

LOCK TABLES `turnuvalar` WRITE;
/*!40000 ALTER TABLE `turnuvalar` DISABLE KEYS */;
INSERT INTO `turnuvalar` VALUES (1,1,'Valorant Sonbahar Kupası','2026-10-03','2026-10-25',100000.00,4),(2,2,'CS2 Anadolu Ligi','2026-11-02','2026-11-29',150000.00,6),(3,3,'LoL Kış Şampiyonası','2026-12-05','2027-01-10',200000.00,8),(4,5,'Rocket League Aralık Kupası','2026-12-12','2026-12-30',40000.00,4),(5,1,'Valorant Yeni Yıl Turnuvası','2027-01-08','2027-01-31',120000.00,8),(6,4,'Dota 2 Ege Open','2027-01-15','2027-02-07',90000.00,6),(7,6,'EA FC Üniversite Kupası','2027-02-01','2027-02-14',25000.00,8),(8,7,'PUBG Mobile Türkiye Serisi','2027-02-10','2027-03-01',80000.00,10),(9,8,'R6 Siege Bahar Ligi','2027-03-06','2027-04-04',60000.00,4),(10,10,'Tekken 8 Ankara Masters','2027-03-20','2027-03-22',20000.00,8);
/*!40000 ALTER TABLE `turnuvalar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vw_mac_detay`
--

DROP TABLE IF EXISTS `vw_mac_detay`;
/*!50001 DROP VIEW IF EXISTS `vw_mac_detay`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_mac_detay` AS SELECT
 1 AS `mac_id`,
  1 AS `turnuva_id`,
  1 AS `turnuva_adi`,
  1 AS `mac_tarihi`,
  1 AS `takim1`,
  1 AS `takim2`,
  1 AS `skor1`,
  1 AS `skor2` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_puan_durumu`
--

DROP TABLE IF EXISTS `vw_puan_durumu`;
/*!50001 DROP VIEW IF EXISTS `vw_puan_durumu`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_puan_durumu` AS SELECT
 1 AS `turnuva_id`,
  1 AS `takim_id`,
  1 AS `takim_adi`,
  1 AS `oynanan`,
  1 AS `galibiyet`,
  1 AS `beraberlik`,
  1 AS `maglubiyet`,
  1 AS `alinan_skor`,
  1 AS `verilen_skor`,
  1 AS `averaj`,
  1 AS `puan` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'espor_turnuva'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_arsiv_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_arsiv_listele`()
BEGIN
    SELECT kullanici_adi, ad_soyad, son_takim, silinme_tarihi
    FROM oyuncu_arsiv
    ORDER BY silinme_tarihi DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_basarili_takimlar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_basarili_takimlar`()
BEGIN
    SELECT t.takim_adi, COUNT(*) AS turnuva_sayisi,
           SUM(p.galibiyet) AS toplam_galibiyet,
           SUM(p.alinan_skor) AS toplam_skor
    FROM puan_durumu p
    INNER JOIN takimlar t ON t.takim_id = p.takim_id
    GROUP BY t.takim_id, t.takim_adi
    HAVING SUM(p.galibiyet) >= 2
    ORDER BY toplam_galibiyet DESC, toplam_skor DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_kayit_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_kayit_sil`(IN p_turnuva_id INT, IN p_takim_id INT)
BEGIN
    DELETE FROM turnuva_takimlari
    WHERE turnuva_id = p_turnuva_id AND takim_id = p_takim_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mac_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mac_ekle`(
    IN p_turnuva_id INT, IN p_takim1_id INT, IN p_takim2_id INT, IN p_mac_tarihi DATETIME
)
BEGIN
    INSERT INTO maclar (turnuva_id, takim1_id, takim2_id, mac_tarihi)
    VALUES (p_turnuva_id, p_takim1_id, p_takim2_id, p_mac_tarihi);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mac_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mac_listele`(IN p_turnuva_id INT)
BEGIN
    SELECT mac_id, mac_tarihi, takim1, takim2, skor1, skor2
    FROM vw_mac_detay
    WHERE turnuva_id = p_turnuva_id
    ORDER BY mac_tarihi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mac_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mac_sil`(IN p_mac_id INT)
BEGIN
    DELETE FROM maclar WHERE mac_id = p_mac_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mac_tarih_guncelle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mac_tarih_guncelle`(IN p_mac_id INT, IN p_mac_tarihi DATETIME)
BEGIN
    UPDATE maclar SET mac_tarihi = p_mac_tarihi WHERE mac_id = p_mac_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyuncu_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyuncu_ekle`(
    IN p_kullanici_adi VARCHAR(30), IN p_ad VARCHAR(50), IN p_soyad VARCHAR(50),
    IN p_dogum_tarihi DATE, IN p_rol VARCHAR(30)
)
BEGIN
    INSERT INTO oyuncular (kullanici_adi, ad, soyad, dogum_tarihi, rol)
    VALUES (p_kullanici_adi, p_ad, p_soyad, p_dogum_tarihi, p_rol);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyuncu_guncelle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyuncu_guncelle`(
    IN p_oyuncu_id INT, IN p_kullanici_adi VARCHAR(30), IN p_ad VARCHAR(50),
    IN p_soyad VARCHAR(50), IN p_dogum_tarihi DATE, IN p_rol VARCHAR(30)
)
BEGIN
    UPDATE oyuncular
    SET kullanici_adi = p_kullanici_adi, ad = p_ad, soyad = p_soyad,
        dogum_tarihi = p_dogum_tarihi, rol = p_rol
    WHERE oyuncu_id = p_oyuncu_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyuncu_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyuncu_listele`()
BEGIN
    SELECT o.oyuncu_id, o.kullanici_adi, o.ad, o.soyad, o.dogum_tarihi, o.rol,
           o.takim_id, t.takim_adi
    FROM oyuncular o
    LEFT JOIN takimlar t ON t.takim_id = o.takim_id
    ORDER BY o.kullanici_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyuncu_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyuncu_sil`(IN p_oyuncu_id INT)
BEGIN
    DELETE FROM oyuncular WHERE oyuncu_id = p_oyuncu_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_oyun_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_oyun_listele`()
BEGIN
    SELECT oyun_id, oyun_adi, tur FROM oyunlar ORDER BY oyun_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pahali_transferler` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pahali_transferler`()
BEGIN
    SELECT o.kullanici_adi, y.takim_adi AS yeni_takim, tr.ucret
    FROM transferler tr
    INNER JOIN oyuncular o ON o.oyuncu_id = tr.oyuncu_id
    LEFT JOIN takimlar y ON y.takim_id = tr.yeni_takim_id
    WHERE tr.ucret > (SELECT AVG(ucret) FROM transferler WHERE ucret > 0)
    ORDER BY tr.ucret DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_puan_durumu` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_puan_durumu`(IN p_turnuva_id INT)
BEGIN
    SELECT takim_id, takim_adi, oynanan, galibiyet, beraberlik, maglubiyet,
           alinan_skor, verilen_skor, averaj, puan
    FROM vw_puan_durumu
    WHERE turnuva_id = p_turnuva_id
    ORDER BY puan DESC, averaj DESC, alinan_skor DESC, takim_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_puan_isle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_puan_isle`(IN p_mac_id INT, IN p_skor1 INT, IN p_skor2 INT, IN p_yon INT)
BEGIN
    DECLARE v_turnuva INT;
    DECLARE v_takim1 INT;
    DECLARE v_takim2 INT;

    SELECT turnuva_id, takim1_id, takim2_id INTO v_turnuva, v_takim1, v_takim2
    FROM maclar WHERE mac_id = p_mac_id;

    UPDATE puan_durumu
    SET galibiyet    = galibiyet  + IF(p_skor1 > p_skor2, p_yon, 0),
        beraberlik   = beraberlik + IF(p_skor1 = p_skor2, p_yon, 0),
        maglubiyet   = maglubiyet + IF(p_skor1 < p_skor2, p_yon, 0),
        alinan_skor  = alinan_skor  + p_skor1 * p_yon,
        verilen_skor = verilen_skor + p_skor2 * p_yon
    WHERE turnuva_id = v_turnuva AND takim_id = v_takim1;

    UPDATE puan_durumu
    SET galibiyet    = galibiyet  + IF(p_skor2 > p_skor1, p_yon, 0),
        beraberlik   = beraberlik + IF(p_skor2 = p_skor1, p_yon, 0),
        maglubiyet   = maglubiyet + IF(p_skor2 < p_skor1, p_yon, 0),
        alinan_skor  = alinan_skor  + p_skor2 * p_yon,
        verilen_skor = verilen_skor + p_skor1 * p_yon
    WHERE turnuva_id = v_turnuva AND takim_id = v_takim2;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_sonuc_kaydet` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_sonuc_kaydet`(IN p_mac_id INT, IN p_skor1 INT, IN p_skor2 INT)
BEGIN
    IF p_skor1 < 0 OR p_skor2 < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Skor negatif olamaz.';
    END IF;

    IF EXISTS (SELECT 1 FROM mac_sonuclari WHERE mac_id = p_mac_id) THEN
        UPDATE mac_sonuclari SET skor1 = p_skor1, skor2 = p_skor2 WHERE mac_id = p_mac_id;
    ELSE
        INSERT INTO mac_sonuclari (mac_id, skor1, skor2) VALUES (p_mac_id, p_skor1, p_skor2);
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_sonuc_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_sonuc_sil`(IN p_mac_id INT)
BEGIN
    DELETE FROM mac_sonuclari WHERE mac_id = p_mac_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_takim_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_takim_ekle`(
    IN p_takim_adi VARCHAR(60), IN p_kisa_ad VARCHAR(5), IN p_sehir VARCHAR(50),
    IN p_kurulus_yili INT, IN p_butce DECIMAL(12,2)
)
BEGIN
    INSERT INTO takimlar (takim_adi, kisa_ad, sehir, kurulus_yili, butce)
    VALUES (p_takim_adi, p_kisa_ad, p_sehir, p_kurulus_yili, p_butce);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_takim_guncelle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_takim_guncelle`(
    IN p_takim_id INT, IN p_takim_adi VARCHAR(60), IN p_kisa_ad VARCHAR(5),
    IN p_sehir VARCHAR(50), IN p_kurulus_yili INT, IN p_butce DECIMAL(12,2)
)
BEGIN
    UPDATE takimlar
    SET takim_adi = p_takim_adi, kisa_ad = p_kisa_ad, sehir = p_sehir,
        kurulus_yili = p_kurulus_yili, butce = p_butce
    WHERE takim_id = p_takim_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_takim_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_takim_listele`()
BEGIN
    SELECT t.takim_id, t.takim_adi, t.kisa_ad, t.sehir, t.kurulus_yili, t.butce,
           COUNT(o.oyuncu_id) AS oyuncu_sayisi
    FROM takimlar t
    LEFT JOIN oyuncular o ON o.takim_id = t.takim_id
    GROUP BY t.takim_id, t.takim_adi, t.kisa_ad, t.sehir, t.kurulus_yili, t.butce
    ORDER BY t.takim_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_takim_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_takim_sil`(IN p_takim_id INT)
BEGIN
    DELETE FROM takimlar WHERE takim_id = p_takim_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_transfer_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_transfer_listele`()
BEGIN
    SELECT tr.transfer_id, o.kullanici_adi, e.takim_adi AS eski_takim,
           y.takim_adi AS yeni_takim, tr.ucret, tr.transfer_tarihi
    FROM transferler tr
    INNER JOIN oyuncular o ON o.oyuncu_id = tr.oyuncu_id
    LEFT JOIN takimlar e ON e.takim_id = tr.eski_takim_id
    LEFT JOIN takimlar y ON y.takim_id = tr.yeni_takim_id
    ORDER BY tr.transfer_tarihi DESC, tr.transfer_id DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_transfer_raporu` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_transfer_raporu`(IN p_baslangic DATE, IN p_bitis DATE)
BEGIN
    SELECT tr.transfer_tarihi, o.kullanici_adi, y.takim_adi AS yeni_takim, tr.ucret
    FROM transferler tr
    INNER JOIN oyuncular o ON o.oyuncu_id = tr.oyuncu_id
    LEFT JOIN takimlar y ON y.takim_id = tr.yeni_takim_id
    WHERE tr.transfer_tarihi >= p_baslangic
      AND tr.transfer_tarihi < p_bitis + INTERVAL 1 DAY
    ORDER BY tr.transfer_tarihi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_transfer_yap` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_transfer_yap`(
    IN p_oyuncu_id INT, IN p_yeni_takim_id INT, IN p_ucret DECIMAL(12,2)
)
BEGIN
    DECLARE v_eski_takim INT;
    DECLARE v_butce DECIMAL(12,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_ucret < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Transfer ücreti negatif olamaz.';
    END IF;
    IF p_yeni_takim_id IS NULL AND p_ucret > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Serbest bırakılan oyuncu için ücret girilemez.';
    END IF;

    START TRANSACTION;

    SELECT takim_id INTO v_eski_takim
    FROM oyuncular WHERE oyuncu_id = p_oyuncu_id FOR UPDATE;

    IF p_yeni_takim_id IS NOT NULL THEN
        SELECT butce INTO v_butce
        FROM takimlar WHERE takim_id = p_yeni_takim_id FOR UPDATE;

        IF v_butce < p_ucret THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Takımın bütçesi bu transfer için yetersiz.';
        END IF;

        UPDATE takimlar SET butce = butce - p_ucret WHERE takim_id = p_yeni_takim_id;
        UPDATE takimlar SET butce = butce + p_ucret WHERE takim_id = v_eski_takim;
    END IF;

    INSERT INTO transferler (oyuncu_id, yeni_takim_id, ucret)
    VALUES (p_oyuncu_id, p_yeni_takim_id, p_ucret);

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_turnuvasiz_takimlar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_turnuvasiz_takimlar`()
BEGIN
    SELECT takim_adi, sehir
    FROM takimlar
    WHERE takim_id NOT IN (SELECT takim_id FROM turnuva_takimlari)
    ORDER BY takim_adi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_turnuvaya_kaydet` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_turnuvaya_kaydet`(IN p_turnuva_id INT, IN p_takim_id INT)
BEGIN
    INSERT INTO turnuva_takimlari (turnuva_id, takim_id) VALUES (p_turnuva_id, p_takim_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_turnuva_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_turnuva_ekle`(
    IN p_oyun_id INT, IN p_turnuva_adi VARCHAR(80), IN p_baslangic DATE,
    IN p_bitis DATE, IN p_odul DECIMAL(12,2), IN p_kontenjan INT
)
BEGIN
    IF p_bitis < p_baslangic THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bitiş tarihi başlangıçtan önce olamaz.';
    END IF;

    INSERT INTO turnuvalar (oyun_id, turnuva_adi, baslangic_tarihi, bitis_tarihi, odul, kontenjan)
    VALUES (p_oyun_id, p_turnuva_adi, p_baslangic, p_bitis, p_odul, p_kontenjan);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_turnuva_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_turnuva_listele`()
BEGIN
    SELECT tu.turnuva_id, tu.turnuva_adi, oy.oyun_adi, tu.baslangic_tarihi, tu.bitis_tarihi,
           tu.odul, tu.kontenjan, COUNT(k.takim_id) AS takim_sayisi,
           CASE
               WHEN CURDATE() < tu.baslangic_tarihi THEN 'Başlamadı'
               WHEN CURDATE() > tu.bitis_tarihi THEN 'Bitti'
               ELSE 'Devam ediyor'
           END AS durum
    FROM turnuvalar tu
    INNER JOIN oyunlar oy ON oy.oyun_id = tu.oyun_id
    LEFT JOIN turnuva_takimlari k ON k.turnuva_id = tu.turnuva_id
    GROUP BY tu.turnuva_id, tu.turnuva_adi, oy.oyun_adi, tu.baslangic_tarihi,
             tu.bitis_tarihi, tu.odul, tu.kontenjan
    ORDER BY tu.baslangic_tarihi;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_turnuva_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_turnuva_sil`(IN p_turnuva_id INT)
BEGIN
    DELETE FROM turnuvalar WHERE turnuva_id = p_turnuva_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `espor_turnuva`
--

USE `espor_turnuva`;

--
-- Final view structure for view `vw_mac_detay`
--

/*!50001 DROP VIEW IF EXISTS `vw_mac_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_mac_detay` AS select `m`.`mac_id` AS `mac_id`,`m`.`turnuva_id` AS `turnuva_id`,`tu`.`turnuva_adi` AS `turnuva_adi`,`m`.`mac_tarihi` AS `mac_tarihi`,`t1`.`takim_adi` AS `takim1`,`t2`.`takim_adi` AS `takim2`,`s`.`skor1` AS `skor1`,`s`.`skor2` AS `skor2` from ((((`maclar` `m` join `turnuvalar` `tu` on(`tu`.`turnuva_id` = `m`.`turnuva_id`)) join `takimlar` `t1` on(`t1`.`takim_id` = `m`.`takim1_id`)) join `takimlar` `t2` on(`t2`.`takim_id` = `m`.`takim2_id`)) left join `mac_sonuclari` `s` on(`s`.`mac_id` = `m`.`mac_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_puan_durumu`
--

/*!50001 DROP VIEW IF EXISTS `vw_puan_durumu`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_puan_durumu` AS select `p`.`turnuva_id` AS `turnuva_id`,`p`.`takim_id` AS `takim_id`,`t`.`takim_adi` AS `takim_adi`,`p`.`galibiyet` + `p`.`beraberlik` + `p`.`maglubiyet` AS `oynanan`,`p`.`galibiyet` AS `galibiyet`,`p`.`beraberlik` AS `beraberlik`,`p`.`maglubiyet` AS `maglubiyet`,`p`.`alinan_skor` AS `alinan_skor`,`p`.`verilen_skor` AS `verilen_skor`,`p`.`alinan_skor` - `p`.`verilen_skor` AS `averaj`,`p`.`galibiyet` * 3 + `p`.`beraberlik` AS `puan` from (`puan_durumu` `p` join `takimlar` `t` on(`t`.`takim_id` = `p`.`takim_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
