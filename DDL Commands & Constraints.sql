CREATE DATABASE employee;
USE employee;
-- DDL Commands 
CREATE TABLE Departments(
   department_id INT,
   department_name VARCHAR(100)
   ); 
   
   CREATE TABLE Location(
   Location_id INT,
   Location_name VARCHAR(100)
   ); 
   
   CREATE TABLE  Employees(
    Employees_id INT,
    Employees_name VARCHAR(100)
   ); 

DESC employees;
ALTER TABLE employees add email VARCHAR(100);

ALTER TABLE employees add designation VARCHAR(50);
ALTER TABLE employees MODIFY designation VARCHAR(100);

ALTER TABLE employees add age VARCHAR(50);
ALTER TABLE employees DROP COLUMN age;

ALTER TABLE employees add hire_date DATE;
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_joining;

RENAME TABLE Departments TO Departments_Info;
show tables;

RENAME TABLE Location TO Locations;

TRUNCATE TABLE employees;

DROP TABLE employees;

DROP DATABASE employee;

-- Constraints 

CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(100) NOT NULL UNIQUE
   ); 

CREATE TABLE Location(
   Location_id INT PRIMARY KEY AUTO_INCREMENT,
   Location_name VARCHAR(100) NOT NULL UNIQUE
   ); 
   
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    department_id INT,
    location_id INT,
	FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),
	FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);