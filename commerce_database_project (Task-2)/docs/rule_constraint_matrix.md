# Rule-to-Constraint Matrix

These are proposed business rules for this demonstration database. They are assumptions because the supplied download was HTML, not the original commerce seed database.

| No. | Business rule | Database enforcement |
|---|---|---|
| 1 | Every customer must have a unique email address. | `UNIQUE` constraint on `customers.email` (case-insensitive collation). |
| 2 | Product prices and stock quantities cannot be negative. | `CHECK` constraints on `products.unit_price` and `products.stock_quantity`. |
| 3 | An order must use billing and shipping addresses belonging to that same customer. | `BEFORE INSERT/UPDATE` triggers on `orders`. |
| 4 | An order cannot be confirmed, shipped, or delivered unless it contains at least one item. | `BEFORE UPDATE` trigger on `orders.order_status`; application should add items and change status in one transaction. |
| 5 | A successful payment cannot exceed the order's item total. | `BEFORE INSERT/UPDATE` triggers on `payments`. |

## Additional integrity rules
- Foreign keys reject orphan records.
- Order-item quantity must be greater than zero.
- An order cannot contain the same product twice; update its quantity instead.
- Customer, product, and order history is retained by restrictive foreign keys rather than deleting referenced records.
- Shipped/delivered order items cannot be edited or deleted.
