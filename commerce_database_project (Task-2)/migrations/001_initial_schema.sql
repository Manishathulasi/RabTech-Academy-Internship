
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL COLLATE NOCASE UNIQUE,
    phone TEXT,
    customer_status TEXT NOT NULL DEFAULT 'ACTIVE'
        CHECK (customer_status IN ('ACTIVE','INACTIVE')),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS addresses (
    address_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    address_type TEXT NOT NULL CHECK (address_type IN ('BILLING','SHIPPING')),
    line1 TEXT NOT NULL,
    line2 TEXT,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    postal_code TEXT NOT NULL,
    country TEXT NOT NULL DEFAULT 'India',
    is_default INTEGER NOT NULL DEFAULT 0 CHECK (is_default IN (0,1)),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER NOT NULL,
    sku TEXT NOT NULL UNIQUE,
    product_name TEXT NOT NULL,
    description TEXT,
    unit_price NUMERIC NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    product_status TEXT NOT NULL DEFAULT 'ACTIVE'
        CHECK (product_status IN ('ACTIVE','INACTIVE','DISCONTINUED')),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    billing_address_id INTEGER NOT NULL,
    shipping_address_id INTEGER NOT NULL,
    order_date TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status TEXT NOT NULL DEFAULT 'PENDING'
        CHECK (order_status IN ('PENDING','CONFIRMED','SHIPPED','DELIVERED','CANCELLED')),
    notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
    FOREIGN KEY (billing_address_id) REFERENCES addresses(address_id) ON DELETE RESTRICT,
    FOREIGN KEY (shipping_address_id) REFERENCES addresses(address_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase NUMERIC NOT NULL CHECK (unit_price_at_purchase >= 0),
    UNIQUE (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    payment_date TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC NOT NULL CHECK (amount > 0),
    payment_method TEXT NOT NULL CHECK (payment_method IN ('UPI','CARD','NET_BANKING','COD')),
    payment_status TEXT NOT NULL DEFAULT 'PENDING'
        CHECK (payment_status IN ('PENDING','SUCCESS','FAILED','REFUNDED')),
    transaction_reference TEXT UNIQUE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS shipments (
    shipment_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL UNIQUE,
    shipped_at TEXT,
    delivered_at TEXT,
    courier_name TEXT,
    tracking_number TEXT UNIQUE,
    shipment_status TEXT NOT NULL DEFAULT 'NOT_SHIPPED'
        CHECK (shipment_status IN ('NOT_SHIPPED','IN_TRANSIT','DELIVERED','RETURNED')),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
    CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL)
);

CREATE INDEX IF NOT EXISTS idx_orders_customer_date ON orders(customer_id, order_date);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON order_items(product_id);
CREATE INDEX IF NOT EXISTS idx_payments_order ON payments(order_id);

-- Prevent orders from being placed with addresses belonging to another customer.
CREATE TRIGGER IF NOT EXISTS trg_order_address_customer_insert
BEFORE INSERT ON orders
FOR EACH ROW
WHEN
    NOT EXISTS (SELECT 1 FROM addresses a
                WHERE a.address_id = NEW.billing_address_id
                  AND a.customer_id = NEW.customer_id)
    OR
    NOT EXISTS (SELECT 1 FROM addresses a
                WHERE a.address_id = NEW.shipping_address_id
                  AND a.customer_id = NEW.customer_id)
BEGIN
    SELECT RAISE(ABORT, 'Order addresses must belong to the order customer');
END;

CREATE TRIGGER IF NOT EXISTS trg_order_address_customer_update
BEFORE UPDATE OF customer_id, billing_address_id, shipping_address_id ON orders
FOR EACH ROW
WHEN
    NOT EXISTS (SELECT 1 FROM addresses a
                WHERE a.address_id = NEW.billing_address_id
                  AND a.customer_id = NEW.customer_id)
    OR
    NOT EXISTS (SELECT 1 FROM addresses a
                WHERE a.address_id = NEW.shipping_address_id
                  AND a.customer_id = NEW.customer_id)
BEGIN
    SELECT RAISE(ABORT, 'Order addresses must belong to the order customer');
END;

-- An order must contain at least one item before it can be confirmed.
CREATE TRIGGER IF NOT EXISTS trg_confirm_order_requires_item
BEFORE UPDATE OF order_status ON orders
FOR EACH ROW
WHEN NEW.order_status IN ('CONFIRMED','SHIPPED','DELIVERED')
 AND NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.order_id = NEW.order_id)
BEGIN
    SELECT RAISE(ABORT, 'An order must contain at least one item before confirmation');
END;

-- Do not allow more than one successful payment whose total exceeds the order value.
CREATE TRIGGER IF NOT EXISTS trg_payment_not_over_order_total
BEFORE INSERT ON payments
FOR EACH ROW
WHEN NEW.payment_status = 'SUCCESS'
 AND NEW.amount > (
     SELECT COALESCE(SUM(quantity * unit_price_at_purchase), 0)
     FROM order_items WHERE order_id = NEW.order_id
 )
BEGIN
    SELECT RAISE(ABORT, 'Successful payment cannot exceed order total');
END;

CREATE TRIGGER IF NOT EXISTS trg_payment_update_not_over_order_total
BEFORE UPDATE OF amount, payment_status, order_id ON payments
FOR EACH ROW
WHEN NEW.payment_status = 'SUCCESS'
 AND NEW.amount > (
     SELECT COALESCE(SUM(quantity * unit_price_at_purchase), 0)
     FROM order_items WHERE order_id = NEW.order_id
 )
BEGIN
    SELECT RAISE(ABORT, 'Successful payment cannot exceed order total');
END;

-- Keep an order's items immutable once the order is shipped or delivered.
CREATE TRIGGER IF NOT EXISTS trg_no_item_change_after_shipping
BEFORE UPDATE ON order_items
FOR EACH ROW
WHEN (SELECT order_status FROM orders WHERE order_id = OLD.order_id) IN ('SHIPPED','DELIVERED')
BEGIN
    SELECT RAISE(ABORT, 'Cannot change items after an order is shipped');
END;

CREATE TRIGGER IF NOT EXISTS trg_no_item_delete_after_shipping
BEFORE DELETE ON order_items
FOR EACH ROW
WHEN (SELECT order_status FROM orders WHERE order_id = OLD.order_id) IN ('SHIPPED','DELIVERED')
BEGIN
    SELECT RAISE(ABORT, 'Cannot delete items after an order is shipped');
END;
