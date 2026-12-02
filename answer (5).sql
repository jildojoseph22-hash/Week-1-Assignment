-- ==========================================
-- WEEK 1 MYSQL DATABASE ASSIGNMENT
-- Project: Okurang Smart Saloon Management
-- Author: Joseph Okurang Jildo
-- ==========================================

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS okurang_smart_saloon;

-- 2. Select the database
USE okurang_smart_saloon;

-- 3. Create Customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    gender VARCHAR(20)
);

-- 4. Create Services table
CREATE TABLE IF NOT EXISTS services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- 5. Create Appointments table
CREATE TABLE IF NOT EXISTS appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    service_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- 6. Create Payments table
CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    payment_method VARCHAR(50),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- 7. Insert sample customers
INSERT INTO customers (full_name, phone_number, gender)
VALUES
('John Peter', '0712345678', 'Male'),
('David James', '0723456789', 'Male'),
('Mary Joseph', '0734567890', 'Female');

-- 8. Insert salon services
INSERT INTO services (service_name, price)
VALUES
('Hair Cutting', 100.00),
('Hair Shaving', 50.00),
('Hair Styling', 200.00);

-- 9. Insert sample appointments
INSERT INTO appointments
(customer_id, service_id, appointment_date, appointment_time)
VALUES
(1, 1, '2026-12-03', '10:00:00'),
(2, 2, '2026-12-03', '11:00:00'),
(3, 3, '2026-12-04', '14:00:00');

-- 10. Insert sample payments
INSERT INTO payments
(appointment_id, amount, payment_date, payment_method)
VALUES
(1, 100.00, '2026-12-03', 'Cash'),
(2, 50.00, '2026-12-03', 'M-Pesa'),
(3, 200.00, '2026-12-04', 'Cash');

-- 11. Display all customers
SELECT * FROM customers;

-- 12. Display all salon services
SELECT * FROM services;

-- 13. Display all appointments
SELECT * FROM appointments;

-- 14. Display all payments
SELECT * FROM payments;
