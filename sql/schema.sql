-- =============================================================
-- RevoShop Database Schema (PostgreSQL)
-- Database : revoshop_db
-- Purpose  : Online store selling digital backend development modules
-- Naming   : snake_case, plural table names, primary keys named <entity>_id
-- =============================================================

-- Reset block: drops existing tables so this script can be re-run on a dev database.
-- WARNING: this deletes all existing data in these tables.
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders      CASCADE;
DROP TABLE IF EXISTS products    CASCADE;
DROP TABLE IF EXISTS categories  CASCADE;
DROP TABLE IF EXISTS users       CASCADE;

-- -------------------------------------------------------------
-- Table: users
-- Purpose: registered customer accounts
-- -------------------------------------------------------------
CREATE TABLE users (
    user_id        SERIAL        PRIMARY KEY,
    full_name      VARCHAR(100)  NOT NULL,
    email          VARCHAR(255)  NOT NULL UNIQUE,
    password_hash  VARCHAR(255)  NOT NULL,
    phone_number   VARCHAR(20),
    is_active      BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at     TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
    updated_at     TIMESTAMPTZ   NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------
-- Table: categories
-- Purpose: product categories (e.g. Python, Database, DevOps)
-- -------------------------------------------------------------
CREATE TABLE categories (
    category_id    SERIAL        PRIMARY KEY,
    category_name  VARCHAR(100)  NOT NULL UNIQUE,
    description    TEXT,
    created_at     TIMESTAMPTZ   NOT NULL DEFAULT NOW()
);


-- -------------------------------------------------------------
-- Table: products
-- Purpose: digital backend modules sold in the store
-- Relationship: each product belongs to exactly one category
-- -------------------------------------------------------------
CREATE TABLE products (
    product_id                SERIAL         PRIMARY KEY,
    category_id               INTEGER        NOT NULL,
    product_name              VARCHAR(150)   NOT NULL,
    sku                       VARCHAR(50)    NOT NULL UNIQUE,
    description               TEXT,
    difficulty_level          VARCHAR(20)    NOT NULL,
    estimated_duration_hours  SMALLINT       NOT NULL,
    price_idr                 NUMERIC(12,2)  NOT NULL,
    is_active                 BOOLEAN        NOT NULL DEFAULT TRUE,
    created_at                TIMESTAMPTZ    NOT NULL DEFAULT NOW(),
    updated_at                TIMESTAMPTZ    NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT chk_products_difficulty_level
        CHECK (difficulty_level IN ('beginner', 'intermediate', 'advanced')),
    CONSTRAINT chk_products_estimated_duration_hours
        CHECK (estimated_duration_hours > 0),
    CONSTRAINT chk_products_price_idr
        CHECK (price_idr >= 0)
);

-- Index on the foreign key column to speed up JOINs and category filters.
CREATE INDEX idx_products_category_id ON products (category_id);