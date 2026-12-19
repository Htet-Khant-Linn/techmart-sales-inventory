# TechMart Sales and Inventory Management System

TechMart is a PostgreSQL database for a fictional electronics accessories store in Yangon, Myanmar. It tracks inventory and customer orders, identifies products that need restocking, and calculates sales revenue in Myanmar kyat (MMK).

![Entity–relationship diagram](diagrams/techmart_erd.png)

## Database design

The `retail` schema contains 71 fictional records across six tables.

| Table | Records | Purpose |
| --- | ---: | --- |
| `customer` | 10 | Customer names and contact details |
| `supplier` | 4 | Supplier and contact information |
| `category` | 5 | Product groups for sales reporting |
| `product` | 15 | Current prices, stock levels, categories and suppliers |
| `sales_order` | 12 | Customer, date and status of each order |
| `order_item` | 25 | Products, quantities and prices charged per order |

The composite primary key `(order_id, product_id)` keeps each product on one line per order. Recording the sale price separately from the current product price preserves historical revenue when prices change.

## Run the project

Use **PostgreSQL 18** and **pgAdmin 4**. Start with a fresh database and an account that can create databases.

1. Open the Query Tool on `postgres` with Auto-commit enabled. In [01_database_schema.sql](sql/01_database_schema.sql), run **only** `CREATE DATABASE techmart_db;` first.
2. Refresh the database list and open a new Query Tool on `techmart_db`. Run the remaining statements in the same file to create and verify the `retail` schema.
3. Run [02_create_tables.sql](sql/02_create_tables.sql) to create the six tables and their constraints.
4. Run [03_sample_data.sql](sql/03_sample_data.sql) once to load the sample data. Check the row counts against the table above.

### Explore the database

| Script | What it demonstrates |
| --- | --- |
| [04_data_manipulation.sql](sql/04_data_manipulation.sql) | Insert, update and delete a test customer, then roll back the transaction. |
| [05_advanced_queries.sql](sql/05_advanced_queries.sql) | Answer eight business questions using filters, joins, a subquery, `GROUP BY` and `HAVING`. |
| [06_views.sql](sql/06_views.sql) | Create the `retail.order_summary` view, inspect order 1001 and calculate completed order totals. |
| [07_transactions.sql](sql/07_transactions.sql) | Use `COMMIT`, `ROLLBACK` and `SAVEPOINT` to correct stock changes in a temporary table. |

Run the numbered blocks in scripts 04 and 07 separately, keeping each script in one Query Tool tab. In script 07, check the final stock of 27 units before dropping the temporary table.

## Example query

Which products sold more than 10 units across completed orders? After running script 06, use the view to find out.

```sql
SELECT product_name, SUM(quantity) AS units_sold
FROM retail.order_summary
WHERE order_status = 'Completed'
GROUP BY product_name
HAVING SUM(quantity) > 10
ORDER BY units_sold DESC;
```

| Product | Units sold |
| --- | ---: |
| USB-C Cable | 14 |
| Wireless Mouse | 12 |

The 10 completed orders account for **53 units sold** and **MMK 1,462,000 in revenue**. The sales totals exclude one pending order and one cancelled order.

---

**Htet Khant Linn** · DATA 300 – Data Management · Parami University