-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2024 at 07:44 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `about`
--

CREATE TABLE `about` (
  `about_id` int(11) NOT NULL,
  `about_title` varchar(250) NOT NULL,
  `about_content` text NOT NULL,
  `about_video` varchar(50) NOT NULL,
  `about_vision` varchar(500) NOT NULL,
  `about_mission` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `about`
--

INSERT INTO `about` (`about_id`, `about_title`, `about_content`, `about_video`, `about_vision`, `about_mission`) VALUES
(1, 'About Title', '<p><strong>Welcome to Royale Grandeur</strong>, where sophistication meets innovation. We specialize in offering the finest luxury products, curated to reflect the highest standards of craftsmanship and elegance. Our exclusive collection is designed for those who appreciate quality, style, and timeless appeal. With a commitment to excellence and unparalleled service, we invite you to experience the epitome of luxury shopping. Discover a world where your desires are met with precision and grace.</p>', 'xU6EaaDNsTs', 'Our vision is to redefine luxury shopping by creating a seamless online experience that combines exclusivity, innovation, and elegance. We aim to be the leading destination for discerning customers, offering unparalleled access to the world’s most exquisite products. Through uncompromising quality and personalized service, we aspire to set new standards in luxury retail.', 'Our mission is to offer a curated selection of premium products that embody the essence of luxury and craftsmanship. We are committed to delivering exceptional quality, exclusivity, and an effortless shopping experience for our customers. By blending innovation with timeless elegance, we strive to exceed expectations and set new benchmarks in the world of luxury retail.');

-- --------------------------------------------------------

--
-- Table structure for table `bank`
--

CREATE TABLE `bank` (
  `bank_id` int(11) NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `bank_iban` varchar(100) NOT NULL,
  `bank_accountname` varchar(100) NOT NULL,
  `bank_status` enum('0','1') NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `bank`
--

INSERT INTO `bank` (`bank_id`, `bank_name`, `bank_iban`, `bank_accountname`, `bank_status`) VALUES
(1, 'ABC Bank', 'BN01001111000123', 'MUJAHID VHORA', '1'),
(2, 'HDFC', 'BN111122223334445', 'AYAN KHAN', '1'),
(4, 'ICIC', 'BN98763454353342', 'TAPAN SHAH', '1');

-- --------------------------------------------------------

--
-- Table structure for table `basket`
--

CREATE TABLE `basket` (
  `basket_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_unit` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `category_top` int(2) NOT NULL,
  `category_seourl` varchar(250) NOT NULL,
  `category_order` int(2) NOT NULL,
  `category_status` enum('0','1') NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `category_top`, `category_seourl`, `category_order`, `category_status`) VALUES
(1, 'Shoes', 0, 'shoes', 0, '1'),
(2, 'Shirt', 0, 'shirt', 1, '1'),
(3, 'Blazers & Suits', 0, 'blazers-suits', 2, '1'),
(4, 'Parfum', 0, 'parfum', 3, '1'),
(6, 'Jackets', 0, 'jackets', 5, '1'),
(10, 'Trousers', 0, 'trousers', 6, '1'),
(11, 'Watch', 0, 'watch', 7, '1');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `comment_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `comment_detail` text NOT NULL,
  `comment_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `comment_status` enum('0','1') NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `menu_id` int(11) NOT NULL,
  `menu_top` varchar(50) NOT NULL,
  `menu_name` varchar(100) NOT NULL,
  `menu_detail` text NOT NULL,
  `menu_url` varchar(250) NOT NULL,
  `menu_order` int(2) NOT NULL,
  `menu_status` enum('0','1') NOT NULL,
  `menu_seourl` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`menu_id`, `menu_top`, `menu_name`, `menu_detail`, `menu_url`, `menu_order`, `menu_status`, `menu_seourl`) VALUES
(1, '0', 'About', 'About Page', 'about', 0, '1', 'about'),
(3, '0', 'Contact', '<p>We would love to hear from you! Whether you have inquiries about our exclusive collections, need assistance with an order, or wish to explore personalized services, our team is here to help. Please fill out the form below, and one of our luxury specialists will get back to you promptly. Experience our commitment to exceptional customer service today.</p><p>&nbsp;</p>', 'contact', 3, '1', 'contact'),
(4, '0', 'Categories', 'Categories Page', 'categories', 1, '1', 'categories');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `order_no` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `order_total` float(9,2) NOT NULL,
  `order_type` varchar(50) NOT NULL,
  `order_bank` varchar(50) NOT NULL,
  `order_pay` enum('0','1') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `order_time`, `order_no`, `user_id`, `order_total`, `order_type`, `order_bank`, `order_pay`) VALUES
(1003, '2023-07-25 19:59:52', NULL, 8, 9000.00, 'Bank Payment', 'DEFG Bank', '0'),
(1004, '2023-07-25 20:06:53', NULL, 8, 750.00, 'Bank Payment', 'ABC Bank', '0'),
(1005, '2023-08-12 11:46:15', NULL, 8, 583.00, 'Bank Payment', 'DEFG Bank', '0'),
(1006, '2024-10-08 04:56:06', NULL, 0, 0.00, 'Bank Payment', 'ICIC', '0'),
(1007, '2024-10-15 11:05:40', NULL, 10, 15999.00, 'Bank Payment', 'HDFC', '0'),
(1008, '2024-10-15 11:07:44', NULL, 10, 4449.00, 'Bank Payment', 'ICIC', '0'),
(1009, '2024-10-15 11:12:14', NULL, 10, 15999.00, 'Bank Payment', 'ICIC', '0');

-- --------------------------------------------------------

--
-- Table structure for table `orders_detail`
--

CREATE TABLE `orders_detail` (
  `orderdetail_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_price` float(9,2) NOT NULL,
  `product_unit` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `orders_detail`
--

INSERT INTO `orders_detail` (`orderdetail_id`, `order_id`, `product_id`, `product_price`, `product_unit`) VALUES
(7, 1003, 1, 375.00, 1),
(8, 1003, 5, 375.00, 15),
(9, 1003, 5, 375.00, 1),
(10, 1003, 5, 375.00, 5),
(11, 1003, 5, 375.00, 1),
(12, 1003, 5, 375.00, 1),
(13, 1004, 1, 375.00, 2),
(14, 1005, 7, 583.00, 1),
(15, 1007, 75, 0.00, 1),
(16, 1007, 15, 15999.00, 1),
(17, 1008, 16, 4449.00, 1),
(18, 1009, 15, 15999.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `product_name` varchar(250) NOT NULL,
  `product_seourl` varchar(250) NOT NULL,
  `product_detail` text NOT NULL,
  `product_price` float(9,2) NOT NULL,
  `product_video` varchar(50) NOT NULL,
  `product_keyword` varchar(250) NOT NULL,
  `product_stock` int(11) NOT NULL,
  `product_status` enum('0','1') NOT NULL,
  `product_order` int(2) NOT NULL,
  `product_homeshowcase` enum('0','1') NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `category_id`, `product_time`, `product_name`, `product_seourl`, `product_detail`, `product_price`, `product_video`, `product_keyword`, `product_stock`, `product_status`, `product_order`, `product_homeshowcase`) VALUES
(15, 1, '2024-10-02 07:42:36', 'NEW BALANCE', 'new-balance', '<p><i>Men\'s Mindful Grey MORE Running Shoes</i></p>', 15999.00, '', '1', 10, '1', 5, '1'),
(16, 1, '2024-10-02 07:43:50', ' PUMA', 'puma', '<p><i>Unisex Road Rider Pace Setter White Sneakers</i></p>', 4449.00, '', '2', 20, '1', 10, '1'),
(17, 1, '2024-10-02 07:45:23', 'LUXORO FORMELLO', 'luxoro-formello', '<p><i>Men\'s Liora Brown Loafers</i></p>', 10791.00, '', '3', 15, '1', 4, '1'),
(18, 1, '2024-10-02 07:48:06', 'ADIDAS', 'adidas', '<p><i>Men\'s Green AlphaBoost V2 Running Shoes</i></p>', 11999.00, '', '4', 12, '1', 5, '1'),
(19, 1, '2024-10-02 07:49:19', 'ONITSUKA TIGER', 'onitsuka-tiger', '<h2><i>Men\'s Mexico 66 SABOT Cream &amp; Mako Blue Mules</i></h2>', 11000.00, '', '6', 5, '1', 4, '1'),
(20, 1, '2024-10-02 07:50:52', 'ALDO', 'aldo', '<p><i>Men\'s GWERACIEN Light Brown Chelsea Boots</i></p>', 19999.00, '', '7', 23, '1', 9, '1'),
(21, 1, '2024-10-02 07:52:32', ' UNDER ARMOUR', 'under-armour', '<p><i>Women\'s Charged Pursuit 3 Pink Running Shoes</i></p>', 7499.00, '', '12', 15, '1', 12, '1'),
(22, 1, '2024-10-02 07:53:44', 'ALDO', 'aldo', '<p><i>Women\'s CAROTERIEL Other White Sneakers</i></p>', 13999.00, '', '9', 0, '1', 4, '1'),
(23, 1, '2024-10-02 07:55:55', 'ON', 'on', '<p><i>Men\'s Cloudtrax 1 Chai &amp; Ivory Logo Running Shoes</i></p>', 24999.00, '', '8', 11, '1', 8, '1'),
(24, 1, '2024-10-02 07:58:39', 'BAGATT', 'bagatt', '<p><i>Women\'s Scala Light Brown Perforated Loafers</i></p>', 10990.00, '', '10', 5, '1', 2, '1'),
(26, 2, '2024-10-03 10:42:53', 'SELECTED HOMME', 'selected-homme', '<p><i>White Slim Fit Shirt</i></p>', 3149.00, '', '12', 15, '1', 2, '1'),
(27, 2, '2024-10-03 10:44:24', 'Gant', 'gant', '<p><i>Pink Striped Relaxed Fit Shirt</i></p>', 3600.00, '', '11', 10, '1', 5, '1'),
(28, 2, '2024-10-03 10:46:11', 'Brooks Brothers', 'brooks-brothers', '<p><i>X Thomas Mason Cotton Dress Shirt&nbsp;</i></p>', 2500.00, '', '13', 5, '1', 1, '1'),
(29, 2, '2024-10-03 10:47:12', 'Corneliani', 'corneliani', '<p><i>Brown Regular Fit Shirt&nbsp;</i></p>', 34000.00, '', '14', 20, '1', 9, '1'),
(30, 2, '2024-10-03 10:48:29', 'Lacoste', 'lacoste', '<p><i>Blue Slim Fit Shirt</i></p>', 10200.00, '', '15', 7, '1', 4, '1'),
(31, 2, '2024-10-03 10:49:44', 'Brooks Brothers', 'brooks-brothers', '<p><i>Pink Modern Fit Fitted Stretch Supima Cotton Non-Iron Mini Stripe Dress Shirt&nbsp;</i></p>', 7200.00, '', '16', 11, '1', 6, '1'),
(32, 2, '2024-10-03 10:50:34', ' Gant', 'gant', '<p><i>Blue Regular Fit Shirt&nbsp;</i></p>', 7999.00, '', '17', 5, '1', 9, '1'),
(33, 2, '2024-10-03 10:51:24', 'GUESS', 'guess', '<p><i>Women\'s Maroon Polyester Floral Regular Fit Shirt&nbsp;</i></p>', 7490.00, '', '18', 18, '1', 8, '1'),
(34, 2, '2024-10-03 10:52:30', 'Ritu Kumar', 'ritu-kumar', '<p><i>Orange Nirvi Shirt</i></p>', 4900.00, '', '19', 10, '1', 9, '1'),
(35, 2, '2024-10-03 10:53:23', 'Forever New', 'forever-new', '<p><i>Burnt Red Jacqui Petite Regular Fit Shirt</i></p>', 5400.00, '', '20', 7, '1', 3, '1'),
(36, 3, '2024-10-03 10:56:47', 'Man Wearing Green B.. ', 'man-wearing-green-b', '', 13499.00, '', '', 10, '1', 2, '1'),
(37, 3, '2024-10-03 10:57:43', 'Black Button Blazer', 'black-button-blazer', '', 54000.00, '', '', 5, '1', 5, '1'),
(38, 3, '2024-10-03 10:58:48', 'ANT Men Khaki', 'ant-men-khaki', '', 34999.00, '', '', 9, '1', 9, '1'),
(39, 3, '2024-10-03 10:59:36', 'Urban Chic Suit', 'urban-chic-suit', '', 21999.00, '', '', 9, '1', 6, '1'),
(40, 3, '2024-10-03 11:00:29', 'Plush Grey Wedding', 'plush-grey-wedding', '', 35000.00, '', '', 5, '1', 3, '1'),
(41, 4, '2024-10-03 11:04:31', 'Hugo Boss Boss', 'hugo-boss-boss', '', 10000.00, '', '', 6, '1', 3, '1'),
(42, 4, '2024-10-03 11:05:43', 'Chopard Wish', 'chopard-wish', '', 2460.00, '', '', 7, '1', 2, '1'),
(43, 4, '2024-10-03 11:22:15', 'Tom Ford Noir', 'tom-ford-noir', '', 15400.00, '', '', 10, '1', 3, '1'),
(44, 4, '2024-10-03 11:23:04', ' OMAN LUXURY', 'oman-luxury', '<p>Angham Eau de Parfum - 100 ml&nbsp;</p>', 39500.00, '', '34', 20, '1', 9, '1'),
(45, 4, '2024-10-03 11:23:59', 'Paco Rabanne\'s ', 'paco-rabanne-s', '', 10530.00, '', '', 15, '1', 7, '1'),
(46, 6, '2024-10-03 11:27:55', 'Omni-Heat Reflectiv', 'omni-heat-reflectiv', '', 9899.00, '', '', 5, '1', 2, '1'),
(47, 6, '2024-10-03 11:31:46', 'Men\'s Labyrinth Loop', 'men-s-labyrinth-loop', '', 21599.00, '', '', 9, '1', 1, '1'),
(48, 6, '2024-10-03 11:33:24', 'Fit Zip-Front Biker', 'fit-zip-front-biker', '', 16792.00, '', '', 7, '1', 8, '1'),
(49, 6, '2024-10-03 11:34:29', 'Stand Collar Puffer', 'stand-collar-puffer', '', 37500.00, '', '', 1, '1', 9, '1'),
(50, 6, '2024-10-03 11:35:58', 'BLACK/BROWN LEA..', 'black-brown-lea', '', 30999.00, '', '', 10, '1', 5, '1'),
(51, 6, '2024-10-03 11:36:40', 'GANT Hooded Puffer ', 'gant-hooded-puffer', '', 16500.00, '', '', 10, '1', 5, '1'),
(52, 6, '2024-10-03 11:37:24', 'GUESS Fit Parka', 'guess-fit-parka', '', 18392.00, '', '', 6, '1', 7, '1'),
(53, 6, '2024-10-03 11:38:46', 'Alpine Microlight ECO', 'alpine-microlight-eco', '', 14025.00, '', '', 10, '1', 8, '1'),
(54, 6, '2024-10-03 11:39:49', 'Omni-Heat Reflective', 'omni-heat-reflective', '', 13499.00, '', '', 5, '1', 9, '1'),
(55, 6, '2024-10-03 11:40:34', 'Calvin Klein Jeans', 'calvin-klein-jeans', '', 11699.00, '', '', 4, '1', 5, '1'),
(56, 10, '2024-10-03 15:11:29', 'True Religion', 'true-religion', '<p>11999</p>', 0.00, '', '51', 10, '1', 4, '1'),
(57, 10, '2024-10-03 15:12:33', 'Brooks Brothers', 'brooks-brothers', '<p>Grey Regular Fit Pants&nbsp;</p>', 18000.00, '', '52', 18, '1', 1, '1'),
(58, 10, '2024-10-03 15:13:32', 'SELECTED HOMME', 'selected-homme', '<p>Grey Checked Slim Fit Flat Front Trousers&nbsp;</p>', 4949.00, '', '53', 5, '1', 2, '1'),
(59, 10, '2024-10-03 15:14:39', 'Lindbergh', 'lindbergh', '<p>Brown Fashion Slim Fit Flat Front Trousers&nbsp;</p>', 2999.00, '', '54', 9, '1', 6, '1'),
(60, 10, '2024-10-03 15:15:33', 'Abraham & Thakore', 'abraham-thakore', '<p>Black Broken Pinstripes Trouser&nbsp;</p>', 8900.00, '', '55', 12, '1', 3, '1'),
(61, 10, '2024-10-03 15:16:12', 'Iconic', 'iconic', '<p>Wine Checked Straight Fit Flat Front Trousers&nbsp;</p>', 3999.00, '', '56', 7, '1', 7, '1'),
(62, 10, '2024-10-03 15:17:02', 'Ritu Kumar', 'ritu-kumar', '<p>Green Dhoti Draped Pant&nbsp;</p>', 5900.00, '', '57', 9, '1', 5, '1'),
(63, 10, '2024-10-03 15:17:51', 'Brooks Brothers', 'brooks-brothers', '<p>Beige Wide Leg Trousers In Crepe&nbsp;</p>', 20000.00, '', '58', 6, '1', 3, '1'),
(64, 10, '2024-10-03 15:19:14', 'B. COPENHAGEN ', 'b-copenhagen', '<p>Sand Linen Pants&nbsp;</p>', 4059.00, '', '59', 11, '1', 8, '1'),
(65, 10, '2024-10-03 15:20:04', 'CALVIN KLEIN JEANS', 'calvin-klein-jeans', '<p>Black Printed Flared Fit Trousers&nbsp;</p>', 5279.00, '', '60', 15, '1', 6, '1'),
(66, 11, '2024-10-03 15:21:11', 'Seiko 5 Sports', 'seiko-5-sports', '<p>SSK003K1 SKX Sports Style \'Blueberry\' GMT Re-Interpretation Watch for Men&nbsp;</p>', 40279.00, '', '61', 13, '1', 9, '1'),
(67, 11, '2024-10-03 15:23:18', 'TSAR BOMBA', 'tsar-bomba', '<p>TB8204Q-04 Chronograph Watch for Men&nbsp;</p>', 21077.00, '', '62', 10, '1', 8, '1'),
(68, 11, '2024-10-03 15:23:45', ' Rado HyperChrome', 'rado-hyperchrome', '<p>R32502203 HyperChrome Watch for Men&nbsp;</p>', 116300.00, '', '63', 5, '1', 2, '1'),
(69, 11, '2024-10-03 15:25:44', 'Versace', 'versace', '<p>VE3D00622 Greca Chic Watch for Women&nbsp;</p>', 62480.00, '', '64', 10, '1', 4, '1'),
(70, 11, '2024-10-03 15:26:32', 'Just Cavalli', 'just-cavalli', '<p>JC1L248M0085 Classico Lungo Watch for Women&nbsp;</p>', 22185.00, '', '65', 7, '1', 2, '1'),
(71, 11, '2024-10-03 15:27:24', 'Atowak Cobra', 'atowak-cobra', '<p>C1-S131 COBRA Automatic Watch for Men&nbsp;</p>', 201060.00, '', '66', 25, '1', 10, '1'),
(72, 11, '2024-10-03 15:28:48', 'OLTO-8 ', 'olto-8', '', 44115.00, 'IF1-S1311 INFINITY I Automatic Watch for Men ', '67', 20, '1', 10, '1'),
(73, 11, '2024-10-03 15:30:44', 'GOLDEN CONCEPT', 'golden-concept', '<p>Apple Watch Case Sunset Orange SPIII45 for Apple Watch Ultra 49 MM&nbsp;</p>', 75000.00, '', '68', 15, '1', 6, '1'),
(75, 3, '2024-10-13 11:59:05', 'PETER ENGLAND Men ', 'peter-england-men', '', 13000.00, '', '', 19, '1', 7, '1'),
(76, 3, '2024-10-13 11:59:41', 'Pink Herren', 'pink-herren', '', 14999.00, '', '', 12, '1', 3, '1'),
(77, 3, '2024-10-13 11:59:51', 'Louis Philippe Men', 'louis-philippe-men', '', 13999.00, '', '', 27, '1', 4, '1'),
(78, 3, '2024-10-13 11:59:59', 'Royal Black Tuxedo', 'royal-black-tuxedo', '', 15999.00, '', '', 15, '1', 5, '1'),
(79, 3, '2024-10-13 12:00:05', 'Black Tie Event Blazer', 'black-tie-event-blazer', '', 17999.00, '', '', 12, '1', 1, '1'),
(80, 3, '2024-10-13 12:00:11', 'Onyx Black Party Wear', 'onyx-black-party-wear', '', 21000.00, '', '', 12, '1', 2, '1'),
(81, 3, '2024-10-13 12:00:18', 'Luxury Blue Linen Su..', 'luxury-blue-linen-su', '', 15000.00, '', '', 15, '1', 5, '1'),
(82, 3, '2024-10-13 12:01:49', 'Classic Charcoal Blazer', 'classic-charcoal-blazer', '', 10999.00, '', '', 10, '1', 4, '1'),
(83, 3, '2024-10-13 12:01:56', 'Sophisticated Maroon', 'sophisticated-maroon', '', 18999.00, '', '', 24, '1', 7, '1'),
(84, 3, '2024-10-13 12:02:02', 'Black Double-Breast', 'black-double-breast', '', 12000.00, '', '', 14, '1', 4, '1'),
(85, 3, '2024-10-13 12:02:09', 'Executive Navy Blazer', 'executive-navy-blazer', '', 17999.00, '', '', 10, '1', 9, '1'),
(86, 3, '2024-10-13 12:02:15', 'Midnight Blue Majesty', 'midnight-blue-majesty', '', 14999.00, '', '', 14, '1', 4, '1'),
(87, 3, '2024-10-13 12:02:29', 'Louis Philippe Men Bla.. ', 'louis-philippe-men-bla', '', 30000.00, '', '', 30, '1', 20, '1'),
(88, 3, '2024-10-13 12:02:35', 'Burnt Sienna Suit', 'burnt-sienna-suit', '', 12999.00, '', '', 20, '1', 5, '1'),
(89, 3, '2024-10-13 12:02:41', 'Elegant Grey Suit', 'elegant-grey-suit', '', 13999.00, '', '', 20, '1', 3, '1'),
(90, 3, '2024-10-13 12:02:47', ' Rustic Brown', 'rustic-brown', '', 22000.00, '', '', 22, '1', 9, '1'),
(91, 3, '2024-10-13 12:02:54', 'Luxury Velvet Blazer', 'luxury-velvet-blazer', '', 20000.00, '', '', 22, '1', 2, '1'),
(92, 3, '2024-10-13 12:03:00', 'Beachside Bloom Suit', 'beachside-bloom-suit', '', 19999.00, '', '', 29, '1', 9, '1'),
(93, 3, '2024-10-13 12:03:06', 'Majestic Black Slim Fit', 'majestic-black-slim-fit', '', 12999.00, '', '', 12, '1', 2, '1'),
(94, 3, '2024-10-13 12:03:14', 'Midnight Blue Formal', 'midnight-blue-formal', '', 19999.00, '', '', 25, '1', 15, '1'),
(95, 3, '2024-10-13 12:03:20', 'Classic Navy Tailored', 'classic-navy-tailored', '', 25000.00, '', '', 20, '1', 9, '1'),
(96, 3, '2024-10-13 12:03:27', 'Men\'s Emerald Green', 'men-s-emerald-green', '', 30000.00, '', '', 30, '1', 19, '1'),
(97, 3, '2024-10-13 12:03:33', 'Men\'s Grey Plaid Suit', 'men-s-grey-plaid-suit', '', 22999.00, '', '', 20, '1', 10, '1'),
(98, 3, '2024-10-13 12:03:40', 'Prestige Navy Blue Suit', 'prestige-navy-blue-suit', '', 22000.00, '', '', 12, '1', 4, '1'),
(99, 3, '2024-10-13 12:03:46', 'Platinum Of-White Suit', 'platinum-of-white-suit', '', 20000.00, '', '', 20, '1', 9, '1'),
(100, 4, '2024-10-13 12:17:00', 'Jaguar Classic Black', 'jaguar-classic-black', '', 9999.00, '', '', 19, '1', 5, '1'),
(101, 4, '2024-10-13 12:17:17', 'Bvlgari Man in Black', 'bvlgari-man-in-black', '', 13000.00, '', '', 13, '1', 4, '1'),
(102, 4, '2024-10-13 12:17:26', ' Chopard Oud Malaki', 'chopard-oud-malaki', '', 20000.00, '', '', 20, '1', 10, '1'),
(103, 4, '2024-10-13 12:17:45', 'Davidoff Cool WaterW..', 'davidoff-cool-waterw', '', 11999.00, '', '', 11, '1', 5, '1'),
(104, 4, '2024-10-13 12:17:51', 'BOSS Scent Absolute', 'boss-scent-absolute', '', 13999.00, '', '', 13, '1', 4, '1'),
(105, 4, '2024-10-13 12:17:57', 'Boss Nuit by Hugo Boss', 'boss-nuit-by-hugo-boss', '', 9999.00, '', '', 10, '1', 5, '1'),
(106, 4, '2024-10-13 12:18:08', 'Versace Eros', 'versace-eros', '', 15000.00, '', '', 20, '1', 10, '1'),
(107, 4, '2024-10-13 12:18:16', 'Yellow Diamond', 'yellow-diamond', '', 12000.00, '', '', 20, '1', 10, '1'),
(108, 4, '2024-10-13 12:18:24', 'Man Eau Fraiche', 'man-eau-fraiche', '', 14750.00, '', '', 20, '1', 1, '1'),
(109, 4, '2024-10-13 12:18:31', 'Versace Crystal Noir', 'versace-crystal-noir', '', 12000.00, '', '', 10, '1', 3, '1'),
(110, 4, '2024-10-13 12:18:38', 'Boss Nuit Pour Femme', 'boss-nuit-pour-femme', '', 11750.00, '', '', 10, '1', 9, '1'),
(111, 4, '2024-10-13 12:18:47', 'Carolina Herrera', 'carolina-herrera', '', 9999.00, '', '', 10, '1', 9, '1'),
(112, 4, '2024-10-13 12:19:01', 'Y Eau de Parfum', 'y-eau-de-parfum', '', 20000.00, '', '', 12, '1', 2, '1'),
(113, 4, '2024-10-13 12:19:08', 'YSL\'s Libre', 'ysl-s-libre', '', 10000.00, '', '', 10, '1', 4, '1'),
(114, 4, '2024-10-13 12:19:15', 'Guess Seductive FMist', 'guess-seductive-fmist', '', 12750.00, '', '', 20, '1', 16, '1'),
(115, 4, '2024-10-13 12:19:28', 'Hugo Boss BossB', 'hugo-boss-bossb', '', 10000.00, '', '', 10, '1', 9, '1'),
(116, 4, '2024-10-13 12:19:35', 'Acqua di Giò ', 'acqua-di-gio', '', 15555.00, '', '', 30, '1', 3, '1'),
(117, 4, '2024-10-13 12:19:44', 'Carlton London Victory', 'carlton-london-victory', '', 12650.00, '', '', 12, '1', 2, '1'),
(118, 4, '2024-10-13 12:19:51', 'Azz.. Wanted by Night', 'azz-wanted-by-night', '', 14450.00, '', '', 12, '1', 5, '1'),
(119, 4, '2024-10-13 12:19:57', 'Spicebomb Extreme', 'spicebomb-extreme', '', 10000.00, '', '', 22, '1', 5, '1'),
(120, 4, '2024-10-13 12:20:03', 'Baldessarini Signature', 'baldessarini-signature', '', 12950.00, '', '', 12, '1', 4, '1'),
(121, 4, '2024-10-13 12:20:10', 'Creed Aventus', 'creed-aventus', '', 18950.00, '', '', 10, '1', 7, '1'),
(122, 4, '2024-10-13 12:20:17', 'Golden MountainW..', 'golden-mountainw', '', 15555.00, '', '', 15, '1', 5, '1'),
(123, 4, '2024-10-13 12:20:23', 'Silver Mountain Water', 'silver-mountain-water', '', 15555.00, '', '', 15, '1', 5, '1'),
(124, 4, '2024-10-13 12:20:29', 'Tom Ford Oud Wood', 'tom-ford-oud-wood', '', 12750.00, '', '', 12, '1', 3, '1'),
(132, 1, '2024-10-13 12:31:14', 'Lino Pumps Heels', 'lino-pumps-heels', '', 9000.00, '', '', 10, '1', 5, '1'),
(134, 1, '2024-10-13 12:31:24', 'PUMA  Electrify Nitro 3', 'puma-electrify-nitro-3', '', 10000.00, '', '', 20, '1', 6, '1'),
(135, 1, '2024-10-13 12:31:29', 'Puma Kids\' FV Sneaker', 'puma-kids-fv-sneaker', '', 9999.00, '', '', 25, '1', 10, '1'),
(136, 1, '2024-10-13 12:31:33', 'New Balance Men 860', 'new-balance-men-860', '', 15000.00, '', '', 30, '1', 10, '1'),
(137, 1, '2024-10-13 12:31:38', 'UA HOVR Phantom 3', 'ua-hovr-phantom-3', '', 20999.00, '', '', 12, '1', 10, '1'),
(138, 1, '2024-10-13 12:31:43', 'Men\'s MIDCITY LOW White', 'men-s-midcity-low-white', '', 12000.00, '', '', 30, '1', 15, '1'),
(139, 1, '2024-10-13 12:31:51', 'Black Leather Loafer', 'black-leather-loafer', '', 13999.00, '', '', 13, '1', 3, '1'),
(140, 1, '2024-10-13 12:31:56', 'ALDO  Sneakers', 'aldo-sneakers', '', 18999.00, '', '', 18, '1', 8, '1'),
(141, 1, '2024-10-13 12:32:02', 'Varese Gold Leather', 'varese-gold-leather', '', 4999.00, '', '', 25, '1', 5, '1'),
(142, 1, '2024-10-13 12:32:10', 'Brown Transverse Hike', 'brown-transverse-hike', '', 9999.00, '', '', 10, '1', 5, '1'),
(143, 1, '2024-10-13 12:32:15', 'Onitsuka Tiger', 'onitsuka-tiger', '', 15999.00, '', '', 20, '1', 10, '1'),
(144, 1, '2024-10-13 12:32:19', 'On Womens Cloudrock ', 'on-womens-cloudrock', '', 31999.00, '', '', 30, '1', 10, '1'),
(145, 1, '2024-10-13 12:32:24', '574 LEGACY Lace-Up', '574-legacy-lace-up', '', 9999.00, '', '', 10, '1', 4, '1'),
(146, 1, '2024-10-13 12:32:28', 'Puma Court Shatter', 'puma-court-shatter', '', 12999.00, '', '', 20, '1', 10, '1'),
(147, 1, '2024-10-13 12:32:42', 'UA M HOVR Phantom 3', 'ua-m-hovr-phantom-3', '', 15999.00, '', '', 15, '1', 5, '1'),
(148, 1, '2024-10-13 12:32:46', 'Suede Loafers - Black', 'suede-loafers-black', '', 5999.00, '', '', 5, '1', 2, '1'),
(149, 1, '2024-10-13 12:32:50', 'Adidas ULTRABOOST 5', 'adidas-ultraboost-5', '', 17999.00, '', '', 17, '1', 7, '1'),
(151, 1, '2024-10-13 12:44:15', 'New Balance Men 1080', 'new-balance-men-1080', '', 10000.00, '', '', 10, '1', 3, '1'),
(152, 11, '2024-10-13 13:11:29', 'Dean Chronograph', 'dean-chronograph', '', 14499.00, '', '', 10, '1', 2, '1'),
(153, 11, '2024-10-13 13:11:38', 'Maserati Potenza', 'maserati-potenza', '', 12000.00, '', '', 12, '1', 5, '1'),
(154, 11, '2024-10-13 13:11:45', 'Tissot PR 100', 'tissot-pr-100', '', 10000.00, '', '', 6, '1', 7, '1'),
(155, 11, '2024-10-13 13:11:54', 'Black Tissot Chrono', 'black-tissot-chrono', '', 48000.00, '', '', 5, '1', 2, '1'),
(156, 11, '2024-10-13 13:12:02', 'Men\'s Tissot Carson', 'men-s-tissot-carson', '', 56000.00, '', '', 12, '1', 6, '1'),
(157, 11, '2024-10-13 13:12:11', 'Tissot T-Wave Women\'s', 'tissot-t-wave-women-s', '', 12000.00, '', '', 15, '1', 9, '1'),
(158, 11, '2024-10-13 13:12:20', 'Guess  Analog Watch ', 'guess-analog-watch', '', 9795.00, '', '', 20, '1', 10, '1'),
(159, 11, '2024-10-13 13:12:27', 'Tissot PRC 200', 'tissot-prc-200', '', 49000.00, '', '', 10, '1', 5, '1'),
(160, 11, '2024-10-13 13:13:31', 'Tissot Seastar 1000', 'tissot-seastar-1000', '', 58000.00, '', '', 20, '1', 9, '1'),
(161, 11, '2024-10-13 13:16:14', 'Tissot Men Blue', 'tissot-men-blue', '', 33000.00, '', '', 17, '1', 7, '1'),
(162, 11, '2024-10-13 13:16:23', 'Tissot PRS 516', 'tissot-prs-516', '', 46500.00, '', '', 4, '1', 12, '1'),
(163, 11, '2024-10-13 13:16:31', 'Casio Men\'s G-Shock', 'casio-men-s-g-shock', '', 15999.00, '', '', 10, '1', 5, '1'),
(164, 11, '2024-10-13 13:16:38', 'Guess Rose Gold', 'guess-rose-gold', '', 20000.00, '', '', 20, '1', 7, '1'),
(165, 11, '2024-10-13 13:16:45', 'MICHAEL KORS ', 'michael-kors', '', 13999.00, '', '', 13, '1', 3, '1'),
(166, 11, '2024-10-13 13:16:55', 'Balmain Haute', 'balmain-haute', '', 40000.00, '', '', 15, '1', 5, '1'),
(167, 11, '2024-10-13 13:17:02', 'Fossil Stella Sport', 'fossil-stella-sport', '', 14495.00, '', '', 14, '1', 4, '1'),
(168, 11, '2024-10-13 13:17:10', 'Fossil Rye Rose', 'fossil-rye-rose', '', 4999.00, '', '', 19, '1', 6, '1'),
(169, 11, '2024-10-13 13:17:16', 'Tissot Bellissima', 'tissot-bellissima', '', 54000.00, '', '', 9, '1', 3, '1'),
(170, 11, '2024-10-13 13:19:01', 'G-Shock', 'g-shock', '', 12000.00, '', '', 20, '1', 10, '1'),
(171, 11, '2024-10-13 13:19:09', 'Hydro Conquest', 'hydro-conquest', '', 122000.00, '', '', 19, '1', 9, '1'),
(172, 11, '2024-10-13 13:19:17', 'Armani Exchange', 'armani-exchange', '', 15000.00, '', '', 13, '1', 3, '1'),
(173, 11, '2024-10-13 13:19:25', 'Versace Navy Blue', 'versace-navy-blue', '', 88000.00, '', '', 5, '1', 2, '1'),
(174, 11, '2024-10-13 13:19:33', 'Maserati', 'maserati', '', 19000.00, '', '', 19, '1', 9, '1'),
(176, 11, '2024-10-13 13:20:01', 'Michael Kors', 'michael-kors', '', 12999.00, '', '', 9, '1', 3, '1'),
(177, 11, '2024-10-13 13:20:09', 'Citizen Automatic', 'citizen-automatic', '', 36000.00, '', '', 15, '1', 5, '1'),
(178, 11, '2024-10-13 13:20:18', 'Michael Kors', 'michael-kors', '', 13999.00, '', '', 13, '1', 3, '1'),
(179, 6, '2024-10-13 13:26:36', 'Womens Grand Trek', 'womens-grand-trek', '', 15999.00, '', '', 15, '1', 5, '1'),
(180, 6, '2024-10-13 13:26:43', 'Co. Hooded Padded', 'co-hooded-padded', '', 17000.00, '', '', 10, '1', 5, '1'),
(181, 6, '2024-10-13 13:26:52', 'Poster of Maluma', 'poster-of-maluma', '', 9999.00, '', '', 9, '1', 2, '1'),
(182, 6, '2024-10-13 13:27:00', 'Pure Cotton Tailored', 'pure-cotton-tailored', '', 13999.00, '', '', 10, '1', 5, '1'),
(183, 6, '2024-10-13 13:27:07', 'Premium Shield Po...', 'premium-shield-po', '', 15999.00, '', '', 20, '1', 10, '1'),
(184, 6, '2024-10-13 13:27:15', 'Gant Black Printed', 'gant-black-printed', '', 19499.00, '', '', 30, '1', 25, '1'),
(185, 6, '2024-10-13 13:27:22', 'Black Omni-Heat', 'black-omni-heat', '', 10499.00, '', '', 10, '1', 5, '1'),
(186, 6, '2024-10-13 13:27:29', 'Ivory long day jac...', 'ivory-long-day-jac', '', 74800.00, '', '', 40, '1', 20, '1'),
(187, 6, '2024-10-13 13:27:36', 'Lindbergh White Puff', 'lindbergh-white-puff', '', 45999.00, '', '', 20, '1', 13, '1'),
(188, 6, '2024-10-13 13:27:42', 'Aria Wash Denim', 'aria-wash-denim', '', 14999.00, '', '', 20, '1', 6, '1');

-- --------------------------------------------------------

--
-- Table structure for table `product_photo`
--

CREATE TABLE `product_photo` (
  `productphoto_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `productphoto_path` varchar(255) NOT NULL,
  `productphoto_order` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `product_photo`
--

INSERT INTO `product_photo` (`productphoto_id`, `product_id`, `productphoto_path`, `productphoto_order`) VALUES
(21, 15, 'images/product/20727289262805130279MP000000021495956_658Wx734H_202409251406033.png', 0),
(22, 15, 'images/product/275562300723337232561.png', 0),
(23, 16, 'images/product/207763164927068244414.png', 0),
(24, 16, 'images/product/24849258233193128122MP000000022802121_658Wx734H_202407041555503.png', 0),
(25, 17, 'images/product/297962924821179275283.png', 0),
(26, 17, 'images/product/30272223072252625299MP000000010715606_658Wx734H_202109250731193.png', 0),
(27, 18, 'images/product/316662339929752297235.png', 0),
(28, 18, 'images/product/27683311742207621767MP000000023442632_658Wx734H_202408261807563.png', 0),
(29, 19, 'images/product/27454298142699930766MP000000008587519_658Wx734H_202101171819473.png', 0),
(30, 19, 'images/product/306743121226733277886.png', 0),
(32, 20, 'images/product/23600243972984731266MP000000023183218_658Wx734H_202408030151384.png', 0),
(33, 20, 'images/product/31274256262527526350MP000000023183218_658Wx734H_202408030151435.png', 0),
(34, 21, 'images/product/2455230428294982594112.png', 0),
(35, 21, 'images/product/20404268583132529990MP000000021749644_658Wx734H_202403301625112.png', 0),
(36, 22, 'images/product/245292568626761257299.png', 0),
(37, 22, 'images/product/25448288832995221951MP000000023122001_658Wx734H_202407302344324.png', 0),
(38, 23, 'images/product/297762996423908248498.png', 0),
(39, 23, 'images/product/23218233873025828244MP000000023643697_658Wx734H_202409131228022.png', 0),
(40, 24, 'images/product/2172726999224412068210.png', 0),
(41, 24, 'images/product/24129202823125226576MP000000022035865_658Wx734H_202404251258095.png', 0),
(42, 25, 'images/product/263932767329004209395.png', 0),
(43, 25, 'images/product/24356279053012629260MP000000012337507_658Wx734H_202310081452133.png', 0),
(44, 26, 'images/product/248322695421500224511.png', 0),
(45, 26, 'images/product/26011248582626024279MP000000023525841_658Wx734H_202409051838183.png', 0),
(46, 27, 'images/product/219712107222667304612.png', 0),
(47, 27, 'images/product/26107314652700020920MP000000016489497_658Wx734H_202302112005463.png', 0),
(48, 28, 'images/product/241673179626181205783.png', 0),
(49, 28, 'images/product/293502751821276251773.png', 0),
(50, 29, 'images/product/245212990226951283604.png', 0),
(51, 29, 'images/product/24683278392379528740MP000000023220571_658Wx734H_202408071622563.png', 0),
(52, 30, 'images/product/267722282023628286735.png', 0),
(53, 30, 'images/product/22632242472849527250MP000000012337507_658Wx734H_202310081452133.png', 0),
(56, 32, 'images/product/238432502321732293637.png', 0),
(57, 32, 'images/product/31684203612898227332MP000000023395110_658Wx734H_202408222236233.png', 0),
(58, 33, 'images/product/232552567429853224038.png', 0),
(59, 33, 'images/product/30476244332865929987MP000000022638538_658Wx734H_202406182330053.png', 0),
(60, 34, 'images/product/236512247325098262359.png', 0),
(61, 34, 'images/product/22888256862323921257MP000000023594568_658Wx734H_202409100715014.png', 0),
(62, 35, 'images/product/2423120589236792870210.png', 0),
(63, 35, 'images/product/25319285202379527806MP000000023495752_658Wx734H_202408312202322.png', 0),
(64, 31, 'images/product/210703014931736208886.png', 0),
(65, 31, 'images/product/21604232782254726995MP000000023084638_658Wx734H_202407280042462.png', 0),
(66, 36, 'images/product/213222842527769207171.png', 0),
(67, 36, 'images/product/26804271342540824664MP000000023277070_658Wx734H_202409051857253.png', 0),
(68, 37, 'images/product/246722554720789226492.png', 0),
(69, 37, 'images/product/25478205612904123814MP000000021576280_658Wx734H_202403160903443.png', 0),
(70, 38, 'images/product/31624200852437927325MP000000013832645_658Wx734H_202207180234373.png', 0),
(71, 38, 'images/product/237522630424513236223.png', 0),
(72, 39, 'images/product/252143084321372270464.png', 0),
(73, 39, 'images/product/24396277312401421464MP000000023888273_658Wx734H_202409282039583.png', 0),
(74, 40, 'images/product/267622063123010266015.png', 0),
(75, 40, 'images/product/29400243532839927617MP000000022742167_658Wx734H_202406290028463.png', 0),
(76, 41, 'images/product/29027302552160620165MP000000011096129_658Wx734H_202111041800212.png', 0),
(77, 41, 'images/product/290243194220414319101.png', 0),
(78, 42, 'images/product/209003140725883216842.png', 0),
(79, 42, 'images/product/21210211622459021888MP000000010204413_658Wx734H_202409171839232.png', 0),
(80, 43, 'images/product/222092100622850277773.png', 0),
(81, 43, 'images/product/25729274812134522102MP000000019262742_658Wx734H_202310281853202.png', 0),
(82, 44, 'images/product/23526204892264527344MP000000020910641_658Wx734H_202401241753272.png', 0),
(83, 44, 'images/product/273182872726585244324.png', 0),
(84, 45, 'images/product/311023192731323304995.png', 0),
(85, 45, 'images/product/26453303402912031243MP000000016527338_658Wx734H_202303241222324.png', 0),
(86, 46, 'images/product/206572276126962294911.png', 0),
(87, 46, 'images/product/23357245602867622593MP000000018593494_658Wx734H_202402270945593.png', 0),
(88, 47, 'images/product/250562786321206298032.png', 0),
(89, 47, 'images/product/27457300072335422867MP000000023581455_658Wx734H_202409081543373.png', 0),
(90, 48, 'images/product/279512812723508219743.png', 0),
(91, 48, 'images/product/27970201792731625314MP000000022638362_658Wx734H_202406182323043.png', 0),
(92, 49, 'images/product/257142834229658231874.png', 0),
(93, 49, 'images/product/270832951731276276034.png', 0),
(94, 50, 'images/product/26567234642208022277MP000000021398833_658Wx734H_202403031240102.png', 0),
(95, 50, 'images/product/249773186526875248335.png', 0),
(96, 51, 'images/product/290962690422131294126.png', 0),
(97, 51, 'images/product/28534211003183628084MP000000015801529_658Wx734H_202212221326307.png', 0),
(98, 52, 'images/product/213792371028825280897.png', 0),
(99, 52, 'images/product/26860316482978426611MP000000022638455_658Wx734H_202406182327053.png', 0),
(100, 53, 'images/product/243803038729632307288.png', 0),
(101, 53, 'images/product/20166274292625426344MP000000023711913_658Wx734H_202409191913029.png', 0),
(102, 54, 'images/product/260952753227613303659.png', 0),
(103, 54, 'images/product/20971251312467222729MP000000023285142_658Wx734H_202408111129033.png', 0),
(104, 55, 'images/product/2628223751310392463610.png', 0),
(105, 55, 'images/product/28124230882541020529MP000000023502720_658Wx734H_202409010442433.png', 0),
(106, 56, 'images/product/28497272672083529107MP000000022260344_658Wx734H_202405131356363.png', 0),
(107, 56, 'images/product/268422948825438225391.png', 0),
(108, 57, 'images/product/264962525830113210122.png', 0),
(109, 57, 'images/product/25665232432538831928MP000000023081708_658Wx734H_202407272203486.png', 0),
(110, 58, 'images/product/244452834424876267243.png', 0),
(111, 58, 'images/product/26444226233096923319MP000000023469800_658Wx734H_202409051848205.png', 0),
(112, 59, 'images/product/235612994221815226264.png', 0),
(113, 59, 'images/product/26509304682766725461MP000000020949474_658Wx734H_202401302215334.png', 0),
(114, 60, 'images/product/25684288252029321928MP000000023005584_658Wx734H_202408211904033.png', 0),
(115, 60, 'images/product/259492756121270236795.png', 0),
(116, 61, 'images/product/21649234132899631284MP000000023879606_658Wx734H_202409280125073.png', 0),
(117, 61, 'images/product/266923035424224216536.png', 0),
(118, 62, 'images/product/28935318053071225689MP000000023594532_658Wx734H_202409100713152.png', 0),
(119, 62, 'images/product/307732921522879296767.png', 0),
(120, 63, 'images/product/256282947430068276008.png', 0),
(121, 63, 'images/product/248732973028506273938.png', 0),
(122, 64, 'images/product/296952594425564286989.png', 0),
(123, 64, 'images/product/26191315022670523705MP000000022860862_658Wx734H_202407101229425.png', 0),
(124, 65, 'images/product/3064529234236802646210.png', 0),
(125, 65, 'images/product/24756280792010627029MP000000022047730_658Wx734H_202406061650103.png', 0),
(126, 66, 'images/product/259992924422840314521.png', 0),
(127, 66, 'images/product/22444228752401631716MP000000014368254_658Wx734H_202209081736424.png', 0),
(128, 67, 'images/product/302832308031743245242.png', 0),
(129, 67, 'images/product/29509219112528229886MP000000020378256_658Wx734H_202312081315005.png', 0),
(130, 68, 'images/product/303533138622588281213.png', 0),
(131, 68, 'images/product/31579220012003920366MP000000009123227_658Wx734H_202302111319002.png', 0),
(132, 69, 'images/product/214112338920382282234.png', 0),
(133, 69, 'images/product/25152267512800827720MP000000015055992_658Wx734H_202210281602294.png', 0),
(134, 70, 'images/product/276782241620665297815.png', 0),
(135, 70, 'images/product/28259285422876925903MP000000016577473_658Wx734H_202302180305372.png', 0),
(136, 71, 'images/product/226312646126851223656.png', 0),
(137, 71, 'images/product/23813244283070528324MP000000020613669_658Wx734H_202406301949307.png', 0),
(141, 73, 'images/product/313193051727933244138.png', 0),
(142, 72, 'images/product/269662953628550296607.png', 0),
(143, 72, 'images/product/27046255752607327645MP000000020613699_658Wx734H_202312301342054.png', 0),
(144, 73, 'images/product/28246250212408826377MP000000014642202_658Wx734H_202209252220015.png', 0),
(145, 75, 'images/product/215322843523197201246.png', 0),
(146, 76, 'images/product/318472969127466222057.png', 0),
(147, 77, 'images/product/271522260925654311558.png', 0),
(148, 78, 'images/product/272432866427948270249.png', 0),
(149, 79, 'images/product/2632026158279882571610.png', 0),
(150, 80, 'images/product/2373226406274483148211.png', 0),
(151, 81, 'images/product/3074229758224942426312.png', 0),
(152, 82, 'images/product/2846727378232222488213.png', 0),
(153, 83, 'images/product/2487531040264662574614.png', 0),
(154, 84, 'images/product/2184323548296892392615.png', 0),
(155, 84, 'images/product/3007229045298513094215.png', 0),
(156, 85, 'images/product/2321131651288962064316.png', 0),
(157, 85, 'images/product/2182526890213662403116.png', 0),
(158, 86, 'images/product/2811229931235642384217.png', 0),
(159, 86, 'images/product/2702430613215143035317.png', 0),
(160, 87, 'images/product/2320723880221412059618.png', 0),
(161, 87, 'images/product/2254528034200943009518.png', 0),
(162, 88, 'images/product/2635223471212152799619.png', 0),
(163, 88, 'images/product/2792230642257892025719.png', 0),
(164, 89, 'images/product/3034331566258942960320.png', 0),
(165, 89, 'images/product/2716527040249182748620.png', 0),
(166, 90, 'images/product/3174729782242882507721.png', 0),
(167, 90, 'images/product/2191729479241042097521.png', 0),
(168, 91, 'images/product/2756324435247032051422.png', 0),
(169, 91, 'images/product/3032623697204943108322.png', 0),
(170, 92, 'images/product/2843621592205202382823.png', 0),
(171, 93, 'images/product/2224822460254942457424.png', 0),
(172, 93, 'images/product/2210930799240322620824.png', 0),
(173, 94, 'images/product/2757325708227872248825.png', 0),
(174, 95, 'images/product/2941731251224072933826.png', 0),
(175, 96, 'images/product/2522522889266743069427.png', 0),
(176, 97, 'images/product/2095730594206452590128.png', 0),
(177, 98, 'images/product/3199831760227802063829.png', 0),
(178, 99, 'images/product/2387020065227722391730.png', 0),
(179, 124, 'images/product/2648331399302972349930.png', 0),
(180, 123, 'images/product/3143920587275112219629.png', 0),
(181, 122, 'images/product/2261227529203472935828.png', 0),
(182, 121, 'images/product/2594231818302322868827.png', 0),
(183, 120, 'images/product/2872925510253842731326.png', 0),
(184, 119, 'images/product/2874330049279072516025.png', 0),
(185, 118, 'images/product/2451529681258002597624.png', 0),
(186, 117, 'images/product/2890427937306232028223.png', 0),
(187, 116, 'images/product/2614729666221522334122.png', 0),
(188, 115, 'images/product/2805623658200853042221.png', 0),
(189, 114, 'images/product/2431020569279972001020.png', 0),
(190, 113, 'images/product/2080721152275192776519.png', 0),
(191, 112, 'images/product/3087522270270973185018.png', 0),
(192, 111, 'images/product/3097431106306212150317.png', 0),
(193, 110, 'images/product/3199928644263443023616.png', 0),
(194, 109, 'images/product/2604030288309772358815.png', 0),
(195, 108, 'images/product/2127630472240142622614.png', 0),
(196, 107, 'images/product/3082328058242273126513.png', 0),
(197, 106, 'images/product/2325222348278002335312.png', 0),
(198, 105, 'images/product/2869228271290342252611.png', 0),
(199, 104, 'images/product/2243030298309102842210.png', 0),
(200, 103, 'images/product/314652075422584218909.png', 0),
(201, 102, 'images/product/261933176421829270708.png', 0),
(202, 101, 'images/product/224512003826114318257.png', 0),
(203, 100, 'images/product/315852427530208242256.png', 0),
(204, 150, 'images/product/2018826555244092035331.png', 0),
(205, 150, 'images/product/2398925141296933108931.png', 0),
(206, 149, 'images/product/2493426339201462091730.png', 0),
(207, 149, 'images/product/2686531558211622803830.png', 0),
(208, 148, 'images/product/2688428497274812050829.png', 0),
(209, 148, 'images/product/2499131029201502432029.png', 0),
(210, 147, 'images/product/2836726087272502610128.png', 0),
(211, 146, 'images/product/2765028015217062261327.png', 0),
(212, 146, 'images/product/3090326939251382120227.png', 0),
(213, 145, 'images/product/2988129167241842540826.png', 0),
(215, 143, 'images/product/2836322308239402501124.png', 0),
(216, 142, 'images/product/2577231625205163175723.png', 0),
(217, 142, 'images/product/3085427650295632866923.png', 0),
(218, 141, 'images/product/2478224913255222423322.png', 0),
(219, 140, 'images/product/2687724739208943042721.png', 0),
(220, 140, 'images/product/2162924804268852306121.png', 0),
(221, 139, 'images/product/2626923619258492348020.png', 0),
(222, 138, 'images/product/2483731431220552353319.png', 0),
(223, 137, 'images/product/2493529996251502319318.png', 0),
(224, 136, 'images/product/3190225757242792788917.png', 0),
(225, 136, 'images/product/2431921079267342435217.png', 0),
(226, 135, 'images/product/2437620018246182091816.png', 0),
(227, 134, 'images/product/2419729121240352503915.png', 0),
(228, 132, 'images/product/2755220525204412684313.png', 0),
(229, 151, 'images/product/2094622160284672496814.png', 0),
(230, 151, 'images/product/2106920039269972459814.png', 0),
(231, 152, 'images/product/222893119530240268598.png', 0),
(232, 153, 'images/product/217492639620982224159.png', 0),
(233, 153, 'images/product/283072628721126201829.png', 0),
(234, 154, 'images/product/2156825559297192802010.png', 0),
(235, 155, 'images/product/3025123366201592914411.png', 0),
(236, 156, 'images/product/2034329888296382655312.png', 0),
(237, 157, 'images/product/2798631018286523126813.png', 0),
(239, 158, 'images/product/2645022816299963044114.png', 0),
(240, 158, 'images/product/2987420595243292606814.png', 0),
(241, 159, 'images/product/2768027064257302556115.png', 0),
(242, 160, 'images/product/2996525706305002280616.png', 0),
(243, 161, 'images/product/2244922710294822103517.png', 0),
(244, 162, 'images/product/2666525283311562757418.png', 0),
(245, 162, 'images/product/2595722937205462566618.png', 0),
(246, 163, 'images/product/2449326354277902503919.png', 0),
(247, 164, 'images/product/2614021996301802543920.png', 0),
(248, 164, 'images/product/2641522270267172813020.png', 0),
(249, 165, 'images/product/2908022860241503031021.png', 0),
(250, 165, 'images/product/3014126644217622415221.png', 0),
(251, 166, 'images/product/2455330967260473149422.png', 0),
(252, 167, 'images/product/2069624156202962891723.png', 0),
(253, 168, 'images/product/2922828564257082618824.png', 0),
(254, 169, 'images/product/2856323777315272312125.png', 0),
(255, 170, 'images/product/2205024187277682383026.png', 0),
(256, 170, 'images/product/2897025743218702411226.png', 0),
(259, 174, 'images/product/2867127189287172282030.png', 0),
(260, 174, 'images/product/2033823363254492167730.png', 0),
(261, 176, 'images/product/2364024151224682823831.png', 0),
(262, 177, 'images/product/2684831374309382447332.png', 0),
(263, 178, 'images/product/2289328765241852527633.png', 0),
(264, 171, 'images/product/2475929989287412417527.png', 0),
(265, 172, 'images/product/2818827395213072223128.png', 0),
(266, 173, 'images/product/2114929289277722546229.png', 0),
(267, 173, 'images/product/2911921923283332212429.png', 0),
(268, 179, 'images/product/2704320108271602363011.png', 0),
(270, 181, 'images/product/2651529563214832535113.png', 0),
(271, 182, 'images/product/2609325389294873120914.png', 0),
(272, 183, 'images/product/2026020564251573103815.png', 0),
(273, 184, 'images/product/2515931113204182553016.png', 0),
(274, 185, 'images/product/2361230946217092172917.png', 0),
(275, 186, 'images/product/2921224846312713153618.png', 0),
(276, 187, 'images/product/2840824099268682219019.png', 0),
(277, 188, 'images/product/2687920358296622262120.png', 0),
(278, 188, 'images/product/2963526337252442801220.png', 0),
(279, 144, 'images/product/3048327537271133054125.png', 0),
(282, 180, 'images/product/2732927771252652853112(1).png', 0),
(283, 180, 'images/product/2010429265228972245012.png', 0);

-- --------------------------------------------------------

--
-- Table structure for table `setting`
--

CREATE TABLE `setting` (
  `setting_id` int(11) NOT NULL,
  `setting_logo` varchar(150) DEFAULT NULL,
  `setting_url` varchar(50) NOT NULL,
  `setting_title` varchar(250) DEFAULT NULL,
  `setting_description` varchar(250) DEFAULT NULL,
  `setting_keywords` varchar(250) DEFAULT NULL,
  `setting_author` varchar(100) DEFAULT NULL,
  `setting_tel` varchar(50) DEFAULT NULL,
  `setting_gsm` varchar(50) DEFAULT NULL,
  `setting_fax` varchar(50) DEFAULT NULL,
  `setting_mail` varchar(50) DEFAULT NULL,
  `setting_district` varchar(50) DEFAULT NULL,
  `setting_country` varchar(50) DEFAULT NULL,
  `setting_adress` varchar(250) DEFAULT NULL,
  `setting_time` varchar(250) DEFAULT NULL,
  `setting_maps` varchar(250) DEFAULT NULL,
  `setting_analystic` varchar(250) DEFAULT NULL,
  `setting_desk` varchar(250) DEFAULT NULL,
  `setting_facebook` varchar(100) DEFAULT NULL,
  `setting_twitter` varchar(100) DEFAULT NULL,
  `setting_google` varchar(100) DEFAULT NULL,
  `setting_youtube` varchar(100) DEFAULT NULL,
  `setting_smtphost` varchar(50) DEFAULT NULL,
  `setting_smtppassword` varchar(50) DEFAULT NULL,
  `setting_smtpport` varchar(50) DEFAULT NULL,
  `setting_live` enum('0','1') NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `setting`
--

INSERT INTO `setting` (`setting_id`, `setting_logo`, `setting_url`, `setting_title`, `setting_description`, `setting_keywords`, `setting_author`, `setting_tel`, `setting_gsm`, `setting_fax`, `setting_mail`, `setting_district`, `setting_country`, `setting_adress`, `setting_time`, `setting_maps`, `setting_analystic`, `setting_desk`, `setting_facebook`, `setting_twitter`, `setting_google`, `setting_youtube`, `setting_smtphost`, `setting_smtppassword`, `setting_smtpport`, `setting_live`) VALUES
(1, 'images/30283logo.png', 'http://siteadi.com', 'RoyaleGrandeur Page', 'RoyaleGrandeur shopping page', 'RoyaleGrandeur, Shopping', 'RoyaleGrandeur ', '6355845272', '022-68078282', '022-68078282', 'RoyaleGrandeur@gmail.com', 'GUJARAT', 'INDIA', 'LJKU University', '09:00 - 18:00', 'Maps test code', 'Analystic test code', 'Helpdesk test code', 'facebook_adresi', 'twitter_adresi', 'google_adresi', 'youtube_adresi', 'host', '123456789', 'port', '1');

-- --------------------------------------------------------

--
-- Table structure for table `slider`
--

CREATE TABLE `slider` (
  `slider_id` int(11) NOT NULL,
  `slider_name` varchar(100) NOT NULL,
  `slider_imgurl` varchar(250) NOT NULL,
  `slider_order` int(2) NOT NULL,
  `slider_link` varchar(250) NOT NULL,
  `slider_status` enum('0','1') NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `slider`
--

INSERT INTO `slider` (`slider_id`, `slider_name`, `slider_imgurl`, `slider_order`, `slider_link`, `slider_status`) VALUES
(10, 'Signature Style', 'images/slider/24415201502117428438slide 1.png', 90, 'category-blazers-suits', '1'),
(11, 'Fragrance Royale', 'images/slider/29956271682221527539slider 2.jpg', 12, 'category-parfum', '1'),
(12, 'Royal Watch Collection', 'images/slider/25388273282447427142slider 3.jpg', 60, 'category-watch', '1'),
(13, 'Premium Wolf\'s Leather Jacket', 'images/slider/27169223302080022846slider 4.jpg', 111, 'category-jackets', '1'),
(14, 'Nike Crown Athletic', 'images/slider/22446212392794327116slider 5.jpg', 110, 'category-shoes', '1');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `user_time` datetime NOT NULL DEFAULT current_timestamp(),
  `user_image` varchar(250) DEFAULT NULL,
  `user_tc` varchar(50) DEFAULT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `user_mail` varchar(100) DEFAULT NULL,
  `user_gsm` varchar(50) DEFAULT NULL,
  `user_password` varchar(50) DEFAULT NULL,
  `user_adress` varchar(250) DEFAULT NULL,
  `user_country` varchar(100) DEFAULT NULL,
  `user_district` varchar(100) DEFAULT NULL,
  `user_title` varchar(100) DEFAULT NULL,
  `user_authority` varchar(50) DEFAULT NULL,
  `user_status` int(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `user_time`, `user_image`, `user_tc`, `user_name`, `user_mail`, `user_gsm`, `user_password`, `user_adress`, `user_country`, `user_district`, `user_title`, `user_authority`, `user_status`) VALUES
(1, '2024-01-20 19:00:00', NULL, NULL, 'MUJAHID', 'vhoramujahid007@gmail.com', '0500 000 00 00', '25d55ad283aa400af464c76d713c07ad', 'DHOLKA', 'INDIA', 'GUJARAT', NULL, '9', 1),
(2, '2024-01-20 19:17:15', NULL, NULL, 'AYAN', 'ayankhan@gmail.com', '0500 000 00 00', '25d55ad283aa400af464c76d713c07ad', 'AHMEDABAD', 'INDIA', 'GUJARAT', NULL, '9', 1),
(3, '2024-01-20 19:17:15', NULL, NULL, 'TAPAN', 'tapanshah123@gmail.com', '0500 000 00 00', '25d55ad283aa400af464c76d713c07ad', 'SURENDRANAGAR', 'INDIA', 'GUJARAT', NULL, '9', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about`
--
ALTER TABLE `about`
  ADD PRIMARY KEY (`about_id`);

--
-- Indexes for table `bank`
--
ALTER TABLE `bank`
  ADD PRIMARY KEY (`bank_id`);

--
-- Indexes for table `basket`
--
ALTER TABLE `basket`
  ADD PRIMARY KEY (`basket_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`menu_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `orders_detail`
--
ALTER TABLE `orders_detail`
  ADD PRIMARY KEY (`orderdetail_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `product_photo`
--
ALTER TABLE `product_photo`
  ADD PRIMARY KEY (`productphoto_id`);

--
-- Indexes for table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`setting_id`);

--
-- Indexes for table `slider`
--
ALTER TABLE `slider`
  ADD PRIMARY KEY (`slider_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bank`
--
ALTER TABLE `bank`
  MODIFY `bank_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `basket`
--
ALTER TABLE `basket`
  MODIFY `basket_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `menu_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1010;

--
-- AUTO_INCREMENT for table `orders_detail`
--
ALTER TABLE `orders_detail`
  MODIFY `orderdetail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=189;

--
-- AUTO_INCREMENT for table `product_photo`
--
ALTER TABLE `product_photo`
  MODIFY `productphoto_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=284;

--
-- AUTO_INCREMENT for table `setting`
--
ALTER TABLE `setting`
  MODIFY `setting_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `slider`
--
ALTER TABLE `slider`
  MODIFY `slider_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
