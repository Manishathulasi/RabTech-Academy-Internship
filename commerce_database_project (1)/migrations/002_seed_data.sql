
INSERT INTO customers (customer_id, first_name, last_name, email, phone) VALUES
(1,'Ananya','Rao','ananya.rao@example.com','9876543210'),
(2,'Karthik','Sharma','karthik.sharma@example.com','9876501234'),
(3,'Meera','Iyer','meera.iyer@example.com','9894012345');

INSERT INTO addresses (address_id, customer_id, address_type, line1, city, state, postal_code, country, is_default) VALUES
(1,1,'BILLING','12 Lake View Road','Chennai','Tamil Nadu','600028','India',1),
(2,1,'SHIPPING','12 Lake View Road','Chennai','Tamil Nadu','600028','India',1),
(3,2,'BILLING','44 Park Street','Coimbatore','Tamil Nadu','641001','India',1),
(4,2,'SHIPPING','8 Green Avenue','Coimbatore','Tamil Nadu','641018','India',1),
(5,3,'BILLING','21 Temple Road','Madurai','Tamil Nadu','625001','India',1),
(6,3,'SHIPPING','21 Temple Road','Madurai','Tamil Nadu','625001','India',1);

INSERT INTO categories (category_id, category_name, description) VALUES
(1,'Electronics','Electronic devices and accessories'),
(2,'Books','Printed educational and general books'),
(3,'Home','Home and kitchen products');

INSERT INTO products (product_id, category_id, sku, product_name, description, unit_price, stock_quantity) VALUES
(1,1,'ELEC-001','Wireless Mouse','2.4 GHz wireless mouse',599.00,40),
(2,1,'ELEC-002','USB-C Hub','Multiport USB-C adapter',1499.00,25),
(3,2,'BOOK-001','SQL Fundamentals','Beginner database textbook',450.00,60),
(4,3,'HOME-001','Desk Lamp','LED study desk lamp',899.00,18),
(5,1,'ELEC-003','Keyboard','Compact wired keyboard',799.00,30);

INSERT INTO orders (order_id, customer_id, billing_address_id, shipping_address_id, order_date, order_status, notes) VALUES
(1,1,1,2,'2026-11-20 10:30:00','CONFIRMED','First sample order'),
(2,2,3,4,'2026-11-21 14:15:00','PENDING','Awaiting confirmation'),
(3,3,5,6,'2026-11-22 09:00:00','SHIPPED','Sample shipped order');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price_at_purchase) VALUES
(1,1,1,2,599.00),
(2,1,3,1,450.00),
(3,2,2,1,1499.00),
(4,3,4,1,899.00),
(5,3,5,1,799.00);

INSERT INTO payments (payment_id, order_id, payment_date, amount, payment_method, payment_status, transaction_reference) VALUES
(1,1,'2026-11-20 10:35:00',1648.00,'UPI','SUCCESS','TXN-DEMO-1001'),
(2,2,'2026-11-21 14:20:00',1499.00,'COD','PENDING','TXN-DEMO-1002'),
(3,3,'2026-11-22 09:10:00',1698.00,'CARD','SUCCESS','TXN-DEMO-1003');

INSERT INTO shipments (shipment_id, order_id, shipped_at, courier_name, tracking_number, shipment_status) VALUES
(1,3,'2026-11-22 12:00:00','Demo Express','TRACK-DEMO-3003','IN_TRANSIT');
