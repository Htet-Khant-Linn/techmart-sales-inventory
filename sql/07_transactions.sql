-- TechMart

-- 1. Create a session-only test table. Expected stock: 20.
CREATE TEMP TABLE stock_test (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock_quantity INTEGER NOT NULL CHECK (stock_quantity >= 0)
) ON COMMIT PRESERVE ROWS;

INSERT INTO stock_test VALUES (101, 'Wireless Mouse', 20);
SELECT * FROM stock_test;

-- 2. Sell three units and commit. Expected stock: 17.
BEGIN;
UPDATE stock_test SET stock_quantity = stock_quantity - 3
WHERE product_id = 101;
COMMIT;
SELECT * FROM stock_test;

-- 3. Simulate a mistaken deduction. Expected stock: 12 in this session.
BEGIN;
UPDATE stock_test SET stock_quantity = stock_quantity - 5
WHERE product_id = 101;
SELECT * FROM stock_test;

-- 4. Cancel entire uncommitted transaction. Expected stock: 17.
ROLLBACK;
SELECT * FROM stock_test;

-- 5. Receive ten units, set a savepoint then deduct four by mistake.
-- Expected stock: 23. Stock at the savepoint was 27.
BEGIN;
UPDATE stock_test SET stock_quantity = stock_quantity + 10
WHERE product_id = 101;
SAVEPOINT after_restock;
UPDATE stock_test SET stock_quantity = stock_quantity - 4
WHERE product_id = 101;
SELECT * FROM stock_test;

-- 6. Undo only deduction and commit the restock. Expected stock: 27.
ROLLBACK TO SAVEPOINT after_restock;
COMMIT;
SELECT * FROM stock_test;


-- Remove the Temp Table
ROLLBACK;
DROP TABLE IF EXISTS pg_temp.stock_test;