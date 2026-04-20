create database bai3Ss5;
use bai3Ss5;

CREATE TABLE `Drivers` (
  `driver_id` INT AUTO_INCREMENT PRIMARY KEY,
  `driver_name` VARCHAR(100) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  `trust_score` INT NOT NULL,
  `distance_km` DECIMAL(5,2) NOT NULL,
  
  -- Chặn từ gốc: Điểm uy tín không được là số âm
  CONSTRAINT `chk_trust_score_positive` CHECK (`trust_score` >= 0)
);
INSERT INTO `Drivers` (`driver_name`, `status`, `trust_score`, `distance_km`) VALUES
('Tài xế A', 'AVAILABLE', 90, 1.5),  
('Tài xế B', 'AVAILABLE', 95, 1.5), 
('Tài xế C', 'AVAILABLE', 85, 1.0), 
('Tài xế D', 'OFFLINE', 99, 0.5),   
('Tài xế E', 'AVAILABLE', 70, 2.0);  
SELECT `driver_id`, `driver_name`, `status`, `trust_score`, `distance_km`
FROM `Drivers`
WHERE `status` = 'AVAILABLE' 
  AND `trust_score` >= 80  
ORDER BY 
  `distance_km` ASC, 
  `trust_score` DESC;
