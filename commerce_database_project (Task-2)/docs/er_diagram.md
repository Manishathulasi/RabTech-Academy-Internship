# Commerce Database ER Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ADDRESSES : has
    CUSTOMERS ||--o{ ORDERS : places
    CATEGORIES ||--o{ PRODUCTS : groups
    ADDRESSES ||--o{ ORDERS : billing_address
    ADDRESSES ||--o{ ORDERS : shipping_address
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
    ORDERS ||--o{ PAYMENTS : receives
    ORDERS ||--o| SHIPMENTS : has

    CUSTOMERS {
        int customer_id PK
        string first_name
        string last_name
        string email UK
        string phone
        string customer_status
    }
    ADDRESSES {
        int address_id PK
        int customer_id FK
        string address_type
        string line1
        string city
        string state
        string postal_code
        string country
    }
    CATEGORIES {
        int category_id PK
        string category_name UK
        string description
    }
    PRODUCTS {
        int product_id PK
        int category_id FK
        string sku UK
        string product_name
        decimal unit_price
        int stock_quantity
        string product_status
    }
    ORDERS {
        int order_id PK
        int customer_id FK
        int billing_address_id FK
        int shipping_address_id FK
        datetime order_date
        string order_status
    }
    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price_at_purchase
    }
    PAYMENTS {
        int payment_id PK
        int order_id FK
        decimal amount
        string payment_method
        string payment_status
    }
    SHIPMENTS {
        int shipment_id PK
        int order_id FK
        string tracking_number
        string shipment_status
    }
```

`ORDERS` to `ORDER_ITEMS` is intended to be one-to-many, with at least one item required before confirmation. The ER diagram notation shows the intended business relationship; the trigger enforces the confirmation rule.
