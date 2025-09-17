-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 17, 2025 at 04:30 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `students`
--

-- --------------------------------------------------------

--
-- Table structure for table `coursestable`
--

DROP TABLE IF EXISTS `coursestable`;
CREATE TABLE IF NOT EXISTS `coursestable` (
  `courseID` int NOT NULL,
  `courseName` varchar(25) NOT NULL,
  `credits` varchar(25) NOT NULL,
  `description` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `instructorID` int NOT NULL,
  PRIMARY KEY (`courseID`),
  UNIQUE KEY `instructorID` (`instructorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `coursestable`
--

INSERT INTO `coursestable` (`courseID`, `courseName`, `credits`, `description`, `instructorID`) VALUES
(876, 'BSMT', '26', 'Marine', 765),
(983, 'Accounting', '26', 'Finance', 987);

-- --------------------------------------------------------

--
-- Table structure for table `enrollmenttable`
--

DROP TABLE IF EXISTS `enrollmenttable`;
CREATE TABLE IF NOT EXISTS `enrollmenttable` (
  `enrollID` int NOT NULL,
  `studentID` int NOT NULL,
  `courseID` int NOT NULL,
  `enrollDate` date NOT NULL,
  `grade` varchar(50) NOT NULL,
  PRIMARY KEY (`enrollID`),
  UNIQUE KEY `studentID` (`studentID`),
  UNIQUE KEY `courseID` (`courseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `enrollmenttable`
--

INSERT INTO `enrollmenttable` (`enrollID`, `studentID`, `courseID`, `enrollDate`, `grade`) VALUES
(2567, 78742, 87621, '2025-09-26', '2ndYear'),
(7653, 9876, 2456, '2025-09-25', '1stYear');

-- --------------------------------------------------------

--
-- Table structure for table `instructorstable`
--

DROP TABLE IF EXISTS `instructorstable`;
CREATE TABLE IF NOT EXISTS `instructorstable` (
  `InstructorID` int NOT NULL,
  `name` varchar(25) NOT NULL,
  `email` varchar(25) NOT NULL,
  `department` varchar(25) NOT NULL,
  `password` varchar(50) NOT NULL,
  PRIMARY KEY (`InstructorID`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `instructorstable`
--

INSERT INTO `instructorstable` (`InstructorID`, `name`, `email`, `department`, `password`) VALUES
(2345, 'jax', 'jax@gmail.com', 'CompE', '8765'),
(7869, 'rex', 'rex@gmail.com', 'BSMAREE', '9876');

-- --------------------------------------------------------

--
-- Table structure for table `studentstable`
--

DROP TABLE IF EXISTS `studentstable`;
CREATE TABLE IF NOT EXISTS `studentstable` (
  `studentID` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) NOT NULL,
  `email` varchar(25) NOT NULL,
  `mobile` varchar(25) NOT NULL,
  `course` varchar(25) NOT NULL,
  PRIMARY KEY (`studentID`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9877 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `studentstable`
--

INSERT INTO `studentstable` (`studentID`, `name`, `email`, `mobile`, `course`) VALUES
(4567, 'john', 'dela@gmail.com', '2147483647', 'BSHM'),
(9876, 'jose', 'jrevdelarosa@gmail.com', '2147483647', 'BSIT');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
