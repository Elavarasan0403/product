-- Create Database
CREATE DATABASE IF NOT EXISTS product_db;
USE product_db;

-- Create Products Table
CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description LONGTEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    category VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category),
    INDEX idx_name (name)
);

-- Insert Sample Data
INSERT INTO products (name, description, price, quantity, category) VALUES
('Wireless Bluetooth Headphones', 'High-quality wireless headphones with noise cancellation, 30-hour battery life, and premium sound quality.', 79.99, 45, 'Electronics'),
('USB-C Charging Cable', 'Fast charging USB-C cable compatible with all devices. Length: 2 meters. Durable nylon braided design.', 9.99, 150, 'Electronics'),
('Laptop Stand', 'Adjustable aluminum laptop stand for better ergonomics. Supports laptops up to 17 inches.', 49.99, 30, 'Electronics'),
('Organic Coffee Beans', 'Premium organic coffee beans from sustainable sources. Medium roast with rich, smooth flavor. 1kg bag.', 24.99, 85, 'Food & Beverages'),
('Stainless Steel Water Bottle', 'Double-wall insulated water bottle keeps drinks cold for 24 hours or hot for 12 hours. Capacity: 1 liter.', 34.99, 60, 'Sports'),
('Yoga Mat', 'Non-slip yoga mat with 6mm thickness for comfort and stability. Eco-friendly rubber material. Includes carrying strap.', 29.99, 40, 'Sports'),
('Desk Lamp with USB Port', 'LED desk lamp with adjustable brightness and color temperature. Built-in USB charging port.', 39.99, 25, 'Home & Garden'),
('Python Programming Book', 'Comprehensive guide to Python programming for beginners and intermediate learners. 500+ pages with practical examples.', 45.00, 50, 'Books');
