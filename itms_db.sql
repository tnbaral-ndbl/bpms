-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 09, 2025 at 09:58 AM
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
-- Database: `itms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activitylog`
--

CREATE TABLE `activitylog` (
  `LogID` int(11) NOT NULL,
  `TicketID` int(11) NOT NULL,
  `ActionType` varchar(50) NOT NULL,
  `PerformedBy` varchar(100) NOT NULL,
  `Remarks` text DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activitylog`
--

INSERT INTO `activitylog` (`LogID`, `TicketID`, `ActionType`, `PerformedBy`, `Remarks`, `CreatedAt`) VALUES
(1, 11, 'Assign', 'Taranath Baral', NULL, '2024-12-12 07:14:24'),
(2, 19, 'Assign', 'Taranath Baral', NULL, '2024-12-12 09:37:10'),
(3, 16, 'Assign', '1', NULL, '2024-12-12 10:04:14'),
(4, 15, 'Assign', '1', NULL, '2024-12-12 10:04:20'),
(5, 14, 'Assign', '1', NULL, '2024-12-12 10:11:29'),
(6, 13, 'Assign', '1', NULL, '2024-12-12 10:11:37'),
(7, 20, 'Assign', 'Taranath Baral', NULL, '2024-12-12 10:23:28'),
(8, 21, 'Open', 'Taranath Baral', NULL, '2024-12-12 10:26:41'),
(9, 21, 'Assign', 'Taranath Baral', NULL, '2024-12-12 10:28:09'),
(10, 20, 'Assign', 'Taranath Baral', NULL, '2024-12-12 10:41:22');

-- --------------------------------------------------------

--
-- Table structure for table `agreement`
--

CREATE TABLE `agreement` (
  `AgreementID` int(11) NOT NULL,
  `AgreementName` varchar(255) NOT NULL,
  `PartyA` varchar(255) NOT NULL,
  `PartyB` varchar(255) NOT NULL,
  `EffectiveDate` date NOT NULL,
  `ExpirationDate` date DEFAULT NULL,
  `Status` enum('Active','Inactive','Terminated','Pending') DEFAULT 'Active',
  `AgreementTerms` text DEFAULT NULL,
  `AgreementCat` enum('Software','Networking','Hardware','Other') DEFAULT 'Software',
  `Remark` text DEFAULT NULL,
  `FilePath` blob DEFAULT NULL,
  `FileName` varchar(255) DEFAULT NULL,
  `CreatedBy` varchar(255) NOT NULL,
  `CreatedDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdatedBy` varchar(255) DEFAULT NULL,
  `UpdatedDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `agreement`
--

INSERT INTO `agreement` (`AgreementID`, `AgreementName`, `PartyA`, `PartyB`, `EffectiveDate`, `ExpirationDate`, `Status`, `AgreementTerms`, `AgreementCat`, `Remark`, `FilePath`, `FileName`, `CreatedBy`, `CreatedDate`, `UpdatedBy`, `UpdatedDate`) VALUES
(1, 'Pumori', 'Info Developers Pvt. Ltd', 'Narayani Development Bank', '2023-07-17', '2025-07-16', 'Active', '', 'Software', 'Bank agrees to pay a sum of NRs. 27670.50 on monthly basis. Contact is valid up to Ashad end 2082', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f353938342e706466, 'agree_5984.pdf', '1', '2024-12-18 04:30:52', NULL, '2024-12-31 09:35:38'),
(2, 'AML/CFT', 'Datum System Pvt. Ltd', 'Narayani Development Bank', '2022-11-14', '2025-11-13', 'Active', '', 'Software', 'Payment yearly 67800 inclusive of vat.', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f333431392e706466, 'agree_3419.pdf', '1', '2024-12-18 04:45:16', NULL, '2024-12-31 09:35:52'),
(3, 'HRIS', 'Nimble Infosys Pvt. Ltd', 'Narayani Development Bank', '2022-06-03', '2025-07-16', 'Active', '', 'Software', 'Auto Renewal', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f373236382e706466, 'agree_7268.pdf', '1', '2024-12-18 04:53:12', NULL, '2024-12-31 09:36:02'),
(4, 'NCHL-ECC/IPS', 'Nepal Clearing House Limited', 'Narayani Development Bank', '2021-10-31', '2025-07-16', 'Active', '', 'Software', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f323134392e706466, 'agree_2149.pdf', '1', '2024-12-18 04:58:28', NULL, '2024-12-31 09:36:13'),
(5, 'Internet/Intranet', 'Subisu Cablenet Limited', 'Narayani Development Bank', '2023-10-13', '2026-07-16', 'Active', '', 'Networking', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f333731362e706466, 'agree_3716.pdf', '1', '2024-12-18 05:04:07', NULL, '2024-12-31 09:36:28'),
(6, 'Internet/Intranet', 'Techminds Network Pvt. Ltd', 'Narayani Development Bank', '2024-03-06', '2026-03-14', 'Active', '', 'Networking', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f353235302e706466, 'agree_5250.pdf', '1', '2024-12-18 05:08:13', NULL, '2024-12-31 09:36:37'),
(7, 'FonePay', 'Fonepay Payment Service Ltd', 'Narayani Development Bank', '2024-06-02', '2030-07-16', 'Active', '', 'Software', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f393130342e706466, 'agree_9104.pdf', '1', '2024-12-18 05:14:21', NULL, '2024-12-31 09:36:47'),
(8, 'BankXP License', 'F1Soft International Pvt. Ltd', 'Narayani Development Bank', '2024-07-18', '2030-07-17', 'Active', '', 'Software', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f383536302e706466, 'agree_8560.pdf', '1', '2024-12-18 06:34:41', NULL, '2024-12-31 09:36:55'),
(9, 'Mobile Banking', 'F1Soft International Pvt. Ltd', 'Narayani Development Bank', '2024-05-30', '2026-07-15', 'Active', '', 'Software', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f383534302e706466, 'agree_8540.pdf', '1', '2024-12-18 06:40:49', NULL, '2024-12-31 09:37:03'),
(10, 'Settlement Bank', 'eSewa Limited & Nabil Bank Limited', 'Narayani Development Bank', '2024-02-28', '2030-07-16', 'Active', '', 'Other', '', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f323430382e706466, 'agree_2408.pdf', '1', '2024-12-18 06:45:05', NULL, '2024-12-18 06:45:05'),
(11, 'NCHL-MEMBERSHIP', 'Nepal Clearing House Limited', 'Narayani Development Bank', '2020-08-11', '2030-01-28', 'Active', '', 'Software', 'NCHL Membership Agreement', 0x2e2e2f75706c6f6164732f61677265656d656e742f61677265655f393430352e706466, 'agree_9405.pdf', '1', '2024-12-31 06:33:37', NULL, '2024-12-31 09:37:15');

-- --------------------------------------------------------

--
-- Table structure for table `asset`
--

CREATE TABLE `asset` (
  `AssetID` int(11) NOT NULL,
  `SerialNo` varchar(100) NOT NULL,
  `IMEI` varchar(50) DEFAULT NULL,
  `ServiceTag` varchar(100) DEFAULT NULL,
  `AssetType` varchar(50) NOT NULL,
  `Manufacturer` varchar(100) DEFAULT NULL,
  `ProductName` varchar(100) DEFAULT NULL,
  `ModelName` varchar(100) DEFAULT NULL,
  `ModelNumber` varchar(50) DEFAULT NULL,
  `Vendor` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `UserAssign` varchar(100) DEFAULT NULL,
  `PurchaseDate` date DEFAULT NULL,
  `ReceivedDate` date DEFAULT NULL,
  `DeploymentDate` date DEFAULT NULL,
  `WarrantyExpiration` date DEFAULT NULL,
  `PurchasePrice` decimal(10,2) DEFAULT NULL,
  `AssetCode` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `asset`
--

INSERT INTO `asset` (`AssetID`, `SerialNo`, `IMEI`, `ServiceTag`, `AssetType`, `Manufacturer`, `ProductName`, `ModelName`, `ModelNumber`, `Vendor`, `Location`, `UserAssign`, `PurchaseDate`, `ReceivedDate`, `DeploymentDate`, `WarrantyExpiration`, `PurchasePrice`, `AssetCode`) VALUES
(6, 'TB-COM-001', NULL, NULL, 'COMPUTER', 'DELL', NULL, NULL, 'OPTIPLEX-3050', 'N/A', 'Tandi Branch', 'Customer Service', NULL, NULL, NULL, NULL, NULL, 'NDBL-COM-001-01'),
(7, 'TB-COM-002', NULL, NULL, 'COMPUTER', 'DELL', NULL, NULL, 'OPTIPLEX-3060', 'N/A', 'Tandi Branch', 'Teller-1', NULL, NULL, NULL, NULL, NULL, 'NDBL-COM-001-02'),
(8, 'TB-COM-003', NULL, NULL, 'COMPUTER', 'DELL', NULL, NULL, 'OPTIPLEX-3060', 'N/A', 'Tandi Branch', 'Operation Incharge', NULL, NULL, NULL, NULL, NULL, 'NDBL-COM-001-03'),
(9, 'TB-COM-004', NULL, NULL, 'COMPUTER', 'N/A', NULL, NULL, 'N/A', 'N/A', 'Tandi Branch', 'Credit', NULL, NULL, NULL, NULL, NULL, 'NDBL-COM-001-04'),
(10, 'TB-COM-005', NULL, NULL, 'COMPUTER', 'DELL', NULL, NULL, 'OPTIPLEX-3060', 'N/A', 'Tandi Branch', 'Branch Manager', NULL, NULL, NULL, NULL, NULL, 'NDBL-COM-001-05'),
(11, 'TB-COM-006', NULL, NULL, 'Counting', 'MAGNER', NULL, NULL, 'VC-525', 'N/A', 'Tandi Branch', 'Teller-1', NULL, NULL, NULL, NULL, NULL, 'NDBL-NCM-001-01'),
(12, 'TB-COM-007', NULL, NULL, 'PRINTER', 'EPSON', NULL, NULL, 'LQ-310', 'null', 'Tandi Branch', 'Teller-1', NULL, NULL, NULL, NULL, NULL, NULL),
(13, 'TB-COM-008', NULL, NULL, 'PRINTER', 'EPSON', NULL, NULL, 'LQ-2090', 'null', 'Tandi Branch', 'Customer Service', NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'TB-COM-009', NULL, NULL, 'PHOTOCOPY', 'CANON', NULL, NULL, 'MF 241D', 'null', 'Tandi Branch', 'Customer Service', NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'TB-COM-010', NULL, NULL, 'PRINTER', 'CANON', NULL, NULL, 'LBP-2900', 'null', 'Tandi Branch', 'Operation Incharge', NULL, NULL, NULL, NULL, NULL, NULL),
(16, 'TB-COM-011', NULL, NULL, 'PRINTER', 'CANON', NULL, NULL, 'LBP-2900', 'null', 'Tandi Branch', 'Credit', NULL, NULL, NULL, NULL, NULL, NULL),
(17, 'TB-COM-012', NULL, NULL, 'PRINTER', 'HP', NULL, NULL, 'P1005', 'null', 'Tandi Branch', 'Branch Manager', NULL, NULL, NULL, NULL, NULL, NULL),
(18, 'TB-COM-013', NULL, NULL, 'SCANNER', 'CANON', NULL, NULL, 'LIDE-110', 'null', 'Tandi Branch', 'Credit', NULL, NULL, NULL, NULL, NULL, NULL),
(19, 'TB-COM-014', NULL, NULL, 'SCANNER', 'PANANI', NULL, NULL, 'VISION-X PRO', 'null', 'Tandi Branch', 'Operation Incharge', NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'TB-COM-015', NULL, NULL, 'ROUTER', 'FGT', NULL, NULL, '40F', 'null', 'Tandi Branch', 'System', NULL, NULL, NULL, NULL, NULL, NULL),
(21, 'TB-COM-016', NULL, NULL, 'EPABX', 'Miracle', NULL, NULL, '111', 'null', 'Tandi Branch', 'System', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `atm_detail`
--

CREATE TABLE `atm_detail` (
  `ID` int(11) NOT NULL,
  `BRANCH_CODE` varchar(100) NOT NULL,
  `BRANCH_NAME` varchar(100) NOT NULL,
  `ATM_LOCATION` varchar(100) NOT NULL,
  `ATM_LOC_REGION` varchar(100) NOT NULL,
  `REMOTE_IP` varchar(100) NOT NULL,
  `NATTED_IP` varchar(100) NOT NULL,
  `PORT` varchar(100) NOT NULL,
  `ATM_IP` varchar(100) NOT NULL,
  `TERMINAL_ID` varchar(100) NOT NULL,
  `FRONTEND` varchar(100) NOT NULL,
  `ATM_BRAND` varchar(100) NOT NULL,
  `ATM_TYPE` varchar(100) NOT NULL,
  `OS` varchar(100) NOT NULL,
  `PORTRAIT_CAMERA` varchar(100) NOT NULL,
  `CASH_SLOT_CAMERA` varchar(100) NOT NULL,
  `LATITUDE` varchar(100) NOT NULL,
  `LONGITUDE` varchar(100) NOT NULL,
  `USERDETAILS` varchar(100) NOT NULL,
  `DELSTATUS` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attacheddoc`
--

CREATE TABLE `attacheddoc` (
  `DocID` int(11) NOT NULL,
  `TicketID` int(11) NOT NULL,
  `FileName` varchar(255) NOT NULL,
  `FilePath` varchar(255) NOT NULL,
  `UploadedBy` varchar(100) NOT NULL,
  `UploadedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `BranchID` int(11) NOT NULL,
  `BranchCode` varchar(3) NOT NULL,
  `BranchName` varchar(255) NOT NULL,
  `BranchAddress` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branch`
--

INSERT INTO `branch` (`BranchID`, `BranchCode`, `BranchName`, `BranchAddress`) VALUES
(1, '999', 'Head Office', 'Bharatpur'),
(2, '001', 'Tandi Branch', 'Tandi'),
(3, '002', 'Yagyapuri Branch', 'Bharatpur'),
(4, '003', 'Bharatpur Branch', 'Bharatpur'),
(5, '004', 'Narayangarh Branch', 'Bharatpur'),
(6, '005', 'Parsa Branch', 'Khairahani');

-- --------------------------------------------------------

--
-- Table structure for table `certificate`
--

CREATE TABLE `certificate` (
  `id` int(11) NOT NULL,
  `BranchCode` varchar(3) DEFAULT NULL,
  `BranchName` varchar(255) DEFAULT NULL,
  `AssignedTo` varchar(255) DEFAULT NULL,
  `CertName` varchar(255) NOT NULL,
  `TYPE` varchar(100) NOT NULL,
  `IssuedBy` varchar(255) NOT NULL,
  `IssuedTo` varchar(255) NOT NULL,
  `Website` varchar(255) DEFAULT NULL,
  `IssueDate` date NOT NULL,
  `ExpirationDate` date NOT NULL,
  `STATUS` enum('Active','Expired') DEFAULT 'Active',
  `RenewalRequired` tinyint(1) NOT NULL,
  `Notes` text DEFAULT NULL,
  `FileName` varchar(255) DEFAULT NULL,
  `FilePath` varchar(255) DEFAULT NULL,
  `UploadedBy` varchar(255) DEFAULT NULL,
  `UploadedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `certificate`
--

INSERT INTO `certificate` (`id`, `BranchCode`, `BranchName`, `AssignedTo`, `CertName`, `TYPE`, `IssuedBy`, `IssuedTo`, `Website`, `IssueDate`, `ExpirationDate`, `STATUS`, `RenewalRequired`, `Notes`, `FileName`, `FilePath`, `UploadedBy`, `UploadedAt`) VALUES
(1, '001', 'Tandi Branch', 'Operation Incharge', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'TANDIMAKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_001TANDIMAKER_01.pfx', '../uploads/certificates/ECCcert_001TANDIMAKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(2, '001', 'Tandi Branch', 'Branch Manager', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'TANDICHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_001TANDICHECKER_01.pfx', '../uploads/certificates/ECCcert_001TANDICHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(3, '002', 'Yagyapuri Branch', 'Operation Incharge', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'YAGYAPURIMAKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_002YAGYAPURIMAKER_01.pfx', '../uploads/certificates/ECCcert_002YAGYAPURIMAKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(4, '002', 'Yagyapuri Branch', 'Branch Manager', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'YAGYAPURICHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_002YAGYAPURICHECKER_01.pfx', '../uploads/certificates/ECCcert_002YAGYAPURICHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(5, '003', 'Bharatpur Branch', 'Teller', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'BHARATPURMAKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_003BHARATPURMAKER_01.pfx', '../uploads/certificates/ECCcert_003BHARATPURMAKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(6, '003', 'Bharatpur Branch', 'Branch Manager', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'BHARATPURCHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_003BHARATPURCHECKER_01.pfx', '../uploads/certificates/ECCcert_003BHARATPURCHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(7, '004', 'Narayangarh Branch', 'Operation Incharge', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'NARAYANGARHMAKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_004NARAYANGARHMAKER_01.pfx', '../uploads/certificates/ECCcert_004NARAYANGARHMAKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(8, '004', 'Narayangarh Branch', 'Branch Manager', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'NARAYANGARHCHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_004NARAYANGARHCHECKER_01.pfx', '../uploads/certificates/ECCcert_004NARAYANGARHCHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(9, '005', 'Parsa Branch', 'Teller', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'PARSAMAKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_005PARSAMAKER_01.pfx', '../uploads/certificates/ECCcert_005PARSAMAKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(10, '005', 'Parsa Branch', 'Operation Incharge', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'PARSACHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_005PARSACHECKER_01.pfx', '../uploads/certificates/ECCcert_005PARSACHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(11, '999', 'Head Office', 'Account Assistant', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'ECCMAKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_999ECCMAKER_01.pfx', '../uploads/certificates/ECCcert_999ECCMAKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(12, '999', 'Head Office', 'COO', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'ECCCHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-11-25', '2026-11-24', 'Active', 1, NULL, 'ECCcert_999ECCCHECKER_01.pfx', '../uploads/certificates/ECCcert_999ECCCHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(13, '999', 'Head Office', 'Head Account', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'ACC_CHECKER', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-08-02', '2026-08-02', 'Active', 1, NULL, 'ECCcert_999ACC_CHECKER_01.pfx', '../uploads/certificates/ECCcert_999ACC_CHECKER_01.pfx', NULL, '2025-01-08 09:09:38'),
(14, '999', 'Head Office', 'System Admin', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'admin', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'ECCcert_999ECCadmin_01.pfx', '../uploads/certificates/ECCcert_999ECCadmin_01.pfx', NULL, '2025-01-08 09:09:38'),
(15, '999', 'Head Office', 'System Admin', 'NCHL-ECC', 'Client Certificate', 'NCHL', 'root', 'https://182.93.93.98:8443/secECC/faces/login.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'ECCcert_999ECCroot_01.pfx', '../uploads/certificates/ECCcert_999ECCroot_01.pfx', NULL, '2025-01-08 09:09:38'),
(16, '999', 'Head Office', 'Account Assistant', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'NDBLMAKER@NDBL', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'IPSCert_999_NDBLMAKER@NDBL_01.pfx', '../uploads/certificates/IPSCert_999_NDBLMAKER@NDBL_01.pfx', NULL, '2025-01-08 09:09:38'),
(17, '999', 'Head Office', 'COO', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'NDBLCHECKER@NDBL', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'IPSCert_999_NDBLCHECKER@NDBL_01.pfx', '../uploads/certificates/IPSCert_999_NDBLCHECKER@NDBL_01.pfx', NULL, '2025-01-08 09:09:38'),
(18, '999', 'Head Office', 'Head Account', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'ACCCHECKER1@NDBL', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2025-01-08', '2027-01-07', 'Active', 1, NULL, 'IPSCert_999_ACCCHECKER1@NDBL_01.pfx', '../uploads/certificates/IPSCert_999_ACCCHECKER1@NDBL_01.pfx', NULL, '2025-01-08 09:09:38'),
(19, '999', 'Head Office', 'System Admin', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'NDBLCHECKERADMIN@NDBL', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'IPSCert_999_NDBLCHECKERADMIN@NDBL_01.pfx', '../uploads/certificates/IPSCert_999_NDBLCHECKERADMIN@NDBL_01.pfx', NULL, '2025-01-08 09:09:38'),
(20, '999', 'Head Office', 'System Admin', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'NDBLMAKERADMIN@NDBL', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'IPSCert_999_NDBLMAKERADMIN@NDBL_01.pfx', '../uploads/certificates/IPSCert_999_NDBLMAKERADMIN@NDBL_01.pfx', NULL, '2025-01-08 09:09:38'),
(21, '999', 'Head Office', 'Account Assistant', 'NCHL-IPS', 'Client Certificate', 'NCHL', '999MAKER', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'BCCert_999_Maker_CIPS_01.pfx', '../uploads/certificates/BCCert_999_Maker_CIPS_01.pfx', NULL, '2025-01-08 09:09:38'),
(22, '999', 'Head Office', 'COO', 'NCHL-IPS', 'Client Certificate', 'NCHL', '999CHECKER', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'BCCert_999_Checker_CIPS_01.pfx', '../uploads/certificates/BCCert_999_Checker_CIPS_01.pfx', NULL, '2025-01-08 09:09:38'),
(23, '999', 'Head Office', 'System Admin', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'admin', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'ECCcert_999ECCadmin_01.pfx', '../uploads/certificates/ECCcert_999ECCadmin_01.pfx', NULL, '2025-01-08 09:09:38'),
(24, '999', 'Head Office', 'System Admin', 'NCHL-IPS', 'Client Certificate', 'NCHL', 'root', 'https://182.93.93.98:8181/IPS/jfw.jsp', '2024-12-07', '2026-12-06', 'Active', 1, NULL, 'ECCcert_999ECCroot_01.pfx', '../uploads/certificates/ECCcert_999ECCroot_01.pfx', NULL, '2025-01-08 09:09:38'),
(25, '999', 'Head Office', 'All User', 'Universal', 'Installer all user', 'NCHL', 'nchlissuerca_2022', 'all ecc user computer', '2022-07-26', '2052-07-25', 'Active', 1, NULL, NULL, NULL, NULL, '2025-01-08 09:09:39'),
(26, '999', 'Head Office', 'All User', 'Universal', 'Installer all user', 'NCHL', 'nchlrootca_2022', 'all ecc user computer', '2022-07-26', '2052-07-25', 'Active', 1, NULL, NULL, NULL, NULL, '2025-01-08 09:09:39'),
(27, '999', 'Head Office', 'System', 'ConIPS Server', 'Server Certificate', 'NCHL', 'NDBL_cert', 'http://10.10.10.14', '2024-12-13', '2026-12-12', 'Active', 1, NULL, 'SRVCert_NDBL_cert_01.pfx', '../uploads/certificates/SRVCert_NDBL_cert_01.pfx', NULL, '2025-01-08 09:09:39'),
(30, '999', 'Head Office', 'Server', 'NCHL', 'SRV Certificate', 'NCHL', 'SRV-ConIPS', '', '2024-12-13', '2026-12-12', 'Active', 1, 'NCHL Server Security Certificate', 'SRVCert_NDBL_PSYS_01.cer', '../uploads/certificates/SRVCert_NDBL_PSYS_01.cer', '1', '2025-01-09 06:49:38');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `id` int(6) NOT NULL,
  `department` varchar(30) NOT NULL,
  `departmentcode` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `id` int(11) NOT NULL,
  `empcode` varchar(50) DEFAULT NULL,
  `empname` varchar(100) DEFAULT NULL,
  `branch` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `mobile` varchar(10) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `IsActive` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`id`, `empcode`, `empname`, `branch`, `department`, `designation`, `mobile`, `email`, `gender`, `IsActive`) VALUES
(200, 'NDBL-005', 'Surya Chaudhary', 'Head Office', 'Recovery', 'Jr.Officer', '9855066595', 'surya@ndbl.com.np', 'Male', 1),
(201, 'NDBL-012', 'Bijesh Kumar Ray', 'Yagyapuri Branch', '-', 'Assistant', '9844163224', 'bijeshray@ndbl.com.np', 'Male', 1),
(202, 'NDBL-014', 'Binod Parajuli', 'Head Office', '-', 'Driver', '9845406766', '', 'Male', 1),
(203, 'NDBL-017', 'Rajyaswari Shrestha', 'Bharatpur Branch', 'Credit', 'Assistant', '9855013433', 'rajyaswari@ndbl.com.np', 'Female', 1),
(204, 'NDBL-018', 'Minu Shrestha', 'Narayangarh Branch', '-', 'Assistant', '9845864884', 'minushrestha@ndbl.com.np', 'Female', 1),
(205, 'NDBL-021', 'Srijana Chapagain', 'Head Office', 'Human Resources', 'Sr. Assistant', '9865080958', 'srijanachapagain@ndbl.com.np', 'Female', 1),
(206, 'NDBL-026', 'Debika Paudel', 'Parsa Branch', 'Operation', 'Jr. Assistant', '9843585239', 'devikapaudel@ndbl.com.np', 'Female', 1),
(207, 'NDBL-028', 'Pratikshya Wosti', 'Yagyapuri Branch', '-', 'Jr. Assistant', '9861358300', 'pratikshawosti@ndbl.com.np', 'Female', 1),
(208, 'NDBL-032', 'Kamala Acharya', 'Head Office', '-', 'Assistant', '9855038481', 'kamalaacharya@ndbl.com.np', 'Female', 1),
(209, 'NDBL-035', 'Pritish Kumar Singh', 'Head Office', '-', 'Driver', '9865259740', '', 'Male', 1),
(210, 'NDBL-037', 'Birendra Sapkota', 'Narayangarh Branch', 'Credit', 'Sr. Assistant', '9845953765', 'birendrasapkota@ndbl.com.np', 'Male', 1),
(211, 'NDBL-044', 'Lal Bahadur Bista', 'Tandi Branch', 'Branch Manager', 'Assistant Manager', '9851139243', 'lbbista@ndbl.com.np', 'Male', 1),
(212, 'NDBL-048', 'Aman Ram Mahato', 'Parsa Branch', 'Operation', 'Jr. Assistant', '9855014336', 'amanmahato@ndbl.com.np', 'Male', 1),
(213, 'NDBL-050', 'Sharmila Poudel', 'Bharatpur Branch', 'Operation', 'Jr. Assistant', '9861649536', 'sarmilapoudel@ndbl.com.np', 'Female', 1),
(214, 'NDBL-051', 'Pratikshya Aryal', 'Tandi Branch', 'Teller', 'Jr. Assistant', '9815283265', 'pratikshyaaryal@ndbl.com.np', 'Female', 1),
(215, 'NDBL-055', 'Ritu Baniya', 'Head Office', 'Compliance', 'Jr.Officer', '9845865059', 'ritubaniya@ndbl.com.np', 'Female', 1),
(216, 'NDBL-059', 'Anil Ranabhat', 'Yagyapuri Branch', 'Branch Manager', 'Officer', '9855060173', 'anilranabhat@ndbl.com.np', 'Male', 1),
(217, 'NDBL-061', 'Sabita Regmi', 'Head Office', 'Operation', 'Jr. Assistant', '9861599822', 'sabitaregmi@ndbl.com.np', 'Female', 1),
(218, 'NDBL-065', 'Rafin Shrestha', 'Head Office', 'IT', 'Assistant', '9861149886', 'rafinshrestha@ndbl.com.np', 'Male', 1),
(219, 'NDBL-064', 'Pratima V.K', 'Parsa Branch', 'Operation', 'Jr. Assistant', '9845522490', 'pratimavk@ndbl.com.np', 'Female', 1),
(220, 'NDBL-071', 'Bishnu Regmi', 'Head Office', '-', 'CEO', '9855058143', 'bishnuregmi@ndbl.com.np', 'Male', 1),
(221, 'NDBL-072', 'Odha Raj Regmi', 'Bharatpur Branch', 'Branch Manager', 'Officer', '9855049949', 'odharajregmi@ndbl.com.np', 'Male', 1),
(222, 'NDBL-073', 'Shree Krishna Dawadi', 'Head Office', 'Credit', 'Deputy Manager', '9851048416', 'shreekrishnadawadi@ndbl.com.np', 'Male', 1),
(223, 'NDBL-074', 'Sajjad Husain Ansari', 'Head Office', 'Operation', 'Officer', '9845551597', 'sajjadansari@ndbl.com.np', 'Male', 1),
(224, 'NDBL-076', 'Bishesh Baruwal', 'Tandi Branch', 'Operation', 'Jr. Assistant', '9865162838', 'bisheshbaruwal@ndbl.com.np', 'Male', 1),
(225, 'NDBL-078', 'Shakti Adhikari', 'Yagyapuri Branch', 'Operation', 'Jr. Assistant', '9866116587', 'shaktiadhikari@ndbl.com.np', 'Male', 1),
(226, 'NDBL-080', 'Tara Nath Baral', 'Head Office', 'IT', 'Sr. Officer', '9855060277', 'tara.baral@ndbl.com.np', 'Male', 1),
(227, 'NDBL-081', 'Lekh Raj Subedi', 'Parsa Branch', 'Branch Manager', 'Sr. Assistant', '9855031476', 'lekhrajsubedi@ndbl.com.np', 'Male', 1),
(228, 'NDBL-082', 'Arjun Subedi', 'Head Office', 'Account Department', 'Jr.Officer', '9857020596', 'arjun.subedi@ndbl.com.np', 'Male', 1),
(229, 'NDBL-083', 'Roji Adhikari', 'Narayangarh Branch', '-', 'Jr. Assistant', '9860312651', 'roji.adhikari@ndbl.com.np', 'Female', 1),
(230, 'NDBL-085', 'Bishal Neupane', 'Bharatpur Branch', 'Operation', 'Jr. Assistant', '9845431026', 'bishal.neupane@ndbl.com.np', 'Male', 1),
(231, 'NDBL-086', 'Nisha Bhandari', 'Narayangarh Branch', 'Operation', 'Jr. Assistant', '9821430908', 'nisha.bhandari@ndbl.com.np', 'Female', 1),
(232, 'NDBL-087', 'Sanchita Dahal', 'Tandi Branch', 'Operation', 'Jr. Assistant', '9865506977', 'sanchita.dahal@ndbl.com.np', 'Female', 1),
(233, 'NDBL-090', 'Binita Sharma', 'Bharatpur Branch', 'Operation', 'Trainee Assistant', '9860620669', 'binita.sharma@ndbl.com.np', 'Female', 1),
(234, 'NDBL-091', 'Susma Sharma', 'Tandi Branch', 'Operation', 'Trainee Assistant', '9865005742', 'susma.sharma@ndbl.com.np', 'Female', 1);

-- --------------------------------------------------------

--
-- Table structure for table `iptable`
--

CREATE TABLE `iptable` (
  `RecordID` int(11) NOT NULL,
  `DeviceType` varchar(100) NOT NULL,
  `IPv6Address` char(39) DEFAULT NULL,
  `V4IPAddress` char(15) NOT NULL,
  `Subnet` char(15) NOT NULL,
  `Gateway` char(15) NOT NULL,
  `MACAddress` varchar(100) DEFAULT NULL,
  `SerialNo` varchar(100) DEFAULT NULL,
  `AssignedDevice` varchar(100) NOT NULL,
  `Building` varchar(100) DEFAULT NULL,
  `ModifiedDate` datetime NOT NULL DEFAULT current_timestamp(),
  `ModifiedBy` varchar(50) NOT NULL DEFAULT 'system',
  `HostName` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `iptable`
--

INSERT INTO `iptable` (`RecordID`, `DeviceType`, `IPv6Address`, `V4IPAddress`, `Subnet`, `Gateway`, `MACAddress`, `SerialNo`, `AssignedDevice`, `Building`, `ModifiedDate`, `ModifiedBy`, `HostName`) VALUES
(76, 'Computer', NULL, '10.10.30.11', '', '', '00E04C1827E4', NULL, 'Customer Service', 'TANDI BRANCH', '2025-01-06 12:34:28', 'system', 'TAN-CSD-011'),
(77, 'Computer', NULL, '10.10.30.15', '', '', '6C2B59D19FF0', NULL, 'Teller-1', 'TANDI BRANCH', '2025-01-06 12:34:28', 'system', 'TAN-TEL-012'),
(78, 'Computer', NULL, '10.10.30.13', '', '', '6C2B59D1A6F4', NULL, 'Operation Incharge', 'TANDI BRANCH', '2025-01-06 12:34:28', 'system', 'TAN-OPR-013'),
(79, 'Computer', NULL, '10.10.30.14', '', '', 'D4BED9DCEC52', NULL, 'Credit', 'TANDI BRANCH', '2025-01-06 12:34:28', 'system', 'TAN-CRD-014'),
(80, 'Computer', NULL, '10.10.30.12', '', '', '00BE43EB2C97', NULL, 'Branch Manager', 'TANDI BRANCH', '2025-01-06 12:34:28', 'system', 'TAN-MAR-015'),
(81, 'Computer', NULL, '10.10.26.11', '', '', '00E04CF4E71E', NULL, 'Customer Service', 'YAGYAPURI BRANCH', '2025-01-06 12:34:28', 'system', 'YAG-CSD-011'),
(82, 'Computer', NULL, '10.10.26.15', '', '', '6C2B59D1C2C1', NULL, 'Teller-1', 'YAGYAPURI BRANCH', '2025-01-06 12:34:28', 'system', 'YAG-TEL-015'),
(83, 'Computer', NULL, '10.10.26.16', '', '', '70B5E8733DA5', NULL, 'Teller-2', 'YAGYAPURI BRANCH', '2025-01-06 12:34:28', 'system', 'YAG-TEL-016'),
(84, 'Computer', NULL, '10.10.26.14', '', '', '00E04C35B824', NULL, 'Credit', 'YAGYAPURI BRANCH', '2025-01-06 12:34:28', 'system', 'YAG-CRD-014'),
(85, 'Computer', NULL, '10.10.26.12', '', '', '902B347ESE35', NULL, 'Branch Manager', 'YAGYAPURI BRANCH', '2025-01-06 12:34:28', 'system', 'YAG-MAR-012'),
(86, 'Computer', NULL, '10.10.27.11', '', '', 'D89EF38F9F20', NULL, 'Customer Service', 'BHARATPUR BRANCH', '2025-01-06 12:34:28', 'system', 'BHR-CSD-011'),
(87, 'Computer', NULL, '10.10.27.16', '', '', 'D89EF38F9D7A', NULL, 'Teller-1', 'BHARATPUR BRANCH', '2025-01-06 12:34:28', 'system', 'BHR-TEL-012'),
(88, 'Computer', NULL, '10.10.27.13', '', '', 'D89EF38F9D7B', NULL, 'Operation Incharge', 'BHARATPUR BRANCH', '2025-01-06 12:34:28', 'system', ''),
(89, 'Computer', NULL, '10.10.27.14', '', '', 'C025A5AF7934', NULL, 'Credit', 'BHARATPUR BRANCH', '2025-01-06 12:34:28', 'system', 'BHR-CRD-014'),
(90, 'Computer', NULL, '10.10.27.12', '', '', 'C025A5AF7935', NULL, 'Branch Manager', 'BHARATPUR BRANCH', '2025-01-06 12:34:28', 'system', ''),
(91, 'Computer', NULL, '10.10.28.11', '', '', '70B5E877FC2A', NULL, 'Customer Service', 'NARAYANGARH BRANCH', '2025-01-06 12:34:28', 'system', 'NYG-CSD-011'),
(92, 'Computer', NULL, '10.10.28.15', '', '', '70B5E878EA75', NULL, 'Teller-1', 'NARAYANGARH BRANCH', '2025-01-06 12:34:28', 'system', 'NYG-TEL-015'),
(93, 'Computer', NULL, '10.10.28.13', '', '', 'C025A5CC8F5F', NULL, 'Operation Incharge', 'NARAYANGARH BRANCH', '2025-01-06 12:34:28', 'system', 'NYG-OPR-013'),
(94, 'Computer', NULL, '10.10.28.14', '', '', 'C025A5CC8F5A', NULL, 'Credit', 'NARAYANGARH BRANCH', '2025-01-06 12:34:28', 'system', ''),
(95, 'Computer', NULL, '10.10.28.12', '', '', '70B5E878E91C', NULL, 'Branch Manager', 'NARAYANGARH BRANCH', '2025-01-06 12:34:28', 'system', 'NYG-MAR-012'),
(96, 'Computer', NULL, '10.10.29.11', '', '', 'C025A5AF7886', NULL, 'Customer Service', 'PARSA BRANCH', '2025-01-06 12:34:28', 'system', 'PAR-CSD-011'),
(97, 'Computer', NULL, '10.10.29.15', '', '', 'C025A5AF798D', NULL, 'Teller-1', 'PARSA BRANCH', '2025-01-06 12:34:28', 'system', 'PAR-TEL-015'),
(98, 'Computer', NULL, '10.10.29.14', '', '', 'C025A5B413BF', NULL, 'Credit', 'PARSA BRANCH', '2025-01-06 12:34:28', 'system', 'PAR-CRD-014'),
(99, 'Computer', NULL, '10.10.29.12', '', '', 'C025A5AF7925', NULL, 'Branch Manager', 'PARSA BRANCH', '2025-01-06 12:34:28', 'system', 'PAR-MAR-015'),
(100, 'NVR', NULL, '10.10.30.100', '', '', 'E0BAADD143DF', NULL, 'Branch System', 'TANDI BRANCH', '2025-01-06 15:19:08', 'system', 'BO-001'),
(101, 'NVR', NULL, '10.10.26.100', '', '', 'C0517E57BA91', NULL, 'Branch System', 'YAGYAPURI BRANCH', '2025-01-06 15:19:08', 'system', 'BO-002'),
(102, 'NVR', NULL, '10.10.27.100', '', '', 'C0517E57B9D3', NULL, 'Branch System', 'BHARATPUR BRANCH', '2025-01-06 15:19:08', 'system', 'BO-003'),
(103, 'NVR', NULL, '10.10.28.100', '', '', 'ECC89CABC433', NULL, 'Branch System', 'NARAYANGARH BRANCH', '2025-01-06 15:19:08', 'system', 'BO-004'),
(104, 'NVR', NULL, '10.10.29.100', '', '', 'ECC89CABC407', NULL, 'Branch System', 'PARSA BRANCH', '2025-01-06 15:19:08', 'system', 'BO-005'),
(105, 'NVR', NULL, '10.10.25.100', '', '', 'ECC89CAC99B6', NULL, 'Data Center', 'HEAD OFFICE', '2025-01-06 15:19:08', 'system', 'HO-999'),
(106, 'ATTENDANCE', NULL, '10.10.30.20', '', '', '', NULL, 'Branch System', 'TANDI BRANCH', '2025-01-06 15:29:13', 'system', 'ATT-001'),
(117, 'ATTENDANCE', NULL, '10.10.26.20', '', '', NULL, NULL, 'Branch System', 'YAGYAPURI BRANCH', '2025-01-06 15:37:45', 'system', 'ATT-002'),
(118, 'ATTENDANCE', NULL, '10.10.27.20', '', '', NULL, NULL, 'Branch System', 'BHARATPUR BRANCH', '2025-01-06 15:37:45', 'system', 'ATT-003'),
(119, 'ATTENDANCE', NULL, '10.10.28.20', '', '', NULL, NULL, 'Branch System', 'NARAYANGARH BRANCH', '2025-01-06 15:37:45', 'system', 'ATT-004'),
(120, 'ATTENDANCE', NULL, '10.10.29.20', '', '', NULL, NULL, 'Branch System', 'PARSA BRANCH', '2025-01-06 15:37:45', 'system', 'ATT-005'),
(121, 'ATTENDANCE', NULL, '10.10.25.211', '', '', NULL, NULL, 'Branch System', 'HEAD OFFICE', '2025-01-06 15:37:45', 'system', 'ATT-999'),
(122, 'Computer', NULL, '10.10.25.102', '', '', '00E04CF4EA85', NULL, 'Reception', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-REC-001'),
(123, 'Computer', NULL, '10.10.25.120', '', '', 'D4BED9DCE761', NULL, 'Recovery', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-REC-003'),
(124, 'Computer', NULL, '10.10.25.122', '', '', '70B5E870BE86', NULL, 'Finance', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-ACC-002'),
(125, 'Computer', NULL, '10.10.25.121', '', '', '00E04CF4EC51', NULL, 'Credit', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-OPR-002'),
(126, 'Computer', NULL, '10.10.25.124', '', '', 'D89EF38F8BAB', NULL, 'HOD-Finance', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-ACC-001'),
(127, 'Computer', NULL, '10.10.25.128', '', '', '6C2B59E0B2F6', NULL, 'HOD-Credit', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-OPR-001'),
(128, 'Computer', NULL, '10.10.25.127', '', '', '088FC3AFE001', NULL, 'HOD-Operation', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-CRD-001'),
(129, 'Computer', NULL, '10.10.25.125', '', '', '70B5E8782625', NULL, 'HOD-Compliance', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-COMP-001'),
(130, 'Computer', NULL, '10.10.25.126', '', '', '00E04CF4E157', NULL, 'Compliance', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'HO-COMP-003'),
(131, 'Computer', NULL, '10.10.25.114', '', '', '84470900CA85', NULL, 'CEO', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'NDBL-CEO'),
(132, 'Computer', NULL, '10.10.25.251', '', '', '00E04CCC002C', NULL, 'CCTV-CEO', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'DESKTOP-228QDTD'),
(133, 'Photocopy', NULL, '10.10.25.133', '', '', '0017C80CBBAE', NULL, 'Printer/copy', 'HEAD OFFICE', '2025-01-07 13:21:11', 'system', 'TaskAlfa2321GX');

-- --------------------------------------------------------

--
-- Table structure for table `ispconnection`
--

CREATE TABLE `ispconnection` (
  `id` int(5) NOT NULL,
  `branch_code` varchar(6) NOT NULL,
  `branch_name` varchar(30) NOT NULL,
  `vendor_1` varchar(30) NOT NULL,
  `wanip_1` varchar(30) NOT NULL,
  `status1` int(3) NOT NULL,
  `vendor_2` varchar(30) NOT NULL,
  `wanip_2` varchar(30) NOT NULL,
  `status2` int(3) NOT NULL,
  `vendor_3` varchar(30) NOT NULL,
  `wanip_3` varchar(30) NOT NULL,
  `status3` int(3) NOT NULL,
  `lan_gateway` varchar(30) NOT NULL,
  `status4` int(3) NOT NULL,
  `lan_ip` varchar(30) NOT NULL,
  `device` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ispconnection`
--

INSERT INTO `ispconnection` (`id`, `branch_code`, `branch_name`, `vendor_1`, `wanip_1`, `status1`, `vendor_2`, `wanip_2`, `status2`, `vendor_3`, `wanip_3`, `status3`, `lan_gateway`, `status4`, `lan_ip`, `device`) VALUES
(6, '999', 'CORPORATE OFFICE', 'Subisu', '172.16.16.254', 0, 'Techminds', '172.17.17.254', 0, '', '', 0, '10.10.25.1', 0, '10.10.25.0', 'Fortinet 100F'),
(7, '001', 'TANDI BRANCH', 'Subisu', '172.16.16.1', 0, 'Techminds', '172.17.17.1', 0, '', '', 0, '10.10.30.1', 0, '10.10.30.0', 'Fortinet 40F'),
(8, '002', 'YAGYAPURI BRANCH', 'Subisu', '172.16.16.2', 0, 'Techminds', '172.17.17.2', 0, '', '', 0, '10.10.26.1', 0, '10.10.26.0', 'Fortinet 40F'),
(9, '003', 'BHARATPUR BRANCH', 'Subisu', '172.16.16.3', 0, 'Techminds', '172.17.17.3', 0, '', '', 0, '10.10.27.1', 0, '10.10.27.0', 'Cisco 881-K9'),
(10, '004', 'NARAYANGARH BRANCH', 'Subisu', '172.16.16.4', 0, 'Techminds', '172.17.17.4', 0, '', '', 0, '10.10.28.254', 0, '10.10.28.0', 'Fortinet 40F'),
(11, '005', 'PARSA BRANCH', 'Subisu', '172.16.16.5', 0, 'Techminds', '172.17.17.5', 0, '', '', 0, '10.10.29.254', 0, '10.10.29.0', 'Fortinet 40F');

-- --------------------------------------------------------

--
-- Table structure for table `license`
--

CREATE TABLE `license` (
  `LicenseID` int(11) NOT NULL,
  `SoftwareName` varchar(255) NOT NULL,
  `Version` varchar(50) DEFAULT NULL,
  `LicenseType` varchar(50) NOT NULL,
  `LicenseKey` varchar(255) DEFAULT NULL,
  `PurchaseDate` date DEFAULT NULL,
  `ExpiryDate` date DEFAULT NULL,
  `AssignedTo` varchar(255) DEFAULT NULL,
  `DeviceAssigned` varchar(255) DEFAULT NULL,
  `PurchaseCost` decimal(10,2) DEFAULT NULL,
  `Vendor` varchar(255) DEFAULT NULL,
  `SupportContact` varchar(255) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Active',
  `LastUpdated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `license`
--

INSERT INTO `license` (`LicenseID`, `SoftwareName`, `Version`, `LicenseType`, `LicenseKey`, `PurchaseDate`, `ExpiryDate`, `AssignedTo`, `DeviceAssigned`, `PurchaseCost`, `Vendor`, `SupportContact`, `Status`, `LastUpdated`, `Notes`) VALUES
(1, 'OFFICE', '2013', 'Perpetual', '', '2024-12-01', '2028-01-08', 'WorkStation', '', 0.00, 'Thakral One', '9855060277', 'Active', '2024-12-08 16:52:55', 'afsff'),
(2, 'Escan Antivirus', '', 'Subscription', '', '2024-05-09', '2025-05-08', 'Workstation', '', 0.00, 'Escan Nepal', '9851010409', 'Active', '2024-12-31 13:54:38', 'Ananda Maharjan'),
(3, 'VMWare Support', '7.0', 'Subscription', '', '2024-07-30', '2025-07-29', 'Server', 'Server', 0.00, 'Cypher Technology', '9851100633', 'Active', '2025-01-02 11:28:43', ''),
(4, 'Nakivo Support', '', 'Subscription', '', '2024-07-07', '2025-07-06', 'SERVER', 'SERVER', 0.00, 'Cypher Technology', '9851100633', 'Active', '2025-01-02 11:28:26', ''),
(5, 'Fortinet IPS/IDS/WebFilter', '', 'Subscription', '', '2024-12-20', '2025-12-19', 'FIREWALL', 'FIREWALL-100F DC', 0.00, 'WDN', '9851045750', 'Active', '2024-12-31 14:04:22', '');

-- --------------------------------------------------------

--
-- Table structure for table `passvault`
--

CREATE TABLE `passvault` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `hashed_password` varchar(255) NOT NULL,
  `salt` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `OSType` enum('Windows','Linux','Other') NOT NULL,
  `OS` varchar(100) DEFAULT NULL,
  `service` varchar(100) DEFAULT NULL,
  `IPv4Address` char(15) NOT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `passvault`
--

INSERT INTO `passvault` (`id`, `username`, `hashed_password`, `salt`, `category`, `OSType`, `OS`, `service`, `IPv4Address`, `Location`, `remark`, `created_at`, `updated_at`) VALUES
(1, 'root', '$2y$10$2kxaWP2r.FwcCKLOia/vSewTDJz2WpIwms81K2rYmGEFpJC80hQki', '', 'SERVER', 'Windows', 'Server 2019', 'Pumori Live', '10.10.10.11', 'DC', '', '2024-12-17 08:50:15', '2024-12-17 08:50:15'),
(2, 'root', '$2y$10$DiUnBRD7jwryXIE/R6MNI.4EvBYqu7ObTh3Mfli2ScLhZlWzg72h.', '', 'Server', 'Linux', 'Centos 9', 'Mobile Banking APP', '10.10.10.15', 'DC', '', '2024-12-17 08:52:27', '2024-12-17 08:52:27');

-- --------------------------------------------------------

--
-- Table structure for table `portal`
--

CREATE TABLE `portal` (
  `id` int(11) NOT NULL,
  `service` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `url` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` text DEFAULT NULL,
  `created_by` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `portal`
--

INSERT INTO `portal` (`id`, `service`, `type`, `url`, `username`, `password`, `created_by`, `created_at`) VALUES
(1, 'BankXP', 'Admin', 'http://10.10.14.22:8080/', 'tarabaral', 'Gates@xp12', '1', '2025-01-09 13:28:25');

-- --------------------------------------------------------

--
-- Table structure for table `rdpservers`
--

CREATE TABLE `rdpservers` (
  `id` int(11) NOT NULL,
  `hostname` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` text NOT NULL,
  `port` int(11) DEFAULT 3389,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `softlicense`
--

CREATE TABLE `softlicense` (
  `id` int(11) NOT NULL,
  `license_key` varchar(255) NOT NULL,
  `license_type` varchar(100) NOT NULL,
  `issued_to` varchar(255) NOT NULL,
  `issue_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `status` enum('Active','Expired','Revoked') DEFAULT 'Active',
  `remark` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `softlicense`
--

INSERT INTO `softlicense` (`id`, `license_key`, `license_type`, `issued_to`, `issue_date`, `expiry_date`, `status`, `remark`, `created_at`, `updated_at`) VALUES
(1, 'ABCD-1234-EFGH-5678', 'Pro', 'tara.baral@outlook.com', '2024-12-17', '2025-06-01', 'Active', NULL, '2024-12-17 09:22:06', '2024-12-17 09:22:06');

-- --------------------------------------------------------

--
-- Table structure for table `ticket`
--

CREATE TABLE `ticket` (
  `TicketID` int(11) NOT NULL,
  `BranchName` varchar(100) NOT NULL,
  `Product` varchar(100) NOT NULL,
  `ProductType` varchar(100) DEFAULT NULL,
  `TicketType` varchar(100) NOT NULL,
  `Urgency` varchar(100) NOT NULL,
  `ProblemTitle` varchar(255) NOT NULL,
  `ProblemDesc` text NOT NULL,
  `UploadedFile` varchar(255) DEFAULT NULL,
  `AssignedTo` varchar(100) DEFAULT NULL,
  `Status` varchar(50) DEFAULT 'Open',
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `LastUpdated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `CreatedBy` varchar(100) DEFAULT NULL,
  `ContactNo` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `FileName` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticket`
--

INSERT INTO `ticket` (`TicketID`, `BranchName`, `Product`, `ProductType`, `TicketType`, `Urgency`, `ProblemTitle`, `ProblemDesc`, `UploadedFile`, `AssignedTo`, `Status`, `CreatedAt`, `LastUpdated`, `CreatedBy`, `ContactNo`, `Email`, `FileName`) VALUES
(7, 'Corporate Office', 'Pumori-CBS', NULL, 'Requirement', '', 'NRB Report 9.1', 'sfsfsfsf', NULL, NULL, 'Open', '2024-12-11 10:16:20', '2024-12-12 04:27:24', 'Taranath Baral', NULL, NULL, ''),
(8, 'Tandi Branch', 'Computer', NULL, 'Problem', '', 'Computer Problem', 'ljfdlskjflsjflskjfklsf', NULL, NULL, 'Open', '2024-12-11 10:16:43', '2024-12-11 10:16:43', 'Taranath Baral', NULL, NULL, ''),
(9, 'Yagyapuri Branch', 'Computer', NULL, 'Problem', '', 'kaflkjsljslkfkl', 'asfsfsfsfsfsfsf', NULL, NULL, 'Work in Progress', '2024-12-11 10:17:04', '2024-12-12 10:19:41', 'Taranath Baral', NULL, NULL, ''),
(10, 'Yagyapuri Branch', 'Photocopy', NULL, 'Problem', '', 'asfsfsfsfsfsf', 'fafsffffffffffffffffffffffffffffff', NULL, '1', 'Open', '2024-12-11 10:17:19', '2024-12-12 10:14:10', 'Taranath Baral', NULL, NULL, ''),
(11, 'Tandi Branch', 'Computer', NULL, 'System Issue', '', 'asfsfsfs', 'While implementing TruthAML provided by Datum for AML & CFT reporting. Due to our Lack of Translation Codes variant we are unable to fully implement the software. we are currently using two main TransCode 501 for deposit and 007 for withdrawal. As per TruthAML to work different TransCode is required according to nature of transactions. I have attached sample provide by the Datum with this ticket.', NULL, '1', 'Open', '2024-12-11 11:06:06', '2024-12-12 08:55:50', 'Taranath Baral', '9855060277', NULL, ''),
(12, 'Tandi Branch', 'Computer', NULL, 'Requirement', '', 'fsfsfsfsf', 'sfsfsfsffs', NULL, '1', 'Closed', '2024-12-11 11:06:26', '2024-12-12 04:13:11', 'Taranath Baral', '9855060277', NULL, ''),
(13, 'Tandi Branch', 'Scanner', NULL, 'Problem', '', 'scanner problem', 'scanner is not working', NULL, '1', 'Open', '2024-12-12 04:15:40', '2024-12-12 10:11:37', 'Taranath Baral', '9855060277', NULL, ''),
(14, 'Bharatpur Branch', 'Computer', NULL, 'System Issue', '', 'fakjflksjflskjfk', 'fafsfsffsfsffs', NULL, '1', 'Open', '2024-12-12 04:15:57', '2024-12-12 10:11:05', 'Taranath Baral', '9855060277', NULL, ''),
(15, 'Yagyapuri Branch', 'Computer', NULL, 'Requirement', '', 'New Computer required', 'fafsfsfsfsfsfsfsfsffffffffffffffffsfsfsfsf', NULL, '1', 'Open', '2024-12-12 04:16:21', '2024-12-12 10:04:20', 'Taranath Baral', '9855060277', NULL, ''),
(16, 'Narayangarh Branch', 'Pumori-CBS', NULL, 'Requirement', '', 'NRB 9.15 Report', 'asfsfsfsfsssssssssssssssssssssss', NULL, '1', 'Open', '2024-12-12 04:24:59', '2024-12-12 10:00:11', 'Taranath Baral', '9855060277', NULL, ''),
(17, 'Bharatpur Branch', 'Printer', NULL, 'Problem', '', 'fasffssfsfsfsfsf', 'fasfsfsee5tetetetetetetet', NULL, '1', 'Open', '2024-12-12 04:25:27', '2024-12-12 09:45:45', 'Taranath Baral', '9855060277', NULL, ''),
(18, 'Corporate Office', 'Pumori-CBS', NULL, 'Requirement', '', '9.20 Nepal Rastra Bank Report', 'we need nrb 9.20 report as soon as possible\r\n', NULL, '1', 'Open', '2024-12-12 09:20:56', '2024-12-12 09:24:01', 'Taranath Baral', '9855060277', 'tara.baral@ndbl.com.np', ''),
(19, 'Corporate Office', 'Pumori-CBS', NULL, 'Problem', '', 'Pumori Not working', 'We are unable to login Pumori', NULL, '1', 'Closed', '2024-12-12 09:37:09', '2024-12-12 10:21:47', 'Taranath Baral', '9855060277', 'tara.baral@ndbl.com.np', ''),
(20, 'Corporate Office', 'Pumori-CBS', NULL, 'System Issue', '', 'Report is not Working', 'Daily Financial Figure is not working.', NULL, '1', 'Open', '2024-12-12 10:23:28', '2024-12-12 10:41:22', 'Taranath Baral', '9855060277', 'tara.baral@ndbl.com.np', ''),
(21, 'Corporate Office', 'Pumori-CBS', NULL, 'Requirement', '', 'FD Recept required ', 'Please, check fd recept is not working', NULL, '1', 'Open', '2024-12-12 10:26:40', '2024-12-12 10:28:09', 'Taranath Baral', '9855060277', 'tara.baral@ndbl.com.np', '');

-- --------------------------------------------------------

--
-- Table structure for table `ticketproduct`
--

CREATE TABLE `ticketproduct` (
  `TPID` int(11) NOT NULL,
  `TicketCat` varchar(100) NOT NULL,
  `TicketList` varchar(100) NOT NULL,
  `Remark` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticketproduct`
--

INSERT INTO `ticketproduct` (`TPID`, `TicketCat`, `TicketList`, `Remark`) VALUES
(1, 'Pumori-CBS', '001-Multiple Entry', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `UserID` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `MobileNo` varchar(15) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `BranchName` varchar(50) DEFAULT NULL,
  `ROLE` enum('Admin','Manager','Employee') DEFAULT 'Employee',
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `LastLogin` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `LoginIP` varchar(45) DEFAULT NULL,
  `IsActive` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserID`, `FullName`, `Email`, `UserName`, `Password`, `MobileNo`, `Department`, `BranchName`, `ROLE`, `CreatedAt`, `UpdatedAt`, `LastLogin`, `LoginIP`, `IsActive`) VALUES
(1, 'Taranath Baral', 'tara.baral@ndbl.com.np', 'tara.baral', '$2y$10$hjt8QmaqWlMc7ibwqM7A/.F3P8Z7Qpkr63wrJjd29kh9UVEf1m8Ie', '9855060277', 'ITD', 'Corporate Office', 'Admin', '2024-12-08 06:11:31', '2025-01-08 10:10:40', '2025-01-08 10:10:40', '10.10.24.11', 1),
(2, 'Rafin Shrestha', 'rafin.shrestha@ndbl.com.np', 'rafin.shrestha', '$2y$10$62mXcOQMCZ7bVV5aRSIM.e7NLeTfhLJJIXPocHnW.LKGchr34on9W', '9845098450', 'ITD', 'Corporate Office', 'Employee', '2024-12-16 09:47:31', '2025-01-08 06:44:29', '2025-01-08 06:44:29', '10.10.24.7', 1),
(3, 'Askar Thapa', 'askar.thapa@ndbl.com.np', 'askar.thapa', '$2y$10$W8quRb9DzhUi0fGzTFtR3uMC8oCGWBZmJi0Oub6eVvV9Voda2lnJW', '9845416161', 'ITD', 'Corporate Office', 'Employee', '2025-01-06 09:59:53', '2025-01-09 08:47:03', '2025-01-09 08:47:03', '10.10.24.5', 1);

-- --------------------------------------------------------

--
-- Table structure for table `vendor`
--

CREATE TABLE `vendor` (
  `vendorid` int(11) NOT NULL,
  `cpname` varchar(100) NOT NULL,
  `cpaddress` varchar(255) NOT NULL,
  `cpphone` varchar(15) DEFAULT NULL,
  `cpperson` varchar(100) NOT NULL,
  `cpcatagory` varchar(100) NOT NULL,
  `cptype` enum('Owner','Staff') NOT NULL,
  `cpmobile` varchar(15) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor`
--

INSERT INTO `vendor` (`vendorid`, `cpname`, `cpaddress`, `cpphone`, `cpperson`, `cpcatagory`, `cptype`, `cpmobile`, `created_at`, `updated_at`) VALUES
(3, 'InfoDevelopers', 'Kathmandu', '015-970063', 'Esha Shrestha', 'Software', 'Staff', '9801044311', '2025-01-01 04:25:06', '2025-01-01 04:25:06'),
(4, 'InfoDevelopers', 'Kathmandu', '015-970063', 'Leeza Bajracharya', 'Software', 'Staff', '9801044311', '2025-01-01 04:26:10', '2025-01-01 04:26:10'),
(5, 'InfoDevelopers', 'Kathmandu', '015-970062', 'Sanjay Shakya', 'Software', 'Staff', '9851048307', '2025-01-01 04:27:11', '2025-01-01 04:28:21'),
(6, 'InfoDevelopers', 'Kathmandu', '015-970062', 'Sarad Rajbhandari', 'Software', 'Staff', '9841279511', '2025-01-01 04:28:03', '2025-01-01 04:33:05'),
(7, 'eScan', 'Kathmandu', ' 980-2009272', 'Suraj', 'Software', 'Staff', '9802009275', '2025-01-01 04:32:13', '2025-01-01 04:33:14'),
(8, 'eScan', 'Kathmandu', ' 980-2009272', 'Nishan', 'Software', 'Staff', '9802071740', '2025-01-01 04:32:45', '2025-01-01 04:32:45'),
(9, 'InfoDevelopers', 'Kathmandu', '015-970062', 'Prakash Gyawali', 'Hardware', 'Staff', '9841471997', '2025-01-01 04:34:41', '2025-01-01 04:34:41'),
(10, 'InfoDevelopers', 'Kathmandu', 'Â 01-5970054 / ', 'Office', 'Hardware', 'Staff', '9841471997', '2025-01-01 04:36:19', '2025-01-01 04:36:19'),
(11, 'CIB Nepal', 'Kathmandu', '014-169014 Ext.', 'Office', 'Software', 'Owner', '0014469014', '2025-01-01 04:38:06', '2025-01-01 04:38:06'),
(12, 'Cypher Tech', 'Kathmandu', '+97715010764/65', 'Ishuv Vaidya', 'Software', 'Owner', '9851100633', '2025-01-01 04:43:37', '2025-01-02 09:39:03'),
(13, 'Cypher Tech', 'Kathmandu', '+97715010764/65', 'Deepesh Sinna', 'Software', 'Staff', '9849771647', '2025-01-01 04:44:51', '2025-01-01 04:44:51'),
(14, 'World Distribution Nepal', 'Kathmandu', ' 01-5363600 | 0', 'Krijen Maharjan', 'Software', 'Staff', '9851045750', '2025-01-01 04:46:56', '2025-01-01 04:46:56'),
(15, 'Air Conditioner', 'Chitwan', '9851006582', 'Bikram Darai', 'Hardware', 'Owner', '9855054355', '2025-01-01 04:49:35', '2025-01-01 04:49:35'),
(16, 'World Distribution Nepal', 'Kathmandu', '', 'Sushil Gupta', 'Hardware', 'Staff', '9841255567', '2025-01-01 04:51:09', '2025-01-01 04:51:09'),
(17, 'IME Remit', 'Kathmandu', '16600-151515', 'IME Remit', 'Software', 'Staff', '9802032979', '2025-01-01 04:52:33', '2025-01-01 04:52:33'),
(18, 'Prabhu Remit', 'Kathmandu', '16600-144444	40', 'Prabhu Remit', 'Software', 'Staff', '0000000000', '2025-01-01 04:53:20', '2025-01-01 04:53:20'),
(19, 'Western Union', 'Kathmandu', '9803025114 | 16', 'Western Union', 'Software', 'Owner', '9801124973', '2025-01-01 04:54:46', '2025-01-01 04:54:46'),
(20, 'Himal Remit', 'Kathmandu', '16600191919', 'Himal Remit', 'Software', 'Staff', '9851131669', '2025-01-01 04:57:56', '2025-01-01 04:57:56'),
(21, 'F1 soft', 'Kathmandu', '', 'Nirajan Thapa', 'Software', 'Staff', '9801868954', '2025-01-01 05:03:02', '2025-01-01 05:03:02'),
(22, 'F1 soft', 'Kathmandu', '', 'Nirajan Pokhrel', 'Software', 'Staff', '9867811080', '2025-01-01 05:03:40', '2025-01-01 05:03:40'),
(23, 'F1 soft', 'Kathmandu', '', 'Nayan Pradhan', 'Software', 'Staff', '9803454679', '2025-01-01 05:04:25', '2025-01-01 05:04:25'),
(24, 'F1 soft', 'Kathmandu', '', 'Amjad Ansari', 'Hardware', 'Owner', '9801079309', '2025-01-01 05:06:42', '2025-01-01 05:06:42'),
(25, 'Fonepay', 'Kathmandu', '', 'Bharat Poudel', 'Software', 'Staff', '9801080466', '2025-01-01 05:07:41', '2025-01-01 05:07:41'),
(26, 'Fonepay', 'Kathmandu', '', 'Damodar Sapkota', 'Software', 'Staff', '9801880256', '2025-01-01 05:08:05', '2025-01-01 05:08:05'),
(27, 'Fonepay', 'Kathmandu', '', 'Nabin Silwal', 'Software', 'Staff', '9801868647', '2025-01-01 05:08:45', '2025-01-01 05:08:45'),
(28, 'Fonepay', 'Kathmandu', '', 'Rojan Gurung', 'Software', 'Staff', '9801868910', '2025-01-01 05:09:18', '2025-01-01 05:09:18'),
(29, 'Fonepay', 'Kathmandu', '', 'Sajana Basnet', 'Software', 'Staff', '9801879267', '2025-01-01 05:09:48', '2025-01-01 05:09:48'),
(30, 'Fonepay', 'Kathmandu', '', 'Sushmita', 'Software', 'Staff', '9801868911', '2025-01-01 05:10:29', '2025-01-01 05:10:29'),
(31, 'eSewa', 'Kathmandu', '', 'Shyam vk', 'Software', 'Staff', '9801079455', '2025-01-01 05:11:19', '2025-01-01 05:11:19'),
(32, 'eSewa', 'Kathmandu', '', 'Sagar Malla', 'Software', 'Staff', '9801868969', '2025-01-01 05:12:46', '2025-01-01 05:12:46'),
(33, 'eSewa', 'Kathmandu', '', 'Zaved Ali', 'Software', 'Owner', '9801868620', '2025-01-01 05:13:27', '2025-01-01 05:13:27'),
(34, 'eSewa', 'Kathmandu', '', 'Aashish Sharma', 'Software', 'Staff', '9801868904', '2025-01-01 05:14:03', '2025-01-01 05:14:03'),
(35, 'F1 soft | SMS', 'Kathmandu', '', 'Nisha Shah', 'Software', 'Staff', '9864955170', '2025-01-01 05:15:31', '2025-01-01 05:15:31');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activitylog`
--
ALTER TABLE `activitylog`
  ADD PRIMARY KEY (`LogID`),
  ADD KEY `TicketID` (`TicketID`);

--
-- Indexes for table `agreement`
--
ALTER TABLE `agreement`
  ADD PRIMARY KEY (`AgreementID`);

--
-- Indexes for table `asset`
--
ALTER TABLE `asset`
  ADD PRIMARY KEY (`AssetID`);

--
-- Indexes for table `atm_detail`
--
ALTER TABLE `atm_detail`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `attacheddoc`
--
ALTER TABLE `attacheddoc`
  ADD PRIMARY KEY (`DocID`),
  ADD KEY `TicketID` (`TicketID`);

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`BranchID`),
  ADD UNIQUE KEY `BranchCode` (`BranchCode`);

--
-- Indexes for table `certificate`
--
ALTER TABLE `certificate`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `iptable`
--
ALTER TABLE `iptable`
  ADD PRIMARY KEY (`RecordID`),
  ADD UNIQUE KEY `V4IPAddress` (`V4IPAddress`),
  ADD UNIQUE KEY `MACAddress` (`MACAddress`),
  ADD UNIQUE KEY `IPv6Address` (`IPv6Address`);

--
-- Indexes for table `ispconnection`
--
ALTER TABLE `ispconnection`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `license`
--
ALTER TABLE `license`
  ADD PRIMARY KEY (`LicenseID`);

--
-- Indexes for table `passvault`
--
ALTER TABLE `passvault`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IPv4Address` (`IPv4Address`);

--
-- Indexes for table `portal`
--
ALTER TABLE `portal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rdpservers`
--
ALTER TABLE `rdpservers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `softlicense`
--
ALTER TABLE `softlicense`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `license_key` (`license_key`);

--
-- Indexes for table `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`TicketID`);

--
-- Indexes for table `ticketproduct`
--
ALTER TABLE `ticketproduct`
  ADD PRIMARY KEY (`TPID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD UNIQUE KEY `UserName` (`UserName`);

--
-- Indexes for table `vendor`
--
ALTER TABLE `vendor`
  ADD PRIMARY KEY (`vendorid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activitylog`
--
ALTER TABLE `activitylog`
  MODIFY `LogID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `agreement`
--
ALTER TABLE `agreement`
  MODIFY `AgreementID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `asset`
--
ALTER TABLE `asset`
  MODIFY `AssetID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `atm_detail`
--
ALTER TABLE `atm_detail`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attacheddoc`
--
ALTER TABLE `attacheddoc`
  MODIFY `DocID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `branch`
--
ALTER TABLE `branch`
  MODIFY `BranchID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `certificate`
--
ALTER TABLE `certificate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `id` int(6) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=235;

--
-- AUTO_INCREMENT for table `iptable`
--
ALTER TABLE `iptable`
  MODIFY `RecordID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `ispconnection`
--
ALTER TABLE `ispconnection`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `license`
--
ALTER TABLE `license`
  MODIFY `LicenseID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `passvault`
--
ALTER TABLE `passvault`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `portal`
--
ALTER TABLE `portal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `rdpservers`
--
ALTER TABLE `rdpservers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `softlicense`
--
ALTER TABLE `softlicense`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ticket`
--
ALTER TABLE `ticket`
  MODIFY `TicketID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `ticketproduct`
--
ALTER TABLE `ticketproduct`
  MODIFY `TPID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `vendor`
--
ALTER TABLE `vendor`
  MODIFY `vendorid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activitylog`
--
ALTER TABLE `activitylog`
  ADD CONSTRAINT `activitylog_ibfk_1` FOREIGN KEY (`TicketID`) REFERENCES `ticket` (`TicketID`);

--
-- Constraints for table `attacheddoc`
--
ALTER TABLE `attacheddoc`
  ADD CONSTRAINT `attacheddoc_ibfk_1` FOREIGN KEY (`TicketID`) REFERENCES `ticket` (`TicketID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
