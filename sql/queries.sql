-- =============================================================
-- RevoShop Sample Queries (PostgreSQL)
-- Database : revoshop_db
-- Requires : sql/schema.sql and sql/seed.sql executed first
-- Run with : psql -h localhost -U postgres -d revoshop_db -f sql/queries.sql
--
-- Clause order (must be written in this order):
--   SELECT -> FROM -> WHERE -> ORDER BY -> LIMIT
-- Meaning: pick columns, from which table, filter rows,
-- sort the remaining rows, then keep only the first N rows.
-- =============================================================

-- -------------------------------------------------------------
-- Query 1: Top 2 most expensive active intermediate modules
-- WHERE    : keeps only active modules with difficulty 'intermediate'
-- ORDER BY : sorts the remaining rows by price, highest first
-- LIMIT    : returns only the first 2 rows
-- -------------------------------------------------------------
SELECT product_id, product_name, difficulty_level, price_idr
FROM products
WHERE difficulty_level = 'intermediate'
  AND is_active = TRUE
ORDER BY price_idr DESC
LIMIT 2;

-- -------------------------------------------------------------
-- Query 2: 3 most recent paid orders
-- WHERE    : keeps only orders with status 'paid'
-- ORDER BY : sorts by order time, newest first
-- LIMIT    : returns only the first 3 rows
-- -------------------------------------------------------------
SELECT order_number, user_id, payment_method, total_amount_idr, ordered_at
FROM orders
WHERE order_status = 'paid'
ORDER BY ordered_at DESC
LIMIT 3;

