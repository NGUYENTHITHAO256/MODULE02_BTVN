CREATE DATABASE IF NOT EXISTS school_db
CHARACTER SET utf8mb4 
/* character set utf8mb4 quy dinh bo ky tu ma database duoc phep luu.neu khong co hoac dung bo ky tu cu hon, chu co the bi loi thanh ??? hoac ky tu la */
COLLATE utf8mb4_unicode_ci;
/* collate utf8mb4_unicode_ci quy dinh cach so sanh va sap xep ca ky tu trong bo utf8mb4 do. chu ci nghia la case-insensitive tuc la khong phan biet chu hoa va chu thuong khi so sanh */ 
USE school_db;

CREATE TABLE STUDENTS (
Student_id INT PRIMARY KEY auto_increment,
Full_name VARCHAR(45) NOT NULL,
DoB date NOT NULL,
Gender ENUM ( "Nam", "Nu") NOT NUll
);