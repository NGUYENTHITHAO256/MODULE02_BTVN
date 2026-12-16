CREATE DATABASE IF NOT EXISTS users_management_db;
USE users_management_db;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
user_id INT PRIMARY KEY,
user_name VARCHAR(45) NOT NULL UNIQUE,
user_password VARCHAR(45) NOT NULL,
user_email VARCHAR(100) NOT NULL UNIQUE,
user_status VARCHAR(20) DEFAULT 'ACTIVE'
);
ALTER TABLE users
ADD CONSTRAINT check_user_status CHECK(user_status IN('ACTIVE', 'INACTIVE'));
