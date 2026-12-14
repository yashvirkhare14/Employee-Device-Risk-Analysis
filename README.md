# 🔐 Employee and Device Risk Analysis

A SQL-based case study using MySQL to manage employees, devices and security incidents, and to identify security risks.

## 📌 Project Overview
  - This project studies employee, device and incident data to find security risks in a company.
  - It uses three related tables to see who holds which device, whether its antivirus is current and which devices have had incidents.
    
## 🎯 Project Objectives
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
  - Schema :
    
       <img width="700" height="232" alt="image" src="https://github.com/user-attachments/assets/ce4ba8f6-3a29-4d80-b3f1-13842be2a800" />

 
## 🔍 Project Workflow
### 1️⃣ Database Design
   - Planned three tables: employees, devices and incidents.
   - Connected the tables using primary keys and foreign keys.
### 2️⃣ Database and Table Creation
   - Created the cyber_db database and its tables using CREATE.
   - Used ALTER to change a column and DROP to remove a temporary table.
### 3️⃣ Data Insertion and Manipulation
   - Added employee, device and incident records using INSERT.
   - Practised UPDATE and DELETE on a sample employee record.
### 4️⃣ Data Analysis
   - Filtered devices with expired antivirus using WHERE.
   - Combined tables using INNER JOIN and LEFT JOIN.
   - Counted records using GROUP BY and HAVING.
   - Used a subquery to find employees with newer devices.
### 5️⃣ Results and Insights
   - Reviewed the query outputs.
   - Summarised the main security risks.

## 🖼️ Output
The full SQL code is in case_study_1.sql.

1. Employees with Expired Antivirus
  <img width="449" height="146" alt="image" src="https://github.com/user-attachments/assets/c35b910e-786b-43b3-957e-df7d95d822a3" />


2. Devices by Operating System
  <img width="218" height="175" alt="image" src="https://github.com/user-attachments/assets/f165398c-6dfb-4922-b402-03acc36359e3" />


 3. Expired Antivirus by Department
  <img width="263" height="117" alt="image" src="https://github.com/user-attachments/assets/0b4cd27c-c570-4065-b8dc-221f3272c4a6" />


4. Devices Without Any Incident
  <img width="306" height="146" alt="image" src="https://github.com/user-attachments/assets/f6005df5-2a37-4562-a5ab-244cb0b96efd" />



## 📂 Project Structure

``` text
Employee-Device-Risk-Analysis/
├── Case_Study_1.sql
├── Case_Study_1_Documentation.pdf
└── README.md
```

## 📊 Key Insights
  1. 4 of the 13 devices have expired antivirus.
  2. Sales has the most expired devices, with 2.
  3. Windows is the most common operating system, with 6 devices.
  4. devices never had an incident.

## 📚 Learning Outcomes

Through this case study, I gained practical experience in:

  -  Designing relational database schemas.
  -  Creating tables with primary and foreign key constraints.
  -  Performing database operations using DDL and DML commands.
  -  Writing SQL queries using joins and aggregate functions.
  -  Working with subqueries and grouping operations.

## 🔮 Future Scope

The case study can be extended with additional functionality, such as:

  -  Antivirus expiry date tracking and renewal reminders.
  -  Automatic alerts for high-risk devices.
  -  Role-based login for the security team.
  -  A dashboard for device and incident reports.

## ✅ Conclusion

This project used SQL to study employee, device and incident data. The results show that expired antivirus is a clear risk, so the team should renew it, starting with Sales.

## 👨‍💻 Author

**Yash Virkhare**

