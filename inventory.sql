-- Inventory Management System for a Game Lodge - SQLite Database Schema
-- Database: inventory.db

-- Enable foreign key constraints
PRAGMA foreign_keys = ON;

--Drop existing tables if they exist (in reverse order due to foreign keys)
DROP TABLE IF EXISTS stock_updates;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS purchases_orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;

-- Table to store supplier information
CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    contact_info TEXT
);

-- Table to store product categories
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name TEXT NOT NULL,
    category_description TEXT
);  

-- Table to store product information
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sku TEXT UNIQUE NOT NULL,
    product_name TEXT NOT NULL,
    category_id INTEGER,
    supplier_id INTEGER,
    price REAL NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    min_stock_level INTEGER DEFAULT 0,
    max_stock_level INTEGER,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Table to record purchase orders
CREATE TABLE purchases_orders (
    po_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER,
    supplier_id INTEGER,
    quantity INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    expected_delivery_date TEXT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Table to record sales orders
CREATE TABLE sales_orders (
    sales_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER,
    customer_name TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    sales_date TEXT NOT NULL,
    expected_delivery_date TEXT NOT NULL,
    delivery_address TEXT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Table to track stock updates
CREATE TABLE stock_updates (    
    update_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER,
    supplier_id INTEGER,
    change_quantity INTEGER NOT NULL,
    update_date TEXT NOT NULL,
    reason TEXT NOT NULL CHECK (reason IN ('purchase', 'sale', 'adjustment')),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);  

-- Sample Data Insertion
INSERT INTO suppliers (name, contact_info) VALUES 
    ('Bidfood SA', 'Tel: 011-234-5678, Email: orders@bidfood.co.za'),
    ('Makro', 'Tel: 011-876-5432, Email: sales@makro.co.za'),
    ('Meat Deli', 'Tel: 013-555-1234, Email: info@meatdeli.co.za'),
    ('Ultraliquor', 'Tel: 021-444-8899, Email: contact@ultraliqour.co.za');

INSERT INTO categories (category_name, category_description) VALUES
    ('Beverages - Alcoholic', 'Wines, beers, spirits and cocktail ingredients'),
    ('Beverages - Non-Alcoholic', 'Soft drinks, juices, water and hot beverages'),
    ('Food - Fresh Produce', 'Fresh fruits, vegetables and herbs'),
    ('Food - Meat & Protein', 'Fresh and frozen meats, poultry and fish'),
    ('Food - Dairy', 'Milk, cheese, butter, yogurt and cream');

INSERT INTO products (sku, product_name, category_id, supplier_id, price, stock_quantity, min_stock_level, max_stock_level) VALUES
    ('ALC001', 'Red Wine - Cabernet Sauvignon', 1, 1, 120.00, 50, 10, 100),
    ('ALC002', 'White Wine - Chardonnay', 1, 1, 110.00, 40, 10, 80),
    ('ALC003', 'Castle Lager 330ml', 1, 2, 18.00, 240, 96, 500),
    ('NALC001', 'Orange Juice - 1L', 2, 2, 25.00, 100, 20, 200),
    ('NALC002', 'Coca-Cola 330ml', 2, 2, 15.00, 300, 75, 600),
    ('NALC003', 'Mineral Water - 500ml', 2, 2, 10.00, 200, 50, 500),
    ('FP001', 'Fresh Strawberries - 250g', 3, 3, 30.00, 60, 15, 120),
    ('FP002', 'Potatos - 1kg', 3, 3, 18.00, 80, 20, 160),
    ('FP003', 'Broccoli - 1 head', 3, 3, 20.00, 70, 10, 140),
    ('MP001', 'Beef Sirloin - 1kg', 4, 3, 150.00, 40, 10, 80),
    ('MP002', 'Pork Chops - 1kg', 4, 3, 90.00, 60, 15, 120),
    ('MP003', 'Chicken Breasts - 1kg', 4, 3, 80.00, 70, 20, 150),
    ('DA001', 'Full Cream Milk - 2L', 5, 4, 28.00, 100, 25, 200),
    ('DA002', 'Cheddar Cheese - 500g', 5, 4, 60.00, 80, 15, 160);

INSERT INTO purchases_orders (product_id, quantity, purchase_date) VALUES 
    (1, 60, '2025-10-15'),
    (4, 150, '2025-10-20'),
    (7, 80, '2025-10-22'),
    (10, 50, '2025-10-25'),
    (13, 120, '2025-10-28');

INSERT INTO sales_orders (product_id, quantity, sales_date) VALUES 
    (1, 10, '2025-10-16'),
    (4, 50, '2025-10-21'),
    (7, 20, '2025-10-23'),
    (10, 10, '2025-10-26'),
    (13, 20, '2025-10-29');

INSERT INTO stock_updates (product_id, supplier_id, change_quantity, update_date, reason) VALUES 
    (1, 1, 60, '2025-10-15', 'purchase'),
    (4, 2, 150, '2025-10-20', 'purchase'),
    (7, 3, 80, '2025-10-22', 'purchase'),
    (10, 3, 50, '2025-10-25', 'purchase'),
    (13, 4, 120, '2025-10-28', 'purchase'),
    (1, NULL, -10, '2025-10-16', 'sale'),
    (4, NULL, -50, '2025-10-21', 'sale'),
    (7, NULL, -20, '2025-10-23', 'sale'),
    (10, NULL, -10, '2025-10-26', 'sale'),
    (13, NULL, -20, '2025-10-29', 'sale');