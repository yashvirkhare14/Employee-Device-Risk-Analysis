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
  - Employees with Expired Antivirus
<img width="994" height="352" alt="image" src="https://github.com/user-attachments/assets/eec276f5-758b-4d2a-9191-894cd2ffe6a1" />

  - Devices by Operating System
<img width="484" height="422" alt="image" src="https://github.com/user-attachments/assets/a9cb7741-8ddd-4d9d-9b63-597c6890c154" />


  - Expired Antivirus by Department
<img width="574" height="282" alt="image" src="https://github.com/user-attachments/assets/f9c9566b-3e96-4a46-bf5d-ed88d8969bba" />


  - Devices Without Any Incident
<img width="684" height="352" alt="image" src="https://github.com/user-attachments/assets/d1f70e28-753d-4bda-a31d-75ad910c0e49" />


## 📊 Key Insights
  1. 4 of the 13 devices have expired antivirus.
  2. Sales has the most expired devices, with 2.
  3. Windows is the most common operating system, with 6 devices.
  4. devices never had an incident.

## ✅ Final Conclusion

This project used SQL to study employee, device and incident data. The results show that expired antivirus is a clear risk, so the team should renew it, starting with Sales.

