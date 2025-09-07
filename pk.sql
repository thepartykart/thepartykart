-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: local-mysql
-- Generation Time: Sep 07, 2025 at 07:33 PM
-- Server version: 8.0.43
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pk`
--

-- --------------------------------------------------------

--
-- Table structure for table `pk_buy_products`
--

CREATE TABLE `pk_buy_products` (
  `buy_product_id` int NOT NULL,
  `product_id` varchar(100) NOT NULL,
  `product_price` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `offer_id` int DEFAULT NULL,
  `offer_percentage` int DEFAULT NULL,
  `promocode_id` int DEFAULT NULL,
  `promocode_amount` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_canceled` tinyint(1) NOT NULL,
  `canceled_by` int DEFAULT NULL,
  `canceled_at` datetime DEFAULT NULL,
  `sub_category_id` int DEFAULT NULL,
  `shipping_address` json DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_status` varchar(100) DEFAULT '0',
  `order_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_buy_products`
--

INSERT INTO `pk_buy_products` (`buy_product_id`, `product_id`, `product_price`, `category_id`, `quantity`, `offer_id`, `offer_percentage`, `promocode_id`, `promocode_amount`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_canceled`, `canceled_by`, `canceled_at`, `sub_category_id`, `shipping_address`, `payment_method`, `payment_status`, `order_id`) VALUES
(1, '1', 100, NULL, 2, 0, 0, NULL, 0, 1, '2025-09-07 12:02:31', NULL, NULL, 0, NULL, NULL, 2, '\"123, MG Road, Pune, Maharashtra\"', 'UPI', 'Pending', 202509071732241),
(2, '2', 121, NULL, 3, 0, 0, NULL, 0, 1, '2025-09-07 12:03:18', NULL, NULL, 0, NULL, NULL, 5, '\"123, MG Road, Pune, Maharashtra\"', 'UPI', 'Pending', 202509071733171),
(3, '1', 100, NULL, 2, 0, 0, NULL, 0, 1, '2025-09-07 12:19:46', NULL, NULL, 0, NULL, NULL, 2, '\"123, MG Road, Pune, Maharashtra\"', 'UPI', 'Pending', 202509071749131),
(4, '2', 121, NULL, 3, 0, 0, NULL, 0, 1, '2025-09-07 12:21:08', NULL, NULL, 0, NULL, NULL, 5, '\"123, MG Road, Pune, Maharashtra\"', 'UPI', 'Pending', 202509071749131),
(5, '1', 100, NULL, 2, 0, 0, NULL, 0, 1, '2025-09-07 12:24:30', NULL, NULL, 0, NULL, NULL, 2, '\"123, MG Road, Pune, Maharashtra\"', 'UPI', 'Pending', 202509071754021),
(6, '2', 121, NULL, 3, 0, 0, NULL, 0, 1, '2025-09-07 12:25:05', NULL, NULL, 0, NULL, NULL, 5, '\"123, MG Road, Pune, Maharashtra\"', 'UPI', 'Pending', 202509071754021),
(7, '1', 100, NULL, 1, 0, 0, 0, 0, 3, '2025-09-07 13:36:37', NULL, NULL, 0, NULL, NULL, 2, '\"Sandesh more, , Panvel, MAha, 410208\"', 'COD', 'Pending', 202509071906363),
(8, '3', 112, NULL, 2, 0, 0, 0, 0, 3, '2025-09-07 15:16:08', NULL, NULL, 0, NULL, NULL, 11, '\"Sandesh more, , Panvel, MAha, 410208\"', 'COD', 'Pending', 202509072046083),
(9, '1', 100, NULL, 3, 0, 0, 0, 0, 3, '2025-09-07 15:55:11', NULL, NULL, 0, NULL, NULL, 2, '\"Sandesh more, , Panvel, MAha, 410208\"', 'COD', 'Pending', 202509072125113),
(10, '1', 100, NULL, 6, 0, 0, 0, 0, 3, '2025-09-07 16:12:24', NULL, NULL, 0, NULL, NULL, 2, '\"Sandesh more, , Panvel, MAha, 410208\"', 'COD', 'Pending', 202509072142243);

-- --------------------------------------------------------

--
-- Table structure for table `pk_cart`
--

CREATE TABLE `pk_cart` (
  `cart_id` int NOT NULL,
  `product_id` varchar(100) NOT NULL,
  `user_id` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_canceled` tinyint(1) NOT NULL,
  `canceled_by` int DEFAULT NULL,
  `canceled_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pk_category`
--

CREATE TABLE `pk_category` (
  `category_id` int NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `category_image` varchar(500) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_category`
--

INSERT INTO `pk_category` (`category_id`, `category_name`, `category_image`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, 'category 1', NULL, 3, '2025-08-24 12:07:29', NULL, NULL, 0, NULL, NULL),
(2, 'category 2', NULL, 3, '2025-08-24 12:08:02', NULL, NULL, 0, NULL, NULL),
(3, 'category 3', NULL, 3, '2025-08-24 12:08:07', NULL, NULL, 0, NULL, NULL),
(4, 'category 4', NULL, 3, '2025-08-24 12:08:16', NULL, NULL, 0, NULL, NULL),
(5, 'category 5', NULL, 3, '2025-08-24 12:08:18', NULL, NULL, 0, NULL, NULL),
(6, 'category 6', NULL, 3, '2025-08-27 15:31:58', NULL, NULL, 0, NULL, NULL),
(7, 'category 7', NULL, 3, '2025-08-27 15:34:41', NULL, '2025-08-27 15:44:14', 0, NULL, NULL),
(8, 'category update 7', NULL, 3, '2025-08-27 15:34:58', NULL, NULL, 0, NULL, NULL),
(9, 'update category 77', NULL, 3, '2025-08-27 15:37:29', NULL, '2025-08-27 16:07:52', 1, 3, '2025-08-27 16:07:52'),
(10, 'ballons', NULL, 3, '2025-09-07 16:02:16', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_category_mapping`
--

CREATE TABLE `pk_category_mapping` (
  `category_mapping_id` int NOT NULL,
  `category_id` int NOT NULL,
  `sub_category_id` int NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_category_mapping`
--

INSERT INTO `pk_category_mapping` (`category_mapping_id`, `category_id`, `sub_category_id`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, 1, 1, 3, '2025-08-24 12:08:31', NULL, NULL, 0, NULL, NULL),
(2, 1, 2, 3, '2025-08-24 12:08:36', NULL, NULL, 0, NULL, NULL),
(3, 1, 3, 3, '2025-08-24 12:08:38', NULL, NULL, 0, NULL, NULL),
(4, 2, 4, 3, '2025-08-24 12:08:43', NULL, NULL, 0, NULL, NULL),
(5, 2, 5, 3, '2025-08-24 12:08:50', NULL, NULL, 0, NULL, NULL),
(6, 2, 6, 3, '2025-08-24 12:08:54', NULL, NULL, 0, NULL, NULL),
(7, 2, 7, 3, '2025-08-24 12:09:09', NULL, NULL, 0, NULL, NULL),
(8, 2, 8, 3, '2025-08-24 12:09:13', NULL, NULL, 0, NULL, NULL),
(9, 3, 9, 3, '2025-08-24 12:09:56', NULL, NULL, 0, NULL, NULL),
(10, 4, 10, 3, '2025-08-24 12:10:03', NULL, NULL, 0, NULL, NULL),
(11, 4, 11, 3, '2025-08-24 12:10:06', NULL, NULL, 0, NULL, NULL),
(12, 5, 12, 3, '2025-08-24 12:10:17', NULL, NULL, 0, NULL, NULL),
(13, 5, 13, 3, '2025-08-24 12:10:19', NULL, NULL, 0, NULL, NULL),
(14, 5, 14, 3, '2025-08-24 12:10:21', NULL, NULL, 0, NULL, NULL),
(15, 5, 15, 3, '2025-08-24 12:10:23', NULL, NULL, 0, NULL, NULL),
(16, 5, 16, 3, '2025-08-24 12:10:25', NULL, NULL, 0, NULL, NULL),
(17, 5, 17, 3, '2025-08-24 12:10:28', NULL, NULL, 0, NULL, NULL),
(18, 5, 18, 3, '2025-08-24 12:10:29', NULL, NULL, 0, NULL, NULL),
(19, 5, 19, 3, '2025-08-24 12:10:31', NULL, NULL, 0, NULL, NULL),
(20, 5, 20, 3, '2025-08-24 12:10:34', NULL, NULL, 0, NULL, NULL),
(21, 5, 21, 3, '2025-08-24 12:10:36', NULL, NULL, 0, NULL, NULL),
(22, 4, 22, 3, '2025-08-27 16:19:12', NULL, NULL, 0, NULL, NULL),
(23, 1, 23, 3, '2025-09-07 16:05:48', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_information`
--

CREATE TABLE `pk_information` (
  `information_id` int NOT NULL,
  `information_name` varchar(100) NOT NULL,
  `information_description` text,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_information`
--

INSERT INTO `pk_information` (`information_id`, `information_name`, `information_description`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, 'location', 'https://share.google/HxMyFTZtJKznJA8lh', NULL, '2025-08-27 15:43:02', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_log`
--

CREATE TABLE `pk_log` (
  `log_id` int NOT NULL,
  `log_name` varchar(255) NOT NULL,
  `log_description` text,
  `previous_value` text,
  `updated_value` text,
  `changed_by` int NOT NULL,
  `changed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_log`
--

INSERT INTO `pk_log` (`log_id`, `log_name`, `log_description`, `previous_value`, `updated_value`, `changed_by`, `changed_at`) VALUES
(1, 'Job created', 'New user created by user_id 1', NULL, NULL, 1, '2025-08-24 12:04:17'),
(2, 'category created', 'category Created by user_id 3', NULL, 'category 1', 3, '2025-08-24 12:07:29'),
(3, 'category created', 'category Created by user_id 3', NULL, 'category 2', 3, '2025-08-24 12:08:02'),
(4, 'category created', 'category Created by user_id 3', NULL, 'category 3', 3, '2025-08-24 12:08:07'),
(5, 'category created', 'category Created by user_id 3', NULL, 'category 4', 3, '2025-08-24 12:08:16'),
(6, 'category created', 'category Created by user_id 3', NULL, 'category 5', 3, '2025-08-24 12:08:18'),
(7, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 1.1', 3, '2025-08-24 12:08:31'),
(8, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 1.2', 3, '2025-08-24 12:08:36'),
(9, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 1.3', 3, '2025-08-24 12:08:38'),
(10, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 2.1', 3, '2025-08-24 12:08:43'),
(11, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 2.2', 3, '2025-08-24 12:08:50'),
(12, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 2.3', 3, '2025-08-24 12:08:54'),
(13, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 2.4', 3, '2025-08-24 12:09:09'),
(14, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 2.5', 3, '2025-08-24 12:09:13'),
(15, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 3.1', 3, '2025-08-24 12:09:56'),
(16, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 4.1', 3, '2025-08-24 12:10:03'),
(17, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 4.3', 3, '2025-08-24 12:10:06'),
(18, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.1', 3, '2025-08-24 12:10:17'),
(19, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.2', 3, '2025-08-24 12:10:19'),
(20, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.3', 3, '2025-08-24 12:10:21'),
(21, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.4', 3, '2025-08-24 12:10:23'),
(22, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.5', 3, '2025-08-24 12:10:25'),
(23, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.6', 3, '2025-08-24 12:10:28'),
(24, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.7', 3, '2025-08-24 12:10:29'),
(25, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.8', 3, '2025-08-24 12:10:31'),
(26, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.9', 3, '2025-08-24 12:10:34'),
(27, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'sub category 5.10', 3, '2025-08-24 12:10:36'),
(28, 'product: product 1 created', 'product product 1 Created by user_id 3', NULL, 'product 1', 3, '2025-08-24 13:23:16'),
(29, 'product: product 2.1 created', 'product product 2.1 Created by user_id 3', NULL, 'product 2.1', 3, '2025-08-27 14:23:22'),
(30, 'offer created', 'offer Created by user_id 3', NULL, 'Mansoon offer', 3, '2025-08-27 14:48:01'),
(31, 'Job created', 'New user created by user_id 1', NULL, NULL, 1, '2025-08-27 15:20:47'),
(32, 'Job created', 'New user created by user_id 1', NULL, NULL, 1, '2025-08-27 15:23:29'),
(33, 'Job created', 'New user created by user_id 1', NULL, NULL, 1, '2025-08-27 15:24:45'),
(34, 'category created', 'category Created by user_id 3', NULL, 'category 6', 3, '2025-08-27 15:31:58'),
(35, 'category created', 'category Created by user_id 3', NULL, 'category 7', 3, '2025-08-27 15:34:41'),
(36, 'category created', 'category Created by user_id 3', NULL, 'category update 7', 3, '2025-08-27 15:34:58'),
(37, 'category created', 'category Created by user_id 3', NULL, 'category update fix 7', 3, '2025-08-27 15:37:29'),
(38, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 15:43:41'),
(39, 'category Updated', 'category Updated by user_id 3', 'category 7', NULL, 3, '2025-08-27 15:44:14'),
(40, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 15:45:34'),
(41, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 15:56:14'),
(42, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 15:56:39'),
(43, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 15:57:53'),
(44, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 16:00:16'),
(45, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', NULL, 3, '2025-08-27 16:03:38'),
(46, 'category Updated', 'category Updated by user_id 3', 'category update fix 7', 'update category 9', 3, '2025-08-27 16:04:44'),
(47, 'category Updated', 'category Updated by user_id 3', 'update category 9', 'update category 77', 3, '2025-08-27 16:05:45'),
(48, 'category Deleted', 'category with category id 9 deleted by user_id 3', 'is_deleted=0', 'is_deleted=1', 3, '2025-08-27 16:07:52'),
(49, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'new sub category 4.1', 3, '2025-08-27 16:19:12'),
(50, 'sub_category Updated', 'sub_category Updated by user_id 3', 'new sub category 4.1', NULL, 3, '2025-08-27 16:26:12'),
(51, 'sub_category Updated', 'sub_category Updated by user_id 3', 'new sub category 4.1', NULL, 3, '2025-08-27 16:26:40'),
(52, 'sub_category Updated', 'sub_category Updated by user_id 3', 'new sub category 4.1', NULL, 3, '2025-08-27 16:27:46'),
(53, 'sub_category Updated', 'sub_category Updated by user_id 3', 'new sub category 4.1', NULL, 3, '2025-08-27 16:28:41'),
(54, 'sub_category Updated', 'sub_category Updated by user_id 3', 'sub category 1.1', NULL, 3, '2025-08-27 16:29:50'),
(55, 'sub_category Updated', 'sub_category Updated by user_id 3', 'sub category 1.1', 'update sub_category', 3, '2025-08-27 16:32:11'),
(56, 'sub_category Updated', 'sub_category Updated by user_id 3', 'update sub_category', 'sub category 1', 3, '2025-08-27 16:33:36'),
(57, 'sub_category Deleted', 'sub_category with category id 22 deleted by user_id 3', 'is_deleted=0', 'is_deleted=1', 3, '2025-08-27 16:36:35'),
(58, 'product: buy created', 'product 1 Buy by user_id 1 order Id202509071732241', NULL, '1', 1, '2025-09-07 12:02:39'),
(59, 'product: buy created', 'product 2 Buy by user_id 1 order Id202509071733171', NULL, '2', 1, '2025-09-07 12:03:18'),
(60, 'product: buy created', 'product 1 Buy by user_id 1 order Id202509071749131', NULL, '1', 1, '2025-09-07 12:19:51'),
(61, 'product: buy created', 'product 2 Buy by user_id 1 order Id202509071749131', NULL, '2', 1, '2025-09-07 12:21:09'),
(62, 'product: buy created', 'product 1 Buy by user_id 1 order Id202509071754021', NULL, '1', 1, '2025-09-07 12:24:30'),
(63, 'product: buy created', 'product 2 Buy by user_id 1 order Id202509071754021', NULL, '2', 1, '2025-09-07 12:25:05'),
(64, 'product: buy created', 'product 1 Buy by user_id 3 order Id202509071906363', NULL, '1', 3, '2025-09-07 13:36:37'),
(65, 'product: new product 7 sep created', 'product new product 7 sep Created by user_id 3', NULL, 'new product 7 sep', 3, '2025-09-07 15:15:21'),
(66, 'product: buy created', 'product 3 Buy by user_id 3 order Id202509072046083', NULL, '3', 3, '2025-09-07 15:16:08'),
(67, 'Job created', 'New user created by user_id 1', NULL, NULL, 1, '2025-09-07 15:48:51'),
(68, 'product: red metalic ballons 9\" created', 'product red metalic ballons 9\" Created by user_id 3', NULL, 'red metalic ballons 9\"', 3, '2025-09-07 15:52:19'),
(69, 'product: buy created', 'product 1 Buy by user_id 3 order Id202509072125113', NULL, '1', 3, '2025-09-07 15:55:11'),
(70, 'category created', 'category Created by user_id 3', NULL, 'ballons', 3, '2025-09-07 16:02:16'),
(71, 'sub_category created', 'sub_category Created by user_id 3', NULL, 'new', 3, '2025-09-07 16:05:48'),
(72, 'product: new product 1 created', 'product new product 1 Created by user_id 3', NULL, 'new product 1', 3, '2025-09-07 16:06:20'),
(73, 'product: buy created', 'product 1 Buy by user_id 3 order Id202509072142243', NULL, '1', 3, '2025-09-07 16:12:24');

-- --------------------------------------------------------

--
-- Table structure for table `pk_offers`
--

CREATE TABLE `pk_offers` (
  `offer_id` int NOT NULL,
  `offer_name` varchar(100) NOT NULL,
  `offer_percentage` int NOT NULL,
  `offer_description` text,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_offers`
--

INSERT INTO `pk_offers` (`offer_id`, `offer_name`, `offer_percentage`, `offer_description`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, 'Mansoon offer', 15, 'this is mansoon offer ', 3, '2025-08-27 14:48:01', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_order_alert`
--

CREATE TABLE `pk_order_alert` (
  `order_alert_id` int NOT NULL,
  `buy_product_id` int NOT NULL,
  `order_id` bigint NOT NULL,
  `delivery_status` varchar(100) NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `is_canceled` tinyint(1) NOT NULL DEFAULT '0',
  `canceled_by` int DEFAULT NULL,
  `canceled_at` timestamp NULL DEFAULT NULL,
  `total_amount` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_order_alert`
--

INSERT INTO `pk_order_alert` (`order_alert_id`, `buy_product_id`, `order_id`, `delivery_status`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_canceled`, `canceled_by`, `canceled_at`, `total_amount`) VALUES
(1, 1, 202509071732241, 'Undelivered', 1, '2025-09-07 12:03:02', NULL, NULL, 0, NULL, NULL, 0),
(2, 2, 202509071733171, 'Undelivered', 1, '2025-09-07 12:03:19', NULL, NULL, 0, NULL, NULL, 0),
(3, 1, 202509071749131, 'Undelivered', 3, '2025-09-07 12:21:09', NULL, '2025-09-07 13:05:19', 0, NULL, NULL, 363),
(4, 1, 202509071754021, 'Undelivered', 3, '2025-09-07 12:25:09', NULL, '2025-09-07 13:04:20', 0, NULL, NULL, 563),
(5, 1, 202509071906363, 'Undelivered', 3, '2025-09-07 13:36:37', NULL, NULL, 0, NULL, NULL, 100),
(6, 1, 202509072046083, 'Undelivered', 3, '2025-09-07 15:16:08', NULL, NULL, 0, NULL, NULL, 224),
(7, 1, 202509072125113, 'Undelivered', 3, '2025-09-07 15:55:11', NULL, NULL, 0, NULL, NULL, 300),
(8, 1, 202509072142243, 'Undelivered', 3, '2025-09-07 16:12:24', NULL, NULL, 0, NULL, NULL, 600);

-- --------------------------------------------------------

--
-- Table structure for table `pk_products`
--

CREATE TABLE `pk_products` (
  `product_id` int NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_price` int NOT NULL,
  `product_description` text,
  `product_image` varchar(500) DEFAULT NULL,
  `sub_category_id` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_products`
--

INSERT INTO `pk_products` (`product_id`, `product_name`, `product_price`, `product_description`, `product_image`, `sub_category_id`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, 'product 1', 100, 'No information available for this product', NULL, 2, 3, '2025-08-24 13:23:16', 3, '2025-08-24 13:36:23', 0, NULL, NULL),
(2, 'product 2.1', 121, 'this is product in 2nd ', NULL, 5, 3, '2025-08-27 14:23:22', NULL, NULL, 0, NULL, NULL),
(3, 'new product 7 sep', 112, 'No information available for this product', NULL, 11, 3, '2025-09-07 15:15:21', NULL, NULL, 0, NULL, NULL),
(4, 'red metalic ballons 7\"', 232, '9\" red metalic mat finish ballon', NULL, 9, 3, '2025-09-07 15:52:19', 3, '2025-09-07 16:17:46', 0, NULL, NULL),
(5, 'new product 1', 128, 'No information available for this product', NULL, 23, 3, '2025-09-07 16:06:20', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_promocode`
--

CREATE TABLE `pk_promocode` (
  `promocode_id` int NOT NULL,
  `promocode_name` varchar(100) NOT NULL,
  `promocode_percentage` int NOT NULL,
  `promocode_description` text,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pk_roles`
--

CREATE TABLE `pk_roles` (
  `role_id` int NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `created_by` int NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_roles`
--

INSERT INTO `pk_roles` (`role_id`, `role_name`, `created_by`, `created_at`) VALUES
(1, 'super-admin', 0, '2025-08-24 12:00:41'),
(2, 'admin', 0, '2025-08-24 12:00:41'),
(3, 'user', 1, '2025-08-24 12:02:45');

-- --------------------------------------------------------

--
-- Table structure for table `pk_sub_category`
--

CREATE TABLE `pk_sub_category` (
  `sub_category_id` int NOT NULL,
  `sub_category_name` varchar(100) NOT NULL,
  `sub_category_image` varchar(500) DEFAULT NULL,
  `category_id` int NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_sub_category`
--

INSERT INTO `pk_sub_category` (`sub_category_id`, `sub_category_name`, `sub_category_image`, `category_id`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, 'sub category 1', NULL, 1, 3, '2025-08-24 12:08:30', NULL, '2025-08-27 16:33:36', 0, NULL, NULL),
(2, 'sub category 1.2', NULL, 1, 3, '2025-08-24 12:08:36', NULL, NULL, 0, NULL, NULL),
(3, 'sub category 1.3', NULL, 1, 3, '2025-08-24 12:08:38', NULL, NULL, 0, NULL, NULL),
(4, 'sub category 2.1', NULL, 2, 3, '2025-08-24 12:08:43', NULL, NULL, 0, NULL, NULL),
(5, 'sub category 2.2', NULL, 2, 3, '2025-08-24 12:08:50', NULL, NULL, 0, NULL, NULL),
(6, 'sub category 2.3', NULL, 2, 3, '2025-08-24 12:08:54', NULL, NULL, 0, NULL, NULL),
(7, 'sub category 2.4', NULL, 2, 3, '2025-08-24 12:09:09', NULL, NULL, 0, NULL, NULL),
(8, 'sub category 2.5', NULL, 2, 3, '2025-08-24 12:09:13', NULL, NULL, 0, NULL, NULL),
(9, 'sub category 3.1', NULL, 3, 3, '2025-08-24 12:09:56', NULL, NULL, 0, NULL, NULL),
(10, 'sub category 4.1', NULL, 4, 3, '2025-08-24 12:10:03', NULL, NULL, 0, NULL, NULL),
(11, 'sub category 4.3', NULL, 4, 3, '2025-08-24 12:10:06', NULL, NULL, 0, NULL, NULL),
(12, 'sub category 5.1', NULL, 5, 3, '2025-08-24 12:10:17', NULL, NULL, 0, NULL, NULL),
(13, 'sub category 5.2', NULL, 5, 3, '2025-08-24 12:10:19', NULL, NULL, 0, NULL, NULL),
(14, 'sub category 5.3', NULL, 5, 3, '2025-08-24 12:10:21', NULL, NULL, 0, NULL, NULL),
(15, 'sub category 5.4', NULL, 5, 3, '2025-08-24 12:10:23', NULL, NULL, 0, NULL, NULL),
(16, 'sub category 5.5', NULL, 5, 3, '2025-08-24 12:10:25', NULL, NULL, 0, NULL, NULL),
(17, 'sub category 5.6', NULL, 5, 3, '2025-08-24 12:10:27', NULL, NULL, 0, NULL, NULL),
(18, 'sub category 5.7', NULL, 5, 3, '2025-08-24 12:10:29', NULL, NULL, 0, NULL, NULL),
(19, 'sub category 5.8', NULL, 5, 3, '2025-08-24 12:10:31', NULL, NULL, 0, NULL, NULL),
(20, 'sub category 5.9', NULL, 5, 3, '2025-08-24 12:10:34', NULL, NULL, 0, NULL, NULL),
(21, 'sub category 5.10', NULL, 5, 3, '2025-08-24 12:10:36', NULL, NULL, 0, NULL, NULL),
(22, 'new sub category 4.1', NULL, 4, 3, '2025-08-27 16:19:11', NULL, '2025-08-27 16:36:35', 1, 3, '2025-08-27 16:36:35'),
(23, 'new', NULL, 1, 3, '2025-09-07 16:05:48', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_users`
--

CREATE TABLE `pk_users` (
  `user_id` int NOT NULL,
  `phone_no` varchar(100) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `business_name` varchar(100) DEFAULT NULL,
  `email` varchar(70) DEFAULT NULL,
  `password` varchar(400) NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `deleted_by` int DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_users`
--

INSERT INTO `pk_users` (`user_id`, `phone_no`, `name`, `business_name`, `email`, `password`, `created_by`, `created_at`, `updated_by`, `updated_at`, `is_deleted`, `deleted_by`, `deleted_at`) VALUES
(1, '877931966', NULL, NULL, NULL, '$2b$12$xlLee7i7854Pf5aqx1dciODZMlqu6JRt18rmrzOWw5w1.4QtbQ/Ia', 1, '2025-08-24 12:01:19', NULL, NULL, 0, NULL, NULL),
(2, '877931966', NULL, NULL, NULL, '$2b$12$mzVYR5.V9ljsbJ8X/giAQuQYT98mPrXiX0uREBC32XnhuWad0hFUO', 1, '2025-08-24 12:02:15', NULL, NULL, 0, NULL, NULL),
(3, '8779319669', NULL, NULL, NULL, '$2b$12$KxfawCXT/B0lQmC8ol3kpuE5Iei7pgyOxuyDv0Gx3cPJzGj6Azh7.', 1, '2025-08-24 12:04:17', NULL, NULL, 0, NULL, NULL),
(4, '1234567890', NULL, NULL, NULL, '$2b$12$la7OwCo06yy5F0ngEHvsPuIT6V0mZ4US9JMVDA0R0CSJR/3yDmF5i', 1, '2025-08-27 15:20:47', NULL, NULL, 0, NULL, NULL),
(5, '1234567899', NULL, NULL, NULL, '$2b$12$wQI43U/ZGIobRKT0tbWFw.D/E3UMJoca1DMw7y3OkKkJRErm2decm', 1, '2025-08-27 15:23:29', NULL, NULL, 0, NULL, NULL),
(6, '1234567898', NULL, NULL, NULL, '$2b$12$RlB4dbmuVxTjTzEI4Grhc.v4gWwW6AgtGZgo.kkNdFvNW8C9Atpfq', 1, '2025-08-27 15:24:45', NULL, NULL, 0, NULL, NULL),
(7, '9098765432', NULL, NULL, NULL, '$2b$12$lL0dgcodVBZRBkS9pFoLSOWfpeqv9Br3jX6KO1Fy1baV0pmWlKPfG', 1, '2025-09-07 15:48:51', NULL, NULL, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pk_user_roles`
--

CREATE TABLE `pk_user_roles` (
  `user_role_id` int NOT NULL,
  `user_id` int NOT NULL,
  `role_id` int NOT NULL,
  `created_by` int NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pk_user_roles`
--

INSERT INTO `pk_user_roles` (`user_role_id`, `user_id`, `role_id`, `created_by`, `created_at`) VALUES
(3, 3, 1, 1, '2025-08-24 12:04:17'),
(4, 4, 3, 1, '2025-08-27 15:20:47'),
(5, 5, 3, 1, '2025-08-27 15:23:29'),
(6, 6, 3, 1, '2025-08-27 15:24:45'),
(7, 7, 3, 1, '2025-09-07 15:48:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pk_buy_products`
--
ALTER TABLE `pk_buy_products`
  ADD PRIMARY KEY (`buy_product_id`),
  ADD KEY `ix_pk_buy_products_buy_product_id` (`buy_product_id`);

--
-- Indexes for table `pk_cart`
--
ALTER TABLE `pk_cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `ix_pk_cart_cart_id` (`cart_id`);

--
-- Indexes for table `pk_category`
--
ALTER TABLE `pk_category`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `ix_pk_category_category_id` (`category_id`),
  ADD KEY `ix_pk_category_category_name` (`category_name`);

--
-- Indexes for table `pk_category_mapping`
--
ALTER TABLE `pk_category_mapping`
  ADD PRIMARY KEY (`category_mapping_id`),
  ADD KEY `ix_pk_category_mapping_sub_category_id` (`sub_category_id`),
  ADD KEY `ix_pk_category_mapping_category_mapping_id` (`category_mapping_id`),
  ADD KEY `ix_pk_category_mapping_category_id` (`category_id`);

--
-- Indexes for table `pk_information`
--
ALTER TABLE `pk_information`
  ADD PRIMARY KEY (`information_id`),
  ADD KEY `ix_pk_information_information_id` (`information_id`);

--
-- Indexes for table `pk_log`
--
ALTER TABLE `pk_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `ix_pk_log_log_id` (`log_id`);

--
-- Indexes for table `pk_offers`
--
ALTER TABLE `pk_offers`
  ADD PRIMARY KEY (`offer_id`,`offer_percentage`),
  ADD KEY `ix_pk_offers_offer_id` (`offer_id`);

--
-- Indexes for table `pk_order_alert`
--
ALTER TABLE `pk_order_alert`
  ADD PRIMARY KEY (`order_alert_id`);

--
-- Indexes for table `pk_products`
--
ALTER TABLE `pk_products`
  ADD PRIMARY KEY (`product_id`,`product_price`),
  ADD KEY `ix_pk_products_product_id` (`product_id`),
  ADD KEY `ix_pk_products_product_price` (`product_price`);

--
-- Indexes for table `pk_promocode`
--
ALTER TABLE `pk_promocode`
  ADD PRIMARY KEY (`promocode_id`,`promocode_percentage`),
  ADD KEY `ix_pk_promocode_promocode_id` (`promocode_id`);

--
-- Indexes for table `pk_roles`
--
ALTER TABLE `pk_roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `ix_pk_roles_role_name` (`role_name`),
  ADD KEY `ix_pk_roles_role_id` (`role_id`);

--
-- Indexes for table `pk_sub_category`
--
ALTER TABLE `pk_sub_category`
  ADD PRIMARY KEY (`sub_category_id`),
  ADD KEY `ix_pk_sub_category_category_id` (`category_id`),
  ADD KEY `ix_pk_sub_category_sub_category_id` (`sub_category_id`),
  ADD KEY `ix_pk_sub_category_sub_category_name` (`sub_category_name`);

--
-- Indexes for table `pk_users`
--
ALTER TABLE `pk_users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `ix_pk_users_email` (`email`),
  ADD KEY `updated_by` (`updated_by`),
  ADD KEY `deleted_by` (`deleted_by`),
  ADD KEY `ix_pk_users_business_name` (`business_name`),
  ADD KEY `ix_pk_users_user_id` (`user_id`),
  ADD KEY `ix_pk_users_name` (`name`),
  ADD KEY `ix_pk_users_phone_no` (`phone_no`);

--
-- Indexes for table `pk_user_roles`
--
ALTER TABLE `pk_user_roles`
  ADD PRIMARY KEY (`user_role_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `ix_pk_user_roles_user_role_id` (`user_role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pk_buy_products`
--
ALTER TABLE `pk_buy_products`
  MODIFY `buy_product_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pk_cart`
--
ALTER TABLE `pk_cart`
  MODIFY `cart_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pk_category`
--
ALTER TABLE `pk_category`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pk_category_mapping`
--
ALTER TABLE `pk_category_mapping`
  MODIFY `category_mapping_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `pk_information`
--
ALTER TABLE `pk_information`
  MODIFY `information_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pk_log`
--
ALTER TABLE `pk_log`
  MODIFY `log_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `pk_offers`
--
ALTER TABLE `pk_offers`
  MODIFY `offer_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pk_order_alert`
--
ALTER TABLE `pk_order_alert`
  MODIFY `order_alert_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pk_products`
--
ALTER TABLE `pk_products`
  MODIFY `product_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pk_promocode`
--
ALTER TABLE `pk_promocode`
  MODIFY `promocode_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pk_roles`
--
ALTER TABLE `pk_roles`
  MODIFY `role_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pk_sub_category`
--
ALTER TABLE `pk_sub_category`
  MODIFY `sub_category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `pk_users`
--
ALTER TABLE `pk_users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pk_user_roles`
--
ALTER TABLE `pk_user_roles`
  MODIFY `user_role_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pk_users`
--
ALTER TABLE `pk_users`
  ADD CONSTRAINT `pk_users_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `pk_users` (`user_id`),
  ADD CONSTRAINT `pk_users_ibfk_2` FOREIGN KEY (`deleted_by`) REFERENCES `pk_users` (`user_id`);

--
-- Constraints for table `pk_user_roles`
--
ALTER TABLE `pk_user_roles`
  ADD CONSTRAINT `pk_user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `pk_users` (`user_id`),
  ADD CONSTRAINT `pk_user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `pk_roles` (`role_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
