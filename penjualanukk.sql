/*
 Navicat Premium Data Transfer

 Source Server         : Engeline Chairine
 Source Server Type    : MySQL
 Source Server Version : 100432 (10.4.32-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : penjualanukk

 Target Server Type    : MySQL
 Target Server Version : 100432 (10.4.32-MariaDB)
 File Encoding         : 65001

 Date: 12/01/2026 10:08:44
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for detailpenjualan
-- ----------------------------
DROP TABLE IF EXISTS `detailpenjualan`;
CREATE TABLE `detailpenjualan`  (
  `DetailID` int NOT NULL AUTO_INCREMENT,
  `PenjualanID` int NULL DEFAULT NULL,
  `ProdukID` int NULL DEFAULT NULL,
  `JumlahProduk` int NULL DEFAULT NULL,
  `Subtotal` decimal(10, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`DetailID`) USING BTREE,
  INDEX `PenjualanID`(`PenjualanID` ASC) USING BTREE,
  INDEX `ProdukID`(`ProdukID` ASC) USING BTREE,
  CONSTRAINT `detailpenjualan_ibfk_1` FOREIGN KEY (`PenjualanID`) REFERENCES `penjualan` (`PenjualanID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `detailpenjualan_ibfk_2` FOREIGN KEY (`ProdukID`) REFERENCES `produk` (`ProdukID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of detailpenjualan
-- ----------------------------
INSERT INTO `detailpenjualan` VALUES (1, 1, 1, 2, 70000.00);

-- ----------------------------
-- Table structure for pelanggan
-- ----------------------------
DROP TABLE IF EXISTS `pelanggan`;
CREATE TABLE `pelanggan`  (
  `PelangganID` int NOT NULL AUTO_INCREMENT,
  `NamaPelanggan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `Alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `NomorTelepon` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`PelangganID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pelanggan
-- ----------------------------
INSERT INTO `pelanggan` VALUES (1, 'Engeline', 'Baloi Raya', '085668499103');

-- ----------------------------
-- Table structure for penjualan
-- ----------------------------
DROP TABLE IF EXISTS `penjualan`;
CREATE TABLE `penjualan`  (
  `PenjualanID` int NOT NULL AUTO_INCREMENT,
  `TanggalPenjualan` date NULL DEFAULT NULL,
  `TotalHarga` decimal(10, 2) NULL DEFAULT NULL,
  `PelangganID` int NULL DEFAULT NULL,
  PRIMARY KEY (`PenjualanID`) USING BTREE,
  INDEX `PelangganID`(`PelangganID` ASC) USING BTREE,
  CONSTRAINT `penjualan_ibfk_1` FOREIGN KEY (`PelangganID`) REFERENCES `pelanggan` (`PelangganID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of penjualan
-- ----------------------------
INSERT INTO `penjualan` VALUES (1, '0000-00-00', 70000.00, 1);

-- ----------------------------
-- Table structure for produk
-- ----------------------------
DROP TABLE IF EXISTS `produk`;
CREATE TABLE `produk`  (
  `ProdukID` int NOT NULL AUTO_INCREMENT,
  `NamaProduk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `Harga` decimal(10, 2) NULL DEFAULT NULL,
  `Stok` int NULL DEFAULT NULL,
  PRIMARY KEY (`ProdukID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of produk
-- ----------------------------
INSERT INTO `produk` VALUES (1, 'Matcha Latte', 35000.00, 12);

SET FOREIGN_KEY_CHECKS = 1;
