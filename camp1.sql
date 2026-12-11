-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 30, 2026 at 08:13 PM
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
-- Database: `camp1`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `activity_id` int(11) NOT NULL,
  `activity_name` varchar(50) NOT NULL,
  `activity` varchar(100) NOT NULL,
  `status` enum('New','Active','Inactive','Regular','Special') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`activity_id`, `activity_name`, `activity`, `status`) VALUES
(1, 'Beach Naps or Relaxing in Water', 'If you have a beach available to you, consider taking a nap on the sand. No beach? Resting on an inf', 'Active'),
(2, 'Nature Walks and Pattern Spotting', 'An easygoing stroll through nature can do wonders for your mental state. You might try doing some pa', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `auth_assignment`
--

CREATE TABLE `auth_assignment` (
  `item_name` varchar(70) NOT NULL,
  `user_id` varchar(70) NOT NULL,
  `created_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `auth_assignment`
--

INSERT INTO `auth_assignment` (`item_name`, `user_id`, `created_at`) VALUES
('admin', '15', 1784735278);

-- --------------------------------------------------------

--
-- Table structure for table `auth_item`
--

CREATE TABLE `auth_item` (
  `name` varchar(70) NOT NULL,
  `type` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `rule_name` varchar(70) DEFAULT NULL,
  `data` text DEFAULT NULL,
  `created_at` int(11) DEFAULT NULL,
  `updated_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `auth_item`
--

INSERT INTO `auth_item` (`name`, `type`, `description`, `rule_name`, `data`, `created_at`, `updated_at`) VALUES
('activities_add', 1, 'activities_add', NULL, NULL, NULL, NULL),
('activities_delete', 5, 'activities_delete', NULL, NULL, NULL, NULL),
('activities_select_all', 3, 'activities_select_all', NULL, NULL, NULL, NULL),
('activities_select_one', 2, 'activities_select_one', NULL, NULL, NULL, NULL),
('activities_update', 4, 'activities_update', NULL, NULL, NULL, NULL),
('admin', 10, 'Can do All', NULL, NULL, NULL, NULL),
('assistant_manager', 40, 'Can do Assistant Manager Role', NULL, NULL, NULL, NULL),
('booking_add', 1, 'booking_add', NULL, NULL, NULL, NULL),
('booking_delete', 5, 'booking_delete', NULL, NULL, NULL, NULL),
('booking_select_all', 3, 'booking_select_all', NULL, NULL, NULL, NULL),
('booking_select_one', 2, 'booking_select_one', NULL, NULL, NULL, NULL),
('booking_update', 4, 'booking_update', NULL, NULL, NULL, NULL),
('camping_activities_add', 1, 'camping_activities_add', NULL, NULL, NULL, NULL),
('camping_activities_delete', 5, 'camping_activities_delete', NULL, NULL, NULL, NULL),
('camping_activities_select_all', 3, 'camping_activities_select_all', NULL, NULL, NULL, NULL),
('camping_activities_select_one', 2, 'camping_activities_select_one', NULL, NULL, NULL, NULL),
('camping_activities_update', 4, 'camping_activities_update', NULL, NULL, NULL, NULL),
('camp_sites_add', 1, 'camp_sites_add', NULL, NULL, NULL, NULL),
('camp_sites_delete', 5, 'camp_sites_delete', NULL, NULL, NULL, NULL),
('camp_sites_select_all', 3, 'camp_sites_select_all', NULL, NULL, NULL, NULL),
('camp_sites_select_one', 2, 'camp_sites_select_one', NULL, NULL, NULL, NULL),
('camp_sites_update', 4, 'camp_sites_update', NULL, NULL, NULL, NULL),
('camp_site_images_add', 1, 'camp_site_images_add', NULL, NULL, NULL, NULL),
('camp_site_images_delete', 5, 'camp_site_images_delete', NULL, NULL, NULL, NULL),
('camp_site_images_select_all', 3, 'camp_site_images_select_all', NULL, NULL, NULL, NULL),
('camp_site_images_select_one', 2, 'camp_site_images_select_one', NULL, NULL, NULL, NULL),
('camp_site_images_update', 4, 'camp_site_images_update', NULL, NULL, NULL, NULL),
('clerk', 50, 'Can do Clerk role', NULL, NULL, NULL, NULL),
('customer', 60, 'Can do customer role', NULL, NULL, NULL, NULL),
('manager', 20, 'Can do Manager Role', NULL, NULL, NULL, NULL),
('pkg_types_add', 1, 'pkg_types_add', NULL, NULL, NULL, NULL),
('pkg_types_delete', 5, 'pkg_types_delete', NULL, NULL, NULL, NULL),
('pkg_types_select_all', 3, 'pkg_types_select_all', NULL, NULL, NULL, NULL),
('pkg_types_select_one', 2, 'pkg_types_select_one', NULL, NULL, NULL, NULL),
('pkg_types_update', 4, 'pkg_types_update', NULL, NULL, NULL, NULL),
('supervisor', 30, 'Can do Supervisor role', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `auth_item_child`
--

CREATE TABLE `auth_item_child` (
  `parent` varchar(70) NOT NULL,
  `child` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `auth_item_child`
--

INSERT INTO `auth_item_child` (`parent`, `child`) VALUES
('admin', 'activities_add'),
('admin', 'activities_delete'),
('admin', 'activities_select_all'),
('admin', 'activities_select_one'),
('admin', 'activities_update'),
('admin', 'booking_add'),
('admin', 'booking_delete'),
('admin', 'booking_select_all'),
('admin', 'booking_select_one'),
('admin', 'booking_update'),
('admin', 'camping_activities_add'),
('admin', 'camping_activities_delete'),
('admin', 'camping_activities_select_all'),
('admin', 'camping_activities_select_one'),
('admin', 'camping_activities_update'),
('admin', 'camp_sites_add'),
('admin', 'camp_sites_delete'),
('admin', 'camp_sites_select_all'),
('admin', 'camp_sites_select_one'),
('admin', 'camp_sites_update'),
('admin', 'camp_site_images_add'),
('admin', 'camp_site_images_delete'),
('admin', 'camp_site_images_select_all'),
('admin', 'camp_site_images_select_one'),
('admin', 'camp_site_images_update'),
('admin', 'pkg_types_add'),
('admin', 'pkg_types_delete'),
('admin', 'pkg_types_select_all'),
('admin', 'pkg_types_select_one'),
('admin', 'pkg_types_update'),
('assistant_manager', 'booking_add'),
('assistant_manager', 'booking_delete'),
('assistant_manager', 'booking_select_all'),
('assistant_manager', 'booking_select_one'),
('assistant_manager', 'booking_update'),
('assistant_manager', 'camping_activities_add'),
('assistant_manager', 'camping_activities_delete'),
('assistant_manager', 'camping_activities_select_all'),
('assistant_manager', 'camping_activities_select_one'),
('assistant_manager', 'camping_activities_update'),
('assistant_manager', 'camp_site_images_add'),
('assistant_manager', 'camp_site_images_delete'),
('assistant_manager', 'camp_site_images_select_all'),
('assistant_manager', 'camp_site_images_select_one'),
('assistant_manager', 'camp_site_images_update'),
('assistant_manager', 'pkg_types_add'),
('assistant_manager', 'pkg_types_delete'),
('assistant_manager', 'pkg_types_select_all'),
('assistant_manager', 'pkg_types_select_one'),
('assistant_manager', 'pkg_types_update'),
('clerk', 'booking_add'),
('clerk', 'booking_delete'),
('clerk', 'booking_select_all'),
('clerk', 'booking_select_one'),
('clerk', 'booking_update'),
('clerk', 'camping_activities_add'),
('clerk', 'camping_activities_delete'),
('clerk', 'camping_activities_select_all'),
('clerk', 'camping_activities_select_one'),
('clerk', 'camping_activities_update'),
('clerk', 'camp_site_images_add'),
('clerk', 'camp_site_images_delete'),
('clerk', 'camp_site_images_select_all'),
('clerk', 'camp_site_images_select_one'),
('clerk', 'camp_site_images_update'),
('customer', 'booking_add'),
('customer', 'booking_delete'),
('customer', 'booking_select_one'),
('customer', 'booking_update'),
('manager', 'activities_add'),
('manager', 'activities_delete'),
('manager', 'activities_select_all'),
('manager', 'activities_select_one'),
('manager', 'activities_update'),
('manager', 'booking_add'),
('manager', 'booking_delete'),
('manager', 'booking_select_all'),
('manager', 'booking_select_one'),
('manager', 'booking_update'),
('manager', 'camping_activities_add'),
('manager', 'camping_activities_delete'),
('manager', 'camping_activities_select_all'),
('manager', 'camping_activities_select_one'),
('manager', 'camping_activities_update'),
('manager', 'camp_sites_add'),
('manager', 'camp_sites_delete'),
('manager', 'camp_sites_select_all'),
('manager', 'camp_sites_select_one'),
('manager', 'camp_sites_update'),
('manager', 'camp_site_images_add'),
('manager', 'camp_site_images_delete'),
('manager', 'camp_site_images_select_all'),
('manager', 'camp_site_images_select_one'),
('manager', 'camp_site_images_update'),
('manager', 'pkg_types_add'),
('manager', 'pkg_types_delete'),
('manager', 'pkg_types_select_all'),
('manager', 'pkg_types_select_one'),
('manager', 'pkg_types_update');

-- --------------------------------------------------------

--
-- Table structure for table `auth_rule`
--

CREATE TABLE `auth_rule` (
  `name` varchar(70) NOT NULL,
  `data` text DEFAULT NULL,
  `created_at` int(11) DEFAULT NULL,
  `updated_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `bookingid` int(11) NOT NULL,
  `custid` int(11) NOT NULL,
  `cmp_site_id` int(11) NOT NULL,
  `pkg_id` int(11) NOT NULL,
  `checkin` date NOT NULL,
  `checkout` date NOT NULL,
  `no_of_adults` int(11) NOT NULL,
  `no_of_children` int(11) NOT NULL,
  `comment` text NOT NULL,
  `status` enum('New','Active','Inactive','Canceled','Special','Confirmed','Rescheduled') NOT NULL DEFAULT 'New',
  `payment_status` enum('Pending','Advance Paid','Fully Paid','Canceled') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `paid_cash` decimal(10,2) NOT NULL DEFAULT 0.00,
  `advance_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `balance_due` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`bookingid`, `custid`, `cmp_site_id`, `pkg_id`, `checkin`, `checkout`, `no_of_adults`, `no_of_children`, `comment`, `status`, `payment_status`, `created_at`, `total_cost`, `paid_cash`, `advance_paid`, `balance_due`) VALUES
(61, 17, 2, 1, '2026-08-01', '2026-08-02', 4, 2, 'wd', 'Confirmed', 'Pending', '2026-07-25 12:21:30', 11000.00, 7700.00, 0.00, 0.00),
(63, 17, 3, 3, '2026-08-06', '2026-08-07', 2, 2, '22', 'Confirmed', '', '2026-07-25 13:08:00', 19000.00, 13300.00, 0.00, 0.00),
(67, 17, 7, 1, '2026-07-27', '2026-07-29', 1, 2, 'ss', 'Confirmed', '', '2026-07-25 17:56:45', 14000.00, 14000.00, 0.00, 0.00),
(69, 17, 5, 1, '2026-08-06', '2026-08-08', 2, 2, '11', 'Confirmed', '', '2026-07-25 20:26:24', 21000.00, 21000.00, 0.00, 0.00),
(70, 18, 3, 2, '2026-07-28', '2026-07-29', 1, 0, 'needs', 'Confirmed', '', '2026-07-26 04:34:00', 6000.00, 6000.00, 0.00, 0.00),
(71, 17, 5, 1, '2026-08-20', '2026-08-21', 2, 2, '', 'Confirmed', '', '2026-07-26 08:32:19', 10500.00, 6300.00, 0.00, 0.00),
(72, 19, 1, 1, '2026-07-29', '2026-07-30', 3, 3, 'ded', 'Confirmed', '', '2026-07-28 08:46:25', 16750.00, 16750.00, 0.00, 0.00),
(73, 19, 2, 1, '2026-08-14', '2026-08-15', 1, 1, 'ss', 'Confirmed', '', '2026-07-28 13:45:59', 6250.00, 3750.00, 0.00, 0.00),
(74, 19, 2, 1, '2026-08-02', '2026-08-03', 2, 2, 'hi', 'New', '', '2026-07-30 16:54:37', 11500.00, 6900.00, 0.00, 0.00),
(75, 19, 1, 1, '2026-08-04', '2026-08-05', 1, 1, '11', 'New', '', '2026-07-30 17:15:31', 6250.00, 3750.00, 0.00, 0.00),
(76, 19, 2, 1, '2026-08-26', '2026-08-27', 2, 2, '22', 'Confirmed', '', '2026-07-30 17:47:56', 0.00, 0.00, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `camping_activities`
--

CREATE TABLE `camping_activities` (
  `camp_acti_no` int(11) NOT NULL,
  `camp_site_no` int(11) NOT NULL,
  `actviti_no` int(11) NOT NULL,
  `status` enum('New','Active','Inactive','Regular') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `camping_activities`
--

INSERT INTO `camping_activities` (`camp_acti_no`, `camp_site_no`, `actviti_no`, `status`) VALUES
(1, 5, 1, 'Active'),
(2, 5, 2, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `camp_sites`
--

CREATE TABLE `camp_sites` (
  `cmp_site_no` int(11) NOT NULL,
  `cmp_site_name` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  `details` varchar(100) NOT NULL,
  `status` enum('Active','Inactive','Maintenace','Booked') NOT NULL,
  `picture` text NOT NULL,
  `price_per_day` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `camp_sites`
--

INSERT INTO `camp_sites` (`cmp_site_no`, `cmp_site_name`, `location`, `details`, `status`, `picture`, `price_per_day`) VALUES
(1, 'Upper Mount Camp', 'Udakumbura ,Meemure', 'Panoramic views of the village.', 'Active', 'uploads/camp_site_main_picture/1.jpg', 1000),
(2, 'Deya Kerrella', 'Knuckeles Mount-(Waterfall Road)', 'Located in the Jungle. Suitable for Relaxation.', 'Active', 'uploads/camp_site_main_picture/2.jpg', 1000),
(3, 'Black Forest-(Kalu Kele)', 'Ganga Bokka Area', 'Hidden site of the planet. See the untouched places by the humans.', 'Active', 'uploads/camp_site_main_picture/3.jpeg', 1000),
(4, 'Thunhisgala', 'Meemure mountant Range', 'Hike lovers welcome!!', 'Active', 'uploads/camp_site_main_picture/4.jpg', 0),
(5, 'Labulessa  ', 'infront of Lakegala', 'upper camping site in the knuckles.', 'Active', 'uploads/camp_site_main_picture/5.jpg', 0),
(6, 'Wannimana camp', 'upper mount -Meemure', 'fully covered from the mountaint', 'Booked', 'uploads/camp_site_main_picture/6.jpg', 0),
(7, 'Heen ganga', 'Meemure', 'near the river', 'Active', 'uploads/camp_site_main_picture/7.jpg', 0),
(8, 'Bali Amuna Kadulla', 'near the paddy fields', 'Natural Bath Basin', 'Active', 'uploads/camp_site_main_picture/8.jpg', 0),
(9, 'Hello Meemure Camping ', 'Meemure', 'Situated in Meemure, Hello Meemure Camping feature', 'Active', 'uploads/camp_site_main_picture/9.jpg', 0),
(10, 'oya Meda landa', 'Meemure  ', 'its very calm place.', 'Active', 'uploads/camp_site_main_picture/10.jpg', 0),
(11, 'Sooriya Arana', 'Meemure lower ', 'sliding ,Water basin', 'Active', 'uploads/camp_site_main_picture/11.jpg', 0),
(12, 'Meemure Lodge', 'Meemure', ' Set in Meemure in the Kandy District region, Meemure Forest Camp offers accommodation with free pri', 'Active', 'uploads/camp_site_main_picture/12.jpg', 4500),
(13, 'Meemure Forest Camp ', 'Meemure Forest ', 'Situated in Meemure in the Kandy District region, Meemure Forest Camp features accommodation with fr', 'Active', 'uploads/camp_site_main_picture/13.jpg', 0),
(15, 'Diya Pihilla', 'meemure', 'water fall side', 'Active', 'uploads/camp_site_main_picture/15.jpg', 0);

-- --------------------------------------------------------

--
-- Table structure for table `camp_site_images`
--

CREATE TABLE `camp_site_images` (
  `cmp_site_img_no` int(11) NOT NULL,
  `cmp_site_id` int(11) NOT NULL,
  `picture_url` varchar(255) NOT NULL,
  `descrip` text NOT NULL,
  `img_status` enum('New','Active','Inactive','Regular') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `camp_site_images`
--

INSERT INTO `camp_site_images` (`cmp_site_img_no`, `cmp_site_id`, `picture_url`, `descrip`, `img_status`) VALUES
(1, 5, 'uploads/camp_site_images/1.jpeg', 'Relaxing in Water', 'Active'),
(2, 5, 'uploads/camp_site_images/2.jpg', 'camp fire', 'Active'),
(3, 8, 'uploads/camp_site_images/3.jpg', 'aaaaaaaaaaaaaaa', 'Active'),
(4, 3, 'uploads/camp_site_images/4.jpg', 'Bicking', 'Active'),
(5, 3, 'uploads/camp_site_images/5.jpg', 'Bicking', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `created_at` int(11) DEFAULT NULL,
  `updated_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `cus_no` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `cus_fname` varchar(50) NOT NULL,
  `cus_lname` varchar(50) NOT NULL,
  `cus_address` varchar(100) NOT NULL,
  `cus_gen` enum('Male','Female') NOT NULL,
  `cus_tpno` varchar(15) NOT NULL,
  `cus_email` varchar(100) NOT NULL,
  `cus_reg_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `cus_status` enum('New','Active','Inactive','Regular') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`cus_no`, `user_id`, `cus_fname`, `cus_lname`, `cus_address`, `cus_gen`, `cus_tpno`, `cus_email`, `cus_reg_date`, `cus_status`) VALUES
(13, NULL, 'j', 'seena', '', 'Male', '0717313330', 'sina1@gmail.com', '2026-07-22 14:35:59', 'New'),
(14, NULL, 's', 'jaya', '', 'Male', '0717313330', 'sj@gmail.com', '2026-07-22 14:52:13', 'New'),
(15, NULL, 'hemantha', 'wijekoon', '', 'Male', '0717313334', 'meemurey@gmail.com', '2026-07-22 15:33:05', 'New'),
(16, NULL, 'hemantha', 'wijekoon', '', 'Male', '0717313334', 'meemure@gmail.com', '2026-07-22 15:54:45', 'New'),
(17, NULL, 'brain', 'lara', '', 'Male', '0717313334', 'lara@gmail.com', '2026-07-22 16:35:04', 'New'),
(18, NULL, 'pabaaa', 'sara', '', 'Male', '0716525651', 'kota@gmail.com', '2026-07-24 14:42:04', 'New'),
(19, NULL, 'kamal ', 'sha', '', 'Male', '0717433434', 'kamal@gmail.com', '2026-07-28 06:39:02', 'New');

-- --------------------------------------------------------

--
-- Table structure for table `migration`
--

CREATE TABLE `migration` (
  `version` varchar(180) NOT NULL,
  `apply_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `migration`
--

INSERT INTO `migration` (`version`, `apply_time`) VALUES
('m000000_000000_base', 1579884881),
('m130524_201442_init', 1579884887);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_status` varchar(50) NOT NULL DEFAULT 'Paid',
  `payment_method` varchar(50) NOT NULL,
  `payment_type` enum('Advance','Balance','Full') NOT NULL DEFAULT 'Advance'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `booking_id`, `amount_paid`, `payment_date`, `payment_status`, `payment_method`, `payment_type`) VALUES
(13, 67, 0.00, '2026-07-25', 'Paid', '', 'Advance'),
(14, 67, 0.00, '2026-07-25', 'Paid', '', 'Advance'),
(15, 67, 0.00, '2026-07-25', 'Paid', '', 'Advance'),
(16, 67, 0.00, '2026-07-25', 'Paid', '', 'Advance');

-- --------------------------------------------------------

--
-- Table structure for table `pkg_types`
--

CREATE TABLE `pkg_types` (
  `pkg_no` int(11) NOT NULL,
  `pkg_name` varchar(100) NOT NULL,
  `pkg_cost` decimal(10,0) NOT NULL,
  `pkg_type` varchar(50) NOT NULL,
  `pkg_status` enum('Active','Inactive','New','Other') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `pkg_types`
--

INSERT INTO `pkg_types` (`pkg_no`, `pkg_name`, `pkg_cost`, `pkg_type`, `pkg_status`) VALUES
(1, 'Economy Adventure-(3500LKR)', 3500, 'adventure', 'Active'),
(2, 'luxury Camping-(5000LKR)', 5000, 'hike', 'Active'),
(3, 'Family Entertainment-(6000LKR)', 6000, 'full features ', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `auth_key` varchar(32) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `password_reset_token` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'customer',
  `status` smallint(6) NOT NULL DEFAULT 10,
  `created_at` int(11) NOT NULL,
  `updated_at` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `auth_key`, `password_hash`, `password_reset_token`, `email`, `role`, `status`, `created_at`, `updated_at`) VALUES
(5, 'hemantha123', 'tRbLWOMm6tCepCL_Eu6riSyDp_1TIn3M', '$2y$13$ETKkQTec.oRWbiKYdVlJnORNZ70SYibbltOyntiVQMaTBdQCi2AVm', NULL, 'hemantha123@gmail.com', 'customer', 10, 1585382505, 1585382505),
(6, 'hemantha1', 'oDR9a-lSSEFlyyKpj58DoOFA91BqvbQo', '$2y$13$zUQ6eoMAr4J8tpqyjt.2ye3ear/2MeTXPoo0ON.0Gs7blA5Ri00N2', NULL, 'hemantha1@gmail.com', 'customer', 10, 1585382585, 1585382585),
(7, 'hemantha12', '6uZv9ujhbmi2fx9zFAcw6y5peZ-EIK-m', '$2y$13$2jQ3WyM0pnVmDNeBycPc2uYOnlzDMhOnY1rjAIuVtbBTtpH5zvOCS', NULL, 'hemantha12@gmail.com', 'customer', 10, 1585382660, 1585382660),
(8, 'hemantha1234', '5I8ZOlxsnuqb0B9pVKutY4yiuQbU1Bhr', '$2y$13$OJcr3kAWUnu8SZ.EIWW.VedrJs3x.74ymLtnvxPkDZ72yjEa1cXm.', NULL, 'hemantha1234@gmail.com', 'customer', 10, 1585382817, 1585382817),
(9, 'isuru', '2R9DPmF_8CrWOjFFCZoexDEAmshlqUDA', '$2y$13$6JBdkTqLgm2tNBaveUC22uNSjqnEZtYeF97wr.dW03sJOnsIC48e.', NULL, 'isuru@98.com', 'customer', 10, 1780290510, 1780290510),
(10, 'roger', 'aW2ESuQ6thz-h71bsdKE1RnLdXAA18m1', '$2y$13$LbDiZ/zOY96/0XavLZHLf.gRWBnbJi4qQp0jx4.t7VJPgD71N//Lq', NULL, 'roger1@gmail.com', 'customer', 10, 1780911070, 1780911070),
(16, 'admin', '5mt7TZv2RR2u7264hpKH87w1SRDxnVCy', '$2y$13$EQzRYqCeKKxjslNGMARsiOFPlS9HEOK7xE5dn9N4A8BUDO283cDLy', NULL, 'meemure@gmail.com', 'admin', 10, 1784735685, 1784735685),
(17, 'lara', 'owyj4F7F8b0fVMh6vQo5N-r-kEGsll-6', '$2y$13$/GX6DXg6Dyul9ePmvP8exe0/JqaeleZ7jRGrWviAvijd7sJ/yS24K', NULL, 'lara@gmail.com', 'customer', 10, 1784738104, 1784738104),
(18, 'kota', 'GULBL9KjuxHmyj_jt62EkRYj0gbfJltQ', '$2y$13$OKjpvWiuKIY2oszhogEVbOTlceD9m1AzJo1H8C0TUkqjd9Lb1MlDa', NULL, 'kota@gmail.com', 'customer', 10, 1784904124, 1784904124),
(19, 'kamal', 'M7_SXWq6dU7vI-ZgcLsvRUBI7oenZoqw', '$2y$13$m7DsiazQj8rkJko62uDCUOsTOGqrHwsrp/6yQo29gTDIIx0Yuc6XG', NULL, 'kamal@gmail.com', 'customer', 10, 1785220742, 1785220742);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`activity_id`);

--
-- Indexes for table `auth_assignment`
--
ALTER TABLE `auth_assignment`
  ADD PRIMARY KEY (`item_name`,`user_id`);

--
-- Indexes for table `auth_item`
--
ALTER TABLE `auth_item`
  ADD PRIMARY KEY (`name`),
  ADD KEY `rule_name` (`rule_name`),
  ADD KEY `type` (`type`);

--
-- Indexes for table `auth_item_child`
--
ALTER TABLE `auth_item_child`
  ADD PRIMARY KEY (`parent`,`child`),
  ADD KEY `child` (`child`);

--
-- Indexes for table `auth_rule`
--
ALTER TABLE `auth_rule`
  ADD PRIMARY KEY (`name`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`bookingid`),
  ADD KEY `cmp_site_id` (`cmp_site_id`),
  ADD KEY `booking_ibfk_2` (`custid`),
  ADD KEY `booking_ibfk_3` (`pkg_id`);

--
-- Indexes for table `camping_activities`
--
ALTER TABLE `camping_activities`
  ADD PRIMARY KEY (`camp_acti_no`),
  ADD KEY `actviti_no` (`actviti_no`),
  ADD KEY `camp_site_no` (`camp_site_no`);

--
-- Indexes for table `camp_sites`
--
ALTER TABLE `camp_sites`
  ADD PRIMARY KEY (`cmp_site_no`);

--
-- Indexes for table `camp_site_images`
--
ALTER TABLE `camp_site_images`
  ADD PRIMARY KEY (`cmp_site_img_no`),
  ADD KEY `cmp_site_id` (`cmp_site_id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`cus_no`),
  ADD KEY `fk_customer_user` (`user_id`);

--
-- Indexes for table `migration`
--
ALTER TABLE `migration`
  ADD PRIMARY KEY (`version`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `pkg_types`
--
ALTER TABLE `pkg_types`
  ADD PRIMARY KEY (`pkg_no`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `password_reset_token` (`password_reset_token`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `bookingid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `camping_activities`
--
ALTER TABLE `camping_activities`
  MODIFY `camp_acti_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `camp_sites`
--
ALTER TABLE `camp_sites`
  MODIFY `cmp_site_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `camp_site_images`
--
ALTER TABLE `camp_site_images`
  MODIFY `cmp_site_img_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `cus_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `pkg_types`
--
ALTER TABLE `pkg_types`
  MODIFY `pkg_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_assignment`
--
ALTER TABLE `auth_assignment`
  ADD CONSTRAINT `auth_assignment_ibfk_1` FOREIGN KEY (`item_name`) REFERENCES `auth_item` (`name`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `auth_item`
--
ALTER TABLE `auth_item`
  ADD CONSTRAINT `auth_item_ibfk_1` FOREIGN KEY (`rule_name`) REFERENCES `auth_rule` (`name`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `auth_item_child`
--
ALTER TABLE `auth_item_child`
  ADD CONSTRAINT `auth_item_child_ibfk_1` FOREIGN KEY (`parent`) REFERENCES `auth_item` (`name`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `auth_item_child_ibfk_2` FOREIGN KEY (`child`) REFERENCES `auth_item` (`name`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`cmp_site_id`) REFERENCES `camp_sites` (`cmp_site_no`),
  ADD CONSTRAINT `booking_ibfk_3` FOREIGN KEY (`pkg_id`) REFERENCES `pkg_types` (`pkg_no`);

--
-- Constraints for table `camping_activities`
--
ALTER TABLE `camping_activities`
  ADD CONSTRAINT `camping_activities_ibfk_1` FOREIGN KEY (`actviti_no`) REFERENCES `activities` (`activity_id`),
  ADD CONSTRAINT `camping_activities_ibfk_2` FOREIGN KEY (`camp_site_no`) REFERENCES `camp_sites` (`cmp_site_no`);

--
-- Constraints for table `camp_site_images`
--
ALTER TABLE `camp_site_images`
  ADD CONSTRAINT `camp_site_images_ibfk_1` FOREIGN KEY (`cmp_site_id`) REFERENCES `camp_sites` (`cmp_site_no`);

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `fk_customer_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`bookingid`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
