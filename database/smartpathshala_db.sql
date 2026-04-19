-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Apr 16, 2026 at 12:33 PM
-- Server version: 9.1.0
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartpathshala_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
CREATE TABLE IF NOT EXISTS `attendance` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `class_id` int DEFAULT NULL,
  `date` date NOT NULL,
  `status` enum('Present','Absent','Late','Half Day') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_attendance` (`student_id`,`date`),
  KEY `fk_attendance_class` (`class_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `student_id`, `class_id`, `date`, `status`, `remarks`, `created_at`) VALUES
(2, 1, 85, '2026-04-16', 'Present', NULL, '2026-04-16 10:45:47');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `module` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `module`, `description`, `ip_address`, `created_at`) VALUES
(1, 1, 'UPDATE', 'CLASS', 'Updated class ID 81: Class 1 (Primary)', '::1', '2026-04-16 11:51:47'),
(2, 1, 'UPDATE', 'STUDENT', 'Updated student ID 1: deep gajera', '::1', '2026-04-16 12:02:20'),
(3, 1, 'DELETE', 'TEACHER', 'Removed teacher record ID 3', '::1', '2026-04-16 12:02:31'),
(4, 1, 'UPDATE', 'TEACHER', 'Updated teacher profile ID 2: deep', '::1', '2026-04-16 12:02:58'),
(5, 1, 'CREATE', 'STAFF', 'Added new staff member: deep gajera (Librarian)', '::1', '2026-04-16 12:03:26');

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
CREATE TABLE IF NOT EXISTS `classes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `level` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=123 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`id`, `name`, `level`, `created_at`) VALUES
(81, 'Class 1', 'Primary', '2026-04-16 09:58:25'),
(82, 'Class 2', 'Primary', '2026-04-16 09:58:25'),
(83, 'Class 3', 'Primary', '2026-04-16 09:58:25'),
(84, 'Class 4', 'Primary', '2026-04-16 09:58:25'),
(85, 'Class 5', 'Primary', '2026-04-16 09:58:25'),
(86, 'Class 6', 'Primary', '2026-04-16 09:58:25'),
(87, 'Class 7', 'Primary', '2026-04-16 09:58:25'),
(88, 'Class 8', 'Primary', '2026-04-16 09:58:25'),
(89, 'Class 9', 'Secondary', '2026-04-16 09:58:25'),
(90, 'Class 10', 'Secondary', '2026-04-16 09:58:25'),
(91, 'Class 11', 'High Secondary', '2026-04-16 09:58:25'),
(92, 'Class 12', 'High Secondary', '2026-04-16 09:58:25');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
CREATE TABLE IF NOT EXISTS `departments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `description`) VALUES
(1, 'Mathematics', 'Mathematics Department'),
(2, 'Science', 'Science Department'),
(3, 'English', 'English Department'),
(4, 'Social Studies', 'Social Studies Department'),
(5, 'Hindi', 'Hindi Department'),
(6, 'Sports', 'Sports Department'),
(9, 'Library', 'Library Department');

-- --------------------------------------------------------

--
-- Table structure for table `exams`
--

DROP TABLE IF EXISTS `exams`;
CREATE TABLE IF NOT EXISTS `exams` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `class_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `class_id` (`class_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`id`, `name`, `start_date`, `end_date`, `class_id`) VALUES
(9, 'Final Year ', '2026-04-16', '2026-04-30', 85);

-- --------------------------------------------------------

--
-- Table structure for table `fee_structure`
--

DROP TABLE IF EXISTS `fee_structure`;
CREATE TABLE IF NOT EXISTS `fee_structure` (
  `id` int NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL,
  `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `academic_year` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `class_id` (`class_id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_structure`
--

INSERT INTO `fee_structure` (`id`, `class_id`, `category`, `amount`, `academic_year`) VALUES
(8, 4, 'Sports Fee', 400.00, '2026-04-16 17:41:49'),
(7, 4, 'Tuition Fee', 2200.00, '2026-04-16 17:41:49'),
(6, 3, 'Library Fee', 300.00, '2026-04-16 17:41:49'),
(5, 3, 'Tuition Fee', 2000.00, '2026-04-16 17:41:49'),
(4, 2, 'Transport Fee', 800.00, '2026-04-16 17:41:49'),
(3, 2, 'Tuition Fee', 1800.00, '2026-04-16 17:41:49'),
(2, 1, 'Exam Fee', 500.00, '2026-04-16 17:41:49'),
(1, 1, 'Tuition Fee', 1500.00, '2026-04-16 17:41:49'),
(9, 5, 'Tuition Fee', 2500.00, '2026-04-16 17:41:49'),
(10, 5, 'Computer Fee', 600.00, '2026-04-16 17:41:49');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_items`
--

DROP TABLE IF EXISTS `inventory_items`;
CREATE TABLE IF NOT EXISTS `inventory_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `quantity` int DEFAULT '0',
  `unit_price` decimal(10,2) DEFAULT NULL,
  `supplier` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory_items`
--

INSERT INTO `inventory_items` (`id`, `name`, `category`, `quantity`, `unit_price`, `supplier`) VALUES
(24, 'Office Chair', 'Furniture', 50, 10000.00, 'Godrej Interio'),
(23, 'Computer Desktop', 'IT Equipment', 50, 35000.00, 'Dell India'),
(22, 'Microscope', 'Science Laboratory', 20, 15000.00, 'LabTech India');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_transactions`
--

DROP TABLE IF EXISTS `inventory_transactions`;
CREATE TABLE IF NOT EXISTS `inventory_transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `type` enum('IN','OUT') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `quantity` int NOT NULL,
  `date` date DEFAULT (curdate()),
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`id`),
  KEY `item_id` (`item_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory_transactions`
--

INSERT INTO `inventory_transactions` (`id`, `item_id`, `type`, `quantity`, `date`, `remarks`) VALUES
(1, 1, 'IN', 100, '2026-02-19', '');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'STUDENT_VIEW', 'Permission for STUDENT_VIEW', '2026-02-13 10:57:11'),
(2, 'STUDENT_CREATE', 'Permission for STUDENT_CREATE', '2026-02-13 10:57:11'),
(3, 'STUDENT_EDIT', 'Permission for STUDENT_EDIT', '2026-02-13 10:57:11'),
(4, 'STUDENT_DELETE', 'Permission for STUDENT_DELETE', '2026-02-13 10:57:11'),
(5, 'TEACHER_VIEW', 'Permission for TEACHER_VIEW', '2026-02-13 10:57:11'),
(6, 'TEACHER_CREATE', 'Permission for TEACHER_CREATE', '2026-02-13 10:57:11'),
(7, 'TEACHER_EDIT', 'Permission for TEACHER_EDIT', '2026-02-13 10:57:11'),
(8, 'TEACHER_DELETE', 'Permission for TEACHER_DELETE', '2026-02-13 10:57:11'),
(9, 'FEE_COLLECT', 'Permission for FEE_COLLECT', '2026-02-13 10:57:11'),
(10, 'FEE_VIEW', 'Permission for FEE_VIEW', '2026-02-13 10:57:11'),
(11, 'EXAM_MANAGE', 'Permission for EXAM_MANAGE', '2026-02-13 10:57:11'),
(12, 'EXAM_VIEW', 'Permission for EXAM_VIEW', '2026-02-13 10:57:11'),
(13, 'ATTENDANCE_MARK', 'Permission for ATTENDANCE_MARK', '2026-02-13 10:57:11'),
(14, 'ATTENDANCE_VIEW', 'Permission for ATTENDANCE_VIEW', '2026-02-13 10:57:11'),
(15, 'PAYROLL_MANAGE', 'Permission for PAYROLL_MANAGE', '2026-02-13 10:57:11'),
(16, 'PAYROLL_VIEW', 'Permission for PAYROLL_VIEW', '2026-02-13 10:57:11'),
(17, 'USER_MANAGE', 'Permission for USER_MANAGE', '2026-02-13 10:57:11'),
(18, 'ROLE_MANAGE', 'Permission for ROLE_MANAGE', '2026-02-13 10:57:11'),
(19, 'STAFF_VIEW', 'Permission for STAFF_VIEW', '2026-03-14 10:15:11'),
(20, 'STAFF_CREATE', 'Permission for STAFF_CREATE', '2026-03-14 10:15:11'),
(21, 'STAFF_EDIT', 'Permission for STAFF_EDIT', '2026-03-14 10:15:11'),
(22, 'STAFF_DELETE', 'Permission for STAFF_DELETE', '2026-03-14 10:15:11'),
(23, 'ATTENDANCE_EDIT', 'Permission for ATTENDANCE_EDIT', '2026-03-14 10:15:11'),
(24, 'ATTENDANCE_DELETE', 'Permission for ATTENDANCE_DELETE', '2026-03-14 10:15:11'),
(25, 'FEE_CREATE', 'Permission for FEE_CREATE', '2026-03-14 10:15:11'),
(26, 'FEE_EDIT', 'Permission for FEE_EDIT', '2026-03-14 10:15:11'),
(27, 'FEE_DELETE', 'Permission for FEE_DELETE', '2026-03-14 10:15:11'),
(28, 'EXAM_CREATE', 'Permission for EXAM_CREATE', '2026-03-14 10:15:11'),
(29, 'EXAM_EDIT', 'Permission for EXAM_EDIT', '2026-03-14 10:15:11'),
(30, 'EXAM_DELETE', 'Permission for EXAM_DELETE', '2026-03-14 10:15:11'),
(31, 'TRANSPORT_VIEW', 'Permission for TRANSPORT_VIEW', '2026-03-14 10:15:11'),
(32, 'TRANSPORT_CREATE', 'Permission for TRANSPORT_CREATE', '2026-03-14 10:15:11'),
(33, 'TRANSPORT_EDIT', 'Permission for TRANSPORT_EDIT', '2026-03-14 10:15:11'),
(34, 'TRANSPORT_DELETE', 'Permission for TRANSPORT_DELETE', '2026-03-14 10:15:11'),
(35, 'INVENTORY_VIEW', 'Permission for INVENTORY_VIEW', '2026-03-14 10:15:11'),
(36, 'INVENTORY_CREATE', 'Permission for INVENTORY_CREATE', '2026-03-14 10:15:11'),
(37, 'INVENTORY_EDIT', 'Permission for INVENTORY_EDIT', '2026-03-14 10:15:11'),
(38, 'INVENTORY_DELETE', 'Permission for INVENTORY_DELETE', '2026-03-14 10:15:11');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Super Admin', 'Full access to everything', '2026-02-13 10:55:17'),
(2, 'Admin', 'Administrative access', '2026-02-13 10:55:17'),
(3, 'Teacher', 'Access to academic modules', '2026-02-13 10:55:17'),
(4, 'Student', 'Access to student portal', '2026-02-13 10:55:17');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
CREATE TABLE IF NOT EXISTS `role_permissions` (
  `role_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `permission_id` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(1, 25),
(1, 26),
(1, 27),
(1, 28),
(1, 29),
(1, 30),
(1, 31),
(1, 32),
(1, 33),
(1, 34),
(1, 35),
(1, 36),
(1, 37),
(1, 38),
(3, 1),
(3, 2),
(3, 3),
(3, 5),
(3, 12),
(3, 14),
(4, 1),
(4, 12),
(4, 14);

-- --------------------------------------------------------

--
-- Table structure for table `sections`
--

DROP TABLE IF EXISTS `sections`;
CREATE TABLE IF NOT EXISTS `sections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `class_id` (`class_id`)
) ENGINE=MyISAM AUTO_INCREMENT=331 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sections`
--

INSERT INTO `sections` (`id`, `class_id`, `name`, `created_at`) VALUES
(1, 1, 'A', '2026-02-13 11:05:14'),
(2, 1, 'B', '2026-02-13 11:05:14'),
(3, 1, 'C', '2026-02-13 11:05:14'),
(4, 2, 'A', '2026-02-13 11:05:14'),
(5, 2, 'B', '2026-02-13 11:05:14'),
(6, 2, 'C', '2026-02-13 11:05:14'),
(7, 3, 'A', '2026-02-13 11:05:14'),
(8, 3, 'B', '2026-02-13 11:05:14'),
(9, 3, 'C', '2026-02-13 11:05:14'),
(10, 4, 'A', '2026-02-13 11:05:14'),
(11, 4, 'B', '2026-02-13 11:05:14'),
(12, 4, 'C', '2026-02-13 11:05:14'),
(13, 5, 'A', '2026-02-13 11:05:14'),
(14, 5, 'B', '2026-02-13 11:05:14'),
(15, 5, 'C', '2026-02-13 11:05:14'),
(16, 6, 'A', '2026-02-13 11:05:14'),
(17, 6, 'B', '2026-02-13 11:05:14'),
(18, 6, 'C', '2026-02-13 11:05:14'),
(19, 7, 'A', '2026-02-13 11:05:14'),
(20, 7, 'B', '2026-02-13 11:05:14'),
(21, 7, 'C', '2026-02-13 11:05:14'),
(22, 8, 'A', '2026-02-13 11:05:14'),
(23, 8, 'B', '2026-02-13 11:05:14'),
(24, 8, 'C', '2026-02-13 11:05:14'),
(25, 9, 'A', '2026-02-13 11:05:14'),
(26, 9, 'B', '2026-02-13 11:05:14'),
(27, 9, 'C', '2026-02-13 11:05:14'),
(28, 10, 'A', '2026-02-13 11:05:14'),
(29, 10, 'B', '2026-02-13 11:05:14'),
(30, 10, 'C', '2026-02-13 11:05:14'),
(31, 11, 'A', '2026-02-13 11:05:47'),
(32, 11, 'B', '2026-02-13 11:05:47'),
(33, 11, 'C', '2026-02-13 11:05:47'),
(34, 12, 'A', '2026-02-13 11:05:47'),
(35, 12, 'B', '2026-02-13 11:05:47'),
(36, 12, 'C', '2026-02-13 11:05:47'),
(37, 13, 'A', '2026-02-13 11:05:47'),
(38, 13, 'B', '2026-02-13 11:05:47'),
(39, 13, 'C', '2026-02-13 11:05:47'),
(40, 14, 'A', '2026-02-13 11:05:47'),
(41, 14, 'B', '2026-02-13 11:05:47'),
(42, 14, 'C', '2026-02-13 11:05:47'),
(43, 15, 'A', '2026-02-13 11:05:47'),
(44, 15, 'B', '2026-02-13 11:05:47'),
(45, 15, 'C', '2026-02-13 11:05:47'),
(46, 16, 'A', '2026-02-13 11:05:47'),
(47, 16, 'B', '2026-02-13 11:05:47'),
(48, 16, 'C', '2026-02-13 11:05:47'),
(49, 17, 'A', '2026-02-13 11:05:47'),
(50, 17, 'B', '2026-02-13 11:05:47'),
(51, 17, 'C', '2026-02-13 11:05:47'),
(52, 18, 'A', '2026-02-13 11:05:47'),
(53, 18, 'B', '2026-02-13 11:05:47'),
(54, 18, 'C', '2026-02-13 11:05:47'),
(55, 19, 'A', '2026-02-13 11:05:47'),
(56, 19, 'B', '2026-02-13 11:05:47'),
(57, 19, 'C', '2026-02-13 11:05:47'),
(58, 20, 'A', '2026-02-13 11:05:47'),
(59, 20, 'B', '2026-02-13 11:05:47'),
(60, 20, 'C', '2026-02-13 11:05:47'),
(61, 21, 'A', '2026-02-13 11:06:22'),
(62, 21, 'B', '2026-02-13 11:06:22'),
(63, 21, 'C', '2026-02-13 11:06:22'),
(64, 22, 'A', '2026-02-13 11:06:22'),
(65, 22, 'B', '2026-02-13 11:06:22'),
(66, 22, 'C', '2026-02-13 11:06:22'),
(67, 23, 'A', '2026-02-13 11:06:22'),
(68, 23, 'B', '2026-02-13 11:06:22'),
(69, 23, 'C', '2026-02-13 11:06:22'),
(70, 24, 'A', '2026-02-13 11:06:22'),
(71, 24, 'B', '2026-02-13 11:06:22'),
(72, 24, 'C', '2026-02-13 11:06:22'),
(73, 25, 'A', '2026-02-13 11:06:22'),
(74, 25, 'B', '2026-02-13 11:06:22'),
(75, 25, 'C', '2026-02-13 11:06:22'),
(76, 26, 'A', '2026-02-13 11:06:22'),
(77, 26, 'B', '2026-02-13 11:06:22'),
(78, 26, 'C', '2026-02-13 11:06:22'),
(79, 27, 'A', '2026-02-13 11:06:22'),
(80, 27, 'B', '2026-02-13 11:06:22'),
(81, 27, 'C', '2026-02-13 11:06:22'),
(82, 28, 'A', '2026-02-13 11:06:22'),
(83, 28, 'B', '2026-02-13 11:06:22'),
(84, 28, 'C', '2026-02-13 11:06:22'),
(85, 29, 'A', '2026-02-13 11:06:22'),
(86, 29, 'B', '2026-02-13 11:06:22'),
(87, 29, 'C', '2026-02-13 11:06:22'),
(88, 30, 'A', '2026-02-13 11:06:22'),
(89, 30, 'B', '2026-02-13 11:06:22'),
(90, 30, 'C', '2026-02-13 11:06:22'),
(91, 31, 'A', '2026-02-13 11:12:01'),
(92, 31, 'B', '2026-02-13 11:12:01'),
(93, 31, 'C', '2026-02-13 11:12:01'),
(94, 32, 'A', '2026-02-13 11:12:01'),
(95, 32, 'B', '2026-02-13 11:12:01'),
(96, 32, 'C', '2026-02-13 11:12:01'),
(97, 33, 'A', '2026-02-13 11:12:01'),
(98, 33, 'B', '2026-02-13 11:12:01'),
(99, 33, 'C', '2026-02-13 11:12:01'),
(100, 34, 'A', '2026-02-13 11:12:01'),
(101, 34, 'B', '2026-02-13 11:12:01'),
(102, 34, 'C', '2026-02-13 11:12:01'),
(103, 35, 'A', '2026-02-13 11:12:01'),
(104, 35, 'B', '2026-02-13 11:12:01'),
(105, 35, 'C', '2026-02-13 11:12:01'),
(106, 36, 'A', '2026-02-13 11:12:01'),
(107, 36, 'B', '2026-02-13 11:12:01'),
(108, 36, 'C', '2026-02-13 11:12:01'),
(109, 37, 'A', '2026-02-13 11:12:01'),
(110, 37, 'B', '2026-02-13 11:12:01'),
(111, 37, 'C', '2026-02-13 11:12:01'),
(112, 38, 'A', '2026-02-13 11:12:01'),
(113, 38, 'B', '2026-02-13 11:12:01'),
(114, 38, 'C', '2026-02-13 11:12:01'),
(115, 39, 'A', '2026-02-13 11:12:01'),
(116, 39, 'B', '2026-02-13 11:12:01'),
(117, 39, 'C', '2026-02-13 11:12:01'),
(118, 40, 'A', '2026-02-13 11:12:01'),
(119, 40, 'B', '2026-02-13 11:12:01'),
(120, 40, 'C', '2026-02-13 11:12:01'),
(121, 41, 'A', '2026-02-13 11:15:24'),
(122, 41, 'B', '2026-02-13 11:15:24'),
(123, 41, 'C', '2026-02-13 11:15:24'),
(124, 42, 'A', '2026-02-13 11:15:24'),
(125, 42, 'B', '2026-02-13 11:15:24'),
(126, 42, 'C', '2026-02-13 11:15:24'),
(127, 43, 'A', '2026-02-13 11:15:24'),
(128, 43, 'B', '2026-02-13 11:15:24'),
(129, 43, 'C', '2026-02-13 11:15:24'),
(130, 44, 'A', '2026-02-13 11:15:24'),
(131, 44, 'B', '2026-02-13 11:15:24'),
(132, 44, 'C', '2026-02-13 11:15:24'),
(133, 45, 'A', '2026-02-13 11:15:24'),
(134, 45, 'B', '2026-02-13 11:15:24'),
(135, 45, 'C', '2026-02-13 11:15:24'),
(136, 46, 'A', '2026-02-13 11:15:24'),
(137, 46, 'B', '2026-02-13 11:15:24'),
(138, 46, 'C', '2026-02-13 11:15:24'),
(139, 47, 'A', '2026-02-13 11:15:24'),
(140, 47, 'B', '2026-02-13 11:15:24'),
(141, 47, 'C', '2026-02-13 11:15:24'),
(142, 48, 'A', '2026-02-13 11:15:24'),
(143, 48, 'B', '2026-02-13 11:15:24'),
(144, 48, 'C', '2026-02-13 11:15:24'),
(145, 49, 'A', '2026-02-13 11:15:24'),
(146, 49, 'B', '2026-02-13 11:15:24'),
(147, 49, 'C', '2026-02-13 11:15:24'),
(148, 50, 'A', '2026-02-13 11:15:24'),
(149, 50, 'B', '2026-02-13 11:15:24'),
(150, 50, 'C', '2026-02-13 11:15:24'),
(151, 51, 'A', '2026-02-13 11:15:51'),
(152, 51, 'B', '2026-02-13 11:15:51'),
(153, 51, 'C', '2026-02-13 11:15:51'),
(154, 52, 'A', '2026-02-13 11:15:51'),
(155, 52, 'B', '2026-02-13 11:15:51'),
(156, 52, 'C', '2026-02-13 11:15:51'),
(157, 53, 'A', '2026-02-13 11:15:51'),
(158, 53, 'B', '2026-02-13 11:15:51'),
(159, 53, 'C', '2026-02-13 11:15:51'),
(160, 54, 'A', '2026-02-13 11:15:51'),
(161, 54, 'B', '2026-02-13 11:15:51'),
(162, 54, 'C', '2026-02-13 11:15:51'),
(163, 55, 'A', '2026-02-13 11:15:51'),
(164, 55, 'B', '2026-02-13 11:15:51'),
(165, 55, 'C', '2026-02-13 11:15:51'),
(166, 56, 'A', '2026-02-13 11:15:51'),
(167, 56, 'B', '2026-02-13 11:15:51'),
(168, 56, 'C', '2026-02-13 11:15:51'),
(169, 57, 'A', '2026-02-13 11:15:51'),
(170, 57, 'B', '2026-02-13 11:15:51'),
(171, 57, 'C', '2026-02-13 11:15:51'),
(172, 58, 'A', '2026-02-13 11:15:51'),
(173, 58, 'B', '2026-02-13 11:15:51'),
(174, 58, 'C', '2026-02-13 11:15:51'),
(175, 59, 'A', '2026-02-13 11:15:51'),
(176, 59, 'B', '2026-02-13 11:15:51'),
(177, 59, 'C', '2026-02-13 11:15:51'),
(178, 60, 'A', '2026-02-13 11:15:51'),
(179, 60, 'B', '2026-02-13 11:15:51'),
(180, 60, 'C', '2026-02-13 11:15:51'),
(181, 61, 'A', '2026-02-14 07:15:19'),
(182, 61, 'B', '2026-02-14 07:15:19'),
(183, 61, 'C', '2026-02-14 07:15:19'),
(184, 62, 'A', '2026-02-14 07:15:19'),
(185, 62, 'B', '2026-02-14 07:15:19'),
(186, 62, 'C', '2026-02-14 07:15:19'),
(187, 63, 'A', '2026-02-14 07:15:19'),
(188, 63, 'B', '2026-02-14 07:15:19'),
(189, 63, 'C', '2026-02-14 07:15:19'),
(190, 64, 'A', '2026-02-14 07:15:19'),
(191, 64, 'B', '2026-02-14 07:15:19'),
(192, 64, 'C', '2026-02-14 07:15:19'),
(193, 65, 'A', '2026-02-14 07:15:19'),
(194, 65, 'B', '2026-02-14 07:15:19'),
(195, 65, 'C', '2026-02-14 07:15:19'),
(196, 66, 'A', '2026-02-14 07:15:19'),
(197, 66, 'B', '2026-02-14 07:15:19'),
(198, 66, 'C', '2026-02-14 07:15:19'),
(199, 67, 'A', '2026-02-14 07:15:19'),
(200, 67, 'B', '2026-02-14 07:15:19'),
(201, 67, 'C', '2026-02-14 07:15:19'),
(202, 68, 'A', '2026-02-14 07:15:19'),
(203, 68, 'B', '2026-02-14 07:15:19'),
(204, 68, 'C', '2026-02-14 07:15:19'),
(205, 69, 'A', '2026-02-14 07:15:19'),
(206, 69, 'B', '2026-02-14 07:15:19'),
(207, 69, 'C', '2026-02-14 07:15:19'),
(208, 70, 'A', '2026-02-14 07:15:19'),
(209, 70, 'B', '2026-02-14 07:15:19'),
(210, 70, 'C', '2026-02-14 07:15:19'),
(211, 71, 'A', '2026-03-14 10:15:12'),
(212, 71, 'B', '2026-03-14 10:15:12'),
(213, 71, 'C', '2026-03-14 10:15:12'),
(214, 72, 'A', '2026-03-14 10:15:12'),
(215, 72, 'B', '2026-03-14 10:15:12'),
(216, 72, 'C', '2026-03-14 10:15:12'),
(217, 73, 'A', '2026-03-14 10:15:12'),
(218, 73, 'B', '2026-03-14 10:15:12'),
(219, 73, 'C', '2026-03-14 10:15:12'),
(220, 74, 'A', '2026-03-14 10:15:12'),
(221, 74, 'B', '2026-03-14 10:15:12'),
(222, 74, 'C', '2026-03-14 10:15:12'),
(223, 75, 'A', '2026-03-14 10:15:12'),
(224, 75, 'B', '2026-03-14 10:15:12'),
(225, 75, 'C', '2026-03-14 10:15:12'),
(226, 76, 'A', '2026-03-14 10:15:12'),
(227, 76, 'B', '2026-03-14 10:15:12'),
(228, 76, 'C', '2026-03-14 10:15:12'),
(229, 77, 'A', '2026-03-14 10:15:12'),
(230, 77, 'B', '2026-03-14 10:15:12'),
(231, 77, 'C', '2026-03-14 10:15:12'),
(232, 78, 'A', '2026-03-14 10:15:12'),
(233, 78, 'B', '2026-03-14 10:15:12'),
(234, 78, 'C', '2026-03-14 10:15:12'),
(235, 79, 'A', '2026-03-14 10:15:12'),
(236, 79, 'B', '2026-03-14 10:15:12'),
(237, 79, 'C', '2026-03-14 10:15:12'),
(238, 80, 'A', '2026-03-14 10:15:12'),
(239, 80, 'B', '2026-03-14 10:15:12'),
(240, 80, 'C', '2026-03-14 10:15:12'),
(241, 93, 'A', '2026-04-16 11:29:25'),
(242, 93, 'B', '2026-04-16 11:29:25'),
(243, 93, 'C', '2026-04-16 11:29:25'),
(244, 94, 'A', '2026-04-16 11:29:25'),
(245, 94, 'B', '2026-04-16 11:29:25'),
(246, 94, 'C', '2026-04-16 11:29:25'),
(247, 95, 'A', '2026-04-16 11:29:25'),
(248, 95, 'B', '2026-04-16 11:29:25'),
(249, 95, 'C', '2026-04-16 11:29:25'),
(250, 96, 'A', '2026-04-16 11:29:25'),
(251, 96, 'B', '2026-04-16 11:29:25'),
(252, 96, 'C', '2026-04-16 11:29:25'),
(253, 97, 'A', '2026-04-16 11:29:25'),
(254, 97, 'B', '2026-04-16 11:29:25'),
(255, 97, 'C', '2026-04-16 11:29:25'),
(256, 98, 'A', '2026-04-16 11:29:25'),
(257, 98, 'B', '2026-04-16 11:29:25'),
(258, 98, 'C', '2026-04-16 11:29:25'),
(259, 99, 'A', '2026-04-16 11:29:25'),
(260, 99, 'B', '2026-04-16 11:29:25'),
(261, 99, 'C', '2026-04-16 11:29:25'),
(262, 100, 'A', '2026-04-16 11:29:25'),
(263, 100, 'B', '2026-04-16 11:29:25'),
(264, 100, 'C', '2026-04-16 11:29:25'),
(265, 101, 'A', '2026-04-16 11:29:25'),
(266, 101, 'B', '2026-04-16 11:29:25'),
(267, 101, 'C', '2026-04-16 11:29:25'),
(268, 102, 'A', '2026-04-16 11:29:25'),
(269, 102, 'B', '2026-04-16 11:29:25'),
(270, 102, 'C', '2026-04-16 11:29:25'),
(271, 103, 'A', '2026-04-16 11:29:50'),
(272, 103, 'B', '2026-04-16 11:29:50'),
(273, 103, 'C', '2026-04-16 11:29:50'),
(274, 104, 'A', '2026-04-16 11:29:50'),
(275, 104, 'B', '2026-04-16 11:29:50'),
(276, 104, 'C', '2026-04-16 11:29:50'),
(277, 105, 'A', '2026-04-16 11:29:50'),
(278, 105, 'B', '2026-04-16 11:29:50'),
(279, 105, 'C', '2026-04-16 11:29:50'),
(280, 106, 'A', '2026-04-16 11:29:50'),
(281, 106, 'B', '2026-04-16 11:29:50'),
(282, 106, 'C', '2026-04-16 11:29:50'),
(283, 107, 'A', '2026-04-16 11:29:50'),
(284, 107, 'B', '2026-04-16 11:29:50'),
(285, 107, 'C', '2026-04-16 11:29:50'),
(286, 108, 'A', '2026-04-16 11:29:50'),
(287, 108, 'B', '2026-04-16 11:29:50'),
(288, 108, 'C', '2026-04-16 11:29:50'),
(289, 109, 'A', '2026-04-16 11:29:50'),
(290, 109, 'B', '2026-04-16 11:29:50'),
(291, 109, 'C', '2026-04-16 11:29:50'),
(292, 110, 'A', '2026-04-16 11:29:50'),
(293, 110, 'B', '2026-04-16 11:29:50'),
(294, 110, 'C', '2026-04-16 11:29:50'),
(295, 111, 'A', '2026-04-16 11:29:50'),
(296, 111, 'B', '2026-04-16 11:29:50'),
(297, 111, 'C', '2026-04-16 11:29:50'),
(298, 112, 'A', '2026-04-16 11:29:50'),
(299, 112, 'B', '2026-04-16 11:29:50'),
(300, 112, 'C', '2026-04-16 11:29:50'),
(301, 113, 'A', '2026-04-16 11:31:18'),
(302, 113, 'B', '2026-04-16 11:31:18'),
(303, 113, 'C', '2026-04-16 11:31:18'),
(304, 114, 'A', '2026-04-16 11:31:18'),
(305, 114, 'B', '2026-04-16 11:31:18'),
(306, 114, 'C', '2026-04-16 11:31:18'),
(307, 115, 'A', '2026-04-16 11:31:18'),
(308, 115, 'B', '2026-04-16 11:31:18'),
(309, 115, 'C', '2026-04-16 11:31:18'),
(310, 116, 'A', '2026-04-16 11:31:18'),
(311, 116, 'B', '2026-04-16 11:31:18'),
(312, 116, 'C', '2026-04-16 11:31:18'),
(313, 117, 'A', '2026-04-16 11:31:18'),
(314, 117, 'B', '2026-04-16 11:31:18'),
(315, 117, 'C', '2026-04-16 11:31:18'),
(316, 118, 'A', '2026-04-16 11:31:18'),
(317, 118, 'B', '2026-04-16 11:31:18'),
(318, 118, 'C', '2026-04-16 11:31:18'),
(319, 119, 'A', '2026-04-16 11:31:18'),
(320, 119, 'B', '2026-04-16 11:31:18'),
(321, 119, 'C', '2026-04-16 11:31:18'),
(322, 120, 'A', '2026-04-16 11:31:18'),
(323, 120, 'B', '2026-04-16 11:31:18'),
(324, 120, 'C', '2026-04-16 11:31:18'),
(325, 121, 'A', '2026-04-16 11:31:18'),
(326, 121, 'B', '2026-04-16 11:31:18'),
(327, 121, 'C', '2026-04-16 11:31:18'),
(328, 122, 'A', '2026-04-16 11:31:18'),
(329, 122, 'B', '2026-04-16 11:31:18'),
(330, 122, 'C', '2026-04-16 11:31:18');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
CREATE TABLE IF NOT EXISTS `staff` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `first_name`, `last_name`, `position`, `joining_date`, `phone`, `salary`) VALUES
(1, 'deep', 'gajera', 'Librarian', '2026-04-16', '9313490447', 32000.00);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `roll_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `class_id` int DEFAULT NULL,
  `section_id` int DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `guardian_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `guardian_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `class_id` (`class_id`),
  KEY `section_id` (`section_id`)
) ENGINE=MyISAM AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `first_name`, `last_name`, `roll_no`, `class_id`, `section_id`, `dob`, `gender`, `address`, `phone`, `guardian_name`, `guardian_phone`, `admission_date`, `created_at`) VALUES
(1, 'deep', 'gajera', 'R-1', 85, 91, '2005-07-22', 'Male', 'jamnagar ', '9313490447', 'dinesh bhai', '9313490447', '2024-03-26', '2026-02-13 11:12:01');

-- --------------------------------------------------------

--
-- Table structure for table `student_fees`
--

DROP TABLE IF EXISTS `student_fees`;
CREATE TABLE IF NOT EXISTS `student_fees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `fee_structure_id` int DEFAULT NULL,
  `amount_paid` decimal(10,2) DEFAULT '0.00',
  `due_amount` decimal(10,2) DEFAULT '0.00',
  `payment_date` date DEFAULT NULL,
  `payment_method` enum('Cash','Online','Cheque','Bank Transfer') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transaction_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('Paid','Pending','Partial') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  KEY `fee_structure_id` (`fee_structure_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_fees`
--

INSERT INTO `student_fees` (`id`, `student_id`, `fee_structure_id`, `amount_paid`, `due_amount`, `payment_date`, `payment_method`, `transaction_id`, `status`) VALUES
(7, 1, 7, 2200.00, 0.00, '2026-04-16', 'Cash', '', 'Paid');

-- --------------------------------------------------------

--
-- Table structure for table `student_transport`
--

DROP TABLE IF EXISTS `student_transport`;
CREATE TABLE IF NOT EXISTS `student_transport` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `route_id` int DEFAULT NULL,
  `vehicle_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  KEY `route_id` (`route_id`),
  KEY `vehicle_id` (`vehicle_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
CREATE TABLE IF NOT EXISTS `teachers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `class_id` int DEFAULT NULL,
  `qualification` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `department_id` (`department_id`),
  KEY `fk_teacher_class` (`class_id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `first_name`, `last_name`, `department_id`, `class_id`, `qualification`, `joining_date`, `phone`, `address`, `created_at`) VALUES
(2, 'deep', ' gajera', 3, 90, 'M.Sc, B.Ed', '2020-05-10', '9876543210', 'jamnagar', '2026-02-13 11:05:15');

-- --------------------------------------------------------

--
-- Table structure for table `transport_routes`
--

DROP TABLE IF EXISTS `transport_routes`;
CREATE TABLE IF NOT EXISTS `transport_routes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `route_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `start_point` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `end_point` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fare` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transport_routes`
--

INSERT INTO `transport_routes` (`id`, `route_name`, `start_point`, `end_point`, `fare`) VALUES
(1, 'Route 1', 'City Center', 'School', 1500.00),
(2, 'Route 1', 'City Center', 'School', 1500.00);

-- --------------------------------------------------------

--
-- Table structure for table `transport_vehicles`
--

DROP TABLE IF EXISTS `transport_vehicles`;
CREATE TABLE IF NOT EXISTS `transport_vehicles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vehicle_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `driver_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `driver_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vehicle_number` (`vehicle_number`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transport_vehicles`
--

INSERT INTO `transport_vehicles` (`id`, `vehicle_number`, `driver_name`, `driver_phone`, `capacity`) VALUES
(1, 'UP-32-AB-1234', 'Ram Singh', '9876500000', 40);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `role_id` int DEFAULT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `role_id` (`role_id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `role_id`, `status`, `created_at`, `updated_at`) VALUES
(17, 'admin', 'admin@gmail.com', '01Admin007!', 1, 'active', '2026-04-16 12:18:00', '2026-04-16 12:18:00');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
