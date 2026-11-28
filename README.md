# revoshop-postgresql-database

PostgreSQL database design for RevoShop, an online store selling backend development modules. Includes schema, seed data, and SQL queries.

# RevoShop PostgreSQL Database

Relational database design for **RevoShop**, a fictional online store that sells digital backend development learning modules.

> **Status:** Work in progress. Checkpoint 1 of the Backend Development module (Week 1: Software Engineer Toolkit, Week 2: Database with PostgreSQL).

## About the Project

RevoShop sells downloadable backend engineering modules. This repository contains the PostgreSQL database that powers the store: user accounts, product categories, products, customer orders, and the order line items that connect orders to products.

## Tech Stack

- PostgreSQL
- pgAdmin 4
- Git and GitHub

## Entities

| Table         | Purpose                                    |
| ------------- | ------------------------------------------ |
| `users`       | Customer accounts                          |
| `categories`  | Product categories                         |
| `products`    | Modules sold in the store                  |
| `orders`      | Orders placed by users                     |
| `order_items` | Junction table linking orders and products |

## What's Next

The schema, sample data, queries, ERD diagram, and the full local setup guide will be added in the following commits.
