-- Create Customers table with basic customer details
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    email VARCHAR(255),
    phone_number VARCHAR(15),
    address VARCHAR(500),
    registration_date DATETIME
);

-- Insert some sample customer records
INSERT INTO Customers VALUES 
(1, 'Alif Ruslan', 'alifruslan@gmail.com', '01912813913', '123 Elm St', '2025-05-06 11:00:00'),
(2, 'Nadeem Ahmed', 'nadeemahmed@gmail.com', '01912092464', '456 Oak St', '2024-02-15 10:30:00'),
(3, 'Baivab Das', 'baivabdas@gmail.com', '01963325240', '789 Pine St', '2023-03-20 11:45:00'),
(4, 'Ishika IME', 'imeishika@gmail.com', '01360321346', 'Agargoan,Dhaka', '2022-03-25 01:00:00');

-- Select all customers
Select * From Customers;

-- Select customer with customer_id = 1
Select *From Customers where customer_id=1;

-- Select customer with specific phone number and address
Select * from Customers where phone_number='01963325240' and address='789 Pine St';

-- Create Users table, similar to Customers but with DOB and different columns
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(255),
    email VARCHAR(255),
    phone_number VARCHAR(15),
    address VARCHAR(500),
    dob DATE,
    registration_date DATETIME
);

-- Insert sample users with DOB
INSERT INTO Users VALUES 
(1, 'Alif Ruslan', 'alifruslan@gmail.com', '01912813913', '123 Elm St', '1996-01-01','2025-05-06 11:00:00'),
(2, 'Nadeem Ahmed', 'nadeemahmed@gmail.com', '01912092464', '456 Oak St','1971-12-16' ,'2024-02-15 10:30:00'),
(3, 'Baivab Das', 'baivabdas@gmail.com', '01963325240', '789 Pine St', '1987-05-29','2023-03-20 11:45:00'),
(4, 'Ishika IME', 'imeishika@gmail.com', '01360321346', 'Agargoan,Dhaka','1997-05-27', '2022-03-25 01:00:00');

-- Select users ordered by DOB ascending
Select * From Users order by dob asc; 

-- Select users ordered by user_name ascending
Select * From Users order by user_name asc;

-- Create Products table linked to Users via user_id
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    user_id INT not NULL,
    category VARCHAR(50),
    model_name VARCHAR(255),
    variant VARCHAR(100),
    color VARCHAR(100),
    price DECIMAL(10, 2),
    purchase_date DATETIME,
    warranty_period INT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Insert product records with user references
INSERT INTO Products VALUES 
(01, '1', 'Smartphone', 'iPhone 16 Pro', '256GB', 'Deep Purple', 1699.00, '2023-05-20 14:30:00', 24),
(02, '2', 'Smartphone', 'iPhone 14 Pro', '256GB', 'Deep Purple', 1199.00, '2023-05-20 14:30:00', 24),
(03, '3', 'Smartphone', 'iPhone 13', '128GB', 'Midnight', 899.00, '2023-06-12 16:00:00', 12),
(04, '4', 'Smartphone', 'iPhone 15', '128GB', 'Blue', 999.00, '2023-09-25 11:00:00', 24);

-- Select all products
Select * From Products;

-- Join Users and Products tables to get combined information
Select * From Users,Products;

-- Select model names of products where user's address contains 'Dhaka'
SELECT model_name
FROM Products
WHERE user_id IN (
    SELECT user_id
    FROM Users
    WHERE address LIKE '%Dhaka%'
);

-- Create Purchases table linked to Customers and Products
CREATE TABLE Purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    purchase_date DATETIME,
    total_price DECIMAL(10, 2),
    payment_status VARCHAR(50),
    payment_method VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert purchase records
INSERT INTO Purchases VALUES 
(1, 1, 1, '2023-02-15 10:15:00', 1509.99, 'Paid', 'Credit Card'),
(2, 2, 2, '2023-03-10 11:30:00', 1299.00, 'Paid', 'Check'),
(3, 3, 3, '2023-03-10 11:30:00', 1299.00, 'Paid', 'Debit Card'),
(4, 4, 4, '2023-04-05 12:15:00', 699.99, 'Pending', 'Cash');

-- Select all purchases
Select * From Purchases;

-- Select purchases where payment method is not 'Cash'
Select * From Purchases where Not payment_method ='Cash'; 

-- Select purchases where customer_id is NOT between 3 and 4 (i.e., exclude 3 and 4)
SELECT * FROM Purchases WHERE customer_id NOT BETWEEN 3 AND 4;

-- Create Warranty table linked to Purchases
CREATE TABLE Warranty (
    warranty_id INT PRIMARY KEY,
    purchase_id INT,
    warranty_period INT,
    return_status VARCHAR(50),
    return_reason VARCHAR(255),
    FOREIGN KEY (purchase_id) REFERENCES Purchases(purchase_id)
);

-- Insert warranty records
INSERT INTO Warranty VALUES 
(1, 1, 24, 'Not Returned', NULL),
(2, 2, 12, 'Returned', 'Battery issue'),
(3, 3, 18, 'Not Returned', NULL),
(4, 4, 24, 'Returned', 'Display flickering');

-- Select all warranty records
SELECT * FROM Warranty;

-- Select warranties with specific return reasons
SELECT * From Warranty where return_reason = 'Battery issue' or return_reason = 'Display flickering';

-- Select warranties with warranty period between 18 and 24 months inclusive
SELECT * FROM Warranty where warranty_period>=18 and warranty_period<=24;

-- Create Inventory table linked to Products
CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    quantity_in_stock INT,
    restock_date DATETIME,
    store_location VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert inventory data
INSERT INTO Inventory VALUES 
(1, 1, 20, '2023-03-01 12:00:00', 'Warehouse A'),
(2, 2, 15, '2023-04-01 13:00:00', 'Warehouse B'),
(3, 3, 10, '2023-05-01 14:00:00', 'Warehouse C'),
(4, 4, 25, '2024-01-10 11:00:00', 'Warehouse D');

-- View inventory
Select * From Inventory;

-- Add a new column supplier_name to Inventory table
ALTER TABLE Inventory ADD supplier_name VARCHAR(255);

-- Check updated Inventory table structure
Select * From Inventory;

-- Update supplier_name for some records
UPDATE Inventory SET supplier_name = 'Apple Inc.' WHERE inventory_id IN (1, 2, 3);

-- Change the order of columns: move product_id after quantity_in_stock
ALTER TABLE Inventory
MODIFY column product_id INT after quantity_in_stock;

-- View updated Inventory structure
Select * From Inventory;

-- Remove supplier_name column from Inventory table
ALTER TABLE Inventory
DROP COLUMN supplier_name;

-- View Inventory after dropping column
Select * From Inventory;

-- Create ServiceRepairHistory table linked to Products and Warranty
CREATE TABLE ServiceRepairHistory (
    service_id INT PRIMARY KEY,
    product_id INT,
    warranty_id INT,
    service_date DATETIME,
    service_type VARCHAR(100),
    service_description TEXT,
    service_cost DECIMAL(10, 2),
    service_provider VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (warranty_id) REFERENCES Warranty(warranty_id)
);

-- Insert service and repair history records
INSERT INTO ServiceRepairHistory VALUES 
(1, 1, 1, '2024-02-01 14:00:00', 'Screen Replacement', 'Cracked screen replaced', 150.00, 'Samsung Service Center'),
(2, 2, 2, '2024-03-05 15:30:00', 'Battery Replacement', 'Replaced faulty battery', 120.00, 'Dell Service Hub'),
(3, 3, 3, '2024-04-10 16:00:00', 'Software Update', 'Updated to latest iPadOS', 0.00, 'Apple Store'),
(4, 4, 4, '2024-05-02 11:20:00', 'Camera Replacement', 'Rear camera module replaced due to focus issue', 180.00, 'Apple Authorized Service Center');

-- View service history
Select * From ServiceRepairHistory;

-- Create a duplicate table of ServiceRepairHistory (backup)
CREATE table duplicate_ServiceRepairHistory as
SELECT * FROM ServiceRepairHistory;

-- Drop the duplicate table to clean up
DROP table duplicate_ServiceRepairHistory;

-- View ServiceRepairHistory again after dropping duplicate
Select * From ServiceRepairHistory;

-- Create SecuritySettings table linked to Products
CREATE TABLE SecuritySettings (
    security_id INT PRIMARY KEY,
    product_id INT,
    encryption BOOLEAN,
    passcode_enabled BOOLEAN,
    two_factor_enabled BOOLEAN,
    last_backup_date DATETIME,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert security settings for devices
INSERT INTO SecuritySettings VALUES 
(1, 1, TRUE, TRUE, TRUE, '2024-04-01 18:30:00'),
(2, 2, TRUE, FALSE, TRUE, '2024-03-28 17:00:00'),
(3, 3, FALSE, TRUE, FALSE, '2024-04-15 19:45:00'),
(4, 4, TRUE, TRUE, FALSE, '2024-04-20 08:00:00');

-- View security settings
Select * From  SecuritySettings;

-- Create DeviceAnalytics table to store usage stats linked to Products (devices)
CREATE TABLE DeviceAnalytics (
    analytics_id INT PRIMARY KEY,
    device_id INT,
    screen_time INT,
    storage_usage INT,
    app_usage TEXT,
    FOREIGN KEY (device_id) REFERENCES Products(product_id)
);

-- Insert sample device analytics data
INSERT INTO DeviceAnalytics VALUES 
(1, 1, 300, 64000, 'YouTube: 2h, Instagram: 1.5h, Gmail: 30min'),
(2, 2, 480, 256000, 'Chrome: 3h, VSCode: 2h, Zoom: 1h'),
(3, 3, 150, 128000, 'Safari: 1h, Notes: 30min, Kindle: 1h'),
(4, 4, 360, 512000, 'Netflix: 2h, Spotify: 1h, Messages: 1h');

-- View device analytics
Select * From DeviceAnalytics;

-- Join SecuritySettings with ServiceRepairHistory on product_id
-- To get security info and corresponding repair history for each product
SELECT 
    s.product_id,
    s.encryption,
    s.passcode_enabled,
    s.two_factor_enabled,
    s.last_backup_date,
    r.service_type,
    r.service_date
FROM SecuritySettings s
JOIN ServiceRepairHistory r
    ON s.product_id = r.product_id;
