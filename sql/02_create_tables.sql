-- TechMart
BEGIN;

-- Independent tables
CREATE TABLE retail.customer (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(254),
    phone VARCHAR(20),
    address TEXT
);

CREATE TABLE retail.supplier (
    supplier_id INTEGER PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(254),
    phone VARCHAR(20)
);

CREATE TABLE retail.category (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL UNIQUE
);

-- Each product has one category and one supplier.
CREATE TABLE retail.product (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER NOT NULL REFERENCES retail.category(category_id),
    supplier_id INTEGER NOT NULL REFERENCES retail.supplier(supplier_id),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price > 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0)
);

CREATE TABLE retail.sales_order (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES retail.customer(customer_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    order_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
        CHECK (order_status IN ('Pending', 'Completed', 'Cancelled'))
);

-- Store actual price charged for each product in the order
CREATE TABLE retail.order_item (
    order_id INTEGER NOT NULL REFERENCES retail.sales_order(order_id),
    product_id INTEGER NOT NULL REFERENCES retail.product(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    sale_price NUMERIC(12,2) NOT NULL CHECK (sale_price > 0),
    PRIMARY KEY (order_id, product_id)
);

COMMIT;

-- Verification: six rows 26 columns in total
SELECT table_name, COUNT(*) AS column_count
FROM information_schema.columns
WHERE table_schema = 'retail'
GROUP BY table_name
ORDER BY table_name;


SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'retail'
ORDER BY table_name, constraint_type;
