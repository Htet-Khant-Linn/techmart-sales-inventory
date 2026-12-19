-- TechMart

-- 1. Create the view. Each row represents one product in one order.
CREATE OR REPLACE VIEW retail.order_summary AS
SELECT o.order_id, o.order_date, c.customer_name,
       p.product_name, oi.quantity, oi.sale_price,
       oi.quantity * oi.sale_price AS subtotal,
       o.order_status
FROM retail.sales_order AS o
JOIN retail.customer AS c ON c.customer_id = o.customer_id
JOIN retail.order_item AS oi ON oi.order_id = o.order_id
JOIN retail.product AS p ON p.product_id = oi.product_id;

-- 2. Retrieve the three lines for order 1001.
SELECT *
FROM retail.order_summary
WHERE order_id = 1001
ORDER BY product_name;

-- 3. Calculate one total per completed order.
SELECT order_id, SUM(subtotal) AS order_total
FROM retail.order_summary
WHERE order_status = 'Completed'
GROUP BY order_id
ORDER BY order_id;
