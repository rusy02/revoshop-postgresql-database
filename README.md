# RevoShop PostgreSQL Database

Relational database design for **RevoShop**, a fictional online store that sells digital backend development learning modules (FastAPI, PostgreSQL, Docker, CI/CD, RAG with pgvector, AI agents with MCP, and more).

> Built as **Checkpoint 1** of the Backend Development module (Week 1: Software Engineer Toolkit, Week 2: Database with PostgreSQL).

## Table of Contents

- [About the Project](#about-the-project)
- [What This Project Demonstrates](#what-this-project-demonstrates)
- [Tech Stack](#tech-stack)
- [Repository Structure](#repository-structure)
- [Database Design](#database-design)
- [Local Setup Guide](#local-setup-guide)
- [Sample Queries](#sample-queries)
- [Seed Data Overview](#seed-data-overview)
- [Troubleshooting](#troubleshooting)
- [Roadmap](#roadmap)

## About the Project

RevoShop sells downloadable backend engineering modules. This repository contains the PostgreSQL database that powers the store: user accounts, product categories, products, customer orders, and the order line items that connect orders to products.

## What This Project Demonstrates

- Designing a normalized relational schema (5 tables) with primary keys, foreign keys, and a many-to-many junction table.
- Choosing correct data types (`NUMERIC` for money, `TIMESTAMPTZ` for time) and enforcing data quality with `CHECK`, `UNIQUE`, and `NOT NULL` constraints.
- Writing re-runnable SQL scripts for schema creation and seed data.
- Querying data with `WHERE`, `ORDER BY`, and `LIMIT`.
- Working with Git using small, incremental, conventional commits.

## Tech Stack

| Tool           | Purpose                                         |
| -------------- | ----------------------------------------------- |
| PostgreSQL 16  | Relational database                             |
| psql           | Command-line client to run the SQL scripts      |
| pgAdmin 4      | GUI to create the database and generate the ERD |
| Git and GitHub | Version control                                 |

## Repository Structure

```
revoshop-postgresql-database/
├── sql/
│   ├── schema.sql      # Creates all 5 tables, constraints, and indexes
│   ├── seed.sql        # Inserts realistic sample data
│   └── queries.sql     # Example queries (WHERE + ORDER BY + LIMIT)
├── docs/
│   └── images/         # ERD and screenshots used in this README
├── .gitignore
└── README.md
```

## Database Design

### Entity Relationship Diagram

![RevoShop ERD](docs/images/03-erd-diagram.png)

### Relationships

```
categories 1 ──< N products
users      1 ──< N orders
orders     1 ──< N order_items >── N 1 products
```

- A category has many products, and each product belongs to exactly one category.
- A user places many orders, and each order belongs to exactly one user.
- `order_items` is the **junction table** between `orders` and `products` (many-to-many): one order can contain many products, and one product can appear in many orders.

### Design Decisions

| Decision                                      | Reason                                                                                   |
| --------------------------------------------- | ---------------------------------------------------------------------------------------- |
| `SERIAL` primary keys named `<entity>_id`     | Consistent and easy to map to ORM models later                                           |
| `snake_case` names and plural table names     | Readable and consistent across the schema                                                |
| `NUMERIC(12,2)` for prices in IDR             | Exact decimal values, no floating-point rounding errors                                  |
| `TIMESTAMPTZ` for timestamps                  | Stores time zone information                                                             |
| `CHECK` constraints                           | The database rejects invalid data (negative prices, unknown statuses)                    |
| Named constraints (`fk_`, `chk_`, `uq_`)      | Clear error messages and easier future migrations                                        |
| Indexes on foreign key columns                | PostgreSQL does not create them automatically, and JOINs use them                        |
| `password_hash` instead of a password         | Passwords are never stored as plain text                                                 |
| `unit_price_idr` stored in `order_items`      | Keeps the price at purchase time, so old orders do not change when product prices change |
| `ON DELETE CASCADE` on `order_items.order_id` | Deleting an order also deletes its line items                                            |
| No cascade on `order_items.product_id`        | A product that has been purchased cannot be deleted by accident                          |

### Data Dictionary

#### `users`: customer accounts

| Column          | Type         | Notes                     |
| --------------- | ------------ | ------------------------- |
| `user_id`       | SERIAL       | Primary key               |
| `full_name`     | VARCHAR(100) | Required                  |
| `email`         | VARCHAR(255) | Required, unique          |
| `password_hash` | VARCHAR(255) | Required, hashed password |
| `phone_number`  | VARCHAR(20)  | Optional                  |
| `is_active`     | BOOLEAN      | Default `TRUE`            |
| `created_at`    | TIMESTAMPTZ  | Default `NOW()`           |
| `updated_at`    | TIMESTAMPTZ  | Default `NOW()`           |

#### `categories`: product categories

| Column          | Type         | Notes            |
| --------------- | ------------ | ---------------- |
| `category_id`   | SERIAL       | Primary key      |
| `category_name` | VARCHAR(100) | Required, unique |
| `description`   | TEXT         | Optional         |
| `created_at`    | TIMESTAMPTZ  | Default `NOW()`  |

#### `products`: modules sold in the store

| Column                     | Type          | Notes                                     |
| -------------------------- | ------------- | ----------------------------------------- |
| `product_id`               | SERIAL        | Primary key                               |
| `category_id`              | INTEGER       | Foreign key to `categories`               |
| `product_name`             | VARCHAR(150)  | Required                                  |
| `sku`                      | VARCHAR(50)   | Required, unique                          |
| `description`              | TEXT          | Optional                                  |
| `difficulty_level`         | VARCHAR(20)   | `beginner`, `intermediate`, or `advanced` |
| `estimated_duration_hours` | SMALLINT      | Must be greater than 0                    |
| `price_idr`                | NUMERIC(12,2) | Must be 0 or more                         |
| `is_active`                | BOOLEAN       | Default `TRUE`                            |
| `created_at`               | TIMESTAMPTZ   | Default `NOW()`                           |
| `updated_at`               | TIMESTAMPTZ   | Default `NOW()`                           |

#### `orders`: orders placed by users

| Column             | Type          | Notes                                                   |
| ------------------ | ------------- | ------------------------------------------------------- |
| `order_id`         | SERIAL        | Primary key                                             |
| `user_id`          | INTEGER       | Foreign key to `users`                                  |
| `order_number`     | VARCHAR(30)   | Required, unique, e.g. `RVS-20261005-0001`              |
| `order_status`     | VARCHAR(20)   | `pending` (default), `paid`, `cancelled`, or `refunded` |
| `payment_method`   | VARCHAR(30)   | `bank_transfer`, `qris`, `e_wallet`, or `credit_card`   |
| `total_amount_idr` | NUMERIC(14,2) | Must be 0 or more                                       |
| `ordered_at`       | TIMESTAMPTZ   | Default `NOW()`                                         |
| `paid_at`          | TIMESTAMPTZ   | `NULL` until the order is paid                          |

#### `order_items`: junction table between orders and products

| Column           | Type          | Notes                                         |
| ---------------- | ------------- | --------------------------------------------- |
| `order_item_id`  | SERIAL        | Primary key                                   |
| `order_id`       | INTEGER       | Foreign key to `orders` (`ON DELETE CASCADE`) |
| `product_id`     | INTEGER       | Foreign key to `products`                     |
| `quantity`       | INTEGER       | Default 1, must be greater than 0             |
| `unit_price_idr` | NUMERIC(12,2) | Price at purchase time, must be 0 or more     |

A product can appear only once per order (`UNIQUE (order_id, product_id)`). Use `quantity` for multiple licenses.

## Local Setup Guide

The commands below use macOS or Linux syntax. They also work in Windows PowerShell, because `psql` accepts forward slashes in paths.

### Prerequisites

- PostgreSQL 16 (developed and tested with this version)
- pgAdmin 4
- Git

### Step 1: Verify the PostgreSQL installation

```bash
psql --version
```

Expected output: `psql (PostgreSQL) 16.x`

![psql version](docs/images/01-psql-version.png)

### Step 2: Verify the `postgres` superuser password

```bash
psql -h localhost -U postgres -d postgres -c "SELECT current_user, version();"
```

Enter the password of the `postgres` superuser when asked (typing is invisible). If it works, you will see a table with `postgres` and the PostgreSQL version. If you have not set a password yet, set one during PostgreSQL installation, or run:

```sql
ALTER USER postgres WITH PASSWORD 'your_password_here';
```

Never commit your password to the repository.

### Step 3: Create the `revoshop_db` database with pgAdmin

1. Open **pgAdmin 4** and connect to your local server (enter the `postgres` password).
2. In the left panel, right-click **Databases**, then choose **Create → Database...**
3. In the **Database** field type `revoshop_db`, keep the owner as `postgres`, and click **Save**.
4. Expand **Databases** and confirm that `revoshop_db` appears in the server tree (right-click **Databases → Refresh** if it does not).

![pgAdmin server tree](docs/images/02-pgadmin-server-tree.png)

Command-line alternative:

```bash
psql -h localhost -U postgres -c "CREATE DATABASE revoshop_db;"
```

### Step 4: Clone this repository

```bash
git clone https://github.com/rusy02/revoshop-postgresql-database.git
cd revoshop-postgresql-database
```

### Step 5: Create the tables (schema)

```bash
psql -h localhost -U postgres -d revoshop_db -v ON_ERROR_STOP=1 -f sql/schema.sql
```

You will see five `NOTICE: table ... does not exist, skipping` lines on the first run (this is normal), followed by five `CREATE TABLE` lines and their indexes.

Check the tables:

```bash
psql -h localhost -U postgres -d revoshop_db -c "\dt"
```

### Step 6: Load the sample data (seed)

```bash
psql -h localhost -U postgres -d revoshop_db -v ON_ERROR_STOP=1 --single-transaction -f sql/seed.sql
```

The seed runs in a single transaction, so if anything fails, nothing is saved. Expected output:

```
TRUNCATE TABLE
INSERT 0 5
INSERT 0 5
INSERT 0 10
INSERT 0 8
INSERT 0 13
```

### Step 7: Verify the data

```bash
psql -h localhost -U postgres -d revoshop_db -c "SELECT 'users' AS table_name, COUNT(*) AS total_rows FROM users UNION ALL SELECT 'categories', COUNT(*) FROM categories UNION ALL SELECT 'products', COUNT(*) FROM products UNION ALL SELECT 'orders', COUNT(*) FROM orders UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;"
```

Expected: users 5, categories 5, products 10, orders 8, order_items 13.

### Step 8: Run the sample queries

```bash
psql -h localhost -U postgres -d revoshop_db -f sql/queries.sql
```

### Step 9: Explore in pgAdmin

Right-click `revoshop_db` and choose **Refresh**, then open **Schemas → public → Tables**. Right-click a table and choose **View/Edit Data → All Rows** to see the data. Right-click `revoshop_db` and choose **ERD For Database** to generate the diagram.

### Re-running the scripts

Always run in this order: **schema, then seed**. `schema.sql` drops and recreates all tables, so running it again deletes all existing data. `seed.sql` empties the tables and restarts the ids at 1 before inserting, so it is safe to run repeatedly. These scripts are intended for local development databases only.

## Sample Queries

Both queries in [`sql/queries.sql`](sql/queries.sql) combine `WHERE`, `ORDER BY`, and `LIMIT`. The clauses must be written in this order: `SELECT → FROM → WHERE → ORDER BY → LIMIT`.

**Query 1: Top 2 most expensive active intermediate modules**

```sql
SELECT product_id, product_name, difficulty_level, price_idr
FROM products
WHERE difficulty_level = 'intermediate'
  AND is_active = TRUE
ORDER BY price_idr DESC
LIMIT 2;
```

**Query 2: 3 most recent paid orders**

```sql
SELECT order_number, user_id, payment_method, total_amount_idr, ordered_at
FROM orders
WHERE order_status = 'paid'
ORDER BY ordered_at DESC
LIMIT 3;
```

Example result of Query 1 in pgAdmin:

![Query result](docs/images/04-query-result.png)

## Seed Data Overview

| Table         | Rows | Details                                                                                            |
| ------------- | ---- | -------------------------------------------------------------------------------------------------- |
| `users`       | 5    | Rusy, Alvian, Dzaky, Amanda, Sam (dummy bcrypt-style hashes, no real passwords)                    |
| `categories`  | 5    | Backend Fundamentals, Databases and SQL, API Development, DevOps and Cloud, AI and LLM Engineering |
| `products`    | 10   | Backend modules priced in Indonesian Rupiah by difficulty                                          |
| `orders`      | 8    | Statuses: `paid`, `pending`, `cancelled`, `refunded`, with different payment methods               |
| `order_items` | 13   | Includes an order with `quantity = 2`                                                              |

| SKU         | Module                                               | Level        | Price (IDR) |
| ----------- | ---------------------------------------------------- | ------------ | ----------- |
| BE-FND-001  | Git and GitHub Essentials for Backend Developers     | beginner     | 149,000     |
| BE-FND-002  | REST API Design Fundamentals                         | beginner     | 199,000     |
| DB-SQL-001  | PostgreSQL for Beginners                             | beginner     | 249,000     |
| DB-SQL-002  | Advanced PostgreSQL: Indexing and Query Optimization | advanced     | 449,000     |
| API-DEV-001 | FastAPI: Building Production-Ready REST APIs         | intermediate | 349,000     |
| API-DEV-002 | API Authentication with JWT and OAuth 2.0            | intermediate | 299,000     |
| DVO-CLD-001 | Docker for Backend Developers                        | intermediate | 279,000     |
| DVO-CLD-002 | CI/CD with GitHub Actions                            | intermediate | 249,000     |
| AI-LLM-001  | Building LLM Backends with RAG and pgvector          | advanced     | 599,000     |
| AI-LLM-002  | AI Agents and Tool Calling with MCP                  | advanced     | 549,000     |

Each order's `total_amount_idr` equals the sum of `quantity x unit_price_idr` of its items.

## Troubleshooting

| Problem                                      | Solution                                                                                                                                                                                 |
| -------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `psql: command not found`                    | Add the PostgreSQL `bin` folder to your `PATH`, then reopen the terminal                                                                                                                 |
| `password authentication failed`             | The `postgres` password is wrong. Reset it, then try again                                                                                                                               |
| `role "postgres" does not exist`             | Some installs (Homebrew, Postgres.app) use your OS username as superuser. Use `-U your_os_username`, or create the role with `CREATE ROLE postgres WITH SUPERUSER LOGIN PASSWORD '...';` |
| `database "revoshop_db" does not exist`      | Create the database first (Step 3)                                                                                                                                                       |
| `relation "users" does not exist`            | Run `sql/schema.sql` before `sql/seed.sql`                                                                                                                                               |
| `could not connect to server`                | Make sure the PostgreSQL service is running                                                                                                                                              |
| Tables are empty after re-running the schema | Expected. Run `sql/seed.sql` again                                                                                                                                                       |

## Roadmap

- Map these tables to SQLAlchemy models (next checkpoint of the Backend Development module).
- Evolve the schema with live migrations.

## Author

Built by **Rusy** as part of the Backend Development module. GitHub: [rusy02](https://github.com/rusy02)
