CREATE DATABASE btvn1;
USE btvn1;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK(price > 0),
    stock INT NOT NULL CHECK(stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',

    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK(quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK(total_price >= 0),

    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers(full_name, phone, address, customer_type)
VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Hai Phong', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'VIP'),
('Pham Thi D', '0904444444', 'TP HCM', 'Normal'),
('Hoang Van E', '0905555555', 'Can Tho', 'Normal'),
('Do Thi F', '0906666666', 'Hue', 'Normal'),
('Vu Van G', '0907777777', 'Nha Trang', 'Normal');

INSERT INTO products(product_name, category, price, stock)
VALUES
('iPhone 15', 'Electronics', 25000000, 10),
('Samsung S24', 'Electronics', 22000000, 8),
('Laptop Dell', 'Electronics', 18000000, 5),
('Ao Thun', 'Fashion', 250000, 20),
('Quan Jean', 'Fashion', 500000, 15),
('Giay Sneaker', 'Fashion', 1200000, 0),
('Ban Phim Co', 'Accessories', 1500000, 12),
('Chuot Gaming', 'Accessories', 800000, 9),
('Tai Nghe Bluetooth', 'Accessories', 2000000, 7),
('Sac Du Phong', 'Accessories', 600000, 11);

INSERT INTO orders(customer_id, order_date, status)
VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-03', 'completed'),
(3, '2026-04-05', 'cancelled'),
(1, '2026-04-08', 'completed'),
(4, '2026-04-10', 'completed');

INSERT INTO order_details(order_id, product_id, quantity, total_price)
VALUES
(1, 1, 1, 25000000),
(1, 4, 2, 500000),
(1, 7, 1, 1500000),

(2, 2, 1, 22000000),
(2, 5, 2, 1000000),

(3, 3, 1, 18000000),
(3, 8, 1, 800000),

(4, 1, 1, 25000000),
(4, 9, 1, 2000000),
(4, 10, 2, 1200000),

(5, 4, 3, 750000),
(5, 7, 1, 1500000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

SELECT * FROM customers;

SELECT *
FROM customers
WHERE id NOT IN (
    SELECT customer_id
    FROM orders
);

SELECT *
FROM products
WHERE stock = 0;

SELECT *
FROM orders
WHERE status = 'cancelled';

SELECT 
    o.id AS order_id,
    c.full_name,
    p.product_name,
    od.quantity,
    od.total_price
FROM order_details od
JOIN orders o ON od.order_id = o.id
JOIN customers c ON o.customer_id = c.id
JOIN products p ON od.product_id = p.id;