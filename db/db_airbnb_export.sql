/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DROP TABLE IF EXISTS `BinhLuan`;
CREATE TABLE `BinhLuan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ma_phong` int DEFAULT NULL,
  `ma_nguoi_binh_luan` int DEFAULT NULL,
  `noi_dung` varchar(255) DEFAULT NULL,
  `sao_binh_luan` int DEFAULT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ma_nguoi_binh_luan` (`ma_nguoi_binh_luan`),
  KEY `ma_phong` (`ma_phong`),
  CONSTRAINT `BinhLuan_ibfk_1` FOREIGN KEY (`ma_nguoi_binh_luan`) REFERENCES `Users` (`id`),
  CONSTRAINT `BinhLuan_ibfk_2` FOREIGN KEY (`ma_phong`) REFERENCES `Phong` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `DatPhong`;
CREATE TABLE `DatPhong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ma_phong` int NOT NULL,
  `ngay_den` timestamp NOT NULL,
  `ngay_di` timestamp NOT NULL,
  `so_luong_khach` int DEFAULT NULL,
  `ma_nguoi_dat` int DEFAULT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ma_nguoi_dat` (`ma_nguoi_dat`),
  KEY `ma_phong` (`ma_phong`),
  CONSTRAINT `DatPhong_ibfk_1` FOREIGN KEY (`ma_nguoi_dat`) REFERENCES `Users` (`id`),
  CONSTRAINT `DatPhong_ibfk_2` FOREIGN KEY (`ma_phong`) REFERENCES `Phong` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `HinhAnh_Phong`;
CREATE TABLE `HinhAnh_Phong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ma_phong` int NOT NULL,
  `ma_nguoi_tao` int NOT NULL,
  `url` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ma_phong` (`ma_phong`),
  KEY `ma_nguoi_tao` (`ma_nguoi_tao`),
  CONSTRAINT `HinhAnh_Phong_ibfk_1` FOREIGN KEY (`ma_phong`) REFERENCES `Phong` (`id`) ON DELETE CASCADE,
  CONSTRAINT `HinhAnh_Phong_ibfk_2` FOREIGN KEY (`ma_nguoi_tao`) REFERENCES `Users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `Notification`;
CREATE TABLE `Notification` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bookingId` int DEFAULT NULL,
  `receiverId` int NOT NULL,
  `type` enum('booking','message','alert') NOT NULL DEFAULT 'booking',
  `title` varchar(255) NOT NULL,
  `message` text,
  `isRead` tinyint(1) NOT NULL DEFAULT '0',
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `bookingId` (`bookingId`),
  KEY `receiverId` (`receiverId`),
  CONSTRAINT `Notification_ibfk_1` FOREIGN KEY (`bookingId`) REFERENCES `DatPhong` (`id`) ON DELETE SET NULL,
  CONSTRAINT `Notification_ibfk_2` FOREIGN KEY (`receiverId`) REFERENCES `Users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `PhanQuyen`;
CREATE TABLE `PhanQuyen` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ma_vai_tro` int DEFAULT NULL,
  `ma_quyen` int DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT '1',
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ma_vai_tro` (`ma_vai_tro`),
  KEY `ma_quyen` (`ma_quyen`),
  CONSTRAINT `PhanQuyen_ibfk_1` FOREIGN KEY (`ma_vai_tro`) REFERENCES `VaiTro` (`id`),
  CONSTRAINT `PhanQuyen_ibfk_2` FOREIGN KEY (`ma_quyen`) REFERENCES `Quyen` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `Phong`;
CREATE TABLE `Phong` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ten_phong` varchar(255) DEFAULT NULL,
  `chu_so_huu` int DEFAULT NULL,
  `khach` int DEFAULT NULL,
  `phong_ngu` int DEFAULT NULL,
  `giuong` int DEFAULT NULL,
  `phong_tam` int DEFAULT NULL,
  `mo_ta` varchar(255) DEFAULT NULL,
  `gia_tien` int DEFAULT NULL,
  `may_giat` tinyint(1) DEFAULT NULL,
  `ban_ui` tinyint(1) DEFAULT NULL,
  `tivi` tinyint(1) DEFAULT NULL,
  `dieu_hoa` tinyint(1) DEFAULT NULL,
  `wifi` tinyint(1) DEFAULT NULL,
  `bep` tinyint(1) DEFAULT NULL,
  `do_xe` tinyint(1) DEFAULT NULL,
  `ho_boi` tinyint(1) DEFAULT NULL,
  `ma_vi_tri` int DEFAULT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ma_vi_tri` (`ma_vi_tri`),
  KEY `chu_so_huu` (`chu_so_huu`),
  CONSTRAINT `Phong_ibfk_1` FOREIGN KEY (`ma_vi_tri`) REFERENCES `ViTri` (`id`),
  CONSTRAINT `Phong_ibfk_2` FOREIGN KEY (`chu_so_huu`) REFERENCES `Users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `Quyen`;
CREATE TABLE `Quyen` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `endpoint` varchar(255) NOT NULL,
  `method` varchar(10) NOT NULL,
  `module` varchar(100) NOT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `Users`;
CREATE TABLE `Users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `ten` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `so_dien_thoai` varchar(255) DEFAULT NULL,
  `ngay_sinh` varchar(255) DEFAULT NULL,
  `gioi_tinh` tinyint(1) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `roleId` int NOT NULL DEFAULT '2',
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `roleId` (`roleId`),
  CONSTRAINT `Users_ibfk_1` FOREIGN KEY (`roleId`) REFERENCES `VaiTro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `VaiTro`;
CREATE TABLE `VaiTro` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vai_tro` varchar(255) NOT NULL,
  `mo_ta` text,
  `isActive` tinyint(1) DEFAULT '1',
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vai_tro` (`vai_tro`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `ViTri`;
CREATE TABLE `ViTri` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ten_vi_tri` varchar(255) DEFAULT NULL,
  `tinh_thanh` varchar(255) DEFAULT NULL,
  `quoc_gia` varchar(255) DEFAULT NULL,
  `hinh_anh` varchar(255) DEFAULT NULL,
  `deletedBy` int NOT NULL DEFAULT '0',
  `isDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `deletedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `BinhLuan` (`id`, `ma_phong`, `ma_nguoi_binh_luan`, `noi_dung`, `sao_binh_luan`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, 1, 'Phòng sạch sẽ, vị trí thuận tiện.', 5, 0, 0, NULL, '2025-10-12 05:39:28', '2025-10-12 05:39:28'),
(2, 3, 2, 'Không gian yên tĩnh, rất thích.', 4, 0, 0, NULL, '2025-10-12 05:39:28', '2025-10-12 05:39:28'),
(3, 5, 3, 'Resort tuyệt đẹp, nhân viên thân thiện.', 5, 0, 0, NULL, '2025-10-12 05:39:28', '2025-10-12 05:39:28');
INSERT INTO `DatPhong` (`id`, `ma_phong`, `ngay_den`, `ngay_di`, `so_luong_khach`, `ma_nguoi_dat`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, '2025-10-01 00:00:00', '2025-10-03 00:00:00', 2, 1, 0, 0, NULL, '2025-10-12 05:39:24', '2025-10-12 05:39:24'),
(2, 1, '2025-10-05 00:00:00', '2025-10-07 00:00:00', 2, 2, 0, 0, NULL, '2025-10-12 05:39:24', '2025-10-12 05:39:24'),
(3, 2, '2025-11-01 00:00:00', '2025-11-04 00:00:00', 4, 1, 0, 0, NULL, '2025-10-12 05:39:24', '2025-10-12 05:39:24'),
(4, 3, '2025-09-20 00:00:00', '2025-09-23 00:00:00', 5, 2, 0, 0, NULL, '2025-10-12 05:39:24', '2025-10-12 05:39:24'),
(5, 4, '2025-12-15 00:00:00', '2025-12-20 00:00:00', 2, 3, 0, 0, NULL, '2025-10-12 05:39:24', '2025-10-12 05:39:24'),
(6, 5, '2025-12-25 00:00:00', '2025-12-30 00:00:00', 5, 3, 0, 0, NULL, '2025-10-12 05:39:24', '2025-10-12 05:39:24');
INSERT INTO `HinhAnh_Phong` (`id`, `ma_phong`, `ma_nguoi_tao`, `url`) VALUES
(1, 1, 1, 'https://example.com/phong_1_image_1.jpg'),
(2, 2, 2, 'https://example.com/phong_2_image_1.jpg'),
(3, 3, 3, 'https://example.com/phong_3_image_1.jpg'),
(4, 4, 1, 'https://example.com/phong_4_image_1.jpg'),
(5, 5, 2, 'https://example.com/phong_5_image_1.jpg'),
(6, 6, 3, 'https://example.com/phong_6_image_1.jpg');

INSERT INTO `PhanQuyen` (`id`, `ma_vai_tro`, `ma_quyen`, `isActive`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 2, 1, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(2, 2, 3, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(3, 2, 4, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(4, 2, 5, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(5, 2, 6, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(6, 2, 7, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(7, 2, 9, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(8, 2, 10, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(9, 2, 11, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(10, 2, 14, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(11, 2, 17, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(12, 2, 18, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(13, 2, 21, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(14, 2, 24, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(15, 2, 28, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(16, 2, 30, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(17, 2, 34, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(18, 2, 35, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(19, 2, 36, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(20, 2, 39, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(21, 2, 40, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(22, 2, 42, 1, 0, 0, NULL, '2025-10-12 05:39:51', '2025-10-12 05:39:51'),
(23, 3, 3, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(24, 3, 4, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(25, 3, 11, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(26, 3, 12, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(27, 3, 14, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(28, 3, 15, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(29, 3, 15, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(30, 3, 17, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(31, 3, 18, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(32, 3, 19, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(33, 3, 21, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(34, 3, 22, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(35, 3, 23, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(36, 3, 24, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(37, 3, 25, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(38, 3, 28, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(39, 3, 30, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(40, 3, 34, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(41, 3, 36, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(42, 3, 37, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(43, 3, 39, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(44, 3, 40, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(45, 3, 41, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03'),
(46, 3, 42, 1, 0, 0, NULL, '2025-10-12 05:40:03', '2025-10-12 05:40:03');
INSERT INTO `Phong` (`id`, `ten_phong`, `chu_so_huu`, `khach`, `phong_ngu`, `giuong`, `phong_tam`, `mo_ta`, `gia_tien`, `may_giat`, `ban_ui`, `tivi`, `dieu_hoa`, `wifi`, `bep`, `do_xe`, `ho_boi`, `ma_vi_tri`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Căn hộ HCM 1', 3, 2, 1, 1, 1, 'Căn hộ tiện nghi trung tâm HCM', 600000, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, NULL, '2025-10-12 05:39:06', '2025-10-12 05:39:06'),
(2, 'Căn hộ HCM 2', 3, 4, 2, 2, 1, 'Căn hộ rộng rãi, gần chợ Bến Thành', 900000, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, NULL, '2025-10-12 05:39:06', '2025-10-12 05:39:06'),
(3, 'Biệt thự Đà Lạt', 3, 6, 3, 3, 2, 'Biệt thự có vườn và view rừng thông', 1500000, 1, 1, 1, 1, 1, 1, 1, 1, 2, 0, 0, NULL, '2025-10-12 05:39:06', '2025-10-12 05:39:06'),
(4, 'Nhà gỗ Đà Lạt', 3, 2, 1, 1, 1, 'Nhà gỗ nhỏ xinh, không gian ấm cúng', 700000, 1, 0, 1, 0, 1, 1, 0, 0, 2, 0, 0, NULL, '2025-10-12 05:39:06', '2025-10-12 05:39:06'),
(5, 'Resort Phú Quốc', 3, 5, 2, 2, 2, 'Resort 5 sao sát biển', 2000000, 1, 1, 1, 1, 1, 1, 1, 1, 3, 0, 0, NULL, '2025-10-12 05:39:06', '2025-10-12 05:39:06'),
(6, 'Bungalow Phú Quốc', 3, 3, 1, 2, 1, 'Bungalow riêng tư trong resort', 1200000, 0, 1, 1, 1, 1, 0, 1, 1, 3, 0, 0, NULL, '2025-10-12 05:39:06', '2025-10-12 05:39:06');
INSERT INTO `Quyen` (`id`, `name`, `endpoint`, `method`, `module`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Đặt phòng', '/api/dat-phong', 'POST', 'booking', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(2, 'Xem đặt phòng', '/api/dat-phong', 'GET', 'booking', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(3, 'xem đặt phòng theo mã đặt phòng', '/api/dat-phong/:id', 'GET', 'booking', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(4, 'xem đặt phòng theo mã người dùng', '/api/dat-phong/lay-theo-nguoi-dung/:MaNguoiDung', 'GET', 'booking', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(5, 'Sửa đặt phòng', '/api/dat-phong/:id', 'PATCH', 'booking', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(6, 'Xóa đặt phòng', '/api/dat-phong/:id', 'DELETE', 'booking', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(7, 'Tạo bình luận', '/api/binh-luan', 'POST', 'comment', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(8, 'Xem cả luận', '/api/binh-luan', 'GET', 'comment', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(9, 'Sửa bình luận', '/api/binh-luan/:id', 'PATCH', 'comment', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(10, 'Xoá bình luận', '/api/binh-luan/:id', 'DELETE', 'comment', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(11, 'Xem bình luận theo phong', '/api/binh-luan/lay-binh-luan-theo-phong/:MaPhong', 'GET', 'comment', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(12, 'Tạo phòng', '/api/phong-thue', 'POST', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(13, 'Xem phòng', '/api/phong-thue', 'GET', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(14, 'Xem phòng theo mã phòng', '/api/phong-thue/:id', 'GET', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(15, 'Sửa thông tin phòng', '/api/phong-thue/:id', 'PATCH', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(16, 'Xóa một phòng', '/api/phong-thue/:id', 'DELETE', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(17, 'Xem phòng theo vị trí', '/api/phong-thue/lay-phong-theo-vi-tri', 'GET', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(18, 'Xem phòng theo phân trang', '/api/phong-thue/phan-trang-tim-kiem', 'GET', 'room', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(19, 'Tạo vị trí', '/api/vi-tri', 'POST', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(20, 'Xem vị trí', '/api/vi-tri', 'GET', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(21, 'Xem vị trí theo mã vị trí', '/api/vi-tri/:id', 'GET', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(22, 'Sửa vị trí', '/api/vi-tri/:id', 'PATCH', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(23, 'Xóa vị trí', '/api/vi-tri/:id', 'DELETE', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(24, 'Xem vị trí theo phân trang', '/api/vi-tri/phan-trang-tim-kiem', 'GET', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(25, 'upload hình vị trí', '/api/vi-tri/upload-hinh-vitri', 'POST', 'location', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(26, 'Tạo người dùng', '/api/nguoi-dung/:id', 'POST', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(27, 'Xem người dùng', '/api/nguoi-dung', 'GET', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(28, 'Xem người dùng theo mã người dùng', '/api/nguoi-dung/:id', 'GET', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(29, 'Sửa thông tin người dùng', '/api/nguoi-dung/:id', 'PATCH', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(30, 'Sửa thông profile người dùng', '/api/nguoi-dung/update-profile', 'PATCH', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(31, 'Xóa người dùng', '/api/nguoi-dung/:id', 'DELETE', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(32, 'Xem người dùng theo phân trang', '/api/nguoi-dung/phan-trang-tim-kiem', 'GET', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(33, 'Xem người dùng theo tên', '/api/nguoi-dung/search/{TenNguoiDung}', 'GET', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(34, 'upload hình đại diện người dùng', '/api/nguoi-dung/upload-avatar', 'POST', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(35, 'Đăng ký làm host', '/api/nguoi-dung/register-host', 'POST', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(36, 'get profile info', '/api/nguoi-dung/get-info', 'GET', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(37, 'upload hình phòng', '/api/hinh-anh-phong-thue/upload-room-image/:roomId', 'POST', 'room-image', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(38, 'Xem hình phòng', '/api/hinh-anh-phong-thue/', 'GET', 'room-image', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(39, 'Xem hình phòng theo mã hình ảnh phòng', '/api/hinh-anh-phong-thue/:id', 'GET', 'room-image', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(40, 'Xem hình phòng theo ma phong', '/api/hinh-anh-phong-thue/:maPhong', 'GET', 'room-image', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(41, 'Xóa hình ảnh phòng', '/api/hinh-anh-phong-thue/:id', 'DELETE', 'room-image', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45'),
(42, 'Xem profile người dùng', '/api/nguoi-dung/get-info', 'GET', 'users', 0, 0, NULL, '2025-10-12 05:39:45', '2025-10-12 05:39:45');
INSERT INTO `Users` (`id`, `email`, `ten`, `password`, `so_dien_thoai`, `ngay_sinh`, `gioi_tinh`, `avatar`, `roleId`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'user1@gmail.com', 'Nguyen Van A', 'pass123', '0909000001', '1990-01-01', 1, NULL, 1, 0, 0, NULL, '2025-10-12 05:38:51', '2025-10-12 05:38:51'),
(2, 'user2@gmail.com', 'Tran Thi B', 'pass234', '0909000002', '1992-02-02', 0, NULL, 2, 0, 0, NULL, '2025-10-12 05:38:51', '2025-10-12 05:38:51'),
(3, 'user3@gmail.com', 'Le Van C', 'pass345', '0909000003', '1988-03-03', 1, NULL, 3, 0, 0, NULL, '2025-10-12 05:38:51', '2025-10-12 05:38:51'),
(4, 'user4@gmail.com', 'user4', '$2b$10$i8gt45xw4jxq2nVI.B7uZOtQrZrUG/6GdUo0ouRyEXr0a08lLBe4S', '', '', 1, NULL, 1, 0, 0, NULL, '2025-10-12 05:41:49', '2025-10-12 05:42:04');
INSERT INTO `VaiTro` (`id`, `vai_tro`, `mo_ta`, `isActive`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'admin', 'Người quản trị hệ thống, có toàn quyền.', 1, 0, 0, NULL, '2025-10-12 05:38:48', '2025-10-12 05:38:48'),
(2, 'user', 'Người dùng thường, đặt phòng và bình luận.', 1, 0, 0, NULL, '2025-10-12 05:38:48', '2025-10-12 05:38:48'),
(3, 'host', 'Người cung cấp phòng và địa điểm.', 1, 0, 0, NULL, '2025-10-12 05:38:48', '2025-10-12 05:38:48');
INSERT INTO `ViTri` (`id`, `ten_vi_tri`, `tinh_thanh`, `quoc_gia`, `hinh_anh`, `deletedBy`, `isDeleted`, `deletedAt`, `createdAt`, `updatedAt`) VALUES
(1, 'Hồ Chí Minh', 'TP.HCM', 'Việt Nam', 'https://img.com/hcm.jpg', 0, 0, NULL, '2025-10-12 05:38:55', '2025-10-12 05:38:55'),
(2, 'Đà Lạt', 'Lâm Đồng', 'Việt Nam', 'https://img.com/dalat.jpg', 0, 0, NULL, '2025-10-12 05:38:55', '2025-10-12 05:38:55'),
(3, 'Phú Quốc', 'Kiên Giang', 'Việt Nam', 'https://img.com/phuquoc.jpg', 0, 0, NULL, '2025-10-12 05:38:55', '2025-10-12 05:38:55');


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;