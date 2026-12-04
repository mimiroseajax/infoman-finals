-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 01:40 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `infoman`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `city` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`branch_id`, `branch_name`, `city`) VALUES
(1, 'Legazpi Village', 'Makati'),
(2, 'MOA Square', 'Pasay'),
(3, 'Opus Mall', 'Quezon City'),
(4, 'Otaku Room BGC', 'Taguig'),
(5, 'The Podium', 'Mandaluyong');

-- --------------------------------------------------------

--
-- Stand-in structure for view `branch_sales`
-- (See below for the actual view)
--
CREATE TABLE `branch_sales` (
`branch_id` int(11)
,`branch_name` varchar(100)
,`total_orders` bigint(21)
,`total_sales` decimal(42,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Coffee'),
(2, 'Pastry'),
(3, 'Tea');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `position` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `hire_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `branch_id`, `first_name`, `last_name`, `position`, `email`, `hire_date`) VALUES
(1, 1, 'Ginger', 'Breadman', 'Waitress', 'gingerxmas@gmail.com', '2025-06-07'),
(2, 2, 'Koko', 'Sumi', 'Guest Coordinator', 'kokomi@gmail.com', '2023-11-04'),
(3, 3, 'Josh', 'HeeHee', 'Barista', 'shuehee@gmail.com', '2024-12-01'),
(4, 4, 'Mini', 'Vessel', 'Branch Manager', 'chosenvessel@gmail.com', '2020-09-07'),
(5, 5, 'Cali', 'Cancan', 'Branch Manager', 'linoline@gmail.com', '2020-09-07');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `branch_id` int(11) NOT NULL,
  `sold_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `branch_id`, `sold_at`) VALUES
(1001, 1, '2026-12-01 08:10:00'),
(1002, 2, '2026-12-01 10:25:00'),
(1003, 1, '2026-12-01 12:30:00'),
(1004, 3, '2026-12-01 14:15:00'),
(1005, 4, '2026-12-01 15:40:00'),
(1006, 5, '2026-12-02 10:35:00');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_id` int(11) NOT NULL,
  `sku` varchar(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price_pesos` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_id`, `sku`, `quantity`, `unit_price_pesos`) VALUES
(1001, 'CROIS', 1, 85.00),
(1001, 'LATTE', 2, 140.00),
(1002, 'AMER', 1, 120.00),
(1002, 'ROLL', 1, 95.00),
(1003, 'MOCHA', 1, 165.00),
(1004, 'LATTE', 1, 150.00),
(1004, 'TEA', 2, 100.00),
(1005, 'AMER', 2, 120.00),
(1006, 'CROIS', 2, 85.00),
(1006, 'LATTE', 2, 150.00);

-- --------------------------------------------------------

--
-- Stand-in structure for view `order_summary`
-- (See below for the actual view)
--
CREATE TABLE `order_summary` (
`order_id` int(11)
,`branch_name` varchar(100)
,`sold_at` datetime
,`total_amount` decimal(42,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `sku` varchar(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `price_pesos` decimal(10,2) NOT NULL
) ;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`sku`, `category_id`, `product_name`, `price_pesos`) VALUES
('AMER', 1, 'Americano', 120.00),
('CROIS', 2, 'Butter Croissant', 85.00),
('LATTE', 1, 'Iced Latte', 150.00),
('MOCHA', 1, 'Mocha', 165.00),
('ROLL', 2, 'Cinnamon Roll', 95.00),
('TEA', 3, 'Iced Black Tea', 100.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`branch_id`),
  ADD UNIQUE KEY `branch_name` (`branch_name`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_employees_branch` (`branch_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_orders_branch` (`branch_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_id`,`sku`),
  ADD KEY `fk_items_product` (`sku`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`sku`),
  ADD KEY `fk_products_category` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1007;

-- --------------------------------------------------------

--
-- Structure for view `branch_sales`
--
DROP TABLE IF EXISTS `branch_sales`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `branch_sales`  AS SELECT `b`.`branch_id` AS `branch_id`, `b`.`branch_name` AS `branch_name`, count(distinct `o`.`order_id`) AS `total_orders`, coalesce(sum(`oi`.`quantity` * `oi`.`unit_price_pesos`),0) AS `total_sales` FROM ((`branches` `b` left join `orders` `o` on(`b`.`branch_id` = `o`.`branch_id`)) left join `order_items` `oi` on(`o`.`order_id` = `oi`.`order_id`)) GROUP BY `b`.`branch_id`, `b`.`branch_name` ;

-- --------------------------------------------------------

--
-- Structure for view `order_summary`
--
DROP TABLE IF EXISTS `order_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `order_summary`  AS SELECT `o`.`order_id` AS `order_id`, `b`.`branch_name` AS `branch_name`, `o`.`sold_at` AS `sold_at`, sum(`oi`.`quantity` * `oi`.`unit_price_pesos`) AS `total_amount` FROM ((`orders` `o` join `branches` `b` on(`o`.`branch_id` = `b`.`branch_id`)) join `order_items` `oi` on(`o`.`order_id` = `oi`.`order_id`)) GROUP BY `o`.`order_id`, `b`.`branch_name`, `o`.`sold_at` ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_employees_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`) ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `fk_items_product` FOREIGN KEY (`sku`) REFERENCES `products` (`sku`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
