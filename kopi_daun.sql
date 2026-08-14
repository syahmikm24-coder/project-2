-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 14, 2026 at 12:01 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kopi_daun`
--

-- --------------------------------------------------------

--
-- Table structure for table `cashier_shifts`
--

CREATE TABLE `cashier_shifts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `starting_cash` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cash_in` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cash_out` decimal(12,2) NOT NULL DEFAULT 0.00,
  `expected_cash` decimal(12,2) NOT NULL DEFAULT 0.00,
  `actual_cash` decimal(12,2) DEFAULT NULL,
  `difference` decimal(12,2) DEFAULT NULL,
  `opened_at` datetime NOT NULL,
  `closed_at` datetime DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cashier_shifts`
--

INSERT INTO `cashier_shifts` (`id`, `user_id`, `starting_cash`, `cash_in`, `cash_out`, `expected_cash`, `actual_cash`, `difference`, `opened_at`, `closed_at`, `status`, `created_at`, `updated_at`) VALUES
(1, 8, 0.00, 0.00, 0.00, 0.00, NULL, NULL, '2026-08-12 19:44:02', NULL, 'open', '2026-08-12 11:44:02', '2026-08-12 11:44:02'),
(2, 12, 0.00, 0.00, 0.00, 0.00, NULL, NULL, '2026-08-13 12:09:46', NULL, 'open', '2026-08-13 04:09:46', '2026-08-13 04:09:46');

-- --------------------------------------------------------

--
-- Table structure for table `cash_movements`
--

CREATE TABLE `cash_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cashier_shift_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(20) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `description` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Burger', 'burger', 'Burger Kopi Daun', 1, 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(2, 'Western', 'western', 'Menu western', 2, 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(3, 'Drinks', 'drinks', 'Minuman dan coffee', 3, 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(4, 'Dessert', 'dessert', 'Dessert', 4, 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(5, 'Combo', 'combo', 'Combo makanan + minuman + gaming', 5, 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(6, 'PS5', 'ps5', 'PS5 gaming', 6, 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26');

-- --------------------------------------------------------

--
-- Table structure for table `combos`
--

CREATE TABLE `combos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ps5_hours` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `promo_price` decimal(10,2) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `combos`
--

INSERT INTO `combos` (`id`, `name`, `description`, `price`, `ps5_hours`, `status`, `created_at`, `updated_at`, `promo_price`, `is_available`) VALUES
(1, 'PS5 Combo A', 'PS5 1 jam + Burger Ayam Crispy + Drink', 25.00, 1, 'active', '2026-08-12 06:18:38', '2026-08-12 06:18:38', NULL, 1),
(2, 'PS5 Combo B', 'PS5 2 jam + Burger Daging + Fries + Drink', 35.00, 2, 'active', '2026-08-12 06:18:38', '2026-08-12 06:18:38', NULL, 1),
(3, 'PS5 Combo C', 'PS5 3 jam + 2 Burger + Fries + 2 Drinks', 50.00, 3, 'active', '2026-08-12 06:18:38', '2026-08-12 06:18:38', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `combo_items`
--

CREATE TABLE `combo_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `combo_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `item_name` varchar(150) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `combo_items`
--

INSERT INTO `combo_items` (`id`, `combo_id`, `product_id`, `item_name`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Burger Ayam Crispy', 1, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(2, 1, NULL, 'Drink', 1, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(3, 2, NULL, 'Burger Daging', 1, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(4, 2, NULL, 'Fries', 1, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(5, 2, NULL, 'Drink', 1, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(6, 3, NULL, 'Burger', 2, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(7, 3, NULL, 'Fries', 1, '2026-08-12 06:18:38', '2026-08-12 06:18:38'),
(8, 3, NULL, 'Drink', 2, '2026-08-12 06:18:38', '2026-08-12 06:18:38');

-- --------------------------------------------------------

--
-- Table structure for table `dining_tables`
--

CREATE TABLE `dining_tables` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `capacity` int(10) UNSIGNED NOT NULL DEFAULT 4,
  `status` varchar(255) NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dining_tables`
--

INSERT INTO `dining_tables` (`id`, `name`, `capacity`, `status`, `created_at`, `updated_at`) VALUES
(1, 'KD01', 2, 'occupied', '2026-08-13 02:43:24', '2026-08-13 10:57:49'),
(2, 'KD02', 2, 'occupied', '2026-08-13 04:04:34', '2026-08-13 12:01:27'),
(3, 'KD03', 2, 'available', '2026-08-13 04:04:48', '2026-08-13 04:06:02'),
(4, 'KD04', 2, 'available', '2026-08-13 04:04:54', '2026-08-13 04:06:05'),
(5, 'KD05', 2, 'available', '2026-08-13 04:04:59', '2026-08-13 04:06:09'),
(6, 'KD06', 2, 'available', '2026-08-13 04:05:06', '2026-08-13 04:06:12'),
(7, 'KD07', 2, 'available', '2026-08-13 04:05:10', '2026-08-13 04:06:15'),
(8, 'KD08', 2, 'available', '2026-08-13 04:05:22', '2026-08-13 04:08:27'),
(9, 'KD09', 2, 'available', '2026-08-13 04:05:30', '2026-08-13 04:06:22'),
(10, 'KD10', 2, 'available', '2026-08-13 04:05:36', '2026-08-13 04:06:26');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category` varchar(40) NOT NULL,
  `description` varchar(255) NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `expense_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `supplier_id`, `user_id`, `category`, `description`, `amount`, `expense_date`, `created_at`, `updated_at`) VALUES
(1, NULL, 8, 'supplier', '1', 23.00, '2026-08-13', '2026-08-13 02:41:35', '2026-08-13 02:41:35');

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `unit` varchar(20) NOT NULL DEFAULT 'unit',
  `stock_quantity` decimal(12,3) NOT NULL DEFAULT 0.000,
  `minimum_stock` decimal(12,3) NOT NULL DEFAULT 0.000,
  `cost_per_unit` decimal(12,4) NOT NULL DEFAULT 0.0000,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`id`, `supplier_id`, `name`, `unit`, `stock_quantity`, `minimum_stock`, `cost_per_unit`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'test', '1', 16.000, 8.000, 7.0000, 'active', '2026-08-13 02:39:07', '2026-08-13 09:58:52'),
(2, NULL, 'ayam', '1', 7.000, 1.000, 5.0000, 'active', '2026-08-13 02:39:59', '2026-08-13 02:39:59');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_12_000000_create_ps5_booking_tables', 1),
(5, '2026_08_12_000001_add_customer_fields_to_users_table', 1),
(6, '2026_08_12_000002_create_point_transactions_table', 1),
(7, '2026_08_12_000003_create_vouchers_table', 1),
(8, '2026_08_12_000004_create_ps5_booking_tables', 1),
(9, '2026_08_12_084916_add_toyyibpay_fields_to_orders_table', 1),
(10, '2026_08_12_090000_add_toyyibpay_fields_to_orders_table', 1),
(11, '2026_08_12_130000_create_ps5_complete', 1),
(12, '2026_08_12_140000_create_combos', 1),
(13, '2026_08_12_150000_create_orders_for_ps5_payment', 1),
(14, '2026_08_12_160000_add_billplz_fields', 1),
(15, '2026_08_12_160000_fix_order_schema_for_food_and_ps5', 1),
(16, '2026_08_13_000000_complete_fasa5_fields', 1),
(17, '2026_08_13_010000_ensure_toyyibpay_columns_on_orders', 1),
(18, '2026_08_13_000001_create_user_vouchers_table', 2),
(19, '2026_08_14_000000_create_fasa6_operations', 2),
(20, '2026_08_14_010000_normalize_fasa6_payment_method', 2);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `audience` varchar(30) NOT NULL,
  `type` varchar(40) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `audience`, `type`, `title`, `message`, `link`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 'kitchen', 'new_order', 'Order baru', 'KD-00029 masuk dapur', '/kds', NULL, '2026-08-12 12:11:39', '2026-08-12 12:11:39');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_no` varchar(40) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `customer_phone` varchar(30) DEFAULT NULL,
  `order_type` enum('dine_in','takeaway','delivery','ps5_combo') NOT NULL DEFAULT 'dine_in',
  `table_no` varchar(30) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `voucher_discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tax` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `points_earned` int(11) NOT NULL DEFAULT 0,
  `points_used` int(11) NOT NULL DEFAULT 0,
  `status` enum('pending','confirmed','preparing','ready','completed','cancelled') NOT NULL DEFAULT 'pending',
  `payment_status` enum('unpaid','pending','paid','failed','refunded') NOT NULL DEFAULT 'unpaid',
  `ps5_session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `combo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `paid_at` datetime DEFAULT NULL,
  `billplz_bill_id` varchar(80) DEFAULT NULL,
  `billplz_url` text DEFAULT NULL,
  `voucher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `toyyibpay_bill_code` varchar(255) DEFAULT NULL,
  `toyyibpay_reference` varchar(255) DEFAULT NULL,
  `source` varchar(30) DEFAULT NULL,
  `kds_status` varchar(30) DEFAULT NULL,
  `hold_status` varchar(30) DEFAULT NULL,
  `staff_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cashier_shift_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dining_table_id` bigint(20) UNSIGNED DEFAULT NULL,
  `receipt_no` varchar(255) DEFAULT NULL,
  `kds_started_at` datetime DEFAULT NULL,
  `kds_ready_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_no`, `user_id`, `customer_name`, `customer_phone`, `order_type`, `table_no`, `subtotal`, `discount`, `voucher_discount`, `tax`, `total`, `points_earned`, `points_used`, `status`, `payment_status`, `ps5_session_id`, `combo_id`, `notes`, `created_at`, `updated_at`, `payment_method`, `payment_amount`, `paid_at`, `billplz_bill_id`, `billplz_url`, `voucher_id`, `toyyibpay_bill_code`, `toyyibpay_reference`, `source`, `kds_status`, `hold_status`, `staff_id`, `cashier_shift_id`, `dining_table_id`, `receipt_no`, `kds_started_at`, `kds_ready_at`, `completed_at`) VALUES
(1, 'KD260811220538427', 7, 'paksu', '01137495480', 'takeaway', 'm055', 12.90, 0.00, 0.00, 0.00, 2.90, 2, 200, 'confirmed', 'paid', NULL, NULL, 'kosong', '2026-08-11 14:05:38', '2026-08-11 14:05:41', NULL, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'KD260811220625325', 7, 'paksu', '01137495480', 'dine_in', 'm99', 12.90, 0.00, 0.00, 0.00, 2.90, 2, 200, 'confirmed', 'paid', NULL, NULL, 'kurang pedas', '2026-08-11 14:06:25', '2026-08-11 14:06:30', NULL, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'KD260811220706670', 7, 'paksu', '01137495480', 'dine_in', 'm8', 8.90, 0.00, 0.00, 0.00, 3.90, 3, 100, 'confirmed', 'paid', NULL, NULL, 'kurang pedas', '2026-08-11 14:07:06', '2026-08-11 14:07:10', NULL, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(39, 'KD-00039', 8, 'Walk-in', NULL, 'dine_in', NULL, 17.80, 0.00, 0.00, 0.00, 17.80, 0, 0, 'confirmed', 'paid', NULL, NULL, NULL, '2026-08-13 10:10:47', '2026-08-13 10:10:47', 'qr', 17.80, '2026-08-13 18:10:47', NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00039', NULL, NULL, NULL),
(40, 'KD-00040', 8, 'Walk-in', NULL, 'dine_in', NULL, 17.80, 0.00, 0.00, 0.00, 17.80, 0, 0, 'confirmed', 'paid', NULL, NULL, NULL, '2026-08-13 10:17:58', '2026-08-13 10:17:58', 'qr', 17.80, '2026-08-13 18:17:58', NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00040', NULL, NULL, NULL),
(41, 'KD-00041', 8, 'Walk-in', NULL, 'dine_in', NULL, 19.80, 0.00, 0.00, 0.00, 19.80, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 10:35:49', '2026-08-13 10:35:49', 'toyyibpay', 19.80, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00041', NULL, NULL, NULL),
(42, 'KD-00042', 8, 'Walk-in', NULL, 'dine_in', NULL, 14.90, 0.00, 0.00, 0.00, 14.90, 0, 0, 'confirmed', 'paid', NULL, NULL, NULL, '2026-08-13 10:41:25', '2026-08-13 18:54:36', 'toyyibpay', 14.90, '2026-08-14 02:54:36', NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00042', NULL, NULL, NULL),
(43, 'KD-00043', 8, 'Walk-in', NULL, 'dine_in', NULL, 9.90, 0.00, 0.00, 0.00, 9.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 10:56:43', '2026-08-13 10:56:43', 'toyyibpay', 9.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00043', NULL, NULL, NULL),
(44, 'KD-00044', 8, 'Walk-in', NULL, 'dine_in', 'KD01', 8.90, 0.00, 0.00, 0.00, 8.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 10:57:49', '2026-08-13 10:57:49', 'toyyibpay', 8.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, 1, 'KD-00044', NULL, NULL, NULL),
(45, 'KD-00045', 8, 'Walk-in', NULL, 'dine_in', NULL, 6.90, 0.00, 0.00, 0.00, 6.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 11:10:12', '2026-08-13 11:10:12', 'toyyibpay', 6.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00045', NULL, NULL, NULL),
(46, 'KD-00046', 8, 'Walk-in', NULL, 'dine_in', NULL, 14.90, 0.00, 0.00, 0.00, 14.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 11:50:42', '2026-08-13 11:50:42', 'toyyibpay', 14.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00046', NULL, NULL, NULL),
(47, 'KD-00047', 8, 'Walk-in', NULL, 'dine_in', NULL, 8.90, 0.00, 0.00, 0.00, 8.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 11:54:26', '2026-08-13 11:54:26', 'toyyibpay', 8.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00047', NULL, NULL, NULL),
(48, 'KD-00048', 8, 'Walk-in', NULL, 'dine_in', NULL, 14.90, 0.00, 0.00, 0.00, 14.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 11:57:04', '2026-08-13 11:57:04', 'toyyibpay', 14.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00048', NULL, NULL, NULL),
(49, 'KD-00049', 8, 'Walk-in', NULL, 'dine_in', NULL, 15.90, 0.00, 0.00, 0.00, 15.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 12:00:50', '2026-08-13 12:00:50', 'toyyibpay', 15.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00049', NULL, NULL, NULL),
(50, 'KD-00050', 8, 'Walk-in', NULL, 'dine_in', 'KD02', 8.90, 0.00, 0.00, 0.00, 8.90, 0, 0, 'confirmed', 'unpaid', NULL, NULL, 'nk', '2026-08-13 12:01:27', '2026-08-13 12:01:27', 'toyyibpay', 8.90, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, 2, 'KD-00050', NULL, NULL, NULL),
(51, 'KD-00051', 8, 'Walk-in', NULL, 'dine_in', NULL, 23.80, 0.00, 0.00, 0.00, 23.80, 0, 0, 'confirmed', 'unpaid', NULL, NULL, NULL, '2026-08-13 12:02:28', '2026-08-13 12:02:28', 'toyyibpay', 23.80, NULL, NULL, NULL, NULL, NULL, NULL, 'pos', 'new', NULL, 8, 1, NULL, 'KD-00051', NULL, NULL, NULL),
(52, 'KD-00052', 8, 'Walk-in', NULL, 'dine_in', NULL, 14.90, 0.00, 0.00, 0.00, 14.90, 0, 0, 'confirmed', 'pending', NULL, NULL, NULL, '2026-08-13 20:38:17', '2026-08-13 20:38:19', 'toyyibpay', 14.90, NULL, NULL, NULL, NULL, '4ehxjjxx', 'KD-52-S1ZH24', 'pos', 'new', NULL, 8, 1, NULL, 'KD-00052', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(150) NOT NULL,
  `item_name` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `total` decimal(10,2) NOT NULL,
  `type` varchar(30) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `item_name`, `price`, `quantity`, `total`, `type`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 'Burger Arnab', NULL, 12.90, 1, 12.90, NULL, NULL, '2026-08-11 14:05:38', '2026-08-11 14:05:38'),
(2, 2, 3, 'Burger Arnab', NULL, 12.90, 1, 12.90, NULL, NULL, '2026-08-11 14:06:25', '2026-08-11 14:06:25'),
(3, 3, 1, 'Burger Ayam Crispy', NULL, 8.90, 1, 8.90, NULL, NULL, '2026-08-11 14:07:06', '2026-08-11 14:07:06'),
(43, 39, 1, 'Burger Ayam Crispy', 'Burger Ayam Crispy', 8.90, 2, 17.80, 'food', NULL, '2026-08-13 10:10:47', '2026-08-13 10:10:47'),
(44, 40, 1, 'Burger Ayam Crispy', 'Burger Ayam Crispy', 8.90, 2, 17.80, 'food', NULL, '2026-08-13 10:17:58', '2026-08-13 10:17:58'),
(45, 41, 2, 'Burger Daging', 'Burger Daging', 9.90, 2, 19.80, 'food', NULL, '2026-08-13 10:35:49', '2026-08-13 10:35:49'),
(46, 42, 4, 'Burger Unta', 'Burger Unta', 14.90, 1, 14.90, 'food', NULL, '2026-08-13 10:41:25', '2026-08-13 10:41:25'),
(47, 43, 2, 'Burger Daging', 'Burger Daging', 9.90, 1, 9.90, 'food', NULL, '2026-08-13 10:56:43', '2026-08-13 10:56:43'),
(48, 44, 1, 'Burger Ayam Crispy', 'Burger Ayam Crispy', 8.90, 1, 8.90, 'food', NULL, '2026-08-13 10:57:49', '2026-08-13 10:57:49'),
(49, 45, 8, 'Iced Coffee', 'Iced Coffee', 6.90, 1, 6.90, 'food', NULL, '2026-08-13 11:10:12', '2026-08-13 11:10:12'),
(50, 46, 4, 'Burger Unta', 'Burger Unta', 14.90, 1, 14.90, 'food', NULL, '2026-08-13 11:50:42', '2026-08-13 11:50:42'),
(51, 47, 1, 'Burger Ayam Crispy', 'Burger Ayam Crispy', 8.90, 1, 8.90, 'food', NULL, '2026-08-13 11:54:26', '2026-08-13 11:54:26'),
(52, 48, 4, 'Burger Unta', 'Burger Unta', 14.90, 1, 14.90, 'food', NULL, '2026-08-13 11:57:04', '2026-08-13 11:57:04'),
(53, 49, 6, 'Chicken Chop', 'Chicken Chop', 15.90, 1, 15.90, 'food', NULL, '2026-08-13 12:00:50', '2026-08-13 12:00:50'),
(54, 50, 1, 'Burger Ayam Crispy', 'Burger Ayam Crispy', 8.90, 1, 8.90, 'food', NULL, '2026-08-13 12:01:27', '2026-08-13 12:01:27'),
(55, 51, 1, 'Burger Ayam Crispy', 'Burger Ayam Crispy', 8.90, 1, 8.90, 'food', NULL, '2026-08-13 12:02:28', '2026-08-13 12:02:28'),
(56, 51, 4, 'Burger Unta', 'Burger Unta', 14.90, 1, 14.90, 'food', NULL, '2026-08-13 12:02:28', '2026-08-13 12:02:28'),
(57, 52, 4, 'Burger Unta', 'Burger Unta', 14.90, 1, 14.90, 'food', NULL, '2026-08-13 20:38:17', '2026-08-13 20:38:17');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `payment_ref` varchar(100) DEFAULT NULL,
  `method` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','paid','failed','refunded') NOT NULL DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `billplz_bill_id` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `payment_ref`, `method`, `amount`, `status`, `paid_at`, `created_at`, `updated_at`, `billplz_bill_id`) VALUES
(1, 1, 'DEMO-A7D15E24', 'online_banking', 2.90, 'paid', '2026-08-11 14:05:41', '2026-08-11 14:05:38', '2026-08-11 14:05:41', NULL),
(2, 2, 'DEMO-0D3D0275', 'qr', 2.90, 'paid', '2026-08-11 14:06:30', '2026-08-11 14:06:25', '2026-08-11 14:06:30', NULL),
(3, 3, 'DEMO-817A1D1F', 'cash', 3.90, 'paid', '2026-08-11 14:07:10', '2026-08-11 14:07:06', '2026-08-11 14:07:10', NULL),
(31, 39, NULL, 'qr', 17.80, 'paid', '2026-08-13 10:10:47', '2026-08-13 10:10:47', '2026-08-13 10:10:47', NULL),
(32, 40, NULL, 'qr', 17.80, 'paid', '2026-08-13 10:17:58', '2026-08-13 10:17:58', '2026-08-13 10:17:58', NULL),
(33, 41, NULL, 'toyyibpay', 19.80, 'pending', NULL, '2026-08-13 10:35:49', '2026-08-13 10:35:49', NULL),
(34, 42, 'TEST-PAYMENT', 'toyyibpay', 14.90, 'paid', '2026-08-13 18:54:36', '2026-08-13 10:41:25', '2026-08-13 18:54:36', NULL),
(35, 43, NULL, 'toyyibpay', 9.90, 'pending', NULL, '2026-08-13 10:56:43', '2026-08-13 10:56:43', NULL),
(36, 44, NULL, 'toyyibpay', 8.90, 'pending', NULL, '2026-08-13 10:57:49', '2026-08-13 10:57:49', NULL),
(37, 45, NULL, 'toyyibpay', 6.90, 'pending', NULL, '2026-08-13 11:10:12', '2026-08-13 11:10:12', NULL),
(38, 46, NULL, 'toyyibpay', 14.90, 'pending', NULL, '2026-08-13 11:50:42', '2026-08-13 11:50:42', NULL),
(39, 47, NULL, 'toyyibpay', 8.90, 'pending', NULL, '2026-08-13 11:54:26', '2026-08-13 11:54:26', NULL),
(40, 48, NULL, 'toyyibpay', 14.90, 'pending', NULL, '2026-08-13 11:57:04', '2026-08-13 11:57:04', NULL),
(41, 49, NULL, 'toyyibpay', 15.90, 'pending', NULL, '2026-08-13 12:00:50', '2026-08-13 12:00:50', NULL),
(42, 50, NULL, 'toyyibpay', 8.90, 'pending', NULL, '2026-08-13 12:01:27', '2026-08-13 12:01:27', NULL),
(43, 51, NULL, 'toyyibpay', 23.80, 'pending', NULL, '2026-08-13 12:02:28', '2026-08-13 12:02:28', NULL),
(44, 52, NULL, 'toyyibpay', 14.90, 'pending', NULL, '2026-08-13 20:38:17', '2026-08-13 20:38:17', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `point_transactions`
--

CREATE TABLE `point_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `points` int(11) NOT NULL,
  `type` enum('earn','redeem','adjustment','welcome','refund') NOT NULL,
  `description` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `point_transactions`
--

INSERT INTO `point_transactions` (`id`, `user_id`, `order_id`, `points`, `type`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 20, 'welcome', 'Welcome points', '2026-08-11 20:49:26', '0000-00-00 00:00:00'),
(2, 7, NULL, 20, 'earn', 'Welcome points', '2026-08-11 13:09:08', '2026-08-11 13:09:08'),
(3, 7, NULL, 1000, 'earn', 'Welcome points', '2026-08-11 13:09:08', '2026-08-11 13:09:08'),
(4, 7, NULL, -50, 'redeem', 'Tebus reward: Matcha FREE', '2026-08-11 14:04:35', '2026-08-11 14:04:35'),
(5, 7, NULL, -100, 'redeem', 'Tebus reward: Burger Ayam FREE', '2026-08-11 14:04:38', '2026-08-11 14:04:38'),
(6, 7, NULL, -100, 'redeem', 'Tebus reward: Burger Ayam FREE', '2026-08-11 14:04:40', '2026-08-11 14:04:40'),
(7, 7, NULL, -200, 'redeem', 'Points digunakan untuk order KD260811220538427', '2026-08-11 14:05:38', '2026-08-11 14:05:38'),
(8, 7, NULL, 2, 'earn', 'Points dari order KD260811220538427', '2026-08-11 14:05:41', '2026-08-11 14:05:41'),
(9, 7, NULL, -200, 'redeem', 'Points digunakan untuk order KD260811220625325', '2026-08-11 14:06:25', '2026-08-11 14:06:25'),
(10, 7, NULL, 2, 'earn', 'Points dari order KD260811220625325', '2026-08-11 14:06:30', '2026-08-11 14:06:30'),
(11, 7, NULL, -100, 'redeem', 'Points digunakan untuk order KD260811220706670', '2026-08-11 14:07:06', '2026-08-11 14:07:06'),
(12, 7, NULL, 3, 'earn', 'Points dari order KD260811220706670', '2026-08-11 14:07:10', '2026-08-11 14:07:10'),
(13, 7, NULL, 9, 'earn', 'Points dari order KD260811220733802', '2026-08-11 14:07:35', '2026-08-11 14:07:35'),
(14, 7, NULL, -50, 'redeem', 'Tebus reward: Matcha FREE', '2026-08-11 21:14:49', '2026-08-11 21:14:49'),
(15, 7, NULL, -50, 'redeem', 'Tebus reward: Matcha FREE', '2026-08-11 21:14:51', '2026-08-11 21:14:51'),
(16, 7, NULL, -100, 'redeem', 'Tebus reward: Burger Ayam FREE', '2026-08-11 21:15:00', '2026-08-11 21:15:00'),
(17, 7, NULL, 50, 'earn', 'Points dari order KD260812055641440', '2026-08-11 21:56:46', '2026-08-11 21:56:46'),
(18, 7, NULL, 35, 'earn', 'Points dari order KD260812055751691', '2026-08-11 21:57:55', '2026-08-11 21:57:55'),
(19, 7, NULL, 22, 'earn', 'Points dari order KD260812055834029', '2026-08-11 21:58:36', '2026-08-11 21:58:36'),
(20, 7, NULL, 58, 'earn', 'Points dari order KD260812063012967', '2026-08-11 22:30:14', '2026-08-11 22:30:14'),
(21, 7, NULL, 25, 'earn', 'Points dari order KD260812063330590', '2026-08-11 22:33:31', '2026-08-11 22:33:31'),
(22, 7, NULL, 35, 'earn', 'Points dari order KD260812063346334', '2026-08-11 22:33:47', '2026-08-11 22:33:47'),
(23, 7, NULL, 12, 'earn', 'Points dari order KD260812085344607', '2026-08-12 00:54:13', '2026-08-12 00:54:13'),
(24, 7, NULL, -150, 'redeem', 'Tebus reward: PS5 1 Jam FREE', '2026-08-12 07:20:03', '2026-08-12 07:20:03'),
(25, 7, NULL, -100, 'redeem', 'Tebus reward: Burger Ayam FREE', '2026-08-12 07:53:04', '2026-08-12 07:53:04'),
(26, 7, NULL, -100, 'redeem', 'Tebus reward: Burger Ayam FREE', '2026-08-12 07:53:07', '2026-08-12 07:53:07'),
(27, 7, NULL, 21, 'earn', 'Points dari order KD260812165118441', '2026-08-12 08:51:23', '2026-08-12 08:51:23'),
(28, 8, NULL, 20, 'earn', 'Welcome points', '2026-08-12 11:05:07', '2026-08-12 11:05:07'),
(29, 7, NULL, 8, 'earn', 'Points dari order KD-00029', '2026-08-12 12:11:39', '2026-08-12 12:11:39'),
(30, 7, NULL, 12, 'earn', 'Points dari order KD-00030', '2026-08-12 12:12:08', '2026-08-12 12:12:08'),
(31, 7, NULL, 31, 'earn', 'Points dari order KD-00031', '2026-08-12 12:21:03', '2026-08-12 12:21:03'),
(32, 8, NULL, 8, 'earn', 'Points dari order KD-00032', '2026-08-12 19:58:39', '2026-08-12 19:58:39');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `image` varchar(255) DEFAULT NULL,
  `product_type` enum('food','drink','combo','ps5_addon') NOT NULL DEFAULT 'food',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `stock` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `category` varchar(40) NOT NULL DEFAULT 'food',
  `is_recommended` tinyint(1) NOT NULL DEFAULT 0,
  `cost_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `minimum_stock` decimal(10,3) NOT NULL DEFAULT 0.000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `image`, `product_type`, `is_featured`, `status`, `stock`, `created_at`, `updated_at`, `category`, `is_recommended`, `cost_price`, `minimum_stock`) VALUES
(1, 1, 'Burger Ayam Crispy', 'burger-ayam-crispy', 'Burger ayam crispy dengan sos special Kopi Daun.', 8.90, NULL, 'food', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(2, 1, 'Burger Daging', 'burger-daging', 'Burger daging juicy dengan sayur dan sos special.', 9.90, NULL, 'food', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(3, 1, 'Burger Arnab', 'burger-arnab', 'Burger special daging arnab.', 12.90, NULL, 'food', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(4, 1, 'Burger Unta', 'burger-unta', 'Burger special daging unta.', 14.90, NULL, 'food', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(5, 2, 'Chicken Grill', 'chicken-grill', 'Chicken grill dengan black pepper sauce.', 13.90, NULL, 'food', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(6, 2, 'Chicken Chop', 'chicken-chop', 'Chicken chop dengan fries dan black pepper sauce.', 15.90, NULL, 'food', 0, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(7, 2, 'French Fries', 'french-fries', 'Kentang goreng rangup.', 5.90, NULL, 'food', 0, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(8, 3, 'Iced Coffee', 'iced-coffee', 'Coffee ais Kopi Daun.', 6.90, NULL, 'drink', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(9, 3, 'Matcha', 'matcha', 'Matcha creamy dan refreshing.', 7.90, NULL, 'drink', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(10, 3, 'Mojito', 'mojito', 'Mojito fresh tanpa alkohol.', 6.90, NULL, 'drink', 0, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(11, 3, 'Chocolate', 'chocolate', 'Chocolate ais creamy.', 6.90, NULL, 'drink', 0, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(12, 3, 'Lemon Tea', 'lemon-tea', 'Lemon tea sejuk.', 5.90, NULL, 'drink', 0, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(13, 4, 'Kunafa', 'kunafa', 'Kunafa manis dengan sos special.', 8.90, NULL, 'food', 1, 'inactive', NULL, '2026-08-11 20:49:26', '2026-08-13 02:36:43', 'food', 0, 0.00, 0.000),
(14, 5, 'Combo Basic', 'combo-basic', 'Burger + Fries + Drink + PS5 1 Jam.', 15.90, NULL, 'combo', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(15, 5, 'Combo Pro', 'combo-pro', 'Burger + Fries + Drink + PS5 2 Jam.', 22.90, NULL, 'combo', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(16, 5, 'Combo Duo', 'combo-duo', '2 Burger + 2 Drink + PS5 2 Jam.', 35.90, NULL, 'combo', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000),
(17, 5, 'Combo Family', 'combo-family', '2 Burger + Fries + 4 Drink + PS5 3 Jam.', 49.90, NULL, 'combo', 1, 'active', NULL, '2026-08-11 20:49:26', '2026-08-11 20:49:26', 'food', 0, 0.00, 0.000);

-- --------------------------------------------------------

--
-- Table structure for table `product_ingredients`
--

CREATE TABLE `product_ingredients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `ingredient_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` decimal(12,3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ps5_rooms`
--

CREATE TABLE `ps5_rooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `price_per_hour` decimal(10,2) NOT NULL DEFAULT 10.00,
  `status` varchar(30) NOT NULL DEFAULT 'active',
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `operational_status` varchar(30) NOT NULL DEFAULT 'available',
  `console_serial` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ps5_rooms`
--

INSERT INTO `ps5_rooms` (`id`, `name`, `price_per_hour`, `status`, `description`, `created_at`, `updated_at`, `operational_status`, `console_serial`) VALUES
(1, 'PS5 Room 01', 10.00, 'active', 'PS5 Gaming Room Standard', '2026-08-11 21:12:18', '2026-08-11 21:12:18', 'available', NULL),
(2, 'PS5 Room 02', 10.00, 'active', 'PS5 Gaming Room Standard', '2026-08-11 21:12:18', '2026-08-11 21:12:18', 'available', NULL),
(3, 'PS5 VIP Room', 15.00, 'active', 'PS5 VIP Gaming Room', '2026-08-11 21:12:18', '2026-08-11 21:12:18', 'available', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ps5_sessions`
--

CREATE TABLE `ps5_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `ps5_room_id` bigint(20) UNSIGNED NOT NULL,
  `start_at` datetime NOT NULL,
  `end_at` datetime NOT NULL,
  `hours` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `payment_status` varchar(20) NOT NULL DEFAULT 'unpaid',
  `booking_code` varchar(50) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_ref` varchar(80) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `actual_start_at` datetime DEFAULT NULL,
  `actual_end_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_value`, `created_at`, `updated_at`) VALUES
(1, 'store_name', 'Kopi Daun', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(2, 'currency', 'MYR', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(3, 'point_per_rm', '1', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(4, 'welcome_points', '20', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(5, 'ps5_hourly_rate', '10.00', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(6, 'ps5_reward_points', '150', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(7, 'order_minimum', '0.00', '2026-08-11 20:49:26', '2026-08-11 20:49:26');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ingredient_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(30) NOT NULL,
  `quantity` decimal(12,3) NOT NULL,
  `unit_cost` decimal(12,4) NOT NULL DEFAULT 0.0000,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `ingredient_id`, `order_id`, `user_id`, `type`, `quantity`, `unit_cost`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 8, 'in', 2.000, 7.0000, 'kosong', '2026-08-13 02:39:19', '2026-08-13 02:39:19'),
(2, 1, NULL, 8, 'in', 1.000, 7.0000, 'test', '2026-08-13 09:58:23', '2026-08-13 09:58:23'),
(3, 1, NULL, 8, 'in', 10.000, 7.0000, NULL, '2026-08-13 09:58:52', '2026-08-13 09:58:52');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `role` enum('customer','admin','cashier','kitchen','ps5_staff') NOT NULL DEFAULT 'customer',
  `status` enum('active','inactive','blocked') NOT NULL DEFAULT 'active',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`permissions`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `phone`, `email`, `password`, `points`, `role`, `status`, `is_active`, `created_at`, `updated_at`, `permissions`) VALUES
(1, 'Demo Customer', '0100000000', 'demo@kopidaun.test', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC2c4jR3Q6L4p2pY0mQ6', 20, 'customer', 'active', 1, '2026-08-11 20:49:26', '2026-08-11 20:49:26', NULL),
(7, 'paksu', '01137495480', 'paksumods@gmail.com', '$2y$12$qCpr3f3Lks7GkjP81SEEougNDPd37dm6brp0qRQ2VvjMZ9ngBQSbG', 4852, 'customer', 'active', 1, '2026-08-11 13:09:08', '2026-08-12 12:21:03', NULL),
(8, 'admin', '012548223', 'adminkopidaun@kopidaun.com', '$2y$12$ucKIy4nM7evHt0PG.rEkO.wfFsfDLw2XJBRCl8ZSzfc0C7aZqo4H.', 28, 'admin', 'active', 1, '2026-08-12 11:05:07', '2026-08-12 19:58:39', NULL),
(11, 'KDS', '01232312321', 'kds@kopidaun.com', '$2y$12$bHSmq7NCGDjluBwuevktteZrGJMVRFMkq5Ywc5Wss9OPET9YwwBH2', 0, 'kitchen', 'active', 1, '2026-08-13 03:48:55', '2026-08-13 03:48:55', NULL),
(12, 'CASHIER', '01323132131', 'cashier@kopidaun.com', '$2y$12$kF6XVDEjdDnSjOqTbocviey4J8p4yK4Ss/.EmA37kCuFR9WlERpyK', 0, 'cashier', 'active', 1, '2026-08-13 04:09:16', '2026-08-13 04:09:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_vouchers`
--

CREATE TABLE `user_vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `voucher_id` bigint(20) UNSIGNED NOT NULL,
  `claimed_at` timestamp NULL DEFAULT NULL,
  `used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `code` varchar(50) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount_type` enum('fixed','percent','free_item','ps5_free') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL DEFAULT 0.00,
  `min_spend` decimal(10,2) NOT NULL DEFAULT 0.00,
  `max_discount` decimal(10,2) DEFAULT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `expires_at` date DEFAULT NULL,
  `status` enum('active','inactive','expired') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `user_id`, `code`, `title`, `description`, `discount_type`, `discount_value`, `min_spend`, `max_discount`, `usage_limit`, `used_count`, `expires_at`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'WELCOME10', 'RM10 OFF', 'Diskaun RM10 untuk order minimum RM30.', 'fixed', 10.00, 30.00, NULL, 100, 0, '2026-12-31', 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(2, NULL, 'BURGER10', '10% OFF Burger', 'Diskaun 10% untuk burger.', 'percent', 10.00, 15.00, NULL, 100, 0, '2026-12-31', 'active', '2026-08-11 20:49:26', '2026-08-11 20:49:26'),
(3, NULL, 'PS5FREE', 'PS5 1 Jam Free', 'Tebus untuk 1 jam PS5.', 'ps5_free', 1.00, 0.00, NULL, 50, 2, '2026-12-31', 'active', '2026-08-11 20:49:26', '2026-08-13 04:07:04'),
(4, 7, 'KD-RITNASZI', 'Matcha FREE', '1 Matcha percuma', 'free_item', 0.00, 0.00, NULL, 1, 1, '2026-09-10', 'inactive', '2026-08-11 14:04:35', '2026-08-11 14:05:38'),
(9, 7, 'KD-JKR8SQED', 'Burger Ayam FREE', '1 Burger Ayam Crispy percuma', 'free_item', 0.00, 0.00, NULL, 1, 0, '2026-09-11', 'active', '2026-08-11 21:15:00', '2026-08-11 21:15:00'),
(10, 7, 'KD-SIEGLJHB', 'PS5 1 Jam FREE', '1 jam PS5 percuma', 'ps5_free', 0.00, 0.00, NULL, 1, 0, '2026-09-11', 'active', '2026-08-12 07:20:03', '2026-08-12 07:20:03');

-- --------------------------------------------------------

--
-- Table structure for table `voucher_redemptions`
--

CREATE TABLE `voucher_redemptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `voucher_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `redeemed_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `voucher_usages`
--

CREATE TABLE `voucher_usages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `voucher_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cashier_shifts`
--
ALTER TABLE `cashier_shifts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cashier_shifts_user_id_foreign` (`user_id`),
  ADD KEY `cashier_shifts_status_index` (`status`);

--
-- Indexes for table `cash_movements`
--
ALTER TABLE `cash_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cash_movements_cashier_shift_id_foreign` (`cashier_shift_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `combos`
--
ALTER TABLE `combos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `combo_items`
--
ALTER TABLE `combo_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `combo_id_index` (`combo_id`);

--
-- Indexes for table `dining_tables`
--
ALTER TABLE `dining_tables`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dining_tables_name_unique` (`name`),
  ADD KEY `dining_tables_status_index` (`status`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_expense_date_index` (`expense_date`),
  ADD KEY `expenses_supplier_id_index` (`supplier_id`),
  ADD KEY `expenses_user_id_index` (`user_id`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ingredients_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_audience_index` (`audience`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_no` (`order_no`),
  ADD UNIQUE KEY `billplz_bill_id` (`billplz_bill_id`),
  ADD UNIQUE KEY `orders_receipt_no_unique` (`receipt_no`),
  ADD KEY `idx_orders_status` (`status`),
  ADD KEY `idx_orders_payment_status` (`payment_status`),
  ADD KEY `idx_orders_user` (`user_id`),
  ADD KEY `orders_voucher_id_index` (`voucher_id`),
  ADD KEY `orders_source_index` (`source`),
  ADD KEY `orders_kds_status_index` (`kds_status`),
  ADD KEY `orders_hold_status_index` (`hold_status`),
  ADD KEY `orders_staff_id_index` (`staff_id`),
  ADD KEY `orders_cashier_shift_id_index` (`cashier_shift_id`),
  ADD KEY `orders_dining_table_id_index` (`dining_table_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_product` (`product_id`),
  ADD KEY `idx_order_items_order` (`order_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_ref` (`payment_ref`),
  ADD KEY `fk_payments_order` (`order_id`);

--
-- Indexes for table `point_transactions`
--
ALTER TABLE `point_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_points_order` (`order_id`),
  ADD KEY `idx_points_user` (`user_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_products_category_status` (`category_id`,`status`),
  ADD KEY `products_category_index` (`category`);

--
-- Indexes for table `product_ingredients`
--
ALTER TABLE `product_ingredients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_ingredients_product_id_ingredient_id_unique` (`product_id`,`ingredient_id`),
  ADD KEY `product_ingredients_ingredient_id_foreign` (`ingredient_id`);

--
-- Indexes for table `ps5_rooms`
--
ALTER TABLE `ps5_rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ps5_rooms_operational_status_index` (`operational_status`);

--
-- Indexes for table `ps5_sessions`
--
ALTER TABLE `ps5_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ps5_booking_code_unique` (`booking_code`),
  ADD KEY `ps5_user_id_index` (`user_id`),
  ADD KEY `ps5_room_id_index` (`ps5_room_id`),
  ADD KEY `ps5_start_at_index` (`start_at`),
  ADD KEY `ps5_end_at_index` (`end_at`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_movements_ingredient_id_foreign` (`ingredient_id`),
  ADD KEY `stock_movements_order_id_foreign` (`order_id`),
  ADD KEY `stock_movements_user_id_foreign` (`user_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_vouchers_user_id_voucher_id_unique` (`user_id`,`voucher_id`),
  ADD KEY `user_vouchers_voucher_id_foreign` (`voucher_id`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `fk_vouchers_user` (`user_id`),
  ADD KEY `idx_vouchers_status` (`status`);

--
-- Indexes for table `voucher_redemptions`
--
ALTER TABLE `voucher_redemptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_vr_voucher` (`voucher_id`),
  ADD KEY `fk_vr_user` (`user_id`),
  ADD KEY `fk_vr_order` (`order_id`);

--
-- Indexes for table `voucher_usages`
--
ALTER TABLE `voucher_usages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `voucher_usages_voucher_id_order_id_unique` (`voucher_id`,`order_id`),
  ADD KEY `voucher_usages_order_id_foreign` (`order_id`),
  ADD KEY `voucher_usages_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cashier_shifts`
--
ALTER TABLE `cashier_shifts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cash_movements`
--
ALTER TABLE `cash_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `combos`
--
ALTER TABLE `combos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `combo_items`
--
ALTER TABLE `combo_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `dining_tables`
--
ALTER TABLE `dining_tables`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `point_transactions`
--
ALTER TABLE `point_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `product_ingredients`
--
ALTER TABLE `product_ingredients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ps5_rooms`
--
ALTER TABLE `ps5_rooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ps5_sessions`
--
ALTER TABLE `ps5_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `voucher_redemptions`
--
ALTER TABLE `voucher_redemptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `voucher_usages`
--
ALTER TABLE `voucher_usages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cashier_shifts`
--
ALTER TABLE `cashier_shifts`
  ADD CONSTRAINT `cashier_shifts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cash_movements`
--
ALTER TABLE `cash_movements`
  ADD CONSTRAINT `cash_movements_cashier_shift_id_foreign` FOREIGN KEY (`cashier_shift_id`) REFERENCES `cashier_shifts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD CONSTRAINT `ingredients_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `point_transactions`
--
ALTER TABLE `point_transactions`
  ADD CONSTRAINT `fk_points_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_points_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `product_ingredients`
--
ALTER TABLE `product_ingredients`
  ADD CONSTRAINT `product_ingredients_ingredient_id_foreign` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_ingredients_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ps5_sessions`
--
ALTER TABLE `ps5_sessions`
  ADD CONSTRAINT `ps5_sessions_room_fk` FOREIGN KEY (`ps5_room_id`) REFERENCES `ps5_rooms` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ps5_sessions_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_ingredient_id_foreign` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_movements_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `stock_movements_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD CONSTRAINT `user_vouchers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_vouchers_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD CONSTRAINT `fk_vouchers_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `voucher_redemptions`
--
ALTER TABLE `voucher_redemptions`
  ADD CONSTRAINT `fk_vr_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vr_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_vr_voucher` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `voucher_usages`
--
ALTER TABLE `voucher_usages`
  ADD CONSTRAINT `voucher_usages_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `voucher_usages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `voucher_usages_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
