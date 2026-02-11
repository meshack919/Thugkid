-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 10, 2026 at 08:45 PM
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
-- Database: `ecommerce_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`) VALUES
(13, 'Electronics', NULL),
(14, 'Clothing', NULL),
(15, 'Home & Kitchen', NULL),
(16, 'Sports', NULL),
(17, 'Books', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `shipping_address` text NOT NULL,
  `status` enum('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `order_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `total_amount`, `shipping_address`, `status`, `order_date`) VALUES
(1, 1, 49.99, 'dlwd,', 'pending', '2026-02-01 07:54:27'),
(2, 1, 249.99, 'ank', 'pending', '2026-02-01 08:29:39'),
(3, 1, 249.99, 'askz', 'pending', '2026-02-01 08:38:27'),
(4, 1, 249.99, '123 Test Street, Test City', 'pending', '2026-02-01 08:39:26'),
(5, 1, 249.99, 'sadsaf', 'pending', '2026-02-01 08:50:46'),
(6, 1, 249.99, 'fhi;op', 'pending', '2026-02-02 15:11:29'),
(7, 1, 249.99, 'adw', 'pending', '2026-02-02 15:56:08'),
(8, 1, 24.99, 'kl;', 'pending', '2026-02-10 10:20:25'),
(9, 1, 24.99, 'kl;', 'pending', '2026-02-10 10:20:37'),
(10, 1, 99.99, 'Test Address', 'pending', '2026-02-10 10:59:50'),
(11, 1, 29.99, 'xfhukl', 'pending', '2026-02-10 18:27:50'),
(12, 1, 999.99, 'jhui', 'pending', '2026-02-10 18:39:45'),
(13, 1, 89.99, 'zdfgrh', 'pending', '2026-02-10 18:42:59'),
(14, 1, 89.99, 'dtyuio', 'pending', '2026-02-10 18:52:59'),
(15, 1, 89.99, 'dtyuiogh', 'pending', '2026-02-10 18:54:57');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price`, `subtotal`) VALUES
(1, 1, 13, 1, 49.99, 49.99),
(2, 2, 7, 1, 249.99, 249.99),
(3, 3, 7, 1, 249.99, 249.99),
(4, 4, 7, 1, 249.99, 249.99),
(5, 5, 7, 1, 249.99, 249.99),
(6, 6, 7, 1, 249.99, 249.99),
(7, 7, 7, 1, 249.99, 249.99),
(8, 8, 37, 1, 24.99, 24.99),
(9, 9, 37, 1, 24.99, 24.99),
(10, 10, 1, 2, 49.99, 99.98),
(11, 11, 62, 1, 29.99, 29.99),
(12, 12, 56, 1, 999.99, 999.99),
(13, 13, 60, 1, 89.99, 89.99),
(14, 14, 60, 1, 89.99, 89.99),
(15, 15, 60, 1, 89.99, 89.99);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `image_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `description`, `category_id`, `price`, `stock_quantity`, `image_url`, `created_at`) VALUES
(56, 'iPhone 15 Pro', 'Latest Apple smartphone with A17 chip', 1, 999.99, 49, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(57, 'Samsung Galaxy S24', 'Android flagship phone', 1, 849.99, 45, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(58, 'Nike Air Max', 'Comfortable running shoes', 2, 129.99, 100, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(59, 'Levi\'s Jeans', 'Classic blue jeans', 2, 79.99, 80, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(60, 'Coffee Maker', 'Automatic coffee machine', 3, 89.99, 27, 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(61, 'Kitchen Blender', 'Powerful blender for smoothies', 3, 59.99, 40, 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(62, 'Basketball', 'Professional NBA basketball', 4, 29.99, 59, 'https://images.unsplash.com/photo-1546519638-68e109498ffc?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(63, 'Yoga Mat', 'Premium thick yoga mat', 4, 34.99, 70, 'https://images.unsplash.com/photo-1599901860904-17e6ed7083a0?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(64, 'JavaScript Book', 'Complete JavaScript guide', 5, 39.99, 90, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=300&auto=format&fit=crop', '2026-02-10 11:46:54'),
(65, 'Python Programming', 'Learn Python from scratch', 5, 44.99, 85, 'https://images.unsplash.com/photo-1589998059171-988d887df646?w=300&auto=format&fit=crop', '2026-02-10 11:46:54');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `review_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('customer','admin') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password_hash`, `full_name`, `phone`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@shop.com', '$2y$10$oihvYRtpptVDbiBw.Jrc3euIzwe/IDB7a5SxN8Oau21H91vuBX/q2', 'Admin User', NULL, 'admin', '2026-02-01 07:42:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
