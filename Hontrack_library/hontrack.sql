-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2024 at 06:27 PM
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
(14, 748485700038, '555', 'tuna', '2024-11-14', 'Available', 8, '2024-11-14', '2024-11-22', NULL),
(16, 31212121, '222', '111', '2024-11-15', 'Available', 1, '2024-11-15', '2024-11-22', NULL),
(21, 3241414111, 'only', 'lee hi', '2024-11-15', 'Available', 1, '2024-11-15', '2024-11-22', NULL),
(22, 748485700038, '555', 'tuna', '2024-11-14', 'Available', 8, '2024-11-18', '2024-11-22', NULL),
(23, 4807770270024, 'lucky me', 'chicken mami', '2024-11-18', 'Available', 2, '2024-11-18', '2024-11-22', NULL),
(24, 123, 'daboy lulo', 'carl angelo jamero', '2024-11-27', 'Available', 4, '2024-11-27', NULL, NULL),
(25, 12345, 'ulol', 'nathaniel camacho', '2024-11-27', 'Available', 3, '2024-11-27', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `book_transactions`
--

CREATE TABLE `book_transactions` (
  `transaction_id` int(11) NOT NULL,
  `ID` int(11) NOT NULL,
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

INSERT INTO `book_transactions` (`transaction_id`, `ID`, `bookTitle`, `book_num`, `user_name`, `issue_date`, `borrow_date`, `return_due`, `return_date`, `delete_date`, `status`) VALUES
(36, 0, 'lucky me', 4807770270024, 'bruno mars', '2024-11-22', '2024-11-22 16:09:05', '2024-11-22 16:08:55', NULL, NULL, 'Borrowed'),
(37, 0, 'lucky me', 4807770270024, 'bruno mars', '2024-11-22', '2024-11-22 16:09:20', '2024-11-23 16:08:55', NULL, NULL, 'Borrowed'),
(38, 0, 'lucky me', 4807770270024, 'lady gaga', '2024-11-22', '2024-11-22 16:17:38', '2024-11-20 16:17:23', NULL, NULL, 'Borrowed'),
(39, 0, 'daboy lulo', 123, 'powder', '2024-11-27', '2024-11-27 01:04:09', '2024-11-27 00:58:51', NULL, NULL, 'Borrowed'),
(40, 0, 'ulol', 12345, 'Caitlyn Kir', '2024-11-27', '2024-11-27 01:05:16', '2024-11-27 00:58:51', '2024-11-27 01:05:32', NULL, 'Returned'),
(41, 0, 'ulol', 12345, 'rey benedic', '2024-11-27', '2024-11-27 01:09:24', '2024-11-27 01:08:42', '2024-11-27 01:09:51', NULL, 'Returned'),
(42, 0, '555', 748485700038, 'israel rodr', '2024-11-27', '2024-11-27 01:11:14', '2024-11-27 01:08:42', NULL, NULL, 'Borrowed');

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
(1, 'John Doe', 'Admin', '@Admin123', 'Administrator', '2024-11-14', NULL, NULL, NULL),
(4, 'lee min ho', 'only', '@GlobeAtHome1', 'Administrator', '2024-11-14', '2024-11-14', '2024-11-14', NULL),
(8, 'Hanni Pham', 'hannipham', '@Hanni123', 'Employee', '2024-11-26', '2024-11-26', NULL, NULL),
(9, 'rey benedict rico', 'ricosaginglover', '1234Rico!', 'Employee', '2024-11-27', '2024-11-27', NULL, NULL);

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
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `ID` (`ID`),
  ADD KEY `Book_id` (`ID`),
  ADD KEY `ID_2` (`ID`);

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
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
