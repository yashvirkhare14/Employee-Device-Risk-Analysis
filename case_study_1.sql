-- ========================================
-- DOMAIN: Cybersecurity Incident Tracking
-- ========================================

-- ---------- DDL Command ----------

# Creating DataBase
CREATE DATABASE IF NOT EXISTS cyber_db;
USE cyber_db;

# Creating Table 1
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name        VARCHAR(40) NOT NULL,
    department  VARCHAR(20) NOT NULL,
    city        VARCHAR(20),
    join_date   DATE
);

# Creating Table 2
CREATE TABLE devices (
    device_id     INT PRIMARY KEY,
    employee_id   INT NOT NULL,
    device_type   VARCHAR(20),
    os            VARCHAR(20),
    antivirus     VARCHAR(10),
    purchase_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


# Alter Command
ALTER TABLE employees 
    MODIFY name VARCHAR(100);

# Creating Table 4
CREATE TABLE temp_log (id INT);

# Drop table 4
DROP TABLE temp_log;


-- ---------- DML Command ----------

# Insert the values on Table 1 
INSERT INTO employees VALUES
(1,'Aditya Kulkarni','IT','Pune','2022-03-14'),
(2,'Meera Nair','HR','Mumbai','2021-07-01'),
(3,'Karan Malhotra','Finance','Delhi','2020-11-23'),
(4,'Sakshi Pawar','IT','Pune','2023-01-09'),
(5,'Imran Shaikh','Sales','Mumbai','2022-08-17'),
(6,'Divya Iyer','Finance','Chennai','2021-02-05'),
(7,'Nikhil Bhosale','Sales','Pune','2024-04-22'),
(8,'Ritu Agarwal','HR','Delhi','2023-09-12'),
(9,'Farhan Ali','Marketing','Hyderabad','2022-12-01'),
(10,'Tanvi Deshmukh','IT','Nagpur','2024-06-18'),
(11,'Suresh Menon','Marketing','Chennai','2020-05-30'),
(12,'Pallavi Ghosh','Finance','Kolkata','2025-01-20');

# Insert the values on Table 2
INSERT INTO devices VALUES
(101,1,'Laptop','Linux','Active','2023-02-10'),
(102,2,'Desktop','Windows','Expired','2021-07-05'),
(103,3,'Laptop','Windows','Active','2022-01-15'),
(104,4,'Laptop','macOS','Active','2023-01-12'),
(105,5,'Mobile','Android','Expired','2022-09-01'),
(106,6,'Desktop','Windows','Active','2021-03-11'),
(107,7,'Laptop','Windows','Expired','2024-04-25'),
(108,8,'Laptop','macOS','Active','2023-09-20'),
(109,9,'Mobile','iOS','Active','2024-02-14'),
(110,10,'Server','Linux','Active','2024-07-01'),
(111,11,'Laptop','Windows','Expired','2020-06-08'),
(112,12,'Desktop','Windows','Active','2025-01-25'),
(113,3,'Mobile','Android','Active','2023-05-19');


#  INSERT, UPDATE, DELETE demonstration
INSERT INTO employees VALUES
(13,'Vivek Ghosh','IT','Pune','2025-01-20');

-- safe mode code 
SET SQL_SAFE_UPDATES = 0;

UPDATE employees SET department = 'HR' WHERE employee_id = '13';
DELETE FROM employees WHERE employee_id = 13;

SELECT * FROM employees;


-- =====================================================
-- CASE STUDY 1: Employee and Device Risk Analysis
-- =====================================================

-- Q1. Display devices whose antivirus has expired.
SELECT * 
FROM devices 
WHERE antivirus = 'Expired';

-- Q2. Count employees in each department.
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- Q3. Show each employee with their devices.
SELECT e.name, e.department, d.device_type, d.os
FROM employees e
JOIN devices d 
    ON e.employee_id = d.employee_id;

-- Q4. Find employees who own more than one device.
SELECT e.name, COUNT(*) AS device_count
FROM employees e
JOIN devices d
    ON e.employee_id = d.employee_id
GROUP BY e.employee_id, e.name
HAVING COUNT(*) > 1;

-- Q5. Count devices by operating system.
SELECT os, COUNT(*) AS total_devices
FROM devices
GROUP BY os 
ORDER BY total_devices DESC;

-- Q6. Find devices that never had an incident.
SELECT d.device_id, d.device_type, d.os
FROM devices d
LEFT JOIN incidents i 
    ON d.device_id = i.device_id
WHERE i.incident_id IS NULL;

-- Q7. Show employees whose devices have expired antivirus.
SELECT e.name, e.department, d.device_type, d.os
FROM employees e
JOIN devices d 
    ON e.employee_id = d.employee_id
WHERE d.antivirus = 'Expired'
ORDER BY e.name;

-- Q8. Count expired antivirus devices in each department.
SELECT e.department, COUNT(*) AS expired_devices
FROM employees e
JOIN devices d 
    ON e.employee_id = d.employee_id
WHERE d.antivirus = 'Expired'
GROUP BY e.department
ORDER BY expired_devices DESC, e.department;

-- Q9. Find employees with a device purchased after 2023.
SELECT name, department
FROM employees
WHERE employee_id IN (
    SELECT employee_id 
    FROM devices
    WHERE purchase_date > '2023-12-31')
ORDER BY name;

-- Q10. Count each device type in every department 
SELECT e.department, d.device_type, COUNT(*) AS total FROM employees e
JOIN devices d 
    ON e.employee_id = d.employee_id
GROUP BY e.department, d.device_type
ORDER BY e.department, d.device_type;

