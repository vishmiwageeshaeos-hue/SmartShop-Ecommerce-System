CREATE DATABASE IF NOT EXISTS smartshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE smartshop;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(100) NOT NULL,email VARCHAR(150) NOT NULL UNIQUE,password VARCHAR(255) NOT NULL,role ENUM('customer','admin') DEFAULT 'customer',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE products(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(150) NOT NULL,description TEXT,category VARCHAR(80),price DECIMAL(10,2) NOT NULL,stock INT NOT NULL DEFAULT 0,image VARCHAR(255) DEFAULT 'assets/product-placeholder.svg',active TINYINT(1) DEFAULT 1);
CREATE TABLE orders(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NOT NULL,total DECIMAL(10,2) NOT NULL,status VARCHAR(40) DEFAULT 'Processing',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id));
CREATE TABLE order_items(id INT AUTO_INCREMENT PRIMARY KEY,order_id INT NOT NULL,product_id INT NOT NULL,quantity INT NOT NULL,unit_price DECIMAL(10,2) NOT NULL,FOREIGN KEY(order_id) REFERENCES orders(id),FOREIGN KEY(product_id) REFERENCES products(id));
INSERT INTO products(name,description,category,price,stock,image) VALUES
('Wireless Headphones','Clear everyday sound with a comfortable fit.','Electronics',8500,12,'assets/headphones.svg'),
('Smart Watch','A clean everyday watch for activity and notifications.','Electronics',12500,8,'assets/watch.svg'),
('Desk Lamp','Minimal LED desk lamp for study and work.','Home',4200,20,'assets/lamp.svg'),
('Travel Backpack','A practical backpack for daily essentials.','Accessories',6900,15,'assets/bag.svg'),
('Bluetooth Speaker','Compact speaker for music at home.','Electronics',5750,10,'assets/speaker.svg'),
('Water Bottle','Reusable stainless-steel bottle.','Lifestyle',1850,30,'assets/bottle.svg');
