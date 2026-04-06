-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 06, 2026 at 05:43 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartmart`
--

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `image`, `is_active`, `created_at`, `updated_at`) VALUES
(3, 'flash sale', 'banners/ecM5AYlpaONFcortmpP8kbQopd4VE1kFIFRoiYAV.jpg', 1, '2026-03-08 05:26:22', '2026-03-08 05:26:22'),
(4, 'transaksi', 'banners/vNyEW9pZjZXfDARhGp2UX8Q3p82Kyu4fgf3r9VOz.jpg', 1, '2026-03-08 05:26:35', '2026-03-08 05:26:35'),
(5, 'Banner Healthy', 'banners/kERO7M0f8NQLXfIAJuqwZlXrHucICIDPv0Fuqvu4.jpg', 1, '2026-03-28 23:07:28', '2026-03-28 23:07:28'),
(6, 'Vegetarian Banner', 'banners/A1xkjz2gusj4DhxuGcTEQmymzKD3tQPRdc90n6LN.jpg', 1, '2026-03-28 23:14:11', '2026-03-28 23:14:11');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Sayur', 'sayur', NULL, '2026-03-28 05:08:48', '2026-03-28 05:08:48'),
(2, 'Bumbu dapur', 'bumbu-dapur', NULL, '2026-03-28 05:09:02', '2026-03-28 05:09:02'),
(3, 'Alat masak', 'alat-masak', NULL, '2026-03-28 05:09:10', '2026-03-28 05:09:10'),
(4, 'Daging', 'daging', NULL, '2026-03-28 05:18:27', '2026-03-28 05:18:27'),
(5, 'Buah-buahan', 'buah-buahan', NULL, '2026-03-28 05:18:48', '2026-03-28 05:18:48');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(4, '2026_02_28_221709_create_smartmart_all_tables', 1),
(5, '2026_03_01_001725_add_icon_to_categories_table', 1),
(6, '2026_03_01_020744_add_info_to_transactions_table', 1),
(7, '2026_03_01_020750_create_transaction_details_table', 1),
(8, '2026_03_01_022924_create_receipts_table', 1),
(9, '2026_03_01_071612_change_status_column_in_transactions_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sawi', 'Sawi segar berat 1 Kg', 14000.00, 19, 'products/VofeLkFP492FwvmysMHIQUannl5O0rIplakH8RLl.jpg', '2026-03-28 05:21:25', '2026-03-28 22:48:23'),
(2, 5, 'Apel', 'Apel segar paket 1 Kg', 16000.00, 30, 'products/QozHXcCl8drTZywDgp3bMDjQS8iRLi7bgI2uyTyd.jpg', '2026-03-28 05:24:03', '2026-03-28 05:24:03'),
(3, 4, 'Daging Premium', 'Daging sapi kualitas tinggi 500 gr', 46000.00, 11, 'products/L4PDXDBrKhtw4Lp4av7bKPHOYF7fRzXJtHzLuAQQ.jpg', '2026-03-28 05:25:59', '2026-03-29 08:15:33'),
(4, 3, 'Pisau Daging', 'Pisau daging Good quality', 50000.00, 40, 'products/3NPO07rWhpvVtIQ0yvSHz25xIJGxScJmNHHN63lw.jpg', '2026-03-28 23:32:42', '2026-03-28 23:32:42'),
(5, 3, 'Spatula Kayu', 'Spatula kayu food grade', 30000.00, 40, 'products/ipRbXGqSS2TUkipAqSWRGuL60KrzWJXdzg9zzVDZ.jpg', '2026-03-28 23:35:35', '2026-03-28 23:35:35'),
(6, 5, 'Jeruk manis', 'Jeruk manis asli 20.000/Kg', 20000.00, 30, 'products/kxSs0bcCq6UYg7NaWkOVgWWiqj0A3Unu99vhKcpM.jpg', '2026-03-28 23:42:08', '2026-03-28 23:42:08'),
(7, 1, 'Terong segar', 'Terong Segar ukuran besar 1 kg', 15000.00, 40, 'products/zZrLWayuaKKz5Zg7jIoOyBHE21C2t5JjDX2Cef9j.jpg', '2026-03-29 00:03:29', '2026-03-29 00:03:29'),
(8, 2, 'Ketumbar Asli', 'Ketumbar murni berat 500 gr', 15000.00, 50, 'products/yWsN0JEe0u93jzrTiZF79Gvhb8krX3j3KRquMR88.jpg', '2026-03-29 00:08:19', '2026-03-29 00:08:19'),
(9, 2, 'Cabai Merah', 'Cabai merah berat 500 gr', 20000.00, 49, 'products/3vdqO6PS6jKMwRWeFdCMa7dpg5pJ1Qu4z2Yc1DiE.jpg', '2026-03-29 00:11:05', '2026-03-29 08:15:33'),
(10, 2, 'Gula Pasir', 'Gula pasir murni 1 Kg', 17500.00, 40, 'products/u8TcSxPBClhkFWBctJzosnik3VCe9MbVnPs2Gst6.jpg', '2026-03-29 00:20:55', '2026-03-29 00:20:55');

-- --------------------------------------------------------

--
-- Table structure for table `receipts`
--

CREATE TABLE `receipts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `receipts`
--

INSERT INTO `receipts` (`id`, `transaction_id`, `product_name`, `price`, `quantity`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sawi', 14000, 1, 'products/VofeLkFP492FwvmysMHIQUannl5O0rIplakH8RLl.jpg', '2026-03-28 22:48:23', '2026-03-28 22:48:23'),
(2, 2, 'Daging Premium', 46000, 1, 'products/L4PDXDBrKhtw4Lp4av7bKPHOYF7fRzXJtHzLuAQQ.jpg', '2026-03-29 08:15:33', '2026-03-29 08:15:33'),
(3, 2, 'Cabai Merah', 20000, 1, 'products/3vdqO6PS6jKMwRWeFdCMa7dpg5pJ1Qu4z2Yc1DiE.jpg', '2026-03-29 08:15:33', '2026-03-29 08:15:33');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('maF9jGAe51Dn91rmQo9KRZXTBlEE9FLL3vDgZU4R', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiOFlvSlVJTjJlQWxsSXAwcThONExvY1hDZlNSQVh3NllnbzdPMUNVOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jaGVja291dCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWN0LzMiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTo0O3M6NDoiY2FydCI7YToxOntpOjM7YTo0OntzOjQ6Im5hbWUiO3M6MTQ6IkRhZ2luZyBQcmVtaXVtIjtzOjg6InF1YW50aXR5IjtpOjE7czo1OiJwcmljZSI7czo4OiI0NjAwMC4wMCI7czo1OiJpbWFnZSI7czo1MzoicHJvZHVjdHMvTDRQRFhEQnJLaHR3NExwNGF2N2JLUEhPWUY3ZlJ6WEp0SHpMdUFRUS5qcGciO319fQ==', 1775393631);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_number` varchar(255) NOT NULL,
  `total_price` decimal(15,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `receipt_number` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `payment_method` varchar(255) NOT NULL DEFAULT 'Transfer Bank'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `invoice_number`, `total_price`, `status`, `receipt_number`, `created_at`, `updated_at`, `phone`, `address`, `payment_method`) VALUES
(1, 2, 'INV-LFZUPQYRXI', 14000.00, 'Selesai', NULL, '2026-03-28 22:48:23', '2026-03-28 22:51:00', '081388932315', 'Depok', 'Transfer Bank'),
(2, 3, 'INV-AYK7NTCA1M', 66000.00, 'Sudah Berangkat', NULL, '2026-03-29 08:15:33', '2026-03-29 08:17:06', '081233333333333', 'Tapos depok', 'Transfer Bank');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_details`
--

CREATE TABLE `transaction_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `bank_account` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `phone`, `address`, `bank_account`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2y$12$y2mToR0UkrLCN773gDaSLuhF1pCgmW7B72boHy70ZnlSkOTXFRX8O', 'admin', '081234567890', 'Kantor Pusat SmartMart, Jawa Barat', 'BCA - 987654321', NULL, '2026-03-08 05:10:06', '2026-03-08 05:10:06'),
(2, 'Faras Maulana', 'farasezar@gmail.com', NULL, '$2y$12$YYVOGinZIvGoGRGloXpJguzzXxN2lEPYfiwqm/Z0G9oCaQpbbV7LS', 'user', NULL, NULL, NULL, NULL, '2026-03-28 22:47:13', '2026-03-28 22:47:13'),
(3, 'Faras', 'farasezar1@gmail.com', NULL, '$2y$12$BJR1.upes6bJafJUo/gFo.lakhQeoN2DleFp8.y/S2Tr4a9kbMNEi', 'user', NULL, NULL, NULL, NULL, '2026-03-29 08:14:25', '2026-03-29 08:14:25'),
(4, 'Faras', 'masuksmartmart@gmail.com', NULL, '$2y$12$fU2UjO5HbzAvuF.ButA1SOUyB8HHsRyWS5Wu5dhOI3KDiHea98.6e', 'user', NULL, NULL, NULL, NULL, '2026-04-05 05:53:35', '2026-04-05 05:53:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `receipts_transaction_id_foreign` (`transaction_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_invoice_number_unique` (`invoice_number`),
  ADD KEY `transactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_details_transaction_id_foreign` (`transaction_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `receipts`
--
ALTER TABLE `receipts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transaction_details`
--
ALTER TABLE `transaction_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `receipts`
--
ALTER TABLE `receipts`
  ADD CONSTRAINT `receipts_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD CONSTRAINT `transaction_details_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
