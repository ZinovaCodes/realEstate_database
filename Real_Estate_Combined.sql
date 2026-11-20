CREATE DATABASE real_estate_db;
USE real_estate_db;

CREATE TABLE tenant (
  tenant_id INT NOT NULL,
  tenant_name VARCHAR(100) NOT NULL,
  contact_number VARCHAR(20) NOT NULL,
  emirates_id VARCHAR(18) NOT NULL,
  PRIMARY KEY (tenant_id),
  UNIQUE (emirates_id)
);

CREATE TABLE property (
  property_id INT NOT NULL,
  property_name VARCHAR(100) NOT NULL,
  location VARCHAR(100) NOT NULL,
  number_of_bedrooms INT NOT NULL DEFAULT 0,
  market_rent DECIMAL(12,2) NOT NULL,
  availability VARCHAR(20) NOT NULL DEFAULT 'Available',
  PRIMARY KEY (property_id),
  CHECK (number_of_bedrooms >= 0),
  CHECK (market_rent > 0),
  CHECK (availability IN ('Available', 'Leased', 'Under Maintenance'))
);

CREATE TABLE contractor (
  contractor_id INT NOT NULL,
  contractor_name VARCHAR(100) NOT NULL,
  service_type VARCHAR(50) NOT NULL,
  contact_details VARCHAR(100) NOT NULL,
  rating INT NOT NULL,
  PRIMARY KEY (contractor_id),
  CHECK (rating >= 1 AND rating <= 5)
);

CREATE TABLE staff_member (
  staff_id INT NOT NULL,
  staff_name VARCHAR(100) NOT NULL,
  staff_role VARCHAR(50) NOT NULL,
  contact_info VARCHAR(100) NOT NULL,
  PRIMARY KEY (staff_id)
);

CREATE TABLE lease (
  lease_id INT NOT NULL,
  lease_type VARCHAR(20) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  annual_rent DECIMAL(12,2) NOT NULL,
  security_deposit DECIMAL(12,2) NOT NULL DEFAULT 0,
  tenant_id INT NOT NULL,
  property_id INT NOT NULL,
  PRIMARY KEY (lease_id),
  FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (property_id) REFERENCES property(property_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CHECK (lease_type IN ('Residential', 'Commercial')),
  CHECK (end_date > start_date),
  CHECK (annual_rent > 0),
  CHECK (security_deposit >= 0)
);

CREATE TABLE ejari_certificate (
  registration_number VARCHAR(30) NOT NULL,
  issue_date DATE NOT NULL,
  expiry_date DATE NOT NULL,
  lease_id INT NOT NULL,
  PRIMARY KEY (registration_number),
  UNIQUE (lease_id),
  FOREIGN KEY (lease_id) REFERENCES lease(lease_id) ON DELETE CASCADE ON UPDATE CASCADE,
  CHECK (expiry_date > issue_date)
);

CREATE TABLE payment (
  payment_id INT NOT NULL,
  category VARCHAR(30) NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  lease_id INT NOT NULL,
  PRIMARY KEY (payment_id),
  FOREIGN KEY (lease_id) REFERENCES lease(lease_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CHECK (category IN ('Rent', 'Security Deposit', 'Service Charge')),
  CHECK (amount > 0)
);

CREATE TABLE maintenance_request (
  maintenance_request_id INT NOT NULL,
  description VARCHAR(255) NOT NULL,
  due_date DATE NOT NULL,
  completion_status VARCHAR(20) NOT NULL DEFAULT 'Pending',
  property_id INT NOT NULL,
  staff_id INT NOT NULL,
  PRIMARY KEY (maintenance_request_id),
  FOREIGN KEY (property_id) REFERENCES property(property_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (staff_id) REFERENCES staff_member(staff_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CHECK (completion_status IN ('Pending', 'In Progress', 'Completed'))
);

-- M:N relationship between property and contractor
CREATE TABLE property_contractor (
  property_id INT NOT NULL,
  contractor_id INT NOT NULL,
  PRIMARY KEY (property_id, contractor_id),
  FOREIGN KEY (property_id) REFERENCES property(property_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (contractor_id) REFERENCES contractor(contractor_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO tenant VALUES (1, 'Ahmed Ali', '0501234567', '784199012345678');
INSERT INTO tenant VALUES (2, 'Sara Mohammed', '0502345678', '784199112345678');
INSERT INTO tenant VALUES (3, 'Omar Khalid', '0503456789', '784199212345678');
INSERT INTO tenant VALUES (4, 'Mariam Hassan', '0504567890', '784199312345678');
INSERT INTO tenant VALUES (5, 'Fatima Saeed', '0505678901', '784199412345678');
INSERT INTO tenant VALUES (6, 'Khalid Salem', '0506789012', '784199512345678');
INSERT INTO tenant VALUES (7, 'Noora Ahmed', '0507890123', '784199612345678');
INSERT INTO tenant VALUES (8, 'Hamad Rashid', '0508901234', '784199712345678');
INSERT INTO tenant VALUES (9, 'Aisha Nasser', '0509012345', '784199812345678');
INSERT INTO tenant VALUES (10, 'Salem Yousuf', '0500123456', '784199912345678');


INSERT INTO property VALUES (1, 'Villa 1', 'Sharjah', 3, 65000, 'Available');
INSERT INTO property VALUES (2, 'Apartment 2', 'Dubai', 2, 45000, 'Leased');
INSERT INTO property VALUES (3, 'Villa 3', 'Ajman', 4, 75000, 'Available');
INSERT INTO property VALUES (4, 'Apartment 4', 'Abu Dhabi', 1, 35000, 'Leased');
INSERT INTO property VALUES (5, 'Villa 5', 'Sharjah', 5, 90000, 'Available');
INSERT INTO property VALUES (6, 'Apartment 6', 'Dubai', 3, 60000, 'Under Maintenance');
INSERT INTO property VALUES (7, 'Villa 7', 'Ajman', 4, 80000, 'Available');
INSERT INTO property VALUES (8, 'Apartment 8', 'Sharjah', 2, 50000, 'Leased');
INSERT INTO property VALUES (9, 'Villa 9', 'Dubai', 6, 120000, 'Available');
INSERT INTO property VALUES (10, 'Apartment 10', 'Abu Dhabi', 2, 55000, 'Available');


INSERT INTO contractor VALUES (1, 'Al Noor Maintenance', 'Plumbing', '0501111111', 5);
INSERT INTO contractor VALUES (2, 'Smart Cooling', 'AC Repair', '0502222222', 4);
INSERT INTO contractor VALUES (3, 'Golden Cleaning', 'Cleaning', '0503333333', 5);
INSERT INTO contractor VALUES (4, 'Quick Fix Services', 'Electrical', '0504444444', 4);
INSERT INTO contractor VALUES (5, 'Al Saqr Technical', 'Plumbing', '0505555555', 3);
INSERT INTO contractor VALUES (6, 'Modern AC Services', 'AC Repair', '0506666666', 5);
INSERT INTO contractor VALUES (7, 'Bright Home Cleaning', 'Cleaning', '0507777777', 4);
INSERT INTO contractor VALUES (8, 'Power Line Services', 'Electrical', '0508888888', 5);
INSERT INTO contractor VALUES (9, 'Safe Building Care', 'Maintenance', '0509999999', 3);
INSERT INTO contractor VALUES (10, 'Future Property Services', 'Painting', '0501234567', 4);


INSERT INTO staff_member VALUES (1, 'Ahmed Hassan', 'Manager', '0501111111');
INSERT INTO staff_member VALUES (2, 'Sara Ali', 'Accountant', '0502222222');
INSERT INTO staff_member VALUES (3, 'Omar Khalid', 'Engineer', '0503333333');
INSERT INTO staff_member VALUES (4, 'Mariam Saeed', 'Receptionist', '0504444444');
INSERT INTO staff_member VALUES (5, 'Fatima Ahmed', 'Supervisor', '0505555555');
INSERT INTO staff_member VALUES (6, 'Khalid Salem', 'Technician', '0506666666');
INSERT INTO staff_member VALUES (7, 'Noora Hassan', 'Manager', '0507777777');
INSERT INTO staff_member VALUES (8, 'Hamad Rashid', 'Accountant', '0508888888');
INSERT INTO staff_member VALUES (9, 'Aisha Nasser', 'Engineer', '0509999999');
INSERT INTO staff_member VALUES (10, 'Salem Yousuf', 'Technician', '0501234567');


INSERT INTO lease VALUES (1, 'Residential', '2025-01-01', '2025-12-31', 50000, 5000, 1, 1);
INSERT INTO lease VALUES (2, 'Residential', '2025-02-01', '2026-01-31', 45000, 4500, 2, 2);
INSERT INTO lease VALUES (3, 'Commercial', '2025-03-01', '2026-02-28', 75000, 7500, 3, 3);
INSERT INTO lease VALUES (4, 'Residential', '2025-04-01', '2026-03-31', 35000, 3500, 4, 4);
INSERT INTO lease VALUES (5, 'Commercial', '2025-05-01', '2026-04-30', 90000, 9000, 5, 5);
INSERT INTO lease VALUES (6, 'Residential', '2025-06-01', '2026-05-31', 60000, 6000, 6, 6);
INSERT INTO lease VALUES (7, 'Residential', '2025-07-01', '2026-06-30', 80000, 8000, 7, 7);
INSERT INTO lease VALUES (8, 'Commercial', '2025-08-01', '2026-07-31', 50000, 5000, 8, 8);
INSERT INTO lease VALUES (9, 'Residential', '2025-09-01', '2026-08-31', 120000, 12000, 9, 9);
INSERT INTO lease VALUES (10, 'Commercial', '2025-10-01', '2026-09-30', 55000, 5500, 10, 10);


INSERT INTO ejari_certificate VALUES ('EJ-2025-001', '2025-01-05', '2025-12-31', 1);
INSERT INTO ejari_certificate VALUES ('EJ-2025-002', '2025-02-05', '2026-01-31', 2);
INSERT INTO ejari_certificate VALUES ('EJ-2025-003', '2025-03-05', '2026-02-28', 3);
INSERT INTO ejari_certificate VALUES ('EJ-2025-004', '2025-04-05', '2026-03-31', 4);
INSERT INTO ejari_certificate VALUES ('EJ-2025-005', '2025-05-05', '2026-04-30', 5);
INSERT INTO ejari_certificate VALUES ('EJ-2025-006', '2025-06-05', '2026-05-31', 6);
INSERT INTO ejari_certificate VALUES ('EJ-2025-007', '2025-07-05', '2026-06-30', 7);
INSERT INTO ejari_certificate VALUES ('EJ-2025-008', '2025-08-05', '2026-07-31', 8);
INSERT INTO ejari_certificate VALUES ('EJ-2025-009', '2025-09-05', '2026-08-31', 9);
INSERT INTO ejari_certificate VALUES ('EJ-2025-010', '2025-10-05', '2026-09-30', 10);


INSERT INTO payment VALUES (1, 'Rent', 50000, 1);
INSERT INTO payment VALUES (2, 'Security Deposit', 4500, 2);
INSERT INTO payment VALUES (3, 'Rent', 75000, 3);
INSERT INTO payment VALUES (4, 'Service Charge', 3500, 4);
INSERT INTO payment VALUES (5, 'Rent', 90000, 5);
INSERT INTO payment VALUES (6, 'Security Deposit', 6000, 6);
INSERT INTO payment VALUES (7, 'Rent', 80000, 7);
INSERT INTO payment VALUES (8, 'Service Charge', 5000, 8);
INSERT INTO payment VALUES (9, 'Rent', 120000, 9);
INSERT INTO payment VALUES (10, 'Rent', 55000, 10);


INSERT INTO maintenance_request VALUES (1, 'Water leakage in kitchen', '2025-11-10', 'Pending', 1, 1);
INSERT INTO maintenance_request VALUES (2, 'AC not working', '2025-11-12', 'In Progress', 2, 2);
INSERT INTO maintenance_request VALUES (3, 'Electrical problem', '2025-11-15', 'Completed', 3, 3);
INSERT INTO maintenance_request VALUES (4, 'Painting walls', '2025-11-18', 'Pending', 4, 4);
INSERT INTO maintenance_request VALUES (5, 'Broken door lock', '2025-11-20', 'In Progress', 5, 5);
INSERT INTO maintenance_request VALUES (6, 'Bathroom repair', '2025-11-22', 'Completed', 6, 6);
INSERT INTO maintenance_request VALUES (7, 'Window maintenance', '2025-11-25', 'Pending', 7, 7);
INSERT INTO maintenance_request VALUES (8, 'Plumbing issue', '2025-11-27', 'In Progress', 8, 8);
INSERT INTO maintenance_request VALUES (9, 'Elevator inspection', '2025-11-29', 'Completed', 9, 9);
INSERT INTO maintenance_request VALUES (10, 'Roof maintenance', '2025-11-30', 'Pending', 10, 10);


INSERT INTO property_contractor VALUES (1, 1);
INSERT INTO property_contractor VALUES (1, 2);
INSERT INTO property_contractor VALUES (2, 2);
INSERT INTO property_contractor VALUES (2, 3);
INSERT INTO property_contractor VALUES (3, 4);
INSERT INTO property_contractor VALUES (3, 5);
INSERT INTO property_contractor VALUES (4, 6);
INSERT INTO property_contractor VALUES (5, 7);
INSERT INTO property_contractor VALUES (6, 8);
INSERT INTO property_contractor VALUES (7, 9);

SELECT * FROM tenant;
SELECT * FROM property;
SELECT * FROM contractor;
SELECT * FROM staff_member;
SELECT * FROM lease;
SELECT * FROM ejari_certificate;
SELECT * FROM payment;
SELECT * FROM maintenance_request;
SELECT * FROM property_contractor;

-- Count the records in each table

SELECT COUNT(*) FROM tenant;
SELECT COUNT(*) FROM property;
SELECT COUNT(*) FROM contractor;
SELECT COUNT(*) FROM staff_member;
SELECT COUNT(*) FROM lease;
SELECT COUNT(*) FROM ejari_certificate;
SELECT COUNT(*) FROM payment;
SELECT COUNT(*) FROM maintenance_request;
SELECT COUNT(*) FROM property_contractor;



SELECT p.property_name, COUNT(DISTINCT pc.contractor_id) AS contractor_count
FROM property AS p
JOIN property_contractor AS pc ON p.property_id = pc.property_id
GROUP BY p.property_id, p.property_name
HAVING COUNT(DISTINCT pc.contractor_id) = (
 SELECT MAX(cnt) FROM (
  SELECT COUNT(DISTINCT contractor_id) AS cnt
  FROM property_contractor GROUP BY property_id
 ) AS totals
)
ORDER BY p.property_id;

CREATE OR REPLACE VIEW commercial_leases AS
SELECT lease_id, property_id FROM lease WHERE lease_type = 'Commercial';

SELECT p.property_name
FROM property AS p
JOIN commercial_leases AS cl ON cl.property_id = p.property_id
WHERE NOT EXISTS (
 SELECT 1 FROM lease AS l
 WHERE l.property_id = p.property_id AND l.lease_type <> 'Commercial'
)
GROUP BY p.property_id, p.property_name
ORDER BY p.property_id;

SELECT c.contractor_name, COUNT(DISTINCT pc.property_id) AS properties_serviced
FROM contractor AS c
JOIN property_contractor AS pc ON c.contractor_id = pc.contractor_id
GROUP BY c.contractor_id, c.contractor_name
HAVING COUNT(DISTINCT pc.property_id) >= 2
ORDER BY c.contractor_id;

SELECT lease_id, category, SUM(amount) AS total_amount
FROM payment
GROUP BY lease_id, category
ORDER BY lease_id, category;

SELECT s.staff_id, s.staff_name
FROM staff_member AS s
LEFT JOIN maintenance_request AS m ON m.staff_id = s.staff_id
WHERE m.maintenance_request_id IS NULL
ORDER BY s.staff_id;

