CREATE DATABASE user_management_db;
USE user_management_db;
CREATE TABLE users (
user_id INT PRIMARY KEY AUTO_INCREMENT,
user_name VARCHAR (45) UNIQUE,
user_password VARCHAR (45) NOT NULL,
user_status VARCHAR(100) DEFAULT 'ACTIVE' CHECK ( user_status IN ('ACTIVE', 'INACTIVE'))
);
