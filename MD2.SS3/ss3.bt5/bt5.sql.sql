CREATE DATABASE IF NOT EXISTS courses_management_db;
USE courses_management_db;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS teachers;

CREATE TABLE teachers(
teacher_id INT PRIMARY KEY,
teacher_name VARCHAR(45) NOT NULL,
teacher_email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE courses(
course_id INT PRIMARY KEY,
course_name VARCHAR(100) NOT NULL,
course_description VARCHAR(255) NOT NULL,
course_price DECIMAL(10,2) NOT NULL,
teacher_Id INT NOT NULL,
FOREIGN KEY ( teacher_Id) REFERENCES teachers(teacher_id)
);
CREATE TABLE students(
student_id INT PRIMARY KEY,
student_full_name VARCHAR(45) NOT NULL,
student_email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE enrollments(
enrollment_id INT PRIMARY KEY,
enrollment_date DATE NOT NULL,
course_id INT NOT NULL,
student_id INT NOT NULL,
FOREIGN KEY( course_id) REFERENCES courses(course_id),
FOREIGN KEY( student_id) REFERENCES students(student_id)
);
ALTER TABLE courses
MODIFY COLUMN course_price DECIMAL(10,2) NOT NULL CHECK( course_price > 0);
