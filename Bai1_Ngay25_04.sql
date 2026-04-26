CREATE DATABASE BTVN1;

USE BTVN1;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0912345678', 'Hanoi', 'VIP'),
('Tran Thi B', '0922345678', 'Hanoi', 'VIP'),
('Le Van C', '0932345678', 'HCM', 'Normal'),
('Pham Minh D', '0942345678', 'Da Nang', 'Normal'),
('Hoang An E', '0952345678', 'Hai Phong', 'Normal'),
('Dang Thu F', '0962345678', 'Can Tho', 'Normal'),
('Bui Quang G', '0972345678', 'Hue', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 15000, 50),
('Banh mi', 'Food', 10000, 20),
('Mi tom', 'Food', 5000, 100),
('Nuoc khoang', 'Drink', 7000, 0),
('Coca Cola', 'Drink', 12000, 30),
('Khan uot', 'Personal Care', 25000, 15),
('Dau goi', 'Personal Care', 80000, 10),
('Kem danh rang', 'Personal Care', 35000, 25),
('Gao te', 'Food', 180000, 40),
('Nuoc ep cam', 'Drink', 20000, 12);

INSERT INTO orders (customer_id, status) VALUES 
(1, 'completed'), 
(2, 'completed'), 
(3, 'completed'), 
(4, 'cancelled'), 
(5, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 30000), 
(1, 2, 1, 10000), 
(1, 3, 5, 25000),
(2, 5, 2, 24000), 
(2, 6, 1, 25000), 
(2, 7, 1, 80000),
(3, 8, 2, 70000), 
(3, 9, 1, 180000),
(4, 1, 1, 15000), 
(4, 10, 2, 40000),
(5, 2, 2, 20000), 
(5, 5, 1, 12000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;