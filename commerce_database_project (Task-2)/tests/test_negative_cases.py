import sqlite3
import unittest
from pathlib import Path

DB = Path(__file__).resolve().parents[1] / "commerce.db"

class CommerceDatabaseNegativeTests(unittest.TestCase):
    def setUp(self):
        self.conn = sqlite3.connect(DB)
        self.conn.execute("PRAGMA foreign_keys = ON")

    def tearDown(self):
        self.conn.rollback()
        self.conn.close()

    def test_duplicate_customer_email_rejected(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO customers(first_name,last_name,email)
                VALUES('Test','User','ANANYA.RAO@example.com')
            """)

    def test_negative_product_price_rejected(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO products(category_id,sku,product_name,unit_price,stock_quantity)
                VALUES(1,'BAD-PRICE','Invalid Product',-10,5)
            """)

    def test_negative_stock_rejected(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO products(category_id,sku,product_name,unit_price,stock_quantity)
                VALUES(1,'BAD-STOCK','Invalid Stock',10,-1)
            """)

    def test_orphan_order_item_rejected(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO order_items(order_id,product_id,quantity,unit_price_at_purchase)
                VALUES(9999,1,1,599)
            """)

    def test_zero_quantity_rejected(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO order_items(order_id,product_id,quantity,unit_price_at_purchase)
                VALUES(2,1,0,599)
            """)

    def test_order_cannot_be_confirmed_without_items(self):
        self.conn.execute("""
            INSERT INTO orders(customer_id,billing_address_id,shipping_address_id,order_status)
            VALUES(1,1,2,'PENDING')
        """)
        new_id = self.conn.execute("SELECT last_insert_rowid()").fetchone()[0]
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute(
                "UPDATE orders SET order_status='CONFIRMED' WHERE order_id=?",
                (new_id,)
            )

    def test_order_cannot_use_another_customers_address(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO orders(customer_id,billing_address_id,shipping_address_id)
                VALUES(1,3,2)
            """)

    def test_successful_payment_cannot_exceed_order_total(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.conn.execute("""
                INSERT INTO payments(order_id,amount,payment_method,payment_status)
                VALUES(1,99999,'UPI','SUCCESS')
            """)

if __name__ == "__main__":
    unittest.main(verbosity=2)
