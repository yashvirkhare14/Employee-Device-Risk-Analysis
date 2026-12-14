# 🔐 Employee and Device Risk Analysis

A simple SQL case study using MySQL

## 📌 Project Overview
  - This project studies employee, device and incident data to find security risks in a company.
  - It uses three related tables to see who holds which device, whether its antivirus is current and which devices have had incidents.
    
🎯 Project Objectives
  - Create a database with three related tables.
  - Insert, update and delete records.
  - Find devices with expired antivirus.
  - Find devices that never had an incident.

## 🛠️ Skills & Tools Used
  - SQL (MySQL)
  - DDL and DML Commands
  - Joins
  - GROUP BY and HAVING
  - Subquery

## 📂 Dataset Information
  - Database Name: cyber_db
  - Tables: employees, devices, incidents
  - Records: 12 employees, 13 devices, 14 incidents
  - Relationship: One employee can own many devices, and one device can have many incidents.
  - Note: The incident records are illustrative sample data.

## 🔍 Project Workflow
  - Database Creation: Created the database and three tables with primary and foreign keys.
  - Data Insertion: Added the records and practised INSERT, UPDATE and DELETE.
  - Data Analysis: Used filters, joins, grouping and a subquery to study the data.

## 🖼️ Output

1. Employees with Expired Antivirus
<img width="449" height="146" alt="image" src="https://github.com/user-attachments/assets/c35b910e-786b-43b3-957e-df7d95d822a3" />


2. Devices by Operating System
<img width="218" height="175" alt="image" src="https://github.com/user-attachments/assets/f165398c-6dfb-4922-b402-03acc36359e3" />


 3. Expired Antivirus by Department
<img width="263" height="117" alt="image" src="https://github.com/user-attachments/assets/0b4cd27c-c570-4065-b8dc-221f3272c4a6" />


4. Devices Without Any Incident
<img width="306" height="146" alt="image" src="https://github.com/user-attachments/assets/f6005df5-2a37-4562-a5ab-244cb0b96efd" />



## 📊 Key Insights
  1. 4 of the 13 devices have expired antivirus.
  2. Sales has the most expired devices, with 2.
  3. Windows is the most common operating system, with 6 devices.
  4. devices never had an incident.

## ✅ Final Conclusion

This project used SQL to study employee, device and incident data. The results show that expired antivirus is a clear risk, so the team should renew it, starting with Sales.

