-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 01:33 PM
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
(1, 1, 'Created user account', 'User', 4, '2026-12-17 11:37:18'),
(2, 1, 'Created user account', 'User', 2, '2026-12-17 11:44:52'),
(3, 1, 'Created user account', 'User', 3, '2026-12-17 11:50:07'),
(4, 1, 'Registered new staff member', 'Staff', 3, '2026-12-17 11:59:06'),
(5, 1, 'Created user account', 'User', 4, '2026-12-17 12:00:01'),
(6, 1, 'Registered new staff member', 'Staff', 4, '2026-12-17 12:11:12'),
(7, 1, 'Created user account', 'User', 5, '2026-12-17 12:11:43');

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
(3, 'Julia', 'Manfredi', 'Receptionist', 'Active', NULL, NULL, '0000000002', NULL, '2026-12-17 11:59:06');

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
(2, 1, '@drsmith', '$2y$10$qXLLQkhsUz5HEXRbZLoGr.0SMR7n7IxUuuiA7u.0CIo/cQt/HtF5S', 'Doctor', 'Active', '2026-12-17 11:44:52', 0),
(3, 2, '@mjohnson', '$2y$10$USW9APRpeOm/45u4q53Mw.Ur7mLb/l8h6Gryxao8iCLFMEEhvCEzq', 'Nurse', 'Active', '2026-12-17 11:50:06', 0),
(4, 3, '@manfredi', '$2y$10$PYjCccE0buc7i8lti68Tc.LhuwXOxC4Brb6OUxIlHKT595/5t.oHK', 'Receptionist', 'Active', '2026-12-17 12:00:01', 0);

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
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `consultation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  MODIFY `availability_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `nursing_observations`
--
ALTER TABLE `nursing_observations`
  MODIFY `observation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patient_visits`
--
ALTER TABLE `patient_visits`
  MODIFY `visit_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `visit_resolutions`
--
ALTER TABLE `visit_resolutions`
  MODIFY `resolution_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
