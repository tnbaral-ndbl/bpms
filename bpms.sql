-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 31, 2025 at 11:37 AM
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
-- Database: `bpms`
--

-- --------------------------------------------------------

--
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `branchcode` char(3) NOT NULL,
  `branchname` varchar(100) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT 1,
  `createdat` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branch`
--

INSERT INTO `branch` (`branchcode`, `branchname`, `location`, `isactive`, `createdat`, `updatedat`) VALUES
('001', 'Tandi Branch', '', 1, '2025-10-29 07:39:12', '2025-10-29 08:47:56'),
('002', 'Yagyapuri Branch', NULL, 1, '2025-10-29 07:39:12', '2025-10-29 07:39:12'),
('003', 'Bharatpur Branch', NULL, 1, '2025-10-29 07:39:12', '2025-10-29 07:39:12'),
('004', 'Narayangarh Branch', NULL, 1, '2025-10-29 07:39:12', '2025-10-29 07:39:12'),
('005', 'Parsa Branch', NULL, 1, '2025-10-29 07:39:12', '2025-10-29 07:39:12'),
('999', 'Head Office', NULL, 1, '2025-10-29 07:39:12', '2025-10-29 07:39:12');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `departmentcode` char(3) NOT NULL,
  `departmentname` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT 1,
  `createdat` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmentcode`, `departmentname`, `description`, `isactive`, `createdat`, `updatedat`) VALUES
('CMD', 'Compliance Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24'),
('CRD', 'Credit Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24'),
('FID', 'Finance Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24'),
('HRD', 'Human Resources Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24'),
('ITD', 'IT Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24'),
('MKD', 'Marketing Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24'),
('OPD', 'Operation Department', NULL, 1, '2025-10-29 07:45:24', '2025-10-29 07:45:24');

-- --------------------------------------------------------

--
-- Table structure for table `menu_master`
--

CREATE TABLE `menu_master` (
  `id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `menu_title` varchar(100) NOT NULL,
  `menu_link` varchar(255) DEFAULT NULL,
  `icon_class` varchar(100) DEFAULT NULL,
  `role_access` varchar(100) DEFAULT 'Admin,Employee',
  `sort_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_master`
--

INSERT INTO `menu_master` (`id`, `parent_id`, `menu_title`, `menu_link`, `icon_class`, `role_access`, `sort_order`, `is_active`) VALUES
(1, NULL, 'Pipeline Management', NULL, 'lni lni-agenda', 'Admin,Employee', 1, 1),
(2, NULL, 'CICL Management', NULL, 'lni lni-agenda', 'Admin,Employee', 2, 1),
(3, NULL, 'Expenses Management', NULL, 'lni lni-agenda', 'Admin,Employee', 3, 1),
(4, NULL, 'Setting', NULL, 'lni lni-cog', 'Admin', 10, 1),
(5, 1, 'Deposit Pipeline', NULL, 'lni lni-briefcase', 'Admin,Employee', 1, 1),
(6, 1, 'Loan Pipeline', NULL, 'lni lni-wallet', 'Admin,Employee', 2, 1),
(7, 5, 'Add Deposit Pipeline', 'deposit_pipeline_add.php', NULL, 'Admin', 1, 1),
(8, 5, 'Manage Deposit Pipeline', 'pipeline_depo_manage.php', NULL, 'Admin', 2, 1),
(9, 6, 'Add Loan Pipeline', 'loan_pipeline_add.php', NULL, 'Admin', 1, 1),
(10, 6, 'Manage Loan Pipeline', 'loan_pipeline_manage.php', NULL, 'Admin', 2, 1),
(11, 4, 'Manage User', 'user_manage.php', NULL, 'Admin', 1, 1),
(12, 4, 'Manage Branch', 'branch_manage.php', NULL, 'Admin', 2, 1),
(13, 4, 'Manage Department', 'department_manage.php', NULL, 'Admin', 3, 1),
(14, 4, 'Manage Group', 'group_manage.php', NULL, 'Admin', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `pipeline_depo`
--

CREATE TABLE `pipeline_depo` (
  `id` int(11) NOT NULL,
  `custname` varchar(150) DEFAULT NULL,
  `custaddress` varchar(200) DEFAULT NULL,
  `mobileno` varchar(22) DEFAULT NULL,
  `telephoneno` varchar(20) DEFAULT NULL,
  `amount` decimal(18,2) DEFAULT NULL,
  `referenceby` varchar(50) DEFAULT NULL,
  `branchcode` char(3) DEFAULT NULL,
  `branchname` varchar(100) DEFAULT NULL,
  `productpitched` varchar(50) DEFAULT NULL,
  `typecode` char(2) DEFAULT NULL,
  `NTBETB` char(3) DEFAULT NULL,
  `expecteddate` datetime DEFAULT NULL,
  `ppdate` datetime DEFAULT NULL,
  `likelyhood` varchar(10) DEFAULT NULL,
  `status` varchar(7) DEFAULT NULL,
  `decisionmaker` varchar(100) DEFAULT NULL,
  `currentbankingwith` varchar(100) DEFAULT NULL,
  `designation` varchar(50) DEFAULT NULL,
  `segment` varchar(30) DEFAULT NULL,
  `incomesegment` varchar(30) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `enteredby` varchar(20) DEFAULT NULL,
  `entereddate` datetime DEFAULT NULL,
  `approvedby` varchar(20) DEFAULT NULL,
  `approveddate` datetime DEFAULT NULL,
  `rejectedby` varchar(20) DEFAULT NULL,
  `rejecteddate` datetime DEFAULT NULL,
  `rejectedreason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pipeline_depo`
--

INSERT INTO `pipeline_depo` (`id`, `custname`, `custaddress`, `mobileno`, `telephoneno`, `amount`, `referenceby`, `branchcode`, `branchname`, `productpitched`, `typecode`, `NTBETB`, `expecteddate`, `ppdate`, `likelyhood`, `status`, `decisionmaker`, `currentbankingwith`, `designation`, `segment`, `incomesegment`, `remarks`, `enteredby`, `entereddate`, `approvedby`, `approveddate`, `rejectedby`, `rejecteddate`, `rejectedreason`) VALUES
(1, 'ramkumar sharma', 'Bharatpur-10, Bypass Road', '9845085170', '', 500000.00, NULL, '003', '999', '10', 'SP', 'NTB', '2025-11-07 00:00:00', '2025-10-30 00:00:00', 'High', NULL, NULL, NULL, NULL, NULL, NULL, 'AFSF', 'tara.baral', '2025-10-30 10:06:42', NULL, NULL, NULL, NULL, NULL),
(4, 'Hari Sharma', 'Bharatpur-10, Bypass Road', '9845085171', '', 200000.00, NULL, '999', 'Head Office', 'CA - PERSONAL', 'SP', '', '2025-10-31 00:00:00', '2025-10-30 00:00:00', 'Low', NULL, NULL, NULL, NULL, NULL, NULL, '', 'tara.baral', '2025-10-30 10:35:47', NULL, NULL, NULL, NULL, NULL),
(5, 'Gopal Sharma', 'Bharatpur-10, Bypass Road', '9845085170', '', 500000.00, NULL, '999', 'Head Office', 'CA - PERSONAL', 'SP', 'ETB', '2025-10-31 00:00:00', '2025-10-30 00:00:00', 'Low', NULL, NULL, NULL, NULL, NULL, NULL, '', 'tara.baral', '2025-10-30 11:23:18', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pipeline_loan`
--

CREATE TABLE `pipeline_loan` (
  `id` int(11) NOT NULL,
  `custname` varchar(150) DEFAULT NULL,
  `custaddress` varchar(200) DEFAULT NULL,
  `mobileno` varchar(22) DEFAULT NULL,
  `telephoneno` varchar(20) DEFAULT NULL,
  `amount` decimal(18,2) DEFAULT NULL,
  `referenceby` varchar(50) DEFAULT NULL,
  `branchcode` char(3) DEFAULT NULL,
  `branchname` varchar(100) DEFAULT NULL,
  `productpitched` varchar(50) DEFAULT NULL,
  `typecode` char(2) DEFAULT NULL,
  `NTBETB` char(3) DEFAULT NULL,
  `expecteddate` datetime DEFAULT NULL,
  `ppdate` datetime DEFAULT NULL,
  `likelyhood` varchar(10) DEFAULT NULL,
  `status` varchar(7) DEFAULT NULL,
  `decisionmaker` varchar(100) DEFAULT NULL,
  `currentbankingwith` varchar(100) DEFAULT NULL,
  `designation` varchar(50) DEFAULT NULL,
  `segment` varchar(30) DEFAULT NULL,
  `incomesegment` varchar(30) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `enteredby` varchar(20) DEFAULT NULL,
  `entereddate` datetime DEFAULT NULL,
  `approvedby` varchar(20) DEFAULT NULL,
  `approveddate` datetime DEFAULT NULL,
  `rejectedby` varchar(20) DEFAULT NULL,
  `rejecteddate` datetime DEFAULT NULL,
  `rejectedreason` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `productcode` char(2) NOT NULL,
  `productname` varchar(25) NOT NULL,
  `deptcode` char(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `productcode`, `productname`, `deptcode`) VALUES
(1, '01', 'CA - PERSONAL', 'SD'),
(2, '02', 'CA - INSTITUTIONAL', 'SD'),
(3, '03', 'CA - BFI', 'SD'),
(4, '04', 'CA - COOPRATIVE', 'SD'),
(5, '07', 'OTHER MARGINS', 'MD'),
(7, '0R', 'BFI CALL AC', 'SD'),
(8, '0S', 'CO OPERATIVE CALL AC', 'SD'),
(9, '0T', 'CORPORATE CALL AC', 'SD'),
(10, '0U', 'CALL AC OTHERS', 'SD'),
(11, '10', 'NORMAL SAVING ACCOUNT', 'SD'),
(12, '11', 'SPECIAL SAVING ACCOUNT', 'SD'),
(13, '12', 'BALBACHAT SAVING ACCOUNT', 'SD'),
(14, '13', 'GRIHINI SAVING ACCOUNT', 'SD'),
(15, '14', 'JESTHA CITIZENS SAVING AC', 'SD'),
(16, '15', 'SHAREHOLDER SAVING ACCOUN', 'SD'),
(17, '16', 'REMITTANCE SAVING ACCOUNT', 'SD'),
(18, '17', 'PROVIDEND FUND SAVING ACC', 'SD'),
(19, '18', 'STUDENT SAVING ACCOUNT', 'SD'),
(20, '19', 'SALARY SAVING ACCOUNT', 'SD'),
(21, '1A', 'STAFF SAVING ACCOUNT', 'SD'),
(22, '1B', 'NARAYANI SUNAULO SAVING A', 'SD'),
(23, '21', 'FD-3 MONTHS', 'FD'),
(24, '22', 'FD-6 MONTHS', 'FD'),
(25, '23', 'FD-9 MONTHS', 'FD'),
(26, '24', 'FD-1 YEAR', 'FD'),
(27, '25', 'FD-2 YEARS', 'FD'),
(28, '26', 'FD-3 YEARS', 'FD'),
(29, '27', 'FD-4 YEARS', 'FD'),
(30, '28', 'FD-5 YEARS', 'FD'),
(31, '29', 'FD > 5 YEARS', 'FD'),
(32, '2N', 'REMITTANCE FD UPTO 1 YEAR', 'FD'),
(33, '2O', 'REMITTANCE FD ABOVE 1 YEA', 'FD'),
(34, '30', 'PERSONNEL LOAN-OD', 'LP'),
(35, '31', 'HOME LOAN', 'LN'),
(36, '32', 'REAL ESTATE LOAN', 'LN'),
(37, '33', 'AGRICULTURAL LOAN', 'LN'),
(38, '34', 'SME LOAN', 'LN'),
(39, '35', 'EASY TERM LOAN', 'LN'),
(40, '36', 'COMMERCIAL LOAN', 'LN'),
(41, '37', 'HIRE PURCHASE - PRIVATE', 'LN'),
(42, '38', 'HIRE PURCHASE - BUSINESS', 'LN'),
(43, '39', 'EDUCATIONAL LOAN', 'LN'),
(44, '3A', 'DEPRIVED SECTOR LOAN', 'LN'),
(45, '3B', 'LOAN AGAINST FDR', 'LN'),
(46, '3C', 'FOREIGN EMPLOYE LOAN', 'LN'),
(47, '3D', 'MARGIN LENDING LOAN', 'LN'),
(48, '3E', 'SUBSIDY LOAN', 'LN'),
(49, '3F', 'SERVICE LOAN', 'LN'),
(50, '3G', 'PROFESSIONAL LOAN', 'LN'),
(51, '3H', 'GOLD AND SILVER LOAN', 'LN'),
(52, '3I', 'TOURISM LOAN', 'LN'),
(53, '3J', 'SOCIAL LOAN', 'LN'),
(54, '3K', 'OTHER LOAN', 'LN'),
(55, '3L', 'SME LOAN - OTHER', 'LN'),
(56, '3M', 'PERSONAL LOAN-TERM', 'LN'),
(57, '3U', 'STAFF LOAN - OTHERS', 'LN'),
(58, '40', 'OVERDRAFT LOAN - PERSONAL', 'LN'),
(59, '41', 'OVERDRAFT LOAN - BUSINESS', 'LN'),
(60, '42', 'OVERDRAFT LOAN-MARGIN LEN', 'LN'),
(61, '43', 'PROFESSIONAL LOAN-TL', 'LN'),
(62, '44', 'DEPRIVED SECTOR LOAN', 'LN'),
(63, '45', 'HOME LOAN-TL', 'LN'),
(64, '46', 'AUTO LOAN-TL', 'LN'),
(65, '47', 'SHARE LOAN-TL', 'LN'),
(66, '48', 'EDUCATION LOAN-TL', 'LN'),
(67, '49', 'SUBSIDIZED LOAN', 'LN'),
(68, '4A', 'LOAN AGAINST FDR-TL', 'LN'),
(69, '4B', 'SME LOAN TL', 'LN'),
(70, '4C', 'SME LOAN OD', 'LN');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `uid` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mobileno` varchar(15) DEFAULT NULL,
  `employeeid` varchar(4) NOT NULL,
  `designation` varchar(50) NOT NULL,
  `branchcode` char(3) NOT NULL,
  `departmentcode` char(3) NOT NULL,
  `groupcode` varchar(5) NOT NULL,
  `role` enum('Admin','Manager','Employee') DEFAULT 'Employee',
  `canviewotherbranch` char(1) DEFAULT 'N',
  `loginip` varchar(45) DEFAULT NULL,
  `lastlogin` timestamp NULL DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT 1,
  `createdby` varchar(20) NOT NULL,
  `createdat` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`uid`, `fullname`, `email`, `username`, `password`, `mobileno`, `employeeid`, `designation`, `branchcode`, `departmentcode`, `groupcode`, `role`, `canviewotherbranch`, `loginip`, `lastlogin`, `isactive`, `createdby`, `createdat`, `updatedat`) VALUES
(1, 'Tara Nath Baral', 'tara.baral@ndbl.com.np', 'tara.baral', '$2y$10$Ed93KBBdgt6RzmlWq3Vhe.VmQOfCxuN31UNp4yaIfyJevbEd18JKe', '9855060277', '080', 'Manager', '999', 'ITD', 'AD', 'Admin', 'Y', '::1', '2025-10-31 10:35:13', 1, 'tara.baral', '2025-10-29 08:17:52', '2025-10-31 10:35:13'),
(3, 'BO Bharatpur', 'bharatpur@ndbl.com.np', 'bharatpur', '$2y$10$E856FvgGhBrKhkcI4mdRc.KbIt/1YxhsWgLMGl.WSc4rEUk1auJIi', '9845085171', '080', 'Manager', '003', 'OPD', 'OP', 'Employee', 'N', '::1', '2025-10-30 09:16:34', 1, 'tara.baral', '2025-10-30 09:16:19', '2025-10-30 09:16:34');

-- --------------------------------------------------------

--
-- Table structure for table `usergroup`
--

CREATE TABLE `usergroup` (
  `groupcode` varchar(5) NOT NULL,
  `groupname` varchar(100) NOT NULL,
  `grouptype` int(11) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT 1,
  `createdat` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `usergroup`
--

INSERT INTO `usergroup` (`groupcode`, `groupname`, `grouptype`, `description`, `isactive`, `createdat`, `updatedat`) VALUES
('AD', 'Administrator', NULL, NULL, 1, '2025-10-29 08:16:44', '2025-10-29 08:16:44'),
('BM', 'Branch Manager', NULL, NULL, 1, '2025-10-29 08:08:30', '2025-10-29 08:08:30'),
('OP', 'Operation Officer', NULL, NULL, 1, '2025-10-29 08:08:30', '2025-10-29 08:12:49'),
('RM', 'Relationship Officer', NULL, NULL, 1, '2025-10-29 08:08:30', '2025-10-29 08:12:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`branchcode`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`departmentcode`);

--
-- Indexes for table `menu_master`
--
ALTER TABLE `menu_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pipeline_depo`
--
ALTER TABLE `pipeline_depo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pipeline_loan`
--
ALTER TABLE `pipeline_loan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`uid`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `fk_user_branch` (`branchcode`),
  ADD KEY `fk_user_department` (`departmentcode`),
  ADD KEY `fk_user_group` (`groupcode`);

--
-- Indexes for table `usergroup`
--
ALTER TABLE `usergroup`
  ADD PRIMARY KEY (`groupcode`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `menu_master`
--
ALTER TABLE `menu_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pipeline_depo`
--
ALTER TABLE `pipeline_depo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pipeline_loan`
--
ALTER TABLE `pipeline_loan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `uid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_branch` FOREIGN KEY (`branchcode`) REFERENCES `branch` (`branchcode`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_department` FOREIGN KEY (`departmentcode`) REFERENCES `department` (`departmentcode`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_group` FOREIGN KEY (`groupcode`) REFERENCES `usergroup` (`groupcode`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
