-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 05:31 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restora_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Starters', 'Crispy appetizers and tandoori starters', '2026-11-18 18:35:44'),
(2, 'Main Course', 'Signature curries and rich gravies', '2026-11-18 18:35:44'),
(3, 'Breads & Rice', 'Tandoori rotis, butter naan, jeera rice, and biryani', '2026-11-18 20:21:09'),
(4, 'Beverages', 'Refreshing drinks and traditional lassi', '2026-11-18 18:35:44'),
(5, 'Desserts', 'Traditional Indian sweets and ice creams', '2026-11-18 20:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `category_id`, `name`, `description`, `price`, `image_path`, `is_available`, `created_at`) VALUES
(2, 1, 'Crispy Corn Chilli Pepper', 'Golden fried sweet corn tossed with bell peppers and crushed pepper', 190.00, 'menu_1795682312_816.jpg', 1, '2026-11-18 20:21:09'),
(3, 1, 'Chicken Tangdi Kebab', 'Juicy marinated chicken drumsticks roasted in clay tandoor', 290.00, 'menu_1795682301_831.jpg', 1, '2026-11-18 20:21:09'),
(4, 2, 'Paneer Butter Masala', 'Cottage cheese simmered in rich tomato, butter, and cashew gravy', 280.00, 'menu_1795682283_197.jpg', 1, '2026-11-18 20:21:09'),
(5, 2, 'Dal Makhani', 'Slow-cooked black lentils finished with cream and white butter', 230.00, 'menu_1795682266_989.jpg', 1, '2026-11-18 20:21:09'),
(6, 2, 'Butter Chicken', 'Tandoori chicken tikka cooked in velvety makhani gravy', 340.00, 'menu_1795682251_174.jpg', 1, '2026-11-18 20:21:09'),
(7, 3, 'Butter Naan', 'Soft leavened flatbread baked in tandoor and brushed with butter', 55.00, 'menu_1795682234_157.jpg', 1, '2026-11-18 20:21:09'),
(8, 3, 'Garlic Naan', 'Tandoori naan topped with minced garlic and fresh coriander', 70.00, 'menu_1795682218_512.jpg', 1, '2026-11-18 20:21:09'),
(9, 1, 'Egg chicken chow mein', 'Noodles are a staple food made from unleavened dough—typically wheat, rice, buckwheat, or other starches—rolled flat and cut, stretched, or extruded into long strips or strings', 250.00, 'menu_1795682207_397.jpg', 1, '2026-11-18 19:12:49'),
(10, 1, 'Classic Paneer Tikka', 'Soft cottage cheese cubes marinated in spiced hung curd and char-grilled with peppers and onions.', 230.00, 'menu_1795682188_347.jpg', 1, '2026-11-18 19:56:13'),
(11, 4, 'Mango Lassi', 'Thick creamy yogurt smoothie blended with Alphonso mango pulp', 120.00, 'menu_1795682168_730.jpg', 1, '2026-11-18 20:21:09'),
(12, 5, 'Hot Gulab Jamun (2 Pcs)', 'Warm khoya dumplings soaked in cardamom rose syrup', 110.00, 'menu_1795281891_111.jpg', 1, '2026-11-18 20:21:09');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_number` varchar(30) NOT NULL,
  `table_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `order_status` enum('Pending','Accepted','Preparing','Ready','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
  `payment_status` enum('Unpaid','Paid') NOT NULL DEFAULT 'Unpaid',
  `payment_method` enum('Cash','UPI','Card') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `table_id`, `user_id`, `customer_name`, `customer_phone`, `subtotal`, `tax_amount`, `total_amount`, `order_status`, `payment_status`, `payment_method`, `created_at`) VALUES
(1, 'ORD-20261119-101', 1, 1, NULL, NULL, 630.00, 31.50, 661.50, 'Completed', 'Paid', 'UPI', '2026-11-18 17:21:09'),
(2, 'ORD-20261119-102', 2, 1, NULL, NULL, 820.00, 41.00, 861.00, 'Completed', 'Paid', 'Card', '2026-11-18 18:21:09'),
(3, 'ORD-20261118-584', 1, 1, NULL, NULL, 0.00, 0.00, 250.00, 'Completed', 'Paid', NULL, '2026-11-18 19:30:54'),
(4, 'ORD-20261118-993', 1, 1, NULL, NULL, 0.00, 0.00, 230.00, 'Completed', 'Paid', NULL, '2026-11-18 19:58:36'),
(5, 'ORD-20261118-223', 1, 1, NULL, NULL, 0.00, 0.00, 480.00, 'Completed', 'Paid', 'UPI', '2026-11-18 20:16:17'),
(6, 'ORD-20261118-140', 1, 1, NULL, NULL, 0.00, 0.00, 110.00, 'Completed', 'Paid', 'Cash', '2026-11-18 20:33:45'),
(7, 'ORD-20261118-405', 1, 1, 'Krishna', '7205023606', 0.00, 0.00, 735.00, 'Completed', 'Paid', 'Cash', '2026-11-18 20:40:26'),
(8, 'ORD-20261118-402', 6, 1, 'Krishna', '7205023606', 0.00, 0.00, 620.00, 'Completed', 'Paid', 'UPI', '2026-11-18 20:42:40'),
(9, 'ORD-20261118-007', 3, 1, NULL, NULL, 770.00, 38.50, 808.50, 'Completed', 'Paid', 'UPI', '2026-11-18 20:43:44'),
(10, 'ORD-20261119-803', 1, 1, 'Aditya', '8093909608', 0.00, 0.00, 655.00, 'Completed', 'Paid', 'Cash', '2026-11-19 02:36:55'),
(11, 'ORD-20261119-219', 1, 1, 'Riya', '6206911194', 0.00, 0.00, 465.00, 'Completed', 'Paid', 'Cash', '2026-11-19 05:19:04'),
(12, 'ORD-20261119-390', 1, 1, 'Cgh', '7205023606', 0.00, 0.00, 230.00, 'Completed', 'Paid', 'Cash', '2026-11-19 09:04:43'),
(13, 'ORD-20261119-011', 3, 1, NULL, NULL, 600.00, 30.00, 630.00, 'Completed', 'Paid', 'Cash', '2026-11-19 09:07:02');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `menu_item_id` int(10) UNSIGNED DEFAULT NULL,
  `item_name` varchar(150) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `menu_item_id`, `item_name`, `quantity`, `unit_price`, `line_total`, `created_at`) VALUES
(1, 3, 9, '', 1, 250.00, 0.00, '2026-11-18 19:30:54'),
(2, 4, 10, '', 1, 230.00, 0.00, '2026-11-18 19:58:36'),
(3, 5, 9, '', 1, 250.00, 0.00, '2026-11-18 20:16:17'),
(4, 5, 10, '', 1, 230.00, 0.00, '2026-11-18 20:16:17'),
(5, 2, 6, 'Butter Chicken', 1, 340.00, 340.00, '2026-11-18 20:21:09'),
(6, 2, 8, 'Garlic Naan', 1, 70.00, 70.00, '2026-11-18 20:21:09'),
(7, 2, 11, 'Mango Lassi', 1, 120.00, 120.00, '2026-11-18 20:21:09'),
(8, 3, 9, 'Hyderabadi Dum Biryani', 1, 290.00, 290.00, '2026-11-18 20:21:09'),
(9, 3, 10, 'Fresh Lime Soda', 2, 90.00, 180.00, '2026-11-18 20:21:09'),
(10, 4, 2, 'Crispy Corn Chilli Pepper', 1, 190.00, 190.00, '2026-11-18 20:21:09'),
(11, 4, 5, 'Dal Makhani', 1, 230.00, 230.00, '2026-11-18 20:21:09'),
(12, 4, 11, 'Mango Lassi', 1, 120.00, 120.00, '2026-11-18 20:21:09'),
(13, 4, 7, 'Butter Naan', 1, 55.00, 55.00, '2026-11-18 20:21:09'),
(14, 4, 10, 'Fresh Lime Soda', 1, 90.00, 90.00, '2026-11-18 20:21:09'),
(15, 6, 12, '', 1, 110.00, 0.00, '2026-11-18 20:33:45'),
(16, 7, 6, '', 1, 340.00, 0.00, '2026-11-18 20:40:26'),
(17, 7, 7, '', 3, 55.00, 0.00, '2026-11-18 20:40:26'),
(18, 7, 10, '', 1, 230.00, 0.00, '2026-11-18 20:40:26'),
(19, 8, 4, '', 1, 280.00, 0.00, '2026-11-18 20:42:40'),
(20, 8, 6, '', 1, 340.00, 0.00, '2026-11-18 20:42:40'),
(21, 9, 12, 'Hot Gulab Jamun (2 Pcs)', 7, 110.00, 770.00, '2026-11-18 20:43:44'),
(22, 10, 2, '', 1, 190.00, 0.00, '2026-11-19 02:36:55'),
(23, 10, 6, '', 1, 340.00, 0.00, '2026-11-19 02:36:55'),
(24, 10, 7, '', 1, 55.00, 0.00, '2026-11-19 02:36:55'),
(25, 10, 8, '', 1, 70.00, 0.00, '2026-11-19 02:36:55'),
(26, 11, 6, '', 1, 340.00, 0.00, '2026-11-19 05:19:04'),
(27, 11, 7, '', 1, 55.00, 0.00, '2026-11-19 05:19:04'),
(28, 11, 8, '', 1, 70.00, 0.00, '2026-11-19 05:19:04'),
(29, 12, 11, '', 1, 120.00, 0.00, '2026-11-19 09:04:43'),
(30, 12, 12, '', 1, 110.00, 0.00, '2026-11-19 09:04:43'),
(31, 13, 11, 'Mango Lassi', 5, 120.00, 600.00, '2026-11-19 09:07:02');

-- --------------------------------------------------------

--
-- Table structure for table `restaurant_tables`
--

CREATE TABLE `restaurant_tables` (
  `id` int(10) UNSIGNED NOT NULL,
  `table_number` varchar(20) NOT NULL,
  `capacity` int(10) UNSIGNED NOT NULL DEFAULT 2,
  `status` enum('Available','Occupied','Reserved') NOT NULL DEFAULT 'Available',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `restaurant_tables`
--

INSERT INTO `restaurant_tables` (`id`, `table_number`, `capacity`, `status`, `created_at`) VALUES
(1, 'T-01', 2, 'Available', '2026-11-18 19:24:46'),
(2, 'T-02', 4, 'Available', '2026-11-18 19:24:46'),
(3, 'T-03', 4, 'Available', '2026-11-18 19:24:46'),
(4, 'T-04', 6, 'Available', '2026-11-18 19:24:46'),
(5, 'T-05', 2, 'Available', '2026-11-18 19:24:46'),
(6, 'VIP-1', 8, 'Available', '2026-11-18 19:24:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Staff') NOT NULL DEFAULT 'Staff',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'Restora Admin', 'admin', '$2y$12$Iuc/aLdP7oTWxw2ty0m1Suzn.KAR7QALb3kNiBADDSMPER4bgnJd2', 'Admin', '2026-11-17 15:05:15'),
(2, 'Krishna', 'krishna@restora.co', '$2y$12$DNS.RAKpMN2SJaMlDxtAXO6EMa3puV4c0fmNn.jouVB6GJ8Qkzvk2', 'Admin', '2026-11-17 15:22:15'),
(3, 'Krishna', 'Krishna', '$2y$12$K1dPo4Tc7y.MVFvti5GInueRg2h5JTQYK8mdR9C7zfvvTEkr7YSUy', 'Staff', '2026-11-21 17:44:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_menu_category` (`category_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `idx_order_table` (`table_id`),
  ADD KEY `idx_order_user` (`user_id`),
  ADD KEY `idx_order_status` (`order_status`),
  ADD KEY `idx_order_created` (`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_items_order` (`order_id`),
  ADD KEY `idx_order_items_menu` (`menu_item_id`);

--
-- Indexes for table `restaurant_tables`
--
ALTER TABLE `restaurant_tables`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `table_number` (`table_number`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `restaurant_tables`
--
ALTER TABLE `restaurant_tables`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `fk_menu_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_table` FOREIGN KEY (`table_id`) REFERENCES `restaurant_tables` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_menu` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
