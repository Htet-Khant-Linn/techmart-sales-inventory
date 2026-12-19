-- TechMart

-- Query 1: Identify low-stock products

SELECT
    product_id,
    product_name,
    unit_price,
    stock_quantity
FROM retail.product
WHERE stock_quantity < 5
ORDER BY stock_quantity ASC;

-- Query 2: Filter products by price range

SELECT
    product_id,
    product_name,
    unit_price,
    stock_quantity
FROM retail.product
WHERE unit_price BETWEEN 20000 AND 50000
ORDER BY unit_price DESC;


-- Query 3: Retrieve customer order details

SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.sale_price,
    oi.quantity * oi.sale_price AS subtotal,
    o.order_status
FROM retail.customer AS c
INNER JOIN retail.sales_order AS o
    ON c.customer_id = o.customer_id
INNER JOIN retail.order_item AS oi
    ON o.order_id = oi.order_id
INNER JOIN retail.product AS p
    ON oi.product_id = p.product_id
ORDER BY o.order_id, p.product_id;



-- Query 4: Identify customers without orders

SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM retail.customer AS c
LEFT JOIN retail.sales_order AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;

SELECT
    ROUND(AVG(unit_price), 2) AS average_price
FROM retail.product;

-- Query 5: Products priced above average

SELECT
    product_id,
    product_name,
    unit_price
FROM retail.product
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM retail.product
)
ORDER BY unit_price DESC;


-- Query 6: Total quantity sold for each product

SELECT
    p.product_id,
    p.product_name,
    SUM(
        CASE
            WHEN o.order_status = 'Completed'
            THEN oi.quantity
            ELSE 0
        END
    ) AS total_sold
FROM retail.product AS p
LEFT JOIN retail.order_item AS oi
    ON p.product_id = oi.product_id
LEFT JOIN retail.sales_order AS o
    ON oi.order_id = o.order_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC, p.product_id;




-- Query 7: Total sales amount by product category

SELECT
    c.category_name,
    SUM(oi.quantity * oi.sale_price) AS total_sales
FROM retail.category AS c
INNER JOIN retail.product AS p
    ON c.category_id = p.category_id
INNER JOIN retail.order_item AS oi
    ON p.product_id = oi.product_id
INNER JOIN retail.sales_order AS o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.category_id, c.category_name
ORDER BY total_sales DESC;


-- Query 8: Products sold more than 10 units

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM retail.product AS p
INNER JOIN retail.order_item AS oi
    ON p.product_id = oi.product_id
INNER JOIN retail.sales_order AS o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) > 10
ORDER BY total_sold DESC, p.product_id;