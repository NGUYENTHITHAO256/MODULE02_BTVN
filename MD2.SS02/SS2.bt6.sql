DROP DATABASE IF EXISTS product_order_db;
CREATE DATABASE product_order_db;
USE product_order_db;
CREATE TABLE orders(
order_id INT PRIMARY KEY,
order_date DATE NOT NULL,
order_status ENUM( 'New', 'Paid') NOT NULL
);
CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR(20) NOT NULL,
product_price DECIMAL(10,2) NOT NULL CHECK ( product_price >0)
);
CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0),
    PRIMARY KEY (order_id , product_id),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    FOREIGN KEY (product_id)
        REFERENCES products (product_id)
);
