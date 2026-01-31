CREATE DATABASE IF NOT EXISTS MyCompany;
USE MyCompany;

CREATE TABLE Departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(id)
);

INSERT INTO Departments (name) 
VALUES ('IT'), ('HR'), ('Marketing'), ('Sales');

INSERT INTO Employees (first_name, last_name, department_id) VALUES 
('Иван', 'Иванов', 1), 
('Мария', 'Петрова', 1), 
('Георги', 'Георгиев', 2), 
('Елена', 'Димитрова', 3), 
('Стефан', 'Николов', NULL);

SELECT 
    Employees.first_name, 
    Employees.last_name, 
    Departments.name AS department_name
FROM Employees
INNER JOIN Departments ON Employees.department_id = Departments.id;CREATE TABLE Departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);
SELECT 
    Employees.first_name, 
    Employees.last_name, 
    Departments.name AS department_name
FROM Employees
INNER JOIN Departments ON Employees.department_id = Departments.id;
