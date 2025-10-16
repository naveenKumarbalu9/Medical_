-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2025 at 05:41 PM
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
-- Database: `medical_prescription_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `extracted_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `user_id`, `filename`, `extracted_text`, `created_at`) VALUES
(1, 1, '20250326_092427_temp_20250309_102559_temp_20250309_101337_2.jpeg', '- **Patient\'s full name:** Rajesh Kumar\n- **Patient\'s age and gender:** Not available\n- **Doctor\'s full name and license number:** Dr. Upendra Sharma, RMC No.- 11183\n- **Prescription date:** 16/9/15 and 23/9/15 (two dates present, likely indicating follow-up)\n- **Medications with name, dosage, frequency, and duration:**\n    - C. Aspirin 100mg, 1 tablet daily, 10 days\n    - Folvite 5mg, 1 tablet daily\n    - (Second prescription) C. Aspirin 100mg, 1 tablet\n    - (Second prescription) Folvite 5mg, 1 tablet daily\n    - (Second prescription) 6 units of RDP\n- **Additional notes or instructions:** Patient was counseled regarding disease prognosis and management. Options discussed:  Allogenic Bone Marrow Transplantation, Anti A1b, and cyclosporine. They will decide and let the doctor know. CXR and CBC are also mentioned in the second prescription.', '2025-03-26 16:24:35'),
(2, 2, '20250326_093823_temp_20250309_102559_temp_20250309_101337_2.jpeg', '- **Patient\'s full name:** Rajesh Kumar\n- **Patient\'s age and gender:** Not available\n- **Doctor\'s full name and license number:** Dr. Upendra Sharma, RMC No.- 11183\n- **Prescription date:** 16/9/15\n- **Medications with name, dosage, frequency, and duration:**\n    * C. Aspirin 100mg, 1 tablet, OD (once daily), 10 days\n    * Folvite 5mg, OD (once daily), 10 days\n    * Second prescription (23/9/15): Same as above, but also mentions 6 units of RDP (details not specified) and a possible Ccm injection, also with details not specified. \n- **Additional notes or instructions:** Pt. (Patient) was counselled regarding the disease prognosis and management. Options include Allogenic Bone Marrow Transplantation, Anti A1b, and cyclosporine. They will decide and let us know. CXR (Chest X-ray) is also mentioned.', '2025-03-26 16:38:46'),
(3, 2, '20250326_093907_temp_20250309_101446_2.jpeg', '- **Patient\'s full name:** Rajesh Kumar\n- **Patient\'s age and gender:** Not available\n- **Doctor\'s full name and license number:** Dr. Upendra Sharma, RMC No.- 11183\n- **Prescription date:** 16/9/15 and 23/9/15\n- **Medications with name, dosage, frequency, and duration:**\n    - C. Aspirin 100mg, 1 tablet daily, 10 days\n    - Folvite 5mg, 1 tablet daily\n    - C. Aspirin 100mg, 1 tablet daily, 10 days (second prescription)\n- **Additional notes or instructions:**  Pt. relatives counseled regarding disease prognosis and management.  Options:\n    1) Allogenic Bone Marrow Transplantation\n    2) Antithymocyte Globulin (ATG)\n    3) Cyclosporine\n    They will decide and let us know.\n    6 units of RDP, CXR\n\n', '2025-03-26 16:39:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'mani', 'mani123@gmail.com', 'pbkdf2:sha256:260000$1lAN03yYC6r8EywV$f86189b078abe53c5ff500feac134f950f50388a5c9c5056e3430a1afbe08ce7', '2025-03-26 16:24:00'),
(2, 'naveen', 'naveen123@gmail.com', 'pbkdf2:sha256:260000$Z5j01Lx6xoOf14yq$c9e1af898974a131264cf966c5eb59c20e5c6eb383ff76f5659c3196e7c779ac', '2025-03-26 16:37:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
