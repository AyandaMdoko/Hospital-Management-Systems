-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 03:02 PM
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
-- Database: `hospital_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action` varchar(150) NOT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`log_id`, `user_id`, `action`, `entity_type`, `entity_id`, `created_at`) VALUES
(1, 1, 'Created user account', 'User', 2, '2026-11-12 13:45:06'),
(2, 1, 'Created user account', 'User', 3, '2026-11-12 13:47:53'),
(3, 1, 'Registered new staff member', 'Staff', 3, '2026-11-13 06:57:14'),
(4, 1, 'Created user account', 'User', 4, '2026-11-13 07:03:26'),
(5, 1, 'Updated staff information', 'staff', 3, '2026-11-14 11:31:22'),
(6, 1, 'Deactivated staff member', 'staff', 2, '2026-11-14 13:56:35'),
(7, 1, 'Activated staff member', 'staff', 2, '2026-11-14 14:03:33'),
(8, 1, 'Deactivated staff member', 'staff', 2, '2026-11-14 14:09:34'),
(9, 1, 'Activated staff member', 'staff', 2, '2026-11-14 14:09:58'),
(10, 1, 'Deactivated staff member', 'staff', 3, '2026-11-14 14:21:25'),
(11, 1, 'Activated staff member', 'staff', 3, '2026-11-14 14:24:54'),
(12, 1, 'Deactivated staff member', 'staff', 1, '2026-11-14 14:25:27'),
(13, 1, 'Deactivated staff member', 'staff', 3, '2026-11-14 14:29:05'),
(14, 1, 'Activated staff member', 'staff', 1, '2026-11-14 14:30:15'),
(15, 1, 'Activated staff member', 'staff', 3, '2026-11-14 14:30:21'),
(16, 1, 'Deactivated staff member', 'staff', 3, '2026-11-14 14:41:44'),
(17, 1, 'Activated staff member', 'staff', 3, '2026-11-14 14:41:58'),
(18, 1, 'Deactivated staff member', 'staff', 1, '2026-11-14 14:42:11'),
(19, 1, 'Activated staff member', 'staff', 1, '2026-11-14 14:42:18'),
(20, 1, 'Deactivated staff member', 'staff', 1, '2026-11-14 15:05:35'),
(21, 1, 'Activated staff member', 'staff', 1, '2026-11-14 15:05:55'),
(22, 1, 'Updated doctor availability schedule', 'doctor_availability', 1, '2026-11-14 21:27:05'),
(23, 1, 'Updated doctor availability schedule', 'doctor_availability', 2, '2026-11-14 21:29:34'),
(24, 1, 'Created doctor availability schedule', 'doctor_availability', 3, '2026-11-15 16:41:27'),
(25, 1, 'Updated doctor availability schedule', 'doctor_availability', 2, '2026-11-15 16:42:01'),
(26, 1, 'Registered new staff member', 'Staff', 4, '2026-11-15 16:55:51'),
(27, 1, 'Created user account', 'User', 5, '2026-11-15 16:56:37'),
(28, 1, 'Created doctor availability schedule', 'doctor_availability', 4, '2026-11-15 17:05:23'),
(29, 1, 'Created doctor availability schedule', 'doctor_availability', 5, '2026-11-15 17:19:00'),
(30, 1, 'Deactivated staff member', 'staff', 1, '2026-11-16 08:51:15'),
(31, 1, 'Deactivated receptionist account', 'User', 2, '2026-11-16 08:53:30'),
(32, 1, 'Activated receptionist account', 'User', 2, '2026-11-16 08:59:07'),
(33, 1, 'Deactivated receptionist account', 'User', 2, '2026-11-16 08:59:36'),
(34, 1, 'Activated receptionist account', 'User', 2, '2026-11-16 09:01:51'),
(35, 1, 'Reset user account password', 'User', 5, '2026-11-16 09:41:11'),
(36, 1, 'Reset user account password', 'User', 4, '2026-11-16 09:42:21'),
(37, 1, 'Reset user account password', 'User', 4, '2026-11-17 09:45:30'),
(38, 1, 'Reset user account password', 'User', 2, '2026-11-18 10:13:46'),
(39, 1, 'Reset user account password', 'User', 2, '2026-11-18 10:14:51'),
(40, 1, 'Registered new staff member', 'Staff', 5, '2026-11-18 10:47:12'),
(41, 1, 'Created user account', 'User', 6, '2026-11-18 11:24:08'),
(42, 1, 'Deactivated staff member', 'staff', 5, '2026-11-18 11:49:50'),
(43, 1, 'Activated staff member', 'staff', 5, '2026-11-18 11:51:53'),
(44, 1, 'Deactivated staff member', 'staff', 5, '2026-11-18 11:52:55'),
(45, 1, 'Activated staff member', 'staff', 5, '2026-11-18 11:53:54'),
(46, 6, 'Registered new patient', 'Patient', 7, '2026-11-18 14:02:14'),
(47, 6, 'Registered new patient', 'Patient', 8, '2026-11-18 14:09:21'),
(48, 6, 'Registered new patient', 'Patient', 9, '2026-11-18 14:18:33'),
(49, 6, 'Registered new patient', 'Patient', 10, '2026-11-18 15:25:25'),
(50, 6, 'Registered new patient', 'Patient', 11, '2026-11-18 16:02:24'),
(51, 6, 'Updated patient demographic information', 'Patient', 10, '2026-11-18 18:31:50'),
(52, 6, 'Updated patient demographic information', 'Patient', 11, '2026-11-18 18:43:04'),
(53, 6, 'Updated patient demographic information', 'Patient', 7, '2026-11-18 19:34:05'),
(54, 6, 'Updated patient demographic information', 'Patient', 7, '2026-11-18 19:34:32'),
(55, 6, 'Checked in patient for visit', 'Patient Visit', 1, '2026-11-19 08:35:34'),
(56, 1, 'Activated staff member', 'staff', 1, '2026-11-21 14:36:31'),
(57, 1, 'Reset user account password', 'User', 3, '2026-11-21 14:36:43'),
(58, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 1, '2026-11-24 09:30:23'),
(59, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 1, '2026-11-24 09:37:30'),
(60, 6, 'Checked in patient for visit', 'Patient Visit', 2, '2026-11-24 09:44:29'),
(61, 6, 'Checked in patient for visit', 'Patient Visit', 3, '2026-11-24 09:44:51'),
(62, 6, 'Checked in patient for visit', 'Patient Visit', 4, '2026-11-24 09:45:10'),
(63, 6, 'Registered new patient', 'Patient', 12, '2026-11-24 09:51:17'),
(64, 6, 'Checked in patient for visit', 'Patient Visit', 5, '2026-11-24 09:52:00'),
(65, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 09:58:35'),
(66, 3, 'Started clinical consultation', 'Consultation', 3, '2026-11-24 09:58:48'),
(67, 3, 'Visit moved to In Consultation', 'Patient Visit', 5, '2026-11-24 09:58:48'),
(68, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 09:58:48'),
(69, 3, 'Saved clinical consultation draft', 'Consultation', 3, '2026-11-24 10:05:13'),
(70, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 10:05:13'),
(71, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 10:10:45'),
(72, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 10:33:05'),
(73, 3, 'Completed patient visit', 'Patient Visit', 5, '2026-11-24 10:35:05'),
(74, 3, 'Completed clinical consultation', 'Consultation', 3, '2026-11-24 10:35:05'),
(75, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 10:35:05'),
(76, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 5, '2026-11-24 10:35:42'),
(77, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 10:51:21'),
(78, 3, 'Started clinical consultation', 'Consultation', 4, '2026-11-24 10:51:25'),
(79, 3, 'Visit moved to In Consultation', 'Patient Visit', 2, '2026-11-24 10:51:25'),
(80, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 10:51:25'),
(81, 3, 'Saved clinical consultation draft', 'Consultation', 4, '2026-11-24 10:52:25'),
(82, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 10:52:25'),
(83, 3, 'Returned patient visit to Waiting for further clinical care', 'Patient Visit', 2, '2026-11-24 10:52:38'),
(84, 3, 'Completed clinical consultation', 'Consultation', 4, '2026-11-24 10:52:38'),
(85, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 10:52:38'),
(86, 1, 'Reset user account password', 'User', 4, '2026-11-24 10:58:29'),
(87, 6, 'Checked in patient for visit', 'Patient Visit', 6, '2026-11-24 11:01:30'),
(88, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:09:38'),
(89, 4, 'Started clinical consultation', 'Consultation', 5, '2026-11-24 11:09:55'),
(90, 4, 'Visit moved to In Consultation', 'Patient Visit', 6, '2026-11-24 11:09:55'),
(91, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:09:55'),
(92, 4, 'Saved clinical consultation draft', 'Consultation', 5, '2026-11-24 11:15:04'),
(93, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:15:05'),
(94, 4, 'Returned patient visit to Waiting for further clinical care', 'Patient Visit', 6, '2026-11-24 11:15:25'),
(95, 4, 'Completed clinical consultation', 'Consultation', 5, '2026-11-24 11:15:26'),
(96, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:15:26'),
(97, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:31:23'),
(98, 3, 'Started clinical consultation', 'Consultation', 6, '2026-11-24 11:32:10'),
(99, 3, 'Visit moved to In Consultation', 'Patient Visit', 6, '2026-11-24 11:32:10'),
(100, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:32:10'),
(101, 3, 'Saved clinical consultation draft', 'Consultation', 6, '2026-11-24 11:36:15'),
(102, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:36:15'),
(103, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:36:23'),
(104, 3, 'Completed patient visit', 'Patient Visit', 6, '2026-11-24 11:40:21'),
(105, 3, 'Completed clinical consultation', 'Consultation', 6, '2026-11-24 11:40:21'),
(106, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 6, '2026-11-24 11:40:21'),
(107, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 1, '2026-11-24 12:47:59'),
(108, 3, 'Started clinical consultation', 'Consultation', 7, '2026-11-24 12:48:05'),
(109, 3, 'Visit moved to In Consultation', 'Patient Visit', 1, '2026-11-24 12:48:05'),
(110, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 1, '2026-11-24 12:48:05'),
(111, 3, 'Completed patient visit', 'Patient Visit', 1, '2026-11-24 12:49:40'),
(112, 3, 'Completed clinical consultation', 'Consultation', 7, '2026-11-24 12:49:40'),
(113, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 1, '2026-11-24 12:49:40'),
(114, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 4, '2026-11-24 12:50:49'),
(115, 4, 'Started clinical consultation', 'Consultation', 8, '2026-11-24 12:50:55'),
(116, 4, 'Visit moved to In Consultation', 'Patient Visit', 4, '2026-11-24 12:50:55'),
(117, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 4, '2026-11-24 12:50:55'),
(118, 4, 'Completed patient visit', 'Patient Visit', 4, '2026-11-24 12:56:38'),
(119, 4, 'Completed clinical consultation', 'Consultation', 8, '2026-11-24 12:56:38'),
(120, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 4, '2026-11-24 12:56:39'),
(121, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 12:56:55'),
(122, 4, 'Started clinical consultation', 'Consultation', 9, '2026-11-24 12:56:59'),
(123, 4, 'Visit moved to In Consultation', 'Patient Visit', 2, '2026-11-24 12:56:59'),
(124, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 12:56:59'),
(125, 4, 'Saved clinical consultation draft', 'Consultation', 9, '2026-11-24 13:05:50'),
(126, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 13:05:51'),
(127, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 13:06:03'),
(128, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 13:06:34'),
(129, 4, 'Completed patient visit', 'Patient Visit', 2, '2026-11-24 13:06:45'),
(130, 4, 'Completed clinical consultation', 'Consultation', 9, '2026-11-24 13:06:45'),
(131, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 2, '2026-11-24 13:06:45'),
(132, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 3, '2026-11-24 13:07:06'),
(133, 4, 'Started clinical consultation', 'Consultation', 10, '2026-11-24 13:07:14'),
(134, 4, 'Visit moved to In Consultation', 'Patient Visit', 3, '2026-11-24 13:07:14'),
(135, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 3, '2026-11-24 13:07:14'),
(136, 4, 'Completed patient visit', 'Patient Visit', 3, '2026-11-24 13:07:41'),
(137, 4, 'Completed clinical consultation', 'Consultation', 10, '2026-11-24 13:07:41'),
(138, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 3, '2026-11-24 13:07:41'),
(139, 6, 'Checked in patient for visit', 'Patient Visit', 7, '2026-11-24 18:19:56'),
(140, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-11-24 18:21:12'),
(141, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-11-24 20:09:35'),
(142, 4, 'Viewed patient medical record', 'Patient', 2, '2026-11-24 20:39:55'),
(143, 4, 'Viewed patient medical record', 'Patient', 7, '2026-11-24 20:40:17'),
(144, 3, 'Viewed patient medical record', 'Patient', 10, '2026-11-25 10:09:21'),
(145, 3, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 11:01:43'),
(146, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 11:05:20'),
(147, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 12:06:22'),
(148, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 12:07:27'),
(149, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 12:07:35'),
(150, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 12:07:35'),
(151, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-25 12:07:35'),
(152, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 12:07:35'),
(153, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 12:07:35'),
(154, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 12:10:10'),
(155, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 12:10:10'),
(156, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-25 12:10:10'),
(157, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 12:10:10'),
(158, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 12:10:10'),
(159, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 12:10:36'),
(160, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 12:12:26'),
(161, 6, 'Checked in patient for visit', 'Patient Visit', 8, '2026-11-25 12:13:40'),
(162, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 12:14:57'),
(163, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 12:14:57'),
(164, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-25 12:14:57'),
(165, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 12:14:57'),
(166, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 12:14:57'),
(167, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 12:15:04'),
(168, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 12:16:46'),
(169, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 12:16:46'),
(170, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-25 12:16:46'),
(171, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 12:16:46'),
(172, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 12:16:46'),
(173, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 12:16:49'),
(174, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-25 12:17:08'),
(175, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-25 13:49:57'),
(176, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-25 13:50:20'),
(177, 4, 'Recorded clinical observation during visit #8', 'Nursing Observation', 1, '2026-11-25 13:50:31'),
(178, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 13:50:31'),
(179, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 14:26:44'),
(180, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 14:27:29'),
(181, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 14:27:29'),
(182, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-25 14:27:29'),
(183, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 14:27:29'),
(184, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 14:27:29'),
(185, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 14:27:37'),
(186, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-25 14:27:42'),
(187, 4, 'Recorded clinical observation during visit #8', 'Nursing Observation', 2, '2026-11-25 14:28:16'),
(188, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 14:28:17'),
(189, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-25 14:28:34'),
(190, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-25 14:29:09'),
(191, 4, 'Recorded clinical observation during visit #8', 'Nursing Observation', 3, '2026-11-25 14:29:17'),
(192, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 14:29:17'),
(193, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 14:29:23'),
(194, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 15:22:57'),
(195, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 15:25:28'),
(196, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 15:25:28'),
(197, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-25 15:25:28'),
(198, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 15:25:28'),
(199, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 15:25:28'),
(200, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-25 15:25:28'),
(201, 3, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 15:25:34'),
(202, 3, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 15:25:50'),
(203, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 15:31:28'),
(204, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 15:31:28'),
(205, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-25 15:31:28'),
(206, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 15:31:28'),
(207, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 15:31:28'),
(208, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-25 15:31:28'),
(209, 3, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 15:31:43'),
(210, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 15:42:49'),
(211, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 15:42:49'),
(212, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-25 15:42:49'),
(213, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 15:42:49'),
(214, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 15:42:49'),
(215, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-25 15:42:49'),
(216, 3, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 15:43:18'),
(217, 3, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 15:43:26'),
(218, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 15:43:31'),
(219, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 15:43:31'),
(220, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-25 15:43:31'),
(221, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 15:43:31'),
(222, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 15:43:31'),
(223, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-25 15:43:31'),
(224, 3, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-25 15:43:43'),
(225, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-25 17:37:09'),
(226, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-25 17:37:09'),
(227, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-25 17:37:09'),
(228, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-25 17:37:09'),
(229, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-25 17:37:09'),
(230, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-25 17:37:09'),
(231, 3, 'Viewed patient medical record', 'Patient', 12, '2026-11-25 17:37:47'),
(232, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:17:42'),
(233, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:17:42'),
(234, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-26 18:17:42'),
(235, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:17:42'),
(236, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:17:42'),
(237, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-26 18:17:42'),
(238, 3, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-26 18:17:49'),
(239, 3, 'Viewed patient medical record', 'Patient', 12, '2026-11-26 18:18:22'),
(240, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-11-26 18:18:53'),
(241, 3, 'Started clinical consultation', 'Consultation', 11, '2026-11-26 18:19:05'),
(242, 3, 'Visit moved to In Consultation', 'Patient Visit', 7, '2026-11-26 18:19:05'),
(243, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-11-26 18:19:06'),
(244, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-11-26 18:19:40'),
(245, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-11-26 18:20:23'),
(246, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:21:23'),
(247, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:21:23'),
(248, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-26 18:21:23'),
(249, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:21:23'),
(250, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:21:23'),
(251, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-26 18:21:23'),
(252, 3, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-26 18:21:29'),
(253, 6, 'Checked in patient for visit', 'Patient Visit', 9, '2026-11-26 18:24:11'),
(254, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:25:53'),
(255, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:25:53'),
(256, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-26 18:25:53'),
(257, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:25:53'),
(258, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:25:53'),
(259, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-26 18:25:53'),
(260, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:26:07'),
(261, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:26:07'),
(262, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-26 18:26:07'),
(263, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:26:07'),
(264, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:26:07'),
(265, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-26 18:26:07'),
(266, 3, 'Viewed patient clinical observations', 'Patient', 9, '2026-11-26 18:26:12'),
(267, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 9, '2026-11-26 18:28:56'),
(268, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 9, '2026-11-26 18:29:44'),
(269, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:29:49'),
(270, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:29:49'),
(271, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-26 18:29:49'),
(272, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:29:49'),
(273, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:29:49'),
(274, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-26 18:29:49'),
(275, 3, 'Viewed patient clinical observations', 'Patient', 9, '2026-11-26 18:29:53'),
(276, 3, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:30:00'),
(277, 3, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:30:00'),
(278, 3, 'Listed patient for clinical observations', 'Patient', 10, '2026-11-26 18:30:00'),
(279, 3, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:30:00'),
(280, 3, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:30:00'),
(281, 3, 'Listed patient for clinical observations', 'Patient', 1, '2026-11-26 18:30:00'),
(282, 3, 'Viewed patient clinical observations', 'Patient', 9, '2026-11-26 18:30:06'),
(283, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-26 18:43:54'),
(284, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-26 18:43:54'),
(285, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-26 18:43:54'),
(286, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-26 18:43:54'),
(287, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-26 18:43:54'),
(288, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-26 18:43:58'),
(289, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-26 18:44:04'),
(290, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-26 18:44:37'),
(291, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-26 18:48:15'),
(292, 4, 'Viewed clinical observation entry for visit', 'Patient', 12, '2026-11-26 18:48:26'),
(293, 4, 'Recorded clinical observation during visit #8', 'Nursing Observation', 4, '2026-11-26 18:49:35'),
(294, 4, 'Viewed patient clinical observations', 'Patient', 12, '2026-11-26 18:49:35'),
(295, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 17:58:49'),
(296, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 17:58:49'),
(297, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 17:58:49'),
(298, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 17:58:49'),
(299, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 17:58:49'),
(300, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 17:58:49'),
(301, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 17:58:49'),
(302, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 17:58:49'),
(303, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 17:59:09'),
(304, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 17:59:09'),
(305, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 17:59:09'),
(306, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 17:59:09'),
(307, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 17:59:22'),
(308, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 17:59:22'),
(309, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 17:59:22'),
(310, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 17:59:22'),
(311, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 17:59:22'),
(312, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 17:59:22'),
(313, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 17:59:22'),
(314, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 17:59:22'),
(315, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 17:59:34'),
(316, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 17:59:34'),
(317, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 17:59:34'),
(318, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 17:59:34'),
(319, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 17:59:42'),
(320, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 17:59:42'),
(321, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 17:59:42'),
(322, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 17:59:42'),
(323, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 17:59:42'),
(324, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 17:59:42'),
(325, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 17:59:42'),
(326, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 17:59:42'),
(327, 4, 'Viewed completed clinical consultation', 'Consultation', 10, '2026-11-27 18:00:31'),
(328, 4, 'Viewed patient medical record', 'Patient', 7, '2026-11-27 18:00:51'),
(329, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-27 18:01:20'),
(330, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:02:17'),
(331, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:02:17'),
(332, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:02:17'),
(333, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:02:17'),
(334, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:02:17'),
(335, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:02:17'),
(336, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:02:17'),
(337, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:02:17'),
(338, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:02:23'),
(339, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:02:23'),
(340, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:02:23'),
(341, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:02:23'),
(342, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:02:23'),
(343, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:02:23'),
(344, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:02:23'),
(345, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:02:23'),
(346, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:02:38'),
(347, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:02:38'),
(348, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:02:38'),
(349, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:02:38'),
(350, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:02:38'),
(351, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:02:38'),
(352, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:02:38'),
(353, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:02:38'),
(354, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:05:35'),
(355, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:05:35'),
(356, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:05:35'),
(357, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:05:35'),
(358, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:05:35'),
(359, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:05:35'),
(360, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:05:35'),
(361, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:05:35'),
(362, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:05:46'),
(363, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:05:46'),
(364, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:05:46'),
(365, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:05:46'),
(366, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:05:46'),
(367, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:05:46'),
(368, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:05:46'),
(369, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:05:46'),
(370, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:06:07'),
(371, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:06:07'),
(372, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:06:07'),
(373, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:06:07'),
(374, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:06:12'),
(375, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:06:12'),
(376, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:06:12'),
(377, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:06:12'),
(378, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:06:12'),
(379, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:06:12'),
(380, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:06:12'),
(381, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:06:12'),
(382, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:06:17'),
(383, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:06:17'),
(384, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:06:17'),
(385, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:06:17'),
(386, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:06:30'),
(387, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:06:30'),
(388, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:06:30'),
(389, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:06:30'),
(390, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:06:30'),
(391, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:06:30'),
(392, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:06:30'),
(393, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:06:30'),
(394, 4, 'Viewed completed clinical consultation', 'Consultation', 6, '2026-11-27 18:06:45'),
(395, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-27 18:06:55'),
(396, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 18:10:01'),
(397, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 18:10:01'),
(398, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 18:10:01'),
(399, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 18:10:01'),
(400, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 18:10:01'),
(401, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 18:10:01'),
(402, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 18:10:01'),
(403, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 18:10:01'),
(404, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-27 22:51:32'),
(405, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-27 22:51:32'),
(406, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-27 22:51:32'),
(407, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-27 22:51:32'),
(408, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-27 22:51:32'),
(409, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 22:51:40'),
(410, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 22:51:40'),
(411, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 22:51:40'),
(412, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 22:51:40'),
(413, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 22:51:40'),
(414, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 22:51:40'),
(415, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 22:51:40'),
(416, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 22:51:40'),
(417, 4, 'Viewed completed clinical consultation', 'Consultation', 6, '2026-11-27 22:56:39'),
(418, 4, 'Viewed patient medical record', 'Patient', 12, '2026-11-27 22:56:53'),
(419, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-27 23:05:24'),
(420, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-27 23:05:24'),
(421, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-27 23:05:24'),
(422, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-27 23:05:24'),
(423, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-27 23:05:24'),
(424, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-27 23:05:24'),
(425, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-27 23:05:24'),
(426, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-27 23:05:24'),
(427, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 07:28:13'),
(428, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 07:28:13'),
(429, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 07:28:13'),
(430, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:28:13'),
(431, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:28:13'),
(432, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 07:28:13'),
(433, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:28:13'),
(434, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 07:28:13'),
(435, 4, 'Viewed completed clinical consultation', 'Consultation', 8, '2026-11-29 07:28:25'),
(436, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 07:31:25'),
(437, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 07:31:25'),
(438, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 07:31:25'),
(439, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:31:25'),
(440, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:31:25'),
(441, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 07:31:25'),
(442, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:31:25'),
(443, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 07:31:25'),
(444, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:31:47'),
(445, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:31:47'),
(446, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:31:47'),
(447, 4, 'Viewed completed clinical consultation', 'Consultation', 6, '2026-11-29 07:39:44'),
(448, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 07:42:11'),
(449, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 07:42:11'),
(450, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 07:42:11'),
(451, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:42:11'),
(452, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:42:11'),
(453, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 07:42:11'),
(454, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:42:11'),
(455, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 07:42:11'),
(456, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:42:25'),
(457, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:42:25'),
(458, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:42:25'),
(459, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:42:54'),
(460, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:44:42'),
(461, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:44:42'),
(462, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 07:45:53'),
(463, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:45:53'),
(464, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 07:45:53'),
(465, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 07:46:02'),
(466, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:12:42'),
(467, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 7, '2026-11-29 08:12:42'),
(468, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 6, '2026-11-29 08:12:42'),
(469, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 4, '2026-11-29 08:12:42'),
(470, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 3, '2026-11-29 08:12:42'),
(471, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 2, '2026-11-29 08:12:42'),
(472, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:12:42'),
(473, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:12:42'),
(474, 3, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 08:13:46'),
(475, 3, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 08:13:46'),
(476, 3, 'Listed completed consultation in clinical history', 'Consultation', 7, '2026-11-29 08:13:46'),
(477, 3, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 08:13:46'),
(478, 3, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 08:13:46'),
(479, 3, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 08:13:46'),
(480, 3, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 08:13:46'),
(481, 3, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 08:13:46'),
(482, 3, 'Listed completed consultation in clinical history', 'Consultation', 1, '2026-11-29 08:13:46'),
(483, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:14:02'),
(484, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 7, '2026-11-29 08:14:02'),
(485, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 6, '2026-11-29 08:14:02'),
(486, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 4, '2026-11-29 08:14:02'),
(487, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 3, '2026-11-29 08:14:02'),
(488, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 2, '2026-11-29 08:14:02'),
(489, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:14:02'),
(490, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:14:03'),
(491, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:18:09'),
(492, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:18:09'),
(493, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:18:09'),
(494, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:18:09'),
(495, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:18:09'),
(496, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:18:09'),
(497, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:18:09'),
(498, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:18:24'),
(499, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:18:24'),
(500, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:18:24'),
(501, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:18:24'),
(502, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:18:24'),
(503, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:18:24'),
(504, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:18:24'),
(505, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:41:55'),
(506, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:41:55'),
(507, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:41:55'),
(508, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:41:55'),
(509, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:41:55'),
(510, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:41:55'),
(511, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:41:55'),
(512, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-11-29 08:43:47'),
(513, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-11-29 08:43:47'),
(514, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-11-29 08:43:47'),
(515, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-11-29 08:43:47'),
(516, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-11-29 08:43:47'),
(517, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 08:43:59'),
(518, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 08:43:59'),
(519, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 08:43:59'),
(520, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 08:43:59'),
(521, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 08:43:59'),
(522, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 08:43:59'),
(523, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 08:43:59'),
(524, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 08:43:59'),
(525, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:45:01'),
(526, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:45:01'),
(527, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:45:01'),
(528, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:45:01'),
(529, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:45:01'),
(530, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:45:01'),
(531, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:45:01'),
(532, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:49:25');
INSERT INTO `audit_logs` (`log_id`, `user_id`, `action`, `entity_type`, `entity_id`, `created_at`) VALUES
(533, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:49:25'),
(534, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:49:25'),
(535, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:49:25'),
(536, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:49:25'),
(537, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:49:25'),
(538, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:49:25'),
(539, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:49:28'),
(540, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:49:28'),
(541, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:49:28'),
(542, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:49:28'),
(543, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:49:28'),
(544, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:49:28'),
(545, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:49:28'),
(546, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:49:31'),
(547, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:49:31'),
(548, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:49:31'),
(549, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:49:31'),
(550, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:49:31'),
(551, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:49:31'),
(552, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:49:31'),
(553, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 08:54:03'),
(554, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 08:54:03'),
(555, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 08:54:03'),
(556, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 08:54:03'),
(557, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 08:54:03'),
(558, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 08:54:03'),
(559, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 08:54:03'),
(560, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 08:54:03'),
(561, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 08:54:44'),
(562, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 08:54:44'),
(563, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 08:54:44'),
(564, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 08:54:44'),
(565, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 08:54:44'),
(566, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 08:54:44'),
(567, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 08:54:44'),
(568, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 08:54:44'),
(569, 4, 'Listed completed consultation in clinical history', 'Consultation', 10, '2026-11-29 08:57:14'),
(570, 4, 'Listed completed consultation in clinical history', 'Consultation', 9, '2026-11-29 08:57:14'),
(571, 4, 'Listed completed consultation in clinical history', 'Consultation', 8, '2026-11-29 08:57:14'),
(572, 4, 'Listed completed consultation in clinical history', 'Consultation', 6, '2026-11-29 08:57:14'),
(573, 4, 'Listed completed consultation in clinical history', 'Consultation', 5, '2026-11-29 08:57:14'),
(574, 4, 'Listed completed consultation in clinical history', 'Consultation', 4, '2026-11-29 08:57:14'),
(575, 4, 'Listed completed consultation in clinical history', 'Consultation', 3, '2026-11-29 08:57:14'),
(576, 4, 'Listed completed consultation in clinical history', 'Consultation', 2, '2026-11-29 08:57:14'),
(577, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:57:46'),
(578, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:57:46'),
(579, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:57:46'),
(580, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:57:46'),
(581, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:57:46'),
(582, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:57:46'),
(583, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:57:46'),
(584, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:57:55'),
(585, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:57:55'),
(586, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:57:55'),
(587, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:57:55'),
(588, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:57:55'),
(589, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:57:55'),
(590, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:57:55'),
(591, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:58:05'),
(592, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:58:05'),
(593, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:58:05'),
(594, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:58:05'),
(595, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:58:05'),
(596, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:58:05'),
(597, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:58:05'),
(598, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:58:15'),
(599, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:58:15'),
(600, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:58:15'),
(601, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:58:15'),
(602, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:58:15'),
(603, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:58:15'),
(604, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:58:15'),
(605, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:58:41'),
(606, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:58:41'),
(607, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:58:41'),
(608, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:58:41'),
(609, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:58:41'),
(610, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:58:41'),
(611, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:58:41'),
(612, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 08:58:58'),
(613, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 08:58:58'),
(614, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 08:58:58'),
(615, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 08:58:58'),
(616, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 08:58:58'),
(617, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 08:58:58'),
(618, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 08:58:58'),
(619, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 09:25:12'),
(620, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 09:25:12'),
(621, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 09:25:12'),
(622, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 09:25:12'),
(623, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 09:25:12'),
(624, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 09:25:12'),
(625, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 09:25:12'),
(626, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-11-29 09:25:47'),
(627, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 9, '2026-11-29 09:26:40'),
(628, 4, 'Viewed completed clinical consultation', 'Consultation', 10, '2026-11-29 09:27:19'),
(629, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 09:50:22'),
(630, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 09:50:22'),
(631, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 09:50:22'),
(632, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 09:50:22'),
(633, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 09:50:22'),
(634, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 8, '2026-11-29 09:50:22'),
(635, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 09:50:22'),
(636, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-11-29 09:50:35'),
(637, 4, 'Started clinical consultation', 'Consultation', 12, '2026-11-29 09:53:31'),
(638, 4, 'Visit moved to In Consultation', 'Patient Visit', 8, '2026-11-29 09:53:31'),
(639, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-11-29 09:53:31'),
(640, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-11-29 09:53:47'),
(641, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-11-29 09:53:47'),
(642, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-11-29 09:53:47'),
(643, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-11-29 09:53:47'),
(644, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-11-29 09:53:47'),
(645, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-11-29 09:53:47'),
(646, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-11-29 09:53:47'),
(647, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-01 16:55:00'),
(648, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-01 16:55:00'),
(649, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-01 16:55:00'),
(650, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-01 16:55:00'),
(651, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-01 16:55:00'),
(652, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-01 16:55:00'),
(653, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-01 16:55:00'),
(654, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 9, '2026-12-01 16:55:35'),
(655, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-01 16:55:56'),
(656, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-01 16:55:56'),
(657, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-01 16:55:56'),
(658, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-01 16:55:56'),
(659, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-01 16:55:56'),
(660, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-01 16:55:56'),
(661, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-01 16:55:56'),
(662, 4, 'Viewed completed clinical consultation', 'Consultation', 8, '2026-12-01 16:56:06'),
(663, 4, 'Listed patient for clinical observations', 'Patient', 2, '2026-12-01 16:57:07'),
(664, 4, 'Listed patient for clinical observations', 'Patient', 12, '2026-12-01 16:57:07'),
(665, 4, 'Listed patient for clinical observations', 'Patient', 7, '2026-12-01 16:57:07'),
(666, 4, 'Listed patient for clinical observations', 'Patient', 8, '2026-12-01 16:57:07'),
(667, 4, 'Listed patient for clinical observations', 'Patient', 9, '2026-12-01 16:57:07'),
(668, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-01 16:57:16'),
(669, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-01 16:57:16'),
(670, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-01 16:57:16'),
(671, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-01 16:57:16'),
(672, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-01 16:57:16'),
(673, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-01 16:57:17'),
(674, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-01 16:57:17'),
(675, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-02 18:27:43'),
(676, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-02 18:27:43'),
(677, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 7, '2026-12-02 18:27:43'),
(678, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 6, '2026-12-02 18:27:43'),
(679, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 4, '2026-12-02 18:27:43'),
(680, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 3, '2026-12-02 18:27:43'),
(681, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 2, '2026-12-02 18:27:43'),
(682, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-02 18:27:43'),
(683, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-05 15:17:52'),
(684, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-05 15:17:52'),
(685, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-05 15:17:52'),
(686, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-05 15:17:52'),
(687, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-05 15:17:52'),
(688, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-05 15:17:52'),
(689, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-05 15:17:52'),
(690, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-12-05 15:24:29'),
(691, 4, 'Saved clinical consultation draft', 'Consultation', 12, '2026-12-05 15:27:19'),
(692, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-12-05 15:27:19'),
(693, 4, 'Saved clinical consultation draft', 'Consultation', 12, '2026-12-05 15:27:30'),
(694, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-12-05 15:27:31'),
(695, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-05 15:27:35'),
(696, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-05 15:27:35'),
(697, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-05 15:27:35'),
(698, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-05 15:27:35'),
(699, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-05 15:27:35'),
(700, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-05 15:27:35'),
(701, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-05 15:27:35'),
(702, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-12-05 15:27:48'),
(703, 4, 'Completed patient visit', 'Patient Visit', 8, '2026-12-05 15:34:06'),
(704, 4, 'Completed clinical consultation', 'Consultation', 12, '2026-12-05 15:34:06'),
(705, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 8, '2026-12-05 15:34:06'),
(706, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-05 15:35:54'),
(707, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-05 15:35:54'),
(708, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-05 15:35:54'),
(709, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-05 15:35:54'),
(710, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-05 15:35:54'),
(711, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-05 15:35:54'),
(712, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-05 15:35:54'),
(713, 4, 'Viewed completed clinical consultation', 'Consultation', 12, '2026-12-05 15:37:54'),
(714, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-05 16:15:07'),
(715, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 7, '2026-12-05 16:15:07'),
(716, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 6, '2026-12-05 16:15:07'),
(717, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 4, '2026-12-05 16:15:07'),
(718, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 3, '2026-12-05 16:15:07'),
(719, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 2, '2026-12-05 16:15:07'),
(720, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-05 16:15:07'),
(721, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-12-05 16:17:02'),
(722, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-06 15:05:43'),
(723, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 7, '2026-12-06 15:05:43'),
(724, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 6, '2026-12-06 15:05:43'),
(725, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 4, '2026-12-06 15:05:43'),
(726, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 3, '2026-12-06 15:05:43'),
(727, 3, 'Listed clinical consultation in consultations workspace', 'Consultation', 2, '2026-12-06 15:05:43'),
(728, 3, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-06 15:05:43'),
(729, 3, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-12-06 15:05:48'),
(730, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 7, '2026-12-06 15:08:15'),
(731, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 11, '2026-12-06 15:10:43'),
(732, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 12, '2026-12-06 15:10:43'),
(733, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 10, '2026-12-06 15:10:43'),
(734, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 9, '2026-12-06 15:10:43'),
(735, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 8, '2026-12-06 15:10:43'),
(736, 4, 'Listed clinical consultation in consultations workspace', 'Consultation', 5, '2026-12-06 15:10:43'),
(737, 4, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', 9, '2026-12-06 15:10:43'),
(738, 4, 'Viewed clinical visit and medical history', 'Patient Visit', 9, '2026-12-06 15:10:59'),
(739, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 15:41:18'),
(740, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 15:41:18'),
(741, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 15:46:45'),
(742, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 15:48:19'),
(743, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 15:48:19'),
(744, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 15:48:38'),
(745, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 15:53:52'),
(746, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 15:53:52'),
(747, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 15:54:46'),
(748, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 16:27:21'),
(749, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 16:27:22'),
(750, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 16:27:23'),
(751, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 16:27:25'),
(752, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 16:36:48'),
(753, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 16:36:48'),
(754, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-06 16:38:50'),
(755, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 7, '2026-12-06 17:28:20'),
(756, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 8, '2026-12-06 17:32:05'),
(757, 6, 'Checked in patient for visit', 'Patient Visit', 10, '2026-12-06 17:56:13'),
(758, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 17:58:27'),
(759, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 17:58:27'),
(760, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 17:58:59'),
(761, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 17:58:59'),
(762, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 10, '2026-12-06 17:58:59'),
(763, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 10, '2026-12-06 18:02:58'),
(764, 1, 'Resolved waiting visit as Check-in Error with verified reason; resolution recorded', 'Patient Visit', 10, '2026-12-06 18:04:46'),
(765, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 10, '2026-12-06 18:04:46'),
(766, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 10, '2026-12-06 18:07:55'),
(767, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 10, '2026-12-06 18:07:57'),
(768, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 18:08:03'),
(769, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 18:08:03'),
(770, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-06 18:08:19'),
(771, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-06 18:08:19'),
(772, 4, 'Viewed patient medical record', 'Patient', 12, '2026-12-06 18:12:28'),
(773, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 10, '2026-12-06 18:15:25'),
(774, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 10, '2026-12-06 18:16:12'),
(775, 6, 'Checked in patient for visit', 'Patient Visit', 11, '2026-12-06 18:18:45'),
(776, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 12:46:20'),
(777, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 12:46:20'),
(778, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 11, '2026-12-07 12:46:20'),
(779, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 11, '2026-12-07 12:51:00'),
(780, 1, 'Resolved waiting visit as Left Without Being Seen with verified reason; resolution recorded', 'Patient Visit', 11, '2026-12-07 12:57:07'),
(781, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 11, '2026-12-07 12:57:07'),
(782, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 11, '2026-12-07 13:09:00'),
(783, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 11, '2026-12-07 13:09:06'),
(784, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:09:08'),
(785, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:09:08'),
(786, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:09:43'),
(787, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:09:43'),
(788, 4, 'Viewed patient medical record', 'Patient', 12, '2026-12-07 13:17:32'),
(789, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:29:55'),
(790, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:29:55'),
(791, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:30:48'),
(792, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:30:48'),
(793, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:31:00'),
(794, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:31:06'),
(795, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:31:06'),
(796, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:32:11'),
(797, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:32:11'),
(798, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:32:18'),
(799, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:32:18'),
(800, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:32:22'),
(801, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:32:30'),
(802, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:32:30'),
(803, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:34:17'),
(804, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:34:17'),
(805, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 7, '2026-12-07 13:34:21'),
(806, 1, 'Reviewed active patient visit in administrator unresolved visits queue', 'Patient Visit', 9, '2026-12-07 13:34:21'),
(807, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:41:33'),
(808, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:47:12'),
(809, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:49:08'),
(810, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:49:27'),
(811, 1, 'Reviewed administrator visit resolution details', 'Patient Visit', 9, '2026-12-07 13:59:14');

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `consultation_id` int(11) NOT NULL,
  `visit_id` int(11) DEFAULT NULL,
  `patient_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `consultation_date` datetime DEFAULT current_timestamp(),
  `symptoms` text DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `treatment_plan` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `consultation_status` enum('In Progress','Completed') DEFAULT 'Completed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`consultation_id`, `visit_id`, `patient_id`, `staff_id`, `consultation_date`, `symptoms`, `diagnosis`, `treatment_plan`, `notes`, `consultation_status`) VALUES
(1, NULL, 1, 1, '2026-11-10 17:06:06', 'Headache and fever', 'Common cold', 'Rest and prescribed medication', 'Patient advised to return if symptoms persist', 'Completed'),
(2, NULL, 2, 1, '2026-11-10 17:06:06', 'Persistent cough', 'Respiratory infection', 'Prescribed treatment and follow-up assessment', 'Patient advised to complete treatment', 'Completed'),
(3, 5, 12, 1, '2026-11-24 11:58:48', 'Test entry: Patient reports a mild headache.', 'TEST RECORD — No real diagnosis', 'TEST RECORD — No treatment provided', 'HMS consultation workflow testing. Fictional patient record.', 'Completed'),
(4, 2, 9, 1, '2026-11-24 12:51:25', 'Coughing', 'Flu', 'Flu pils', '', 'Completed'),
(5, 6, 12, 3, '2026-11-24 13:09:55', 'TEST: Patient reports a mild headache. Initial nursing assessment completed.', 'TEST: Further clinical assessment required.', 'TEST: Refer patient to Doctor for further evaluation.', 'TEST: Nursing consultation completed. Patient requires Doctor review', 'Completed'),
(6, 6, 12, 1, '2026-11-24 13:32:10', 'TEST: Patient referred by Professional Nurse for further assessment of a mild headache.', 'TEST RECORD — Doctor assessment completed. No real diagnosis.', 'TEST RECORD — No actual treatment provided.', 'TEST: Reviewed the Professional Nurse\'s assessment and completed the follow-up consultation.', 'Completed'),
(7, 1, 10, 1, '2026-11-24 14:48:04', 'Cronic follow up', 'N/A', 'Monthly treatment', 'Patient is taking their medication propaly', 'Completed'),
(8, 4, 2, 3, '2026-11-24 14:50:55', 'Hronic follow up', 'N/A', 'Monthly Treatment', 'The patient viral load has risen to 300 copies', 'Completed'),
(9, 2, 9, 3, '2026-11-24 14:56:58', 'Itchiness, Pimples all over the body', 'Chicken pox', 'coulor mine, treatment pils', '', 'Completed'),
(10, 3, 7, 3, '2026-11-24 15:07:13', 'Test', 'Test', 'Test', 'Test', 'Completed'),
(11, 7, 8, 1, '2026-11-26 20:19:03', '', '', '', '', 'In Progress'),
(12, 8, 12, 3, '2026-11-29 11:53:31', 'TEST: Patient attended for routine nursing assessment.', 'TEST RECORD — Routine assessment completed.', 'TEST RECORD — Continue monitoring. No actual treatment provided.', 'TEST: Verifying consultation draft persistence and resumption.', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_availability`
--

CREATE TABLE `doctor_availability` (
  `availability_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `schedule_status` enum('Available','Unavailable') DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `doctor_availability`
--

INSERT INTO `doctor_availability` (`availability_id`, `staff_id`, `day_of_week`, `start_time`, `end_time`, `schedule_status`, `created_at`) VALUES
(1, 1, 'Friday', '08:00:00', '12:00:00', 'Available', '2026-11-10 15:05:25'),
(2, 1, 'Wednesday', '08:00:00', '16:00:00', 'Available', '2026-11-10 15:05:25'),
(3, 1, 'Tuesday', '08:00:00', '12:41:00', 'Available', '2026-11-15 16:41:27'),
(4, 4, 'Monday', '08:00:00', '13:00:00', 'Available', '2026-11-15 17:05:23'),
(5, 4, 'Tuesday', '16:18:00', '22:21:00', 'Available', '2026-11-15 17:19:00');

-- --------------------------------------------------------

--
-- Table structure for table `nursing_observations`
--

CREATE TABLE `nursing_observations` (
  `observation_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `observation_date` datetime DEFAULT current_timestamp(),
  `observation_type` varchar(100) DEFAULT NULL,
  `observation_value` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nursing_observations`
--

INSERT INTO `nursing_observations` (`observation_id`, `patient_id`, `staff_id`, `observation_date`, `observation_type`, `observation_value`, `notes`) VALUES
(1, 12, 3, '2026-11-25 15:50:31', 'Blood Pressure', '120/80 mmHg', 'TEST RECORD — Fictional blood pressure measurement for HMS testing.'),
(2, 12, 3, '2026-11-25 16:28:16', 'Weight', '75 kg', 'Weight is normal'),
(3, 12, 3, '2026-11-25 16:29:17', 'Blood Glucose', '112 mmol/L', ''),
(4, 12, 3, '2026-11-26 20:49:35', 'Blood Glucose', '5.8 mmol/L', 'TEST RECORD — Fictional glucose measurement for HMS validation testing');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(11) NOT NULL,
  `id_number` varchar(20) DEFAULT NULL,
  `passport_number` varchar(50) DEFAULT NULL,
  `passport_issuing_country` varchar(100) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(30) DEFAULT NULL,
  `race` varchar(50) DEFAULT NULL,
  `citizenship_status` enum('South African','Non-South African','Not confirmed') NOT NULL DEFAULT 'Not confirmed',
  `document_type` enum('South African ID','Passport','No document') NOT NULL DEFAULT 'No document',
  `email` varchar(150) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `id_number`, `passport_number`, `passport_issuing_country`, `first_name`, `last_name`, `date_of_birth`, `gender`, `race`, `citizenship_status`, `document_type`, `email`, `contact_number`, `address`, `created_at`) VALUES
(1, NULL, NULL, NULL, 'Peter', 'Williams', '1995-04-12', 'Male', NULL, 'Not confirmed', 'No document', NULL, '0000000003', 'Test Address', '2026-11-10 15:03:30'),
(2, NULL, NULL, NULL, 'Sarah', 'Brown', '2000-08-21', 'Female', NULL, 'Not confirmed', 'No document', NULL, '0000000004', 'Test Address', '2026-11-10 15:03:30'),
(3, NULL, NULL, NULL, 'David', 'Jones', '1988-11-05', 'Male', NULL, 'Not confirmed', 'No document', NULL, '0000000005', 'Test Address', '2026-11-10 15:03:30'),
(7, '9903195616087', NULL, NULL, 'Olwethu', 'Mdoko', '1999-03-19', 'Female', NULL, 'Not confirmed', 'South African ID', 'mdokoayanda@gmail.com', '0603042182', '4774 Porcelain Road\r\nEXT 4, Clayville 1666', '2026-11-18 14:02:14'),
(8, '0105245626626', NULL, NULL, 'Boipelo', 'Moleele', '2001-05-24', 'Male', NULL, 'Not confirmed', 'South African ID', 'bpmoleele@gmail.com', '0734031355', '924 RDP \r\nBlock 1\r\nNortham 0360', '2026-11-18 14:09:21'),
(9, '0611185165651', NULL, NULL, 'Onkarabile', 'Motshegwa', '2006-11-18', 'Female', NULL, 'Not confirmed', 'South African ID', 'onkamotshegwa@gmail.com', '0734031355', '4774 Porcelain Road\r\nEXT 4, Clayville', '2026-11-18 14:18:33'),
(10, '0202155451845', NULL, NULL, 'Tomas', 'Mabunda', '2002-02-15', 'Female', 'Black African', 'South African', 'South African ID', 'tmabunda@gmail.com', '0726481145', '1562 Block 5 RDP', '2026-11-18 15:25:25'),
(11, NULL, '8506225465465684', 'Lesotho', 'Karabo', 'Motshweu', '1985-06-22', 'Female', 'Black African', 'Non-South African', 'Passport', 'kmotshweu@gmail.com', '0712165626', '545 Mmabatho str\r\nEXT 4\r\nMafikeng', '2026-11-18 16:02:24'),
(12, NULL, NULL, NULL, 'Demo', 'ClinicalTest', '2000-01-15', 'Male', NULL, 'Not confirmed', 'No document', NULL, NULL, NULL, '2026-11-24 09:51:17');

-- --------------------------------------------------------

--
-- Table structure for table `patient_visits`
--

CREATE TABLE `patient_visits` (
  `visit_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `checked_in_by` int(11) NOT NULL,
  `check_in_at` datetime NOT NULL DEFAULT current_timestamp(),
  `visit_type` enum('General Consultation','Chronic Follow-up','Other') NOT NULL DEFAULT 'General Consultation',
  `visit_status` enum('Waiting','In Consultation','Completed','Cancelled','Left Without Being Seen') NOT NULL DEFAULT 'Waiting',
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_visits`
--

INSERT INTO `patient_visits` (`visit_id`, `patient_id`, `checked_in_by`, `check_in_at`, `visit_type`, `visit_status`, `completed_at`, `created_at`) VALUES
(1, 10, 6, '2026-11-19 10:35:34', 'Chronic Follow-up', 'Completed', '2026-11-24 14:49:40', '2026-11-19 08:35:34'),
(2, 9, 6, '2026-11-24 11:44:29', 'General Consultation', 'Completed', '2026-11-24 15:06:45', '2026-11-24 09:44:29'),
(3, 7, 6, '2026-11-24 11:44:51', 'Other', 'Completed', '2026-11-24 15:07:41', '2026-11-24 09:44:51'),
(4, 2, 6, '2026-11-24 11:45:10', 'Chronic Follow-up', 'Completed', '2026-11-24 14:56:38', '2026-11-24 09:45:10'),
(5, 12, 6, '2026-11-24 11:52:00', 'General Consultation', 'Completed', '2026-11-24 12:35:05', '2026-11-24 09:52:00'),
(6, 12, 6, '2026-11-24 13:01:30', 'General Consultation', 'Completed', '2026-11-24 13:40:21', '2026-11-24 11:01:30'),
(7, 8, 6, '2026-11-24 20:19:56', 'General Consultation', 'In Consultation', NULL, '2026-11-24 18:19:56'),
(8, 12, 6, '2026-11-25 14:13:40', 'General Consultation', 'Completed', '2026-12-05 17:34:06', '2026-11-25 12:13:40'),
(9, 9, 6, '2026-11-26 20:24:11', 'General Consultation', 'Waiting', NULL, '2026-11-26 18:24:11'),
(10, 12, 6, '2026-12-06 19:56:13', 'General Consultation', 'Cancelled', NULL, '2026-12-06 17:56:13'),
(11, 12, 6, '2026-12-06 20:18:45', 'General Consultation', 'Left Without Being Seen', NULL, '2026-12-06 18:18:45');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `professional_role` enum('Doctor','Nurse','Receptionist') NOT NULL,
  `staff_status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `department` varchar(100) DEFAULT NULL,
  `specialization` varchar(150) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `first_name`, `last_name`, `professional_role`, `staff_status`, `department`, `specialization`, `contact_number`, `address`, `created_at`) VALUES
(1, 'John', 'Smith', 'Doctor', 'Active', 'General Medicine', 'General Practitioner', '0000000001', 'Test Address', '2026-11-10 15:02:56'),
(2, 'Mary', 'Johnson', 'Nurse', 'Active', 'Outpatient Department', NULL, '0000000002', 'Test Address', '2026-11-10 15:02:56'),
(3, 'Ruth', 'Molatlhwa', 'Nurse', 'Active', 'Labor and Delivary', 'childbirth delivery', '0726481145', '931 Block 1 RDP\r\nNortham\r\n0360', '2026-11-13 06:57:14'),
(4, 'Siphiwe', 'Mdoko', 'Doctor', 'Active', 'Medicine', 'Chronics', '0726481145', '920 Block 1 RDP', '2026-11-15 16:55:51'),
(5, 'Ayanda', 'Mdoko', 'Receptionist', 'Active', 'Administration', NULL, '0734031355', '4774 Porcelain Road\r\nEXT 4, Clayville', '2026-11-18 10:47:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Administrator','Receptionist','Doctor','Nurse') NOT NULL,
  `account_status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `staff_id`, `username`, `password_hash`, `role`, `account_status`, `created_at`, `must_change_password`) VALUES
(1, NULL, 'admin', '$2y$10$RKj8xH31lB7jjglirkxJZ.NOJvbABRokIqacHZS9VD7JKhUbUhdV.', 'Administrator', 'Active', '2026-11-12 08:07:18', 0),
(3, 1, '@drsmith', '$2y$10$UxMHtp7PZC5F3FpbHOdC.e9I04glj3ACvXTcWcEuQ.JupCGrcllM2', 'Doctor', 'Active', '2026-11-12 13:47:53', 0),
(4, 3, '@krmolatlhwa', '$2y$10$P1.sU9BMRi3qpQ7PlFUaqOj5wx/gLEMJF3UfiCYFOb66jpDiQo9AC', 'Nurse', 'Active', '2026-11-13 07:03:26', 0),
(5, 4, '@spmdoko', '$2y$10$s.InG.UqOQ3yQ3GV/xq77eIms0kpPoWqZEWkjomqXLGhbzawGI2Em', 'Doctor', 'Active', '2026-11-15 16:56:37', 1),
(6, 5, 'ayandamdoko', '$2y$10$7LxFSdVGtwW0U4taYywhGuSpZOu/F70JQqo5HkLrbKZAdPwnwEV6y', 'Receptionist', 'Active', '2026-11-18 11:24:08', 0);

-- --------------------------------------------------------

--
-- Table structure for table `visit_resolutions`
--

CREATE TABLE `visit_resolutions` (
  `resolution_id` bigint(20) UNSIGNED NOT NULL,
  `visit_id` int(11) NOT NULL,
  `previous_status` varchar(32) NOT NULL,
  `final_status` varchar(40) NOT NULL,
  `resolution_kind` enum('Check-in Error','Left Without Being Seen') NOT NULL,
  `reason` text NOT NULL,
  `evidence` text NOT NULL,
  `resolved_by` int(11) NOT NULL,
  `resolved_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visit_resolutions`
--

INSERT INTO `visit_resolutions` (`resolution_id`, `visit_id`, `previous_status`, `final_status`, `resolution_kind`, `reason`, `evidence`, `resolved_by`, `resolved_at`) VALUES
(1, 10, 'Waiting', 'Cancelled', 'Check-in Error', 'TEST ONLY: Visit #10 was intentionally created to test the administrative check-in error resolution workflow. This was a simulated check-in, not an actual patient attendance.', 'HMS local testing session: Receptionist test check-in confirmation for Visit #10 and Administrator review confirming zero linked consultations.', 1, '2026-12-06 18:04:46'),
(2, 11, 'Waiting', 'Left Without Being Seen', 'Left Without Being Seen', 'TEST ONLY: Simulated patient departure before consultation for Visit #11. This fictional visit was created specifically to test the Left Without Being Seen resolution workflow. No real patient attended or departed.', 'TEST ONLY: Simulated patient departure before consultation for Visit #11. This fictional visit was created specifically to test the Left Without Being Seen resolution workflow. No real patient attended or departed.', 1, '2026-12-07 12:57:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `fk_audit_user` (`user_id`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`consultation_id`),
  ADD KEY `fk_consultations_patient` (`patient_id`),
  ADD KEY `fk_consultations_staff` (`staff_id`),
  ADD KEY `idx_consultations_visit_id` (`visit_id`);

--
-- Indexes for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD PRIMARY KEY (`availability_id`),
  ADD UNIQUE KEY `uq_doctor_day` (`staff_id`,`day_of_week`);

--
-- Indexes for table `nursing_observations`
--
ALTER TABLE `nursing_observations`
  ADD PRIMARY KEY (`observation_id`),
  ADD KEY `fk_observations_patient` (`patient_id`),
  ADD KEY `fk_observations_staff` (`staff_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD UNIQUE KEY `id_number` (`id_number`),
  ADD UNIQUE KEY `uq_patients_passport` (`passport_issuing_country`,`passport_number`);

--
-- Indexes for table `patient_visits`
--
ALTER TABLE `patient_visits`
  ADD PRIMARY KEY (`visit_id`),
  ADD KEY `fk_visit_receptionist` (`checked_in_by`),
  ADD KEY `idx_visit_patient` (`patient_id`),
  ADD KEY `idx_visit_date` (`check_in_at`),
  ADD KEY `idx_visit_status` (`visit_status`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `staff_id` (`staff_id`);

--
-- Indexes for table `visit_resolutions`
--
ALTER TABLE `visit_resolutions`
  ADD PRIMARY KEY (`resolution_id`),
  ADD UNIQUE KEY `uq_visit_resolutions_visit` (`visit_id`),
  ADD KEY `idx_visit_resolutions_user` (`resolved_by`),
  ADD KEY `idx_visit_resolutions_at` (`resolved_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=812;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `consultation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  MODIFY `availability_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `nursing_observations`
--
ALTER TABLE `nursing_observations`
  MODIFY `observation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `patient_visits`
--
ALTER TABLE `patient_visits`
  MODIFY `visit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `visit_resolutions`
--
ALTER TABLE `visit_resolutions`
  MODIFY `resolution_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `consultations`
--
ALTER TABLE `consultations`
  ADD CONSTRAINT `fk_consultations_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_consultations_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_consultations_visit` FOREIGN KEY (`visit_id`) REFERENCES `patient_visits` (`visit_id`) ON UPDATE CASCADE;

--
-- Constraints for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD CONSTRAINT `fk_availability_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON UPDATE CASCADE;

--
-- Constraints for table `nursing_observations`
--
ALTER TABLE `nursing_observations`
  ADD CONSTRAINT `fk_observations_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_observations_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON UPDATE CASCADE;

--
-- Constraints for table `patient_visits`
--
ALTER TABLE `patient_visits`
  ADD CONSTRAINT `fk_visit_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_visit_receptionist` FOREIGN KEY (`checked_in_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
