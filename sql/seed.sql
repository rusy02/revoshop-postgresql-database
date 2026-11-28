-- =============================================================
-- RevoShop Seed Data (PostgreSQL)
-- Database : revoshop_db
-- Requires : sql/schema.sql must be executed first
-- Order    : parent tables first (users, categories), child tables after
-- Run with : psql -U postgres -d revoshop_db -v ON_ERROR_STOP=1 --single-transaction -f sql/seed.sql
-- =============================================================

-- Reset block: empties all tables and restarts SERIAL ids at 1,
-- so this script can be re-run safely and ids stay predictable.
TRUNCATE TABLE order_items, orders, products, categories, users RESTART IDENTITY;

-- -------------------------------------------------------------
-- users (5 rows)
-- Note: password_hash values are dummy bcrypt-style strings, not real passwords.
-- -------------------------------------------------------------
INSERT INTO users (full_name, email, password_hash, phone_number, is_active, created_at, updated_at)
VALUES
    ('Rusy',   'rusy@example.com',   '$2b$12$Xk3pQ7vLm2Zr9TnB5yHcWeu8Jd2LqPz0RtYvN4aGm6SxCb1KfEoHw', '+6281211110001', TRUE, '2026-09-01 08:30:00+07', '2026-09-01 08:30:00+07'),
    ('Alvian', 'alvian@example.com', '$2b$12$Bq5mT8nWc1ZxV3rYd7LhJoe4Ra9PkUs2GyNf6TiMb0QwDzXc8Hv1A', '+6281322220002', TRUE, '2026-09-05 13:45:00+07', '2026-09-05 13:45:00+07'),
    ('Dzaky',  'dzaky@example.com',  '$2b$12$Hy7nRc2Vb9KqTm4Lx0PdZeOw3JiUa6SgFt1NyBr8XcLk5Dq2MvEzP', '+6285733330003', TRUE, '2026-09-12 19:10:00+07', '2026-09-12 19:10:00+07'),
    ('Amanda', 'amanda@example.com', '$2b$12$Zc4tWm8Rn1LyQb6HxVd3PaGk9SeJo2UfNr5TiBz7CwMx0AqYh3LvD', '+6287844440004', TRUE, '2026-09-20 10:05:00+07', '2026-09-20 10:05:00+07'),
    ('Sam',    'sam@example.com',    '$2b$12$Rd6vNx1KmTy8Qc3ZbHe5WoFi2PaLs7DjUg4XtBn9YrCk0MzEw6Hq1', '+6281955550005', TRUE, '2026-10-03 16:20:00+07', '2026-10-03 16:20:00+07');

-- -------------------------------------------------------------
-- categories (5 rows)
-- Generated ids: 1 = Backend Fundamentals, 2 = Databases and SQL, 3 = API Development,
--                4 = DevOps and Cloud, 5 = AI and LLM Engineering
-- -------------------------------------------------------------
INSERT INTO categories (category_name, description, created_at)
VALUES
    ('Backend Fundamentals',   'Core concepts every backend developer needs: version control, HTTP, and REST API design.',                    '2026-08-15 09:00:00+07'),
    ('Databases and SQL',      'Relational database design, SQL querying, and PostgreSQL performance tuning.',                                '2026-08-15 09:00:00+07'),
    ('API Development',        'Building secure and scalable APIs with modern Python frameworks.',                                            '2026-08-15 09:00:00+07'),
    ('DevOps and Cloud',       'Containers, automation, and delivery pipelines for shipping backend services.',                               '2026-08-15 09:00:00+07'),
    ('AI and LLM Engineering', 'Integrating large language models into backend systems: RAG, vector search, and AI agents.',                  '2026-08-15 09:00:00+07');



    -- -------------------------------------------------------------
-- products (10 rows)
-- Generated ids: 1-2 = Backend Fundamentals, 3-4 = Databases and SQL, 5-6 = API Development,
--                7-8 = DevOps and Cloud, 9-10 = AI and LLM Engineering
-- -------------------------------------------------------------
INSERT INTO products (category_id, product_name, sku, description, difficulty_level, estimated_duration_hours, price_idr, is_active, created_at, updated_at)
VALUES
    (1, 'Git and GitHub Essentials for Backend Developers', 'BE-FND-001',  'Version control workflow for teams: branching, pull requests, merge conflicts, and clean commit history.',                     'beginner',     6,  149000.00, TRUE, '2026-08-20 10:00:00+07', '2026-08-20 10:00:00+07'),
    (1, 'REST API Design Fundamentals',                     'BE-FND-002',  'Design clean and consistent REST APIs: resources, HTTP methods, status codes, versioning, and OpenAPI documentation.',         'beginner',     8,  199000.00, TRUE, '2026-08-20 10:00:00+07', '2026-08-20 10:00:00+07'),
    (2, 'PostgreSQL for Beginners',                         'DB-SQL-001',  'Learn PostgreSQL from scratch: data types, constraints, joins, aggregation, and relational schema design.',                    'beginner',     12, 249000.00, TRUE, '2026-08-22 10:00:00+07', '2026-08-22 10:00:00+07'),
    (2, 'Advanced PostgreSQL: Indexing and Query Optimization', 'DB-SQL-002', 'Deep dive into B-tree and GIN indexes, EXPLAIN ANALYZE, query planning, and performance tuning for production workloads.',    'advanced',     14, 449000.00, TRUE, '2026-08-22 10:00:00+07', '2026-08-22 10:00:00+07'),
    (3, 'FastAPI: Building Production-Ready REST APIs',     'API-DEV-001', 'Build production-ready APIs with FastAPI, Pydantic validation, dependency injection, and async database access.',               'intermediate', 16, 349000.00, TRUE, '2026-08-25 10:00:00+07', '2026-08-25 10:00:00+07'),
    (3, 'API Authentication with JWT and OAuth 2.0',        'API-DEV-002', 'Secure your APIs with password hashing, JWT access and refresh tokens, OAuth 2.0 flows, and API security best practices.',      'intermediate', 10, 299000.00, TRUE, '2026-08-25 10:00:00+07', '2026-08-25 10:00:00+07'),
    (4, 'Docker for Backend Developers',                    'DVO-CLD-001', 'Containerize backend apps with Docker: images, multi-stage builds, volumes, networking, and Docker Compose.',                   'intermediate', 10, 279000.00, TRUE, '2026-08-28 10:00:00+07', '2026-08-28 10:00:00+07'),
    (4, 'CI/CD with GitHub Actions',                        'DVO-CLD-002', 'Automate testing, linting, and deployment pipelines with GitHub Actions workflows and secrets management.',                    'intermediate', 8,  249000.00, TRUE, '2026-08-28 10:00:00+07', '2026-08-28 10:00:00+07'),
    (5, 'Building LLM Backends with RAG and pgvector',      'AI-LLM-001',  'Build retrieval-augmented generation backends with embeddings, pgvector, chunking strategies, and LLM API integration.',       'advanced',     18, 599000.00, TRUE, '2026-09-01 10:00:00+07', '2026-09-01 10:00:00+07'),
    (5, 'AI Agents and Tool Calling with MCP',              'AI-LLM-002',  'Design AI agents that call tools and external services using the Model Context Protocol (MCP) and function calling.',          'advanced',     14, 549000.00, TRUE, '2026-09-01 10:00:00+07', '2026-09-01 10:00:00+07');

-- -------------------------------------------------------------
-- orders (8 rows)
-- user_id: 1 = Rusy, 2 = Alvian, 3 = Dzaky, 4 = Amanda, 5 = Sam
-- Covers all statuses: paid, pending, cancelled, refunded
-- total_amount_idr = sum of (quantity x unit_price_idr) in order_items
-- -------------------------------------------------------------
INSERT INTO orders (user_id, order_number, order_status, payment_method, total_amount_idr, ordered_at, paid_at)
VALUES
    (1, 'RVS-20261005-0001', 'paid',      'bank_transfer', 398000.00,  '2026-10-05 10:20:00+07', '2026-10-05 10:35:00+07'),
    (2, 'RVS-20261012-0002', 'paid',      'qris',          648000.00,  '2026-10-12 14:05:00+07', '2026-10-12 14:07:00+07'),
    (3, 'RVS-20261018-0003', 'paid',      'e_wallet',      558000.00,  '2026-10-18 19:30:00+07', '2026-10-18 19:31:00+07'),
    (4, 'RVS-20261025-0004', 'paid',      'credit_card',   1048000.00, '2026-10-25 09:45:00+07', '2026-10-25 09:46:00+07'),
    (5, 'RVS-20261102-0005', 'cancelled', 'bank_transfer', 249000.00,  '2026-11-02 21:10:00+07', NULL),
    (1, 'RVS-20261109-0006', 'paid',      'qris',          748000.00,  '2026-11-09 08:50:00+07', '2026-11-09 08:52:00+07'),
    (2, 'RVS-20261115-0007', 'refunded',  'credit_card',   449000.00,  '2026-11-15 16:25:00+07', '2026-11-15 16:26:00+07'),
    (3, 'RVS-20261124-0008', 'pending',   'bank_transfer', 498000.00,  '2026-11-24 11:00:00+07', NULL);

-- -------------------------------------------------------------
-- order_items (13 rows)
-- unit_price_idr is a snapshot of the product price at purchase time.
-- Order 3 buys 2 licenses of the same product (quantity = 2).
-- -------------------------------------------------------------
INSERT INTO order_items (order_id, product_id, quantity, unit_price_idr)
VALUES
    (1, 3,  1, 249000.00),  -- PostgreSQL for Beginners
    (1, 1,  1, 149000.00),  -- Git and GitHub Essentials
    (2, 5,  1, 349000.00),  -- FastAPI
    (2, 6,  1, 299000.00),  -- JWT and OAuth 2.0
    (3, 7,  2, 279000.00),  -- Docker (2 licenses)
    (4, 9,  1, 599000.00),  -- RAG and pgvector
    (4, 4,  1, 449000.00),  -- Advanced PostgreSQL
    (5, 8,  1, 249000.00),  -- CI/CD with GitHub Actions
    (6, 10, 1, 549000.00),  -- AI Agents with MCP
    (6, 2,  1, 199000.00),  -- REST API Design
    (7, 4,  1, 449000.00),  -- Advanced PostgreSQL
    (8, 8,  1, 249000.00),  -- CI/CD with GitHub Actions
    (8, 3,  1, 249000.00);  -- PostgreSQL for Beginners