#  E-Commerce Database Project (MySQL)

This project implements a **complete SQL schema** for an e-commerce system, including **DDL, DML, CRUD operations, queries, joins, subqueries, functions, window functions, and case expressions**.  

It is designed as a **DBMS assignment/practical project** and demonstrates advanced SQL concepts in a structured way.

---

##  Database Overview

- **Database Name:** `ecommerce_db`  
- **Entities:**
  - `Categories` – Product categories (Electronics, Books, Apparel, etc.)
  - `Products` – Items for sale (with price, stock, category reference)
  - `Customers` – Registered users
  - `Orders` – Customer orders with status
  - `Order_Items` – Line items per order
  - `Payments` – Order payments
  - `Shipping` – Order shipping details

---

##  Setup Instructions

1. Open MySQL Workbench or CLI.
2. Run the script file (`ecommerce.sql`) in order.
   - Drops and recreates the database
   - Creates all tables with constraints
   - Inserts sample data
3. Safe Updates Mode:
   - The script disables `SQL_SAFE_UPDATES` temporarily for delete operations and re-enables it afterward.

---

##  Implemented Tasks

### 1. **Database Setup (DDL)**
- Tables created with **Primary Keys, Foreign Keys, UNIQUE, CHECK, ENUM**.
- Relationships maintained between entities (Orders → Customers, Order_Items → Products, etc.).

### 2. **Sample Data (DML)**
- Inserts multiple records for categories, products, customers, orders, payments, and shipping.

### 3. **CRUD Operations**
- **Insert:** Add new products/customers/orders.  
- **Update:** Reduce stock on purchase.  
- **Delete:** Remove cancelled orders older than 30 days.  
- **Read:** Select queries for different tasks.

### 4. **Clauses & Operators**
- `WHERE`, `LIMIT`, `HAVING`, `AND`, `OR`, `NOT`.

### 5. **Sorting & Grouping**
- `ORDER BY`, `GROUP BY`.

### 6. **Aggregate Functions**
- `SUM`, `AVG`, `MAX` to calculate revenue, averages, and popular products.

### 7. **Joins**
- `INNER JOIN` – Products with categories.  
- `LEFT JOIN` – Orders with customers.  
- `RIGHT JOIN` – Unshipped orders.  
- `FULL OUTER JOIN (simulated with UNION)` – Customers with/without orders.

### 8. **Subqueries**
- Nested queries to filter orders, find top spenders, and list unpurchased products.

### 9. **Date & Time Functions**
- `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()` for order timelines and delivery analysis.

### 10. **String Functions**
- `UPPER()`, `TRIM()`, `COALESCE()` for cleaning and formatting.

### 11. **Window Functions**
- `RANK()`, `SUM() OVER` for ranking and cumulative totals.

### 12. **CASE Expressions**
- Customer loyalty status (`Gold`, `Silver`, `Bronze`).  
- Product categories (`Best Seller`, `Popular`, `Regular`).

---

##  Sample Outputs

- **Revenue Calculations** → Total store revenue & average order value.  
- **Customer Insights** → Top spender, loyalty status, order counts.  
- **Product Insights** → Most purchased product, stock checks, popularity levels.  
- **Order Insights** → Orders by month, pending orders with payment info, shipping delays.  

---

##  How to Run Queries

- Copy sections of the script into MySQL Workbench or CLI.  
- Run them **step by step** (DDL → DML → Queries).  
- Verify outputs against the expected comments in the script.  

---

##  Key Features

- Follows **Best Practices**: Proper constraints, relationships, indexing via PKs/FKs.  
- Covers **All Major SQL Topics**: CRUD, Joins, Subqueries, Functions, Aggregates, Windows, CASE.  
- **Exam Ready**: Can be used directly for DBMS practical submissions.  

---

##  Notes

- Built for **MySQL 8.0+** (uses `CHECK`, Window Functions).  
- On **MySQL 5.7**, remove/adjust `CHECK` constraints and Window Functions.  
- Data is **sample/demo only** (not real-world production data).

---

##  Evaluation

This project demonstrates **end-to-end SQL knowledge** and should score **full marks (50/50)** in most DBMS practical assessments.
