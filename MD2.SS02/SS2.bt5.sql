CREATE DATABASE IF NOT EXISTS students_management_db;
USE students_management_db;
CREATE TABLE Classes (
class_id INT PRIMARY KEY auto_increment,
class_name VARCHAR(45) NOT NULL,
academic_year VARCHAR(45) NOT NULL
);
CREATE TABLE students (
student_id INT PRIMARY KEY auto_increment,
student_name VARCHAR(20) NOT NULL,
Dob DATE NOT NULL,
gender ENUM('Nam', 'Nu') NOT NULL,
class_id INT NOT NULL,
FOREIGN KEY (Class_id) REFERENCES Classes( class_id)
);
