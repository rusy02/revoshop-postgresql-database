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


    