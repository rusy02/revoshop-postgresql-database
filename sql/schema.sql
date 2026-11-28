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



-- -------------------------------------------------------------
-- Table: orders
-- Purpose: orders placed by users
-- Relationship: each order belongs to exactly one user
-- -------------------------------------------------------------
CREATE TABLE orders (
    order_id          SERIAL         PRIMARY KEY,
    user_id           INTEGER        NOT NULL,
    order_number      VARCHAR(30)    NOT NULL UNIQUE,
    order_status      VARCHAR(20)    NOT NULL DEFAULT 'pending',
    payment_method    VARCHAR(30)    NOT NULL,
    total_amount_idr  NUMERIC(14,2)  NOT NULL,
    ordered_at        TIMESTAMPTZ    NOT NULL DEFAULT NOW(),
    paid_at           TIMESTAMPTZ,

    CONSTRAINT fk_orders_user
        FOREIGN KEY (user_id) REFERENCES users (user_id),
    CONSTRAINT chk_orders_order_status
        CHECK (order_status IN ('pending', 'paid', 'cancelled', 'refunded')),
    CONSTRAINT chk_orders_payment_method
        CHECK (payment_method IN ('bank_transfer', 'qris', 'e_wallet', 'credit_card')),
    CONSTRAINT chk_orders_total_amount_idr
        CHECK (total_amount_idr >= 0)
);

-- Index on the foreign key column to speed up "orders of a user" lookups.
CREATE INDEX idx_orders_user_id ON orders (user_id);



-- -------------------------------------------------------------
-- Table: order_items
-- Purpose: junction table linking orders and products (many-to-many)
-- Relationship: order_id -> orders, product_id -> products
-- Note: unit_price_idr stores the price at purchase time (price snapshot);
--       quantity can represent the number of licenses bought.
-- -------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id   SERIAL         PRIMARY KEY,
    order_id        INTEGER        NOT NULL,
    product_id      INTEGER        NOT NULL,
    quantity        INTEGER        NOT NULL DEFAULT 1,
    unit_price_idr  NUMERIC(12,2)  NOT NULL,

    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT uq_order_items_order_product
        UNIQUE (order_id, product_id),
    CONSTRAINT chk_order_items_quantity
        CHECK (quantity > 0),
    CONSTRAINT chk_order_items_unit_price_idr
        CHECK (unit_price_idr >= 0)
);

-- Index on product_id (order_id is already covered by the UNIQUE constraint above).
CREATE INDEX idx_order_items_product_id ON order_items (product_id);


