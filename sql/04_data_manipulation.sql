-- TechMart

-- 1. Add a fictional customer.
BEGIN;
INSERT INTO retail.customer (customer_id, customer_name, email, address)
VALUES (999, 'Test Customer', 'test999@example.com', 'Kamayut, Yangon')
RETURNING customer_id, customer_name, address;

-- 2. Change only the test customer's address.
UPDATE retail.customer
SET address = 'Hlaing, Yangon'
WHERE customer_id = 999 AND email = 'test999@example.com'
RETURNING customer_id, customer_name, address;

-- 3. Show the row removed by DELETE.
DELETE FROM retail.customer
WHERE customer_id = 999 AND email = 'test999@example.com'
RETURNING customer_id, customer_name, address;

-- 4. Discard test changes and check the original data.
ROLLBACK;
SELECT COUNT(*) AS total_customers,
       COUNT(CASE WHEN customer_id = 999 THEN 1 END) AS test_customers
FROM retail.customer;
