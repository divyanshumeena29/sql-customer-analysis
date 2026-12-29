-- SQL Customer Analysis — schema
-- Sample / practice database for portfolio learning. Not real client data.
-- Tested with SQLite. Table and column design also works in PostgreSQL / MySQL
-- (adjust DATE handling in queries.sql if your database differs).

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,          -- anonymised in sample data
    city          TEXT NOT NULL,
    region        TEXT NOT NULL,          -- North / South / East / West
    segment       TEXT NOT NULL,          -- New / Regular / Premium
    signup_date   DATE NOT NULL
);

CREATE TABLE products (
    product_id   INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category     TEXT NOT NULL,           -- Electronics / Fashion / Home / Sports
    list_price   INTEGER NOT NULL         -- price in ₹
);

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers (customer_id),
    order_date  DATE NOT NULL,
    status      TEXT NOT NULL             -- Completed / Cancelled / Returned
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES orders (order_id),
    product_id    INTEGER NOT NULL REFERENCES products (product_id),
    quantity      INTEGER NOT NULL,
    unit_price    INTEGER NOT NULL        -- actual price charged, in ₹
);
