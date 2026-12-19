-- TechMart
BEGIN;

INSERT INTO retail.customer (customer_id, customer_name, email, phone, address)
VALUES
    (1, 'Aung Aung', 'aung.aung@example.com', '09000000001', 'Kamayut, Yangon'),
    (2, 'Su Su', 'su.su@example.com', '09000000002', 'Hlaing, Yangon'),
    (3, 'Min Khant', 'min.khant@example.com', '09000000003', 'Sanchaung, Yangon'),
    (4, 'May Thu', 'may.thu@example.com', '09000000004', 'Insein, Yangon'),
    (5, 'Kyaw Zin', 'kyaw.zin@example.com', '09000000005', 'Bahan, Yangon'),
    (6, 'Thiri Win', 'thiri.win@example.com', '09000000006', 'Tamwe, Yangon'),
    (7, 'Hlaing Moe', 'hlaing.moe@example.com', '09000000007', 'Yankin, Yangon'),
    (8, 'Yu Mon', 'yu.mon@example.com', '09000000008', 'Ahlon, Yangon'),
    (9, 'Nay Lin', 'nay.lin@example.com', '09000000009', 'Dagon, Yangon'),
    (10, 'Phyu Phyu', 'phyu.phyu@example.com', '09000000010', 'Mayangone, Yangon');

INSERT INTO retail.supplier (supplier_id, supplier_name, contact_name, email, phone)
VALUES
    (1, 'Golden Key Devices', 'Zaw Min', 'supply1@example.com', '09000010001'),
    (2, 'Delta Audio', 'Aye Aye', 'supply2@example.com', '09000010002'),
    (3, 'Lotus Power', 'Tun Tun', 'supply3@example.com', '09000010003'),
    (4, 'Mya Tech Supply', 'Nilar Win', 'supply4@example.com', '09000010004');

INSERT INTO retail.category (category_id, category_name)
VALUES
    (1, 'Input Devices'),
    (2, 'Keyboards'),
    (3, 'Cables'),
    (4, 'Audio'),
    (5, 'Power Accessories');

INSERT INTO retail.product (product_id, product_name, category_id, supplier_id, unit_price, stock_quantity)
VALUES
    (101, 'Wireless Mouse', 1, 1, 28000, 8),
    (102, 'Mechanical Keyboard', 2, 1, 85000, 4),
    (103, 'USB-C Cable', 3, 4, 10000, 35),
    (104, 'Wired Mouse', 1, 1, 15000, 12),
    (105, 'Bluetooth Keyboard', 2, 1, 60000, 6),
    (106, 'HDMI Cable', 3, 4, 18000, 2),
    (107, 'USB Headset', 4, 2, 42000, 15),
    (108, 'Bluetooth Speaker', 4, 2, 75000, 0),
    (109, 'Wall Charger', 5, 3, 35000, 10),
    (110, 'Power Bank', 5, 3, 90000, 3),
    (111, 'Gaming Mouse', 1, 1, 55000, 5),
    (112, 'Compact Keyboard', 2, 1, 48000, 11),
    (113, 'Ethernet Cable', 3, 4, 8000, 42),
    (114, 'Wired Earbuds', 4, 2, 12000, 20),
    (115, 'Car Charger', 5, 3, 24000, 9);

INSERT INTO retail.sales_order (order_id, customer_id, order_date, order_status)
VALUES
    (1001, 1, '2026-12-01', 'Completed'),
    (1002, 2, '2026-12-02', 'Completed'),
    (1003, 3, '2026-12-03', 'Completed'),
    (1004, 4, '2026-12-04', 'Completed'),
    (1005, 5, '2026-12-05', 'Completed'),
    (1006, 6, '2026-12-06', 'Completed'),
    (1007, 7, '2026-12-07', 'Completed'),
    (1008, 8, '2026-12-08', 'Completed'),
    (1009, 1, '2026-12-09', 'Completed'),
    (1010, 3, '2026-12-10', 'Completed'),
    (1011, 4, '2026-12-11', 'Pending'),
    (1012, 2, '2026-12-12', 'Cancelled');

INSERT INTO retail.order_item (order_id, product_id, quantity, sale_price)
VALUES
    (1001, 101, 2, 25000),
    (1001, 102, 1, 85000),
    (1001, 103, 3, 10000),
    (1002, 101, 4, 25000),
    (1002, 107, 1, 42000),
    (1003, 104, 2, 15000),
    (1003, 103, 5, 10000),
    (1004, 105, 1, 60000),
    (1004, 108, 2, 75000),
    (1005, 106, 3, 18000),
    (1005, 109, 1, 35000),
    (1006, 101, 6, 28000),
    (1006, 110, 1, 90000),
    (1007, 111, 1, 55000),
    (1007, 112, 2, 48000),
    (1008, 113, 4, 8000),
    (1008, 114, 3, 12000),
    (1009, 103, 6, 10000),
    (1009, 109, 2, 35000),
    (1010, 102, 1, 85000),
    (1010, 107, 2, 42000),
    (1011, 104, 3, 15000),
    (1011, 106, 1, 18000),
    (1012, 110, 1, 90000),
    (1012, 114, 9, 12000);

COMMIT;

-- Check Counts
SELECT 'customer' AS table_name, COUNT(*) AS row_count FROM retail.customer
UNION ALL
SELECT 'supplier' AS table_name, COUNT(*) AS row_count FROM retail.supplier
UNION ALL
SELECT 'category' AS table_name, COUNT(*) AS row_count FROM retail.category
UNION ALL
SELECT 'product' AS table_name, COUNT(*) AS row_count FROM retail.product
UNION ALL
SELECT 'sales_order' AS table_name, COUNT(*) AS row_count FROM retail.sales_order
UNION ALL
SELECT 'order_item' AS table_name, COUNT(*) AS row_count FROM retail.order_item;

-- Customer records
SELECT * FROM retail.customer
ORDER BY customer_id;

-- Supplier records
SELECT * FROM retail.supplier
ORDER BY supplier_id;

-- Category records
SELECT * FROM retail.category
ORDER BY category_id;

-- Product records
SELECT * FROM retail.product
ORDER BY product_id;

-- Sales order records
SELECT * FROM retail.sales_order
ORDER BY order_id;

-- Order item records
SELECT * FROM retail.order_item
ORDER BY order_id, product_id;
