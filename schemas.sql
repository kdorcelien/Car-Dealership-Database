CREATE DATABASE cardealership;

CREATE TABLE `dealerships` (
  `dealership_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `phone` varchar(12) DEFAULT NULL,
  PRIMARY KEY (`dealership_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO dealerships (dealership_id, name, address, phone) 
VALUES (1, 'D & B Used Cars', '111 Old Benbrook Rd', '817-555-5555');

INSERT INTO dealerships (dealership_id, name, address, phone) 
VALUES (2, 'Metro Auto Mall', '2450 West Creek Blvd', '214-555-9823');

INSERT INTO dealerships (dealership_id, name, address, phone) 
VALUES (3, 'Lone Star Motors', '8921 Keller Springs Rd', '972-555-4411');

INSERT INTO dealerships (dealership_id, name, address, phone) 
VALUES (4, 'Redline Auto Group', '5100 Arlington Heights Dr', '469-555-7732');

INSERT INTO dealerships (dealership_id, name, address, phone) 
VALUES (5, 'Summit Auto Center', '3301 Fairway Park Dr', '682-555-2299');




CREATE TABLE `inventory` (
  `dealership_id` int DEFAULT NULL,
  `VIN` int NOT NULL,
  PRIMARY KEY (`VIN`),
  KEY `dealership_id` (`dealership_id`),
  CONSTRAINT `fk_inventory_vehicle` FOREIGN KEY (`VIN`) REFERENCES `vehicles` (`VIN`) ON DELETE CASCADE,
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`dealership_id`) REFERENCES `dealerships` (`dealership_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO inventory (dealership_id, VIN) VALUES (1, 49210);
INSERT INTO inventory (dealership_id, VIN) VALUES (2, 33777);
INSERT INTO inventory (dealership_id, VIN) VALUES (3, 52433);


CREATE TABLE `lease_contracts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `VIN` int DEFAULT NULL,
  `leaseFee` decimal(10,2) DEFAULT NULL,
  `contractDate` date DEFAULT NULL,
  `customerName` varchar(100) DEFAULT NULL,
  `monthlyPayment` decimal(10,2) DEFAULT NULL,
  `leaseTermMonths` int DEFAULT NULL,
  `customerEmail` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `VIN` (`VIN`),
  CONSTRAINT `lease_contracts_ibfk_1` FOREIGN KEY (`VIN`) REFERENCES `vehicles` (`VIN`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO lease_contracts (id, VIN, leaseFee, contractDate, customerName, monthlyPayment, leaseTermMonths, customerEmail)
VALUES (1, 37846, 1015.00, '2025-02-01', 'John Miller', 420.00, 36, 'john.miller@example.com');


INSERT INTO lease_contracts VALUES
(4, 49210, 826.00, '2025-02-01', 'Emily Chen', 350.00, 36, 'emily.chen@example.com');

INSERT INTO lease_contracts VALUES
(5, 31025, 1386.00, '2025-02-01', 'Michael Brown', 540.00, 36, 'michael.brown@example.com');


CREATE TABLE `sales_contracts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `VIN` int DEFAULT NULL,
  `salesTax` decimal(10,2) DEFAULT NULL,
  `recordingFee` decimal(10,2) DEFAULT NULL,
  `processingFee` decimal(10,2) DEFAULT NULL,
  `isFinanced` tinyint(1) DEFAULT NULL,
  `contractDate` date DEFAULT NULL,
  `customerName` varchar(100) DEFAULT NULL,
  `customerEmail` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `VIN` (`VIN`),
  CONSTRAINT `sales_contracts_ibfk_1` FOREIGN KEY (`VIN`) REFERENCES `vehicles` (`VIN`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO sales_contracts 
VALUES (1, 33777, 1420.00, 95.00, 300.00, TRUE, '2025-02-10', 'Sophia Martinez', 'sophia.martinez@example.com');

INSERT INTO sales_contracts 
VALUES (2, 34618, 960.00, 75.00, 250.00, FALSE, '2025-02-10', 'Henry White', 'henry.white@example.com');

INSERT INTO sales_contracts 
VALUES (3, 66142, 1505.00, 110.00, 295.00, TRUE, '2025-02-10', 'Anna Green', 'anna.green@example.com');

INSERT INTO sales_contracts 
VALUES (4, 92744, 2180.00, 120.00, 350.00, TRUE, '2025-02-10', 'Jacob King', 'jacob.king@example.com');

INSERT INTO sales_contracts 
VALUES (5, 93488, 1875.00, 105.00, 330.00, FALSE, '2025-02-10', 'Ava Wilson', 'ava.wilson@example.com');

CREATE TABLE `vehicles` (
  `VIN` int NOT NULL,
  `MAKE` varchar(50) DEFAULT NULL,
  `MODEL` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `SOLD` varchar(12) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `year` int DEFAULT NULL,
  PRIMARY KEY (`VIN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (37846, 'Toyota', 'Camry', 'Silver', '', 14500.00, 2018);

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (49210, 'Nissan', 'Altima', 'White', '', 11800.00, 2016);

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (31025, 'BMW', '3 Series', 'Gray', '', 19800.00, 2018);

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (33777, 'Dodge', 'Charger', 'Black', '', 17500.00, 2018);

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (34618, 'Kia', 'Optima', 'White', '', 11000.00, 2016);

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (66142, 'Subaru', 'Outback', 'Green', '', 16800.00, 2017);

INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (92744, 'Jeep', 'Grand Cherokee', 'Gray', '', 24500.00, 2019);


INSERT INTO vehicles (VIN, MAKE, MODEL, color, SOLD, price, year)
VALUES (93488, 'Audi', 'A4', 'Silver', '', 21000.00, 2018);


