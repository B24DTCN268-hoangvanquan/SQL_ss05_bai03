CREATE DATABASE driver_db;
USE driver_db;

CREATE TABLE drivers (
    driveID INT PRIMARY KEY,
    driverName VARCHAR(255) NOT NULL,
    status VARCHAR(255) NOT NULL,
    trustScore INT NOT NULL CHECK (trustScore > 0),
    distancesKM DECIMAL(3,1) NOT NULL
);

INSERT INTO drivers VALUES
(1, 'Tài xế 1', 'AVAILABLE', 88, 2.4),
(2, 'Tài xế 2', 'BUSY', 91, 1.8),
(3, 'Tài xế 3', 'AVAILABLE', 84, 3.2),
(4, 'Tài xế 4', 'AVAILABLE', 97, 1.1),
(5, 'Tài xế 5', 'SUSPENDED', 86, 0.9),
(6, 'Tài xế 6', 'AVAILABLE', 80, 1.6),
(7, 'Tài xế 7', 'AVAILABLE', 93, 1.1),
(8, 'Tài xế 8', 'AVAILABLE', 72, 2.7),
(9, 'Tài xế 9', 'AVAILABLE', 89, 1.4),
(10, 'Tài xế 10', 'OFFLINE', 95, 0.5);

SELECT * FROM drivers
WHERE status = 'AVAILABLE' AND trustScore >= 80
ORDER BY distancesKM ASC, trustScore DESC;