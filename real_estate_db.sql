-- Real Estate Property Management Database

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