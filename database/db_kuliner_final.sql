CREATE DATABASE  IF NOT EXISTS `db_kuliner_final` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_kuliner_final`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: db_kuliner_final
-- ------------------------------------------------------
-- Server version	8.4.11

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
-- Table structure for table `detail_pesanan`
--

DROP TABLE IF EXISTS `detail_pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_pesanan` (
  `No_Nota` varchar(20) NOT NULL,
  `ID_Menu` varchar(10) NOT NULL,
  `Qty` int NOT NULL,
  `Harga_Satuan` int NOT NULL,
  PRIMARY KEY (`No_Nota`,`ID_Menu`),
  KEY `fk_detail_menu` (`ID_Menu`),
  CONSTRAINT `fk_detail_menu` FOREIGN KEY (`ID_Menu`) REFERENCES `menu` (`ID_Menu`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`No_Nota`) REFERENCES `pesanan` (`No_Nota`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detail_pesanan_chk_1` CHECK ((`Qty` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pesanan`
--

LOCK TABLES `detail_pesanan` WRITE;
/*!40000 ALTER TABLE `detail_pesanan` DISABLE KEYS */;
INSERT INTO `detail_pesanan` VALUES ('N-001','M01',2,15000),('N-001','S01',1,10000),('N-002','A01',1,12000),('N-003','D01',2,5000),('N-003','M02',2,15000),('N-004','M01',3,15000),('N-005','S02',2,9000),('N-006','A01',2,12000),('N-006','D02',2,6000),('N-007','M02',4,15000),('N-007','S01',2,10000),('N-008','D01',5,5000),('N-009','D03',1,7000),('N-010','M01',1,15000),('N-010','M02',1,15000),('N-011','A01',1,12000);
/*!40000 ALTER TABLE `detail_pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jenis_menu`
--

DROP TABLE IF EXISTS `jenis_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_menu` (
  `ID_Jenis` varchar(10) NOT NULL,
  `ID_Kat` varchar(10) NOT NULL,
  `Nama_Jenis` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_Jenis`),
  KEY `fk_jenis_kategori` (`ID_Kat`),
  CONSTRAINT `fk_jenis_kategori` FOREIGN KEY (`ID_Kat`) REFERENCES `kategori_menu` (`ID_Kat`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis_menu`
--

LOCK TABLES `jenis_menu` WRITE;
/*!40000 ALTER TABLE `jenis_menu` DISABLE KEYS */;
INSERT INTO `jenis_menu` VALUES ('J01','K01','Mie Hompimpa'),('J02','K01','Mie Gacoan'),('J03','K03','Udang Rambutan'),('J04','K03','Pangsit Goreng'),('J05','K01','Ayam Geprek'),('J06','K02','Es Teh'),('J07','K02','Es Jeruk'),('J08','K02','Es Cincau');
/*!40000 ALTER TABLE `jenis_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategori_menu`
--

DROP TABLE IF EXISTS `kategori_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategori_menu` (
  `ID_Kat` varchar(10) NOT NULL,
  `Nama_Kat` varchar(30) NOT NULL,
  PRIMARY KEY (`ID_Kat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori_menu`
--

LOCK TABLES `kategori_menu` WRITE;
/*!40000 ALTER TABLE `kategori_menu` DISABLE KEYS */;
INSERT INTO `kategori_menu` VALUES ('K01','Utama'),('K02','Minum'),('K03','Side');
/*!40000 ALTER TABLE `kategori_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layanan`
--

DROP TABLE IF EXISTS `layanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layanan` (
  `ID_Layanan` varchar(10) NOT NULL,
  `Nama_Lyn` varchar(20) NOT NULL,
  PRIMARY KEY (`ID_Layanan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layanan`
--

LOCK TABLES `layanan` WRITE;
/*!40000 ALTER TABLE `layanan` DISABLE KEYS */;
INSERT INTO `layanan` VALUES ('L01','Dine-In'),('L02','Takeaway');
/*!40000 ALTER TABLE `layanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `level`
--

DROP TABLE IF EXISTS `level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `level` (
  `ID_Level` varchar(10) NOT NULL,
  `Nama_Level` varchar(20) NOT NULL,
  `Kategori_Level` varchar(20) NOT NULL,
  PRIMARY KEY (`ID_Level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `level`
--

LOCK TABLES `level` WRITE;
/*!40000 ALTER TABLE `level` DISABLE KEYS */;
INSERT INTO `level` VALUES ('L01','Satu','Pedas'),('L02','Dua','Pedas'),('L03','Kecil','Cup'),('L04','Tiga','Pedas'),('L05','Besar','Cup');
/*!40000 ALTER TABLE `level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meja`
--

DROP TABLE IF EXISTS `meja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meja` (
  `Meja` varchar(10) NOT NULL,
  `Kapasitas` varchar(20) NOT NULL,
  PRIMARY KEY (`Meja`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meja`
--

LOCK TABLES `meja` WRITE;
/*!40000 ALTER TABLE `meja` DISABLE KEYS */;
INSERT INTO `meja` VALUES ('M-01','2 Org'),('M-02','2 Org'),('M-03','2 Org'),('M-04','4 Org'),('M-05','4 Org'),('M-06','6 Org'),('M-07','4 Org');
/*!40000 ALTER TABLE `meja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `ID_Menu` varchar(10) NOT NULL,
  `ID_Jenis` varchar(10) NOT NULL,
  `ID_Level` varchar(10) DEFAULT NULL,
  `Harga` int NOT NULL,
  PRIMARY KEY (`ID_Menu`),
  KEY `fk_menu_jenis` (`ID_Jenis`),
  KEY `fk_menu_level` (`ID_Level`),
  CONSTRAINT `fk_menu_jenis` FOREIGN KEY (`ID_Jenis`) REFERENCES `jenis_menu` (`ID_Jenis`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_menu_level` FOREIGN KEY (`ID_Level`) REFERENCES `level` (`ID_Level`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES ('A01','J05','L04',12000),('D01','J06','L05',5000),('D02','J07','L05',6000),('D03','J08','L05',7000),('M01','J01','L01',15000),('M02','J02','L04',15000),('S01','J03',NULL,10000),('S02','J04',NULL,9000);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pegawai`
--

DROP TABLE IF EXISTS `pegawai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pegawai` (
  `ID_Ksr` varchar(10) NOT NULL,
  `Nama_Ksr` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_Ksr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pegawai`
--

LOCK TABLES `pegawai` WRITE;
/*!40000 ALTER TABLE `pegawai` DISABLE KEYS */;
INSERT INTO `pegawai` VALUES ('KS01','Raka'),('KS02','Keisya'),('KS03','Gilang');
/*!40000 ALTER TABLE `pegawai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelanggan`
--

DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pelanggan` (
  `ID_Plg` varchar(10) NOT NULL,
  `Nama_Plg` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_Plg`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan`
--

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` VALUES ('P01','Bima'),('P02','Ubai'),('P03','Andi'),('P04','Siska'),('P05','Dika'),('P06','Rini'),('P07','Tono'),('P08','Maya'),('P09','Yudi');
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembayaran` (
  `ID_Pembayaran` varchar(20) NOT NULL,
  `No_Nota` varchar(20) NOT NULL,
  `Total` int NOT NULL,
  `Mtd_Bayar` varchar(20) NOT NULL,
  PRIMARY KEY (`ID_Pembayaran`),
  UNIQUE KEY `No_Nota` (`No_Nota`),
  CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`No_Nota`) REFERENCES `pesanan` (`No_Nota`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembayaran`
--

LOCK TABLES `pembayaran` WRITE;
/*!40000 ALTER TABLE `pembayaran` DISABLE KEYS */;
INSERT INTO `pembayaran` VALUES ('PAY-01','N-001',40000,'QRIS'),('PAY-02','N-002',12000,'Tunai'),('PAY-03','N-003',40000,'Tunai'),('PAY-04','N-004',45000,'Transfer'),('PAY-05','N-005',18000,'QRIS'),('PAY-06','N-006',36000,'Tunai'),('PAY-07','N-007',80000,'QRIS'),('PAY-08','N-008',25000,'Tunai'),('PAY-09','N-009',7000,'QRIS'),('PAY-10','N-010',30000,'Transfer'),('PAY-11','N-011',12000,'QRIS');
/*!40000 ALTER TABLE `pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesanan`
--

DROP TABLE IF EXISTS `pesanan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pesanan` (
  `No_Nota` varchar(20) NOT NULL,
  `Waktu_Pesan` datetime NOT NULL,
  `ID_Ksr` varchar(10) NOT NULL,
  `ID_Plg` varchar(10) NOT NULL,
  `ID_Layanan` varchar(10) NOT NULL,
  `Meja` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`No_Nota`),
  KEY `fk_pesanan_pegawai` (`ID_Ksr`),
  KEY `fk_pesanan_pelanggan` (`ID_Plg`),
  KEY `fk_pesanan_layanan` (`ID_Layanan`),
  KEY `fk_pesanan_meja` (`Meja`),
  CONSTRAINT `fk_pesanan_layanan` FOREIGN KEY (`ID_Layanan`) REFERENCES `layanan` (`ID_Layanan`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_pesanan_meja` FOREIGN KEY (`Meja`) REFERENCES `meja` (`Meja`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pesanan_pegawai` FOREIGN KEY (`ID_Ksr`) REFERENCES `pegawai` (`ID_Ksr`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`ID_Plg`) REFERENCES `pelanggan` (`ID_Plg`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesanan`
--

LOCK TABLES `pesanan` WRITE;
/*!40000 ALTER TABLE `pesanan` DISABLE KEYS */;
INSERT INTO `pesanan` VALUES ('N-001','2026-11-04 18:00:00','KS01','P01','L01','M-04'),('N-002','2026-11-04 18:15:00','KS02','P02','L01','M-02'),('N-003','2026-11-04 18:20:00','KS01','P03','L01','M-01'),('N-004','2026-11-04 18:35:00','KS02','P04','L02',NULL),('N-005','2026-11-04 18:45:00','KS01','P05','L01','M-05'),('N-006','2026-11-04 19:00:00','KS02','P06','L01','M-03'),('N-007','2026-11-04 19:15:00','KS03','P07','L01','M-06'),('N-008','2026-11-04 19:30:00','KS03','P08','L02',NULL),('N-009','2026-11-04 19:40:00','KS01','P01','L01','M-04'),('N-010','2026-11-04 20:00:00','KS02','P09','L01','M-07'),('N-011','2026-12-04 16:05:18','KS01','P01','L01','M-01');
/*!40000 ALTER TABLE `pesanan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'db_kuliner_final'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_hitung_total_nota` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_hitung_total_nota`(p_no_nota VARCHAR(20)) RETURNS int
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COALESCE(SUM(Qty * Harga_Satuan), 0)
    INTO v_total
    FROM detail_pesanan
    WHERE No_Nota = p_no_nota;

    RETURN v_total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_total_belanja_pelanggan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_total_belanja_pelanggan`(p_id_plg VARCHAR(10)) RETURNS int
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COALESCE(SUM(pb.Total), 0)
    INTO v_total
    FROM pesanan p
    INNER JOIN pembayaran pb ON p.No_Nota = pb.No_Nota
    WHERE p.ID_Plg = p_id_plg;

    RETURN v_total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buat_transaksi_baru` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buat_transaksi_baru`(
    IN p_no_nota VARCHAR(20),
    IN p_id_ksr VARCHAR(10),
    IN p_id_plg VARCHAR(10),
    IN p_id_layanan VARCHAR(10),
    IN p_meja VARCHAR(10),
    IN p_id_pembayaran VARCHAR(20),
    IN p_mtd_bayar VARCHAR(20),
    IN p_id_menu VARCHAR(10),
    IN p_qty INT
)
BEGIN
    DECLARE v_harga INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- 1. Ambil harga resmi dari tabel menu
    SELECT Harga INTO v_harga
    FROM menu
    WHERE ID_Menu = p_id_menu;

    -- 2. Simpan header pesanan (waktu pesan otomatis NOW())
    INSERT INTO pesanan (No_Nota, Waktu_Pesan, ID_Ksr, ID_Plg, ID_Layanan, Meja)
    VALUES (p_no_nota, NOW(), p_id_ksr, p_id_plg, p_id_layanan, p_meja);

    -- 3. Simpan item pertama ke detail_pesanan
    INSERT INTO detail_pesanan (No_Nota, ID_Menu, Qty, Harga_Satuan)
    VALUES (p_no_nota, p_id_menu, p_qty, v_harga);

    -- 4. Simpan pembayaran dengan total dihitung otomatis oleh Stored Function
    INSERT INTO pembayaran (ID_Pembayaran, No_Nota, Total, Mtd_Bayar)
    VALUES (p_id_pembayaran, p_no_nota, fn_hitung_total_nota(p_no_nota), p_mtd_bayar);

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_hapus_item_pesanan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_hapus_item_pesanan`(
    IN p_no_nota VARCHAR(20),
    IN p_id_menu VARCHAR(10)
)
BEGIN
    DELETE FROM detail_pesanan
    WHERE No_Nota = p_no_nota AND ID_Menu = p_id_menu;

    UPDATE pembayaran
    SET Total = fn_hitung_total_nota(p_no_nota)
    WHERE No_Nota = p_no_nota;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tambah_item_pesanan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_tambah_item_pesanan`(
    IN p_no_nota VARCHAR(20),
    IN p_id_menu VARCHAR(10),
    IN p_qty INT
)
BEGIN
    DECLARE v_harga INT;

    -- Validasi manual agar Qty <= 0 tetap ditolak saat masuk cabang UPDATE
    IF p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than 0';
    END IF;

    SELECT Harga INTO v_harga
    FROM menu
    WHERE ID_Menu = p_id_menu;

    -- Sesuai Rule R6: jika (No_Nota, ID_Menu) sudah ada, tambahkan Qty-nya
    INSERT INTO detail_pesanan (No_Nota, ID_Menu, Qty, Harga_Satuan)
    VALUES (p_no_nota, p_id_menu, p_qty, v_harga)
    ON DUPLICATE KEY UPDATE
        Qty = Qty + p_qty;

    UPDATE pembayaran
    SET Total = fn_hitung_total_nota(p_no_nota)
    WHERE No_Nota = p_no_nota;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 16:50:04
