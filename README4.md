# SQL Internship – Task 4: Aggregate Functions and Grouping

## 📌 Overview
This repository contains the solution for **Task 4** of the SQL Developer Internship.  
It demonstrates how to use SQL aggregate functions (`SUM`, `COUNT`, `AVG`, `MAX`, `ROUND`) along with `GROUP BY` and `HAVING` clauses to summarize and analyze employee data.  

The repository includes:
- A **sample database** creation script
- **Data insertion** for testing
- **Queries** to perform various aggregate operations
- A **README** explaining the task, queries, and concepts

---

## 🛠 Tools Used
- **MySQL Workbench** (Recommended)
- DB Browser for SQLite (Optional, with slight syntax adjustments)

---

## 📂 Database Schema
**Database:** `company_db`  
**Table:** `employees`

| Column        | Type           | Description              |
|---------------|---------------|--------------------------|
| emp_id        | INT (PK)      | Employee ID              |
| emp_name      | VARCHAR(50)   | Employee Name            |
| department_id | INT           | Department Number        |
| job_title     | VARCHAR(50)   | Job Title                |
| salary        | DECIMAL(10,2) | Employee Salary          |

---

## 📜 Queries Implemented
1. **Total Salary of All Employees**
2. **Average Salary by Department**
3. **Number of Employees per Department**
4. **Departments with More Than 3 Employees**
5. **Highest Salary by Department**
6. **Count of Distinct Job Titles**
7. **Average Salary Rounded to 2 Decimal Places by Department**

---

## ▶ How to Run
1. Clone this repository:
   ```bash
   
2. Open `task4.sql` in MySQL Workbench.
3. Run the entire script to:
   - Create the database
   - Insert sample data
   - Execute all queries

---

## 📚 Key Concepts
- **Aggregation**: Summarizing multiple rows into single values.
- **GROUP BY**: Groups rows by one or more columns before applying aggregation.
- **HAVING**: Filters groups after aggregation.
- **COUNT(*) vs COUNT(column)**: Counts all rows vs non-null values in a column.
- **ROUND()**: Formats numeric results to a specific decimal precision.

---

## 📝 Example Output (Average Salary by Department)
| department_id | avg_salary |
|---------------|-----------|
| 1             | 66666.67  |
| 2             | 64333.33  |
| 3             | 53200.00  |
| 4             | 90000.00  |

---

