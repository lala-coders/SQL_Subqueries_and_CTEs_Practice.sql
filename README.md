# SQL_Subqueries_and_CTEs_Practice.sql
A comprehensive SQL practice file demonstrating advanced subqueries, nested queries, aggregate functions, IN, NOT IN, MAX, MIN, AVG, and CTEs (Common Table Expressions) using an Employee-Department Management System. Includes table creation, data insertion, and real-world query examples for employee salary analysis and department-based filtering.
# 📌 SQL Subqueries & CTEs Practice using Employee Database

This project contains SQL queries for practicing **Subqueries** and **CTEs (Common Table Expressions)** using an **Employee & Department Management System** database.

It includes:
- Table Creation
- Sample Data Insertion
- Nested Subqueries
- Aggregate Functions (`AVG`, `MIN`, `MAX`)
- `IN` and `NOT IN` Operators
- CTE (Common Table Expression) Queries
- Real-world Employee Salary Analysis

---

## 📂 Database Structure

### Departments Table
Stores department details:

| Column Name | Data Type |
|-------------|------------|
| dept_id | INT |
| dept_name | TEXT |
| location | TEXT |

### Employees Table
Stores employee details:

| Column Name | Data Type |
|-------------|------------|
| emp_id | SERIAL |
| name | TEXT |
| dept_id | INT |
| salary | NUMERIC(10,2) |
| age | INT |
| city | TEXT |
| hire_date | DATE |

---

## 🚀 Features / Queries Included

### 1. Employees earning more than company average salary
Uses `AVG()` with subquery.

### 2. Employee with the highest salary
Uses `MAX()` function.

### 3. Employees earning more than a specific employee
Compares salary using subquery.

### 4. Employees in IT or Finance departments
Uses `IN` operator with subquery.

### 5. Employees NOT in Delhi departments
Uses `NOT IN` with nested query.

### 6. Employees earning more than minimum IT salary
Uses `MIN()` and nested subqueries.

### 7. Employees earning more than every HR employee
Uses `MAX()` comparison.

### 8. Employees whose salary is above average of top 5 earners
Uses nested subquery with `ORDER BY` and `LIMIT`.

### 9. Departments having more employees than average department size
Implemented using:
- Nested Subquery
- CTE Method

---

## 🛠️ Technologies Used
- SQL
- PostgreSQL

---

## 📖 Concepts Covered
- Subqueries
- Nested Queries
- Aggregate Functions
- `GROUP BY`
- `HAVING`
- `IN` / `NOT IN`
- `JOIN`
- CTEs (Common Table Expressions)

---

## ▶️ How to Run

1. Create the database in PostgreSQL.
2. Run table creation queries.
3. Insert sample data.
4. Execute SQL queries one by one.

---

## 📌 Author
**Ravi Kumar**  
BCA Student | Learning SQL & Database Management 🚀
