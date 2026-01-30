# Task 10 – SQL Views (Creating and Using Views)

This repository contains the solution for **Task 10 of the SQL Developer Internship**, which focuses on understanding and implementing **SQL Views** to simplify complex queries, improve security, and support reporting use cases.

The task was completed using MySQL and demonstrates how views act as a virtual table layer over existing database tables.

---

## Objective

The main objectives of this task are:

- To create SQL views from complex queries  
- To understand how views simplify data access  
- To apply filtering and sorting on views  
- To explore insert/update limitations of views  
- To use views for security and reporting purposes  

---

## Database Schema Used

### 1. employees
| Column | Type |
|--------|------|
| emp_id | INT (PK) |
| name | VARCHAR(100) |
| email | VARCHAR(100) |
| department | VARCHAR(50) |
| salary | DECIMAL(10,2) |
| hire_date | DATE |
| created_at | TIMESTAMP |
| department_id | INT (FK) |

### 2. departments
| Column | Type |
|--------|------|
| department_id | INT (PK) |
| department_name | VARCHAR(50) |
| location | VARCHAR(50) |

### 3. students
| Column | Type |
|--------|------|
| id | INT (PK) |
| name | VARCHAR(100) |
| email | VARCHAR(100) |
| age | INT |
| created_at | TIMESTAMP |
| mobile_number | VARCHAR(15) |

---

## Concepts Implemented

### 1. Creating Views
- Created views using `CREATE VIEW` and `CREATE OR REPLACE VIEW`
- Converted complex JOIN queries into reusable views

### 2. Querying Views
- Selected data directly from views like normal tables
- Applied filtering using `WHERE`
- Applied sorting using `ORDER BY`

### 3. JOIN-Based Views
- Created a view joining employees and departments
- Used the view to fetch employee and department data together

### 4. Updatable Views
- Created single-table views that allow INSERT operations
- Demonstrated how data inserted into a view reflects in base table
- Used `WITH CHECK OPTION` to enforce conditions

### 5. View Limitations
- Demonstrated that JOIN-based views are not updatable
- Explained why inserts fail in complex views

### 6. Security Through Views
- Created public views that hide sensitive columns like email
- Used views to restrict what data users can access

### 7. Reporting / Dashboard Views
- Created summary views with:
  - Total employees per department
  - Average salary
  - Minimum and maximum salary
- Used these views for analytics-style queries

---

## Files in This Repository

| File | Description |
|------|------------|
| task10
.sql | Contains all SQL queries for Task 10 |
| screenshots/ | Output screenshots from MySQL Workbench |
| README.md | Documentation and explanation |

---

## Tools Used

- MySQL Workbench  
- MySQL 8.x  
- Git & GitHub  

---

## How to Run

1. Open MySQL Workbench  
2. Connect to your database  
3. Ensure the tables exist  
4. Run `task10.sql`  
5. Query the created views  
6. Capture screenshots for submission  

---

## Learning Outcomes

After completing this task, I learned:

- How to abstract complex SQL logic using views  
- When views are updatable and when they are not  
- How views improve security by hiding sensitive data  
- How views simplify reporting and analytics  
- How to safely drop and recreate views  

---

## Conclusion

This task provided hands-on experience with **real-world usage of SQL Views**. It helped in understanding how views are used in enterprise systems to improve maintainability, enforce security, and make reporting easier. The concepts learned in this task are widely used in business intelligence, analytics platforms, and production databases.
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 35 40 PM" src="https://github.com/user-attachments/assets/a1efb033-1ee0-4d37-9ca7-b70a5bef7078" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 35 28 PM" src="https://github.com/user-attachments/assets/ec15cb5c-a292-4966-b24f-481a979e5994" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 34 38 PM" src="https://github.com/user-attachments/assets/5981864e-a205-4ed5-9bf5-694fa9955b88" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 34 11 PM" src="https://github.com/user-attachments/assets/b1e10914-9b12-4652-8e6f-55cd625ba603" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 33 52 PM" src="https://github.com/user-attachments/assets/4f11e877-d2b8-405d-8a6d-8c6d46e1624a" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 33 43 PM" src="https://github.com/user-attachments/assets/2b49882f-94e9-41a6-8270-e26e1960b35d" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 33 33 PM" src="https://github.com/user-attachments/assets/11295491-3033-4769-92de-161e499fe838" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 33 23 PM" src="https://github.com/user-attachments/assets/7619cdec-bc35-4d65-97c6-c8dc22000cb4" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 33 10 PM" src="https://github.com/user-attachments/assets/fb0fad34-9e61-4ee3-9e3a-f678f1d757d0" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 32 59 PM" src="https://github.com/user-attachments/assets/b8b5ab9c-5345-4579-8a60-8c2c1b97d4c2" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 32 49 PM" src="https://github.com/user-attachments/assets/3edbd9a6-ffaa-4416-b7a3-38a2c591ebd8" />
<img width="1440" height="900" alt="Screenshot 2026-01-30 at 6 32 40 PM" src="https://github.com/user-attachments/assets/8b024eb9-20fc-491e-a3be-96024a2a4361" />
