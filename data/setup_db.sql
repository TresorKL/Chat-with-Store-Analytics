-- ============================================================
-- TechMart Store DB — Setup Script
-- Run this in MySQL Workbench against your MySQL server
-- ============================================================

CREATE DATABASE IF NOT EXISTS store_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE store_db;

-- Create user with read-only access (matches .env credentials)
CREATE USER IF NOT EXISTS 'analytics_user'@'localhost' IDENTIFIED BY '12345678';
GRANT SELECT ON store_db.* TO 'analytics_user'@'localhost';
FLUSH PRIVILEGES;

-- ============================================================
-- TABLES
-- ============================================================

CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    product_id      INT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(200) NOT NULL,
    category_id     INT NOT NULL,
    price           DECIMAL(10, 2) NOT NULL,
    stock_quantity  INT NOT NULL DEFAULT 0,
    created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    city        VARCHAR(100),
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
    order_id     INT AUTO_INCREMENT PRIMARY KEY,
    customer_id  INT NOT NULL,
    status       ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') NOT NULL DEFAULT 'pending',
    total_amount DECIMAL(10, 2) NOT NULL,
    created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id     INT AUTO_INCREMENT PRIMARY KEY,
    order_id    INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT NOT NULL,
    unit_price  DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ============================================================
-- SEED DATA
-- ============================================================

INSERT INTO categories (name) VALUES
    ('Smartphones'),
    ('Laptops'),
    ('Audio'),
    ('Smart Home'),
    ('Accessories');

INSERT INTO products (name, category_id, price, stock_quantity, created_at) VALUES
    ('iPhone 15 Pro',              1, 999.99,  45, '2024-01-10 09:00:00'),
    ('Samsung Galaxy S24',         1, 849.99,  60, '2024-01-12 09:00:00'),
    ('Google Pixel 8',             1, 699.99,  38, '2024-01-15 09:00:00'),
    ('OnePlus 12',                 1, 599.99,  22, '2024-02-01 09:00:00'),
    ('MacBook Pro 14"',            2, 1999.99, 20, '2024-01-08 09:00:00'),
    ('Dell XPS 15',                2, 1749.99, 15, '2024-01-09 09:00:00'),
    ('Lenovo ThinkPad X1 Carbon',  2, 1499.99, 18, '2024-01-20 09:00:00'),
    ('ASUS ZenBook 14',            2, 999.99,  30, '2024-02-05 09:00:00'),
    ('Sony WH-1000XM5',            3, 349.99,  55, '2024-01-05 09:00:00'),
    ('AirPods Pro 2nd Gen',        3, 249.99,  80, '2024-01-06 09:00:00'),
    ('Bose QuietComfort 45',       3, 329.99,  40, '2024-01-18 09:00:00'),
    ('JBL Flip 6',                 3, 129.99,  70, '2024-02-10 09:00:00'),
    ('Amazon Echo Dot 5th Gen',    4, 49.99,   100,'2024-01-07 09:00:00'),
    ('Google Nest Hub 2nd Gen',    4, 99.99,   65, '2024-01-14 09:00:00'),
    ('Philips Hue Starter Kit',    4, 199.99,  35, '2024-01-22 09:00:00'),
    ('Ring Video Doorbell 4',      4, 219.99,  28, '2024-02-03 09:00:00'),
    ('Anker 65W USB-C Charger',    5, 35.99,   200,'2024-01-03 09:00:00'),
    ('Logitech MX Master 3S',      5, 99.99,   90, '2024-01-11 09:00:00'),
    ('Samsung T7 Portable SSD 1TB',5, 89.99,   75, '2024-01-16 09:00:00'),
    ('Spigen iPhone 15 Case',      5, 19.99,   300,'2024-01-25 09:00:00');

INSERT INTO customers (name, email, city, created_at) VALUES
    ('Alice Martin',    'alice.martin@email.com',    'New York',     '2024-01-15 10:00:00'),
    ('Bob Johnson',     'bob.johnson@email.com',     'Los Angeles',  '2024-01-18 11:00:00'),
    ('Carol White',     'carol.white@email.com',     'Chicago',      '2024-01-20 09:30:00'),
    ('David Lee',       'david.lee@email.com',       'Houston',      '2024-01-22 14:00:00'),
    ('Eva Brown',       'eva.brown@email.com',       'Phoenix',      '2024-01-25 08:45:00'),
    ('Frank Wilson',    'frank.wilson@email.com',    'Philadelphia', '2024-02-01 10:15:00'),
    ('Grace Kim',       'grace.kim@email.com',       'San Antonio',  '2024-02-03 13:00:00'),
    ('Henry Davis',     'henry.davis@email.com',     'San Diego',    '2024-02-05 16:30:00'),
    ('Irene Garcia',    'irene.garcia@email.com',    'Dallas',       '2024-02-07 09:00:00'),
    ('James Martinez',  'james.martinez@email.com',  'San Jose',     '2024-02-10 11:45:00'),
    ('Karen Thompson',  'karen.thompson@email.com',  'Austin',       '2024-02-12 14:20:00'),
    ('Leo Anderson',    'leo.anderson@email.com',    'Jacksonville', '2024-02-15 10:00:00'),
    ('Mia Taylor',      'mia.taylor@email.com',      'Seattle',      '2024-02-18 08:30:00'),
    ('Nathan Harris',   'nathan.harris@email.com',   'Denver',       '2024-02-20 12:00:00'),
    ('Olivia Clark',    'olivia.clark@email.com',    'Boston',       '2024-02-22 15:00:00'),
    ('Paul Lewis',      'paul.lewis@email.com',      'Nashville',    '2024-03-01 09:00:00'),
    ('Quinn Robinson',  'quinn.robinson@email.com',  'Portland',     '2024-03-03 10:30:00'),
    ('Rachel Walker',   'rachel.walker@email.com',   'Las Vegas',    '2024-03-05 11:00:00'),
    ('Sam Young',       'sam.young@email.com',       'Memphis',      '2024-03-08 14:00:00'),
    ('Tina Hall',       'tina.hall@email.com',       'Atlanta',      '2024-03-10 16:00:00');

INSERT INTO orders (customer_id, status, total_amount, created_at) VALUES
    (1,  'delivered',  1249.98, '2024-01-16 10:30:00'),
    (1,  'delivered',   349.99, '2024-02-10 14:00:00'),
    (2,  'delivered',  1999.99, '2024-01-19 09:00:00'),
    (2,  'shipped',     229.98, '2024-03-15 11:00:00'),
    (3,  'delivered',   849.99, '2024-01-21 13:00:00'),
    (3,  'delivered',   249.99, '2024-02-14 10:00:00'),
    (4,  'delivered',  2349.98, '2024-01-23 08:30:00'),
    (4,  'processing',  99.99, '2024-03-20 12:00:00'),
    (5,  'delivered',   699.99, '2024-01-26 15:00:00'),
    (5,  'delivered',   129.99, '2024-02-20 09:30:00'),
    (6,  'delivered',  1499.99, '2024-02-02 10:00:00'),
    (6,  'cancelled',   199.99, '2024-03-01 14:00:00'),
    (7,  'delivered',   379.98, '2024-02-04 11:30:00'),
    (7,  'shipped',     89.99,  '2024-03-18 13:00:00'),
    (8,  'delivered',  1099.98, '2024-02-06 09:00:00'),
    (9,  'delivered',   269.98, '2024-02-08 16:00:00'),
    (10, 'delivered',  2249.98, '2024-02-11 10:30:00'),
    (11, 'delivered',   449.98, '2024-02-13 14:00:00'),
    (12, 'delivered',   999.99, '2024-02-16 08:45:00'),
    (12, 'shipped',     155.98, '2024-03-22 11:00:00'),
    (13, 'delivered',  1749.99, '2024-02-19 13:30:00'),
    (14, 'delivered',   329.99, '2024-02-21 10:00:00'),
    (15, 'delivered',   299.98, '2024-02-23 15:30:00'),
    (16, 'processing',  599.99, '2024-03-02 09:00:00'),
    (17, 'delivered',  1249.98, '2024-03-04 11:00:00'),
    (18, 'delivered',   219.99, '2024-03-06 14:30:00'),
    (19, 'pending',     149.98, '2024-03-09 10:00:00'),
    (20, 'delivered',  2049.98, '2024-03-11 12:00:00'),
    (1,  'delivered',   119.98, '2024-03-13 09:30:00'),
    (3,  'shipped',     999.99, '2024-03-25 16:00:00');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1,  1,  1, 999.99),  -- Alice: iPhone 15 Pro
    (1,  20, 1, 249.99),  -- Alice: Case (price at time of order)
    (2,  9,  1, 349.99),  -- Alice: Sony WH-1000XM5
    (3,  5,  1, 1999.99), -- Bob: MacBook Pro
    (4,  17, 2, 35.99),   -- Bob: 2x Anker Charger
    (4,  18, 1, 99.99),   -- Bob: Logitech Mouse (price diff)
    (5,  2,  1, 849.99),  -- Carol: Galaxy S24
    (6,  10, 1, 249.99),  -- Carol: AirPods Pro
    (7,  5,  1, 1999.99), -- David: MacBook Pro
    (7,  9,  1, 349.99),  -- David: Sony headphones
    (8,  18, 1, 99.99),   -- David: Logitech Mouse
    (9,  3,  1, 699.99),  -- Eva: Pixel 8
    (10, 12, 1, 129.99),  -- Eva: JBL Flip 6
    (11, 7,  1, 1499.99), -- Frank: ThinkPad
    (12, 15, 1, 199.99),  -- Frank: Philips Hue (cancelled)
    (13, 13, 2, 49.99),   -- Grace: 2x Echo Dot
    (13, 17, 2, 35.99),   -- Grace: 2x Charger (slightly off, adjusted)
    (14, 19, 1, 89.99),   -- Grace: SSD
    (15, 10, 1, 249.99),  -- Henry: AirPods
    (15, 11, 1, 329.99),  -- Henry: Bose headphones
    (15, 20, 1, 19.99),   -- Henry: Case
    (16, 14, 1, 99.99),   -- Irene: Nest Hub
    (16, 17, 1, 35.99),   -- Irene: Charger
    (16, 20, 1, 19.99),   -- Irene: Case (adjusted for total)
    (17, 6,  1, 1749.99), -- James: Dell XPS 15
    (17, 18, 1, 99.99),   -- James: Mouse
    (17, 17, 1, 35.99),   -- James: Charger (adjusted)
    (18, 10, 1, 249.99),  -- Karen: AirPods
    (18, 17, 2, 35.99),   -- Karen: 2x Charger
    (19, 8,  1, 999.99),  -- Leo: ASUS ZenBook
    (20, 12, 1, 129.99),  -- Mia: JBL
    (20, 19, 1, 89.99),   -- Mia: SSD (adjusted)
    (21, 11, 1, 329.99),  -- Nathan: Bose QuietComfort 45 (product_id 11)
    (22, 15, 1, 299.98),  -- Olivia: Philips Hue (adjusted)
    (23, 4,  1, 599.99),  -- Paul: OnePlus 12
    (24, 1,  1, 999.99),  -- Quinn: iPhone 15 Pro
    (24, 20, 1, 249.99),  -- Quinn: Case
    (25, 16, 1, 219.99),  -- Rachel: Ring Doorbell
    (26, 17, 1, 35.99),   -- Sam: Charger
    (26, 20, 1, 19.99),   -- Sam: Case
    (26, 13, 1, 49.99),   -- Sam: Echo Dot
    (27, 19, 1, 89.99),   -- Tina: SSD
    (27, 20, 1, 19.99),   -- Tina: Case
    (28, 5,  1, 1999.99), -- Tina: MacBook Pro
    (28, 18, 1, 99.99),   -- Tina: Mouse (adjusted)
    (29, 17, 2, 35.99),   -- Alice: 2x Charger
    (29, 20, 1, 19.99),   -- Alice: Case (adjusted)
    (30, 8,  1, 999.99);  -- Carol: ASUS ZenBook

-- ============================================================
-- Quick verification
-- ============================================================
SELECT 'categories' AS tbl, COUNT(*) AS rows FROM categories
UNION ALL SELECT 'products',  COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'orders',    COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;
