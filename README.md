<div align="center">

# 🛒 E-Commerce Order Management System

**A relational database project to manage products, customers, orders, payments and shipping**

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)
![Language](https://img.shields.io/badge/Language-SQL-orange)
![Tables](https://img.shields.io/badge/Tables-7-success)
![Level](https://img.shields.io/badge/Level-Beginner%20to%20Intermediate-blueviolet)

[Overview](#-overview) • [Objectives](#-objectives) • [Technology](#-technology-used) • [Database Design](#-database-design) • [Setup](#-getting-started) • [Concepts](#-sql-concepts-covered) • [Results](#-sample-results) • [Learning Outcomes](#-learning-outcomes)

</div>

---

## 📖 Overview

This project models the core workflow of an online store. It stores data about **categories, products, customers, orders, order items, payments and shipping**, and uses SQL queries to turn that data into useful business reports.

```
🧑 Customer  ➜  🛍️ Order  ➜  📦 Order Items  ➜  💳 Payment  ➜  🚚 Shipping
```

---

## 🎯 Objectives

- Design a structured relational database for an e-commerce business.
- Maintain data integrity using primary keys, foreign keys and unique constraints.
- Practise data insertion, retrieval, update and deletion (CRUD).
- Analyse sales, revenue and customer spending.
- Track payment and shipping status for orders.
- Apply basic and advanced SQL concepts to realistic problems.

---

## 🧰 Technology Used

| Component | Technology |
|---|---|
| 🗄️ Database | MySQL 8.0 or later (required for window functions) |
| 📝 Language | SQL (DDL, DML, DQL) |
| 🖥️ Tools | MySQL Workbench, MySQL CLI, VS Code |
| 🌐 Version Control and Hosting | GitHub |
| 📐 Diagram | Mermaid ER diagram |

---

## 🧩 Database Design

### Entity Relationship Diagram

```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : contains
    CUSTOMERS  ||--o{ ORDERS : places
    ORDERS     ||--o{ ORDER_ITEMS : includes
    PRODUCTS   ||--o{ ORDER_ITEMS : appears_in
    ORDERS     ||--o| PAYMENTS : has
    ORDERS     ||--o| SHIPPING : has

    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    PRODUCTS {
        int product_id PK
        varchar name
        int category_id FK
        decimal price
        int stock_quantity
        date added_date
    }
    CUSTOMERS {
        int customer_id PK
        varchar name
        varchar email UK
        varchar phone_number UK
        varchar address
        date registration_date
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        date order_date
        decimal total_amount
        varchar status
    }
    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal subtotal
    }
    PAYMENTS {
        int payment_id PK
        int order_id FK
        date payment_date
        varchar payment_method
        varchar payment_status
    }
    SHIPPING {
        int shipping_id PK
        int order_id FK
        date shipping_date
        date delivery_date
        varchar shipping_status
    }
```

### Table Summary

| Table | Purpose | Sample Rows |
|---|---|:---:|
| `Categories` | Product categories | 8 |
| `Products` | Product details, price and stock | 8 |
| `Customers` | Customer information | 8 |
| `Orders` | Order date, amount and status | 8 |
| `Order_Items` | Products and quantities in each order | 8 |
| `Payments` | Payment method and status | 8 |
| `Shipping` | Shipping and delivery tracking | 8 |

---

## 📁 Folder Structure

```
E-commerce_order_managnement_system/
├── 🗄️ ecommerce_managment.sql     
├── 📄 output.txt                  
└── 📘 README.md                   
```

---

## 🚀 Getting Started

### Prerequisites

- MySQL Server 8.0 or later
- MySQL Workbench or the MySQL command-line client

### Run the Project

Open a terminal in the project folder, then run:

```bash
mysql -u root -p < ecommerce_managment.sql
```

**Using MySQL Workbench:** open the script with **File → Open SQL Script**, then click the ⚡ **Execute** button.

> ⚠️ The script drops and recreates all seven tables each time it runs. Do not run it on a database that holds important data.

---

## 📚 SQL Concepts Covered

| # | Concept | Used For |
|:---:|---|---|
| 1 | **DDL**: `CREATE`, `DROP` | Creating the database and tables |
| 2 | **Constraints**: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` | Data integrity and relationships |
| 3 | **CRUD**: `INSERT`, `SELECT`, `UPDATE`, `DELETE` | Managing data (some examples are commented out) |
| 4 | `WHERE`, `HAVING`, `LIMIT` | Recent orders, top 5 products, frequent customers |
| 5 | `AND`, `OR`, `NOT` | Combining conditions |
| 6 | `ORDER BY`, `GROUP BY` | Sorting and summarising |
| 7 | `SUM`, `AVG`, `MAX`, `MIN`, `COUNT` | Revenue and product statistics |
| 8 | **Table relationships** | One-to-many and one-to-one links |
| 9 | `INNER`, `LEFT`, `RIGHT JOIN`, `UNION` | Combining tables and simulating a full outer join |
| 10 | **Subqueries** | Top spender and never-ordered products |
| 11 | **Date functions**: `CURDATE`, `DATE_SUB`, `MONTH`, `DATEDIFF`, `DATE_FORMAT` | Date filtering and delivery time |
| 12 | **String and NULL functions**: `UPPER`, `TRIM`, `NULLIF`, `COALESCE` | Cleaning and formatting output |
| 13 | **Window functions**: `RANK`, `SUM() OVER` | Ranking and running totals |
| 14 | `CASE` expressions | Loyalty level and product popularity |

### 💡 Example: Customer Ranking

```sql
SELECT customer_id, customer_name, total_spent,
       RANK() OVER (ORDER BY total_spent DESC) AS spending_rank
FROM (
    SELECT c.customer_id, c.name AS customer_name,
           COALESCE(SUM(CASE WHEN o.status <> 'Cancelled'
                             THEN o.total_amount ELSE 0 END), 0) AS total_spent
    FROM Customers c
    LEFT JOIN Orders o ON o.customer_id = c.customer_id
    GROUP BY c.customer_id, c.name
) AS customer_spending;
```

---

## 📊 Sample Results


| Insight | Result |
|---|---|
| 💰 Total order revenue | ₹1,27,093.00 |
| 🧾 Average order value | About ₹18,156.14 |
| 🏆 Top spender | Aarav Shah (₹66,800.00) |
| 🔥 Most purchased product | T-Shirt (7 units) |
| 🙋 Customer with no orders | Ira Shah |

### 🏅 Loyalty Levels

| Level | Total Spending |
|---|---|
| 🥇 Gold | Above ₹50,000 |
| 🥈 Silver | ₹20,000 to ₹50,000 |
| 🥉 Bronze | Below ₹20,000 |

---

## 🎓 Learning Outcomes

After completing this project, a learner can:

- ✅ Design a relational database with connected tables.
- ✅ Use keys and constraints to protect data.
- ✅ Write queries with filtering, sorting and grouping.
- ✅ Combine tables using joins and subqueries.
- ✅ Use aggregate, date, string and window functions.
- ✅ Apply conditional logic with `CASE`.
- ✅ Turn raw data into business reports.


## 🔮 Future Enhancements

- Use triggers to update stock automatically.
- Create views and stored procedures for common reports.
- Add indexes for faster searching.
- Build a web-based user interface for the system.

---

<div align="center">

### 👨‍💻 Author

**Krisha Savaliya**

⭐ If you found this project useful, consider giving it a star!

</div>