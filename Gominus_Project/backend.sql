-- ------------------------------------------
-- GOMINUS PIZZA DATABASE SETUP SCRIPT (MySQL)
-- ------------------------------------------

-- 1. DATABASE CREATION
-- Drop the database if it exists to ensure a clean start
DROP DATABASE IF EXISTS gominus;
CREATE DATABASE gominus;
USE gominus;

-- 2. TABLE DEFINITIONS

-- Table 1: pizza_types (Menu Master Data)
-- This defines the basic pizza type, category, and ingredients.
CREATE TABLE pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY, -- e.g., 'bbq_ckn', 'hawaiian'
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    ingredients TEXT NOT NULL,
    -- Custom column to store the Base64 image data for front-end rendering
    image_base64 TEXT
);

-- Table 2: pizzas (Price and Size Configuration)
-- This defines the specific SKU/ID for each size/type combination and its price.
-- The front-end uses the 'inr_price' column.
CREATE TABLE pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY, -- e.g., 'bbq_ckn_l'
    pizza_type_id VARCHAR(50) NOT NULL,
    size CHAR(1) NOT NULL,             -- S, M, L
    price DECIMAL(10, 2) NOT NULL,     -- Original USD price
    inr_price DECIMAL(10, 2) NOT NULL, -- Calculated INR price (for Gominus app)
    
    FOREIGN KEY (pizza_type_id) REFERENCES pizza_types(pizza_type_id)
);

-- Table 3: users (Mock Users for Frontend Login)
-- Stores credentials and user information.
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Table 4: orders (Customer Transaction Header)
-- Stores the general information about a transaction.
CREATE TABLE orders (
    order_id INT PRIMARY KEY, -- Corresponds to order_id in uploaded CSV
    user_id INT,              -- Links to the user who placed the order (via Mock Login)
    order_date DATE NOT NULL,
    order_time TIME NOT NULL,
    total_amount DECIMAL(10, 2), -- The calculated total of the order
    delivery_status ENUM('PENDING', 'PREPARING', 'OUT_FOR_DELIVERY', 'DELIVERED') DEFAULT 'PENDING',
    
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Table 5: order_details (Individual Pizza Items in an Order)
-- Stores the specific items and quantities for each order.
CREATE TABLE order_details (
    order_details_id INT PRIMARY KEY, -- Corresponds to order_details_id in uploaded CSV
    order_id INT NOT NULL,
    pizza_id VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

-- 3. DATA LOADING COMMANDS (Conceptual)
-- NOTE: For a real setup, you would use commands like these to load data from your CSV files.
-- LOAD DATA LOCAL INFILE '/path/to/your/files/orders.csv'
-- INTO TABLE orders
-- FIELDS TERMINATED BY ',' 
-- IGNORE 1 LINES;

-- 4. Mock Data for Demonstration (Users)
-- These users simulate successful login in the frontend.
INSERT INTO users (username, password_hash) VALUES ('JaneDoe', 'mock_hash_123');
INSERT INTO users (username, password_hash) VALUES ('JohnSmith', 'mock_hash_456');

-- 5. Indexes for Performance
CREATE INDEX idx_order_date_time ON orders (order_date, order_time);
CREATE INDEX idx_order_pizza ON order_details (order_id, pizza_id);
