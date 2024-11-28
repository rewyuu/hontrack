-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2024 at 11:51 AM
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
-- Database: `hontrack`
--

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `ID` int(11) NOT NULL,
  `book_num` bigint(50) DEFAULT NULL,
  `bookTitle` varchar(100) DEFAULT NULL,
  `author` varchar(50) DEFAULT NULL,
  `published` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `book_stock` int(2) NOT NULL,
  `insert_date` date DEFAULT NULL,
  `update_date` date DEFAULT NULL,
  `delete_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`ID`, `book_num`, `bookTitle`, `author`, `published`, `status`, `book_stock`, `insert_date`, `update_date`, `delete_date`) VALUES
(14, 748485700038, '555', 'tuna', '2024-11-14', 'Available', 7, '2024-11-14', '2024-11-22', NULL),
(16, 31212121, '222', '111', '2024-11-15', 'Unavailable', 0, '2024-11-15', '2024-11-22', NULL),
(21, 3241414111, 'only', 'lee hi', '2024-11-15', 'Available', 10, '2024-11-15', '2024-11-25', NULL),
(22, 748485700038, '555', 'tuna', '2024-11-14', 'Available', 7, '2024-11-18', '2024-11-22', NULL),
(23, 4807770270024, 'lucky me', 'chicken mami', '2024-11-18', 'Available', 3, '2024-11-18', '2024-11-22', NULL),
(24, 4800119131581, 'Stylex', 'Hair polish', '2024-11-05', 'Available', 4, '2024-11-25', NULL, NULL),
(25, 23441, 'Umbrella', 'Rihanna', '2024-11-25', 'Available', 1, '2024-11-25', '2024-11-28', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `book_transactions`
--

CREATE TABLE `book_transactions` (
  `transaction_id` int(11) NOT NULL,
  `bookTitle` varchar(50) DEFAULT NULL,
  `book_num` bigint(100) DEFAULT NULL,
  `user_name` varchar(11) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `borrow_date` datetime DEFAULT NULL,
  `return_due` datetime DEFAULT NULL,
  `return_date` datetime DEFAULT NULL,
  `delete_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_transactions`
--

INSERT INTO `book_transactions` (`transaction_id`, `bookTitle`, `book_num`, `user_name`, `issue_date`, `borrow_date`, `return_due`, `return_date`, `delete_date`, `status`) VALUES
(36, 'lucky me', 4807770270024, 'bruno mars', '2024-11-22', '2024-11-22 16:09:05', '2024-11-22 16:08:55', NULL, NULL, 'Borrowed'),
(37, 'lucky me', 4807770270024, 'bruno mars', '2024-11-22', '2024-11-22 16:09:20', '2024-11-23 16:08:55', NULL, NULL, 'Borrowed'),
(38, 'lucky me', 4807770270024, 'lady gaga', '2024-11-22', '2024-11-22 16:17:38', '2024-11-20 16:17:23', '2024-11-22 18:37:14', NULL, 'Returned'),
(39, '555', 748485700038, 'post malone', '2024-11-23', '2024-11-23 13:21:19', '2024-11-23 13:21:01', NULL, NULL, 'Borrowed'),
(40, '222', 31212121, 'misaki', '2024-11-23', '2024-11-23 15:42:16', '2024-11-23 15:39:37', NULL, NULL, 'Borrowed'),
(41, 'only', 3241414111, 'miss sukcy', '2024-11-23', '2024-11-23 15:42:44', '2024-11-23 15:39:37', NULL, NULL, 'Borrowed'),
(42, '555', 748485700038, 'garuda', '2024-11-23', '2024-11-23 15:45:34', '2024-11-25 15:39:37', '2024-11-23 15:45:48', NULL, 'Returned'),
(43, 'lucky me', 4807770270024, 'bawat piyes', '2024-11-25', '2024-11-25 14:14:38', '2024-11-25 14:14:15', '2024-11-25 14:16:31', NULL, 'Returned'),
(44, 'Stylex', 4800119131581, 'Adam Levine', '2024-11-25', '2024-11-25 14:35:57', '2024-11-26 14:32:42', '2024-11-25 14:36:08', NULL, 'Returned'),
(45, 'Stylex', 4800119131581, 'Animal', '2024-11-25', '2024-11-25 14:37:56', '2024-11-25 14:37:43', '2024-11-25 14:38:11', NULL, 'Returned'),
(46, 'Stylex', 4800119131581, 'judas', '2024-11-25', '2024-11-25 15:19:20', '2024-11-25 15:18:53', NULL, NULL, 'Borrowed'),
(47, 'Stylex', 4800119131581, 'rihanna', '2024-11-25', '2024-11-25 15:27:32', '2024-11-25 15:26:04', NULL, NULL, 'Borrowed'),
(48, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:28:33', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(49, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:28:49', '2024-11-28 12:28:20', '2024-11-28 16:26:14', NULL, 'Returned'),
(50, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:28:54', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(51, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:00', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(52, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:12', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(53, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:15', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(54, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:18', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(55, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:21', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(56, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:24', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(57, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:29:27', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(58, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:15', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(59, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:19', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(60, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:22', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(61, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:25', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(62, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:28', '2024-11-28 12:28:20', '2024-11-28 14:10:54', NULL, 'Returned'),
(63, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:31', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(64, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:33', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(65, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:36', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(66, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:39', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(67, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:30:41', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(68, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:10', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(69, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:15', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(70, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:17', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(71, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:20', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(72, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:23', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(73, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:29', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(74, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:32', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(75, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:35', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(76, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:38', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(77, 'Umbrella', 23441, 'skz', '2024-11-28', '2024-11-28 12:31:41', '2024-11-28 12:28:20', NULL, NULL, 'Borrowed'),
(78, 'Stylex', 4800119131581, 'skz', '2024-11-28', '2024-11-28 14:10:25', '2024-11-28 14:10:13', NULL, NULL, 'Borrowed'),
(79, 'Stylex', 4800119131581, 'skz', '2024-11-28', '2024-11-28 14:10:37', '2024-11-28 14:10:13', NULL, NULL, 'Borrowed'),
(80, 'Stylex', 4800119131581, 'me', '2024-11-28', '2024-11-28 14:11:09', '2024-11-28 14:10:13', NULL, NULL, 'Borrowed'),
(81, 'Umbrella', 23441, 'me', '2024-11-28', '2024-11-28 14:11:49', '2024-11-28 14:11:40', NULL, NULL, 'Borrowed'),
(82, '555', 748485700038, 'don', '2024-11-28', '2024-11-28 16:17:04', '2024-11-28 16:16:50', '2024-11-28 16:23:25', NULL, 'Returned'),
(83, 'Stylex', 4800119131581, 'daniel', '2024-11-28', '2024-11-28 16:23:11', '2024-11-28 16:22:52', NULL, NULL, 'Borrowed'),
(84, '555', 748485700038, 'kdot', '2024-11-28', '2024-11-28 16:26:40', '2024-11-28 16:26:04', NULL, NULL, 'Borrowed'),
(85, '555', 748485700038, 'kdot', '2024-11-28', '2024-11-28 16:26:52', '2024-11-28 16:26:04', '2024-11-28 16:27:10', NULL, 'Returned');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `ID` int(11) NOT NULL,
  `fullname` varchar(50) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `usertype` varchar(50) DEFAULT NULL,
  `register_date` date DEFAULT current_timestamp(),
  `insert_date` date DEFAULT NULL,
  `update_date` date DEFAULT NULL,
  `delete_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`ID`, `fullname`, `username`, `password`, `usertype`, `register_date`, `insert_date`, `update_date`, `delete_date`) VALUES
(1, 'John Doe', 'Admin', '@Admin123', 'Administrator', '2024-11-14', NULL, '2024-11-23', NULL),
(2, 'orion pax', 'jumbotron', '@Optimumpride24', 'Employee', '2024-11-14', '2024-11-14', '2024-11-23', NULL),
(4, 'lee min ho', 'only', '@GlobeAtHome1', 'Employee', '2024-11-14', '2024-11-14', '2024-11-23', NULL),
(9, 'Adam Levine', 'Maroon', '@Maroon5', 'Employee', '2024-11-25', '2024-11-25', '2024-11-25', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `book_transactions`
--
ALTER TABLE `book_transactions`
  ADD PRIMARY KEY (`transaction_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `fullname` (`fullname`),
  ADD KEY `fullname_2` (`fullname`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `book`
--
ALTER TABLE `book`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `book_transactions`
--
ALTER TABLE `book_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
