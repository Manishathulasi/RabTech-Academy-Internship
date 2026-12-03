# Commerce Database Project

A sample relational commerce database built with SQLite.

> **Important scope note:** The uploaded file supplied for this task contained RabTech Academy website HTML rather than the advertised commerce seed SQL. This project is therefore a newly created demonstration database with realistic sample records and explicitly stated assumed business rules. It is not the original RabTech seed dataset.

## Contents
- `commerce.db` — ready-to-open SQLite database
- `migrations/001_initial_schema.sql` — tables, keys, checks, indexes and triggers
- `migrations/002_seed_data.sql` — sample customers, addresses, categories, products, orders, order items, payments and shipment
- `tests/test_negative_cases.py` — negative tests for invalid states and orphan records
- `docs/er_diagram.md` — Mermaid ER diagram
- `docs/rule_constraint_matrix.md` — business rule to database constraint mapping

## Open the database
1. Install DB Browser for SQLite or use the SQLite extension in VS Code.
2. Open `commerce.db`.
3. Browse tables such as `customers`, `products`, `orders` and `order_items`.

## Rebuild from SQL files
Run the following from this project folder:
```bash
sqlite3 commerce.db < migrations/001_initial_schema.sql
sqlite3 commerce.db < migrations/002_seed_data.sql
```
If the `sqlite3` command is not installed, open DB Browser for SQLite, create/open a database, and execute the two SQL files in order using the Execute SQL tab.

## Run negative tests
Use Python 3:
```bash
python -m unittest discover -s tests -v
```
The tests deliberately attempt invalid inserts/updates and pass when SQLite rejects them.

## Useful verification queries
```sql
-- Products and their category
SELECT p.product_name, c.category_name, p.unit_price, p.stock_quantity
FROM products p JOIN categories c ON c.category_id = p.category_id;

-- Order totals
SELECT o.order_id, c.first_name || ' ' || c.last_name AS customer,
       SUM(oi.quantity * oi.unit_price_at_purchase) AS order_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, customer;

-- Payment status
SELECT order_id, payment_method, amount, payment_status FROM payments;
```

## Retention and cardinality notes
- A customer can have multiple addresses and multiple orders.
- Each order references one customer, one billing address and one shipping address.
- A category can contain multiple products.
- An order contains multiple order items; each order item references one product.
- An order can have multiple payment attempts and at most one shipment record in this initial model.
- Referenced customers, addresses, products and orders are protected from deletion using restrictive foreign keys to preserve transaction history. Inactive/discontinued statuses are used instead of deleting historical records.
