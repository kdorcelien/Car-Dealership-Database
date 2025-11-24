USE CarDealership;

-- 1. Get all dealerships
SELECT * FROM dealerships;

-- 2. Find all vehicles for a specific dealership
SELECT * FROM  vehicles v JOIN inventory i on (v.VIN = i.VIN) WHERE dealership_id = 5;

-- 3. Find a car by VIN
SELECT * FROM  vehicles WHERE VIN = 37846;

-- 4. Find the dealership where a certain car is located, by VIN
SELECT * FROM  dealerships d 
JOIN inventory i on  (d.dealership_id = i.dealership_id) 
WHERE VIN = 37846;

-- 5. Find all Dealerships that have a certain car type (i.e. Red Ford Mustang)
SELECT * FROM  dealerships d 
JOIN inventory i on  (d.dealership_id = i.dealership_id) 
JOIN vehicles v ON (i.VIN = v.VIN) 
WHERE MAKE LIKE "%Toyota%";


-- 6. Get all sales information for a specific dealer for a specific date range
SELECT * FROM  sales_contracts sc
JOIN vehicles v ON (sc.VIN = v.VIN)
JOIN inventory i on  (v.VIN = i.VIN) 
JOIN dealerships d ON (i.dealership_id = d.dealership_id)
 WHERE d.dealership_id = 4
  AND sc.contractDate BETWEEN '2025-01-19' and '2025-02-02' ;
	   