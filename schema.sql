PRAGMA foreign_keys = ON;

CREATE TABLE shops (
    shop_id     INTEGER PRIMARY KEY,
    name        VARCHAR(50)  NOT NULL,
    district    VARCHAR(50)  NOT NULL,
    opened_on   DATE         NOT NULL
);

CREATE TABLE baristas (
    barista_id  INTEGER PRIMARY KEY,
    shop_id     INTEGER      NOT NULL REFERENCES shops(shop_id),
    full_name   VARCHAR(100) NOT NULL,
    hired_on    DATE         NOT NULL,
    hourly_rate DECIMAL(8,2) NOT NULL
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE,
    joined_on   DATE         NOT NULL
);

CREATE TABLE loyalty_cards (
    card_id     INTEGER PRIMARY KEY,
    customer_id INTEGER      NOT NULL UNIQUE REFERENCES customers(customer_id),
    level       VARCHAR(10)  NOT NULL CHECK (level IN ('Silver', 'Gold')),
    points      INTEGER      NOT NULL DEFAULT 0
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name        VARCHAR(50)  NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id  INTEGER PRIMARY KEY,
    category_id INTEGER      NOT NULL REFERENCES categories(category_id),
    name        VARCHAR(50)  NOT NULL,
    price       DECIMAL(8,2) NOT NULL
);

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER      REFERENCES customers(customer_id),
    shop_id     INTEGER      NOT NULL REFERENCES shops(shop_id),
    barista_id  INTEGER      NOT NULL REFERENCES baristas(barista_id),
    ordered_at  DATETIME     NOT NULL
);

CREATE TABLE order_items (
    order_id    INTEGER      NOT NULL REFERENCES orders(order_id),
    product_id  INTEGER      NOT NULL REFERENCES products(product_id),
    quantity    INTEGER      NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
