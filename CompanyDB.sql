-- Create Database
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- Department Table
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_Name VARCHAR(50),
    Location VARCHAR(50)
);

-- Employee Table
CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_Name VARCHAR(100),
    Gender CHAR(1),
    DOB DATE,
    Designation VARCHAR(50),
    Salary DECIMAL(10,2),
    Dept_ID INT,
    Joining_Date DATE,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- Project Table
CREATE TABLE Project (
    Proj_ID INT PRIMARY KEY AUTO_INCREMENT,
    Proj_Name VARCHAR(100),
    Start_Date DATE,
    End_Date DATE,
    Dept_ID INT,
    Budget DECIMAL(12,2),
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- Works_On Table
CREATE TABLE Works_On (
    Emp_ID INT,
    Proj_ID INT,
    Role VARCHAR(50),
    Hours_Worked INT,
    PRIMARY KEY (Emp_ID, Proj_ID),
    FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID),
    FOREIGN KEY (Proj_ID) REFERENCES Project(Proj_ID)
);

-- Client Table
CREATE TABLE Client (
    Client_ID INT PRIMARY KEY AUTO_INCREMENT,
    Client_Name VARCHAR(100),
    Industry VARCHAR(50),
    Contact_Email VARCHAR(100),
    City VARCHAR(50)
);

-- Project_Client Relationship
CREATE TABLE Project_Client (
    Proj_ID INT,
    Client_ID INT,
    PRIMARY KEY (Proj_ID, Client_ID),
    FOREIGN KEY (Proj_ID) REFERENCES Project(Proj_ID),
    FOREIGN KEY (Client_ID) REFERENCES Client(Client_ID)
);

-- Salary History Table
CREATE TABLE Salary_History (
    Record_ID INT PRIMARY KEY AUTO_INCREMENT,
    Emp_ID INT,
    Old_Salary DECIMAL(10,2),
    New_Salary DECIMAL(10,2),
    Change_Date DATE,
    FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID)
);

-- Insert Data into Department
INSERT INTO Department (Dept_Name, Location) VALUES
('Human Resources', 'New York'),
('IT', 'San Francisco'),
('Finance', 'Chicago'),
('Marketing', 'Boston'),
('Operations', 'Los Angeles'),
('R&D', 'Seattle'),
('Legal', 'Houston'),
('Customer Support', 'Miami');

-- Insert Data into Employee
INSERT INTO Employee (Emp_Name, Gender, DOB, Designation, Salary, Dept_ID, Joining_Date) VALUES
('Alice Johnson', 'F', '1989-04-22', 'HR Manager', 75000, 1, '2020-02-10'),
('Bob Smith', 'M', '1992-06-12', 'Software Engineer', 85000, 2, '2021-05-15'),
('Carol White', 'F', '1990-09-03', 'Accountant', 60000, 3, '2019-03-20'),
('David Brown', 'M', '1991-11-10', 'Marketing Analyst', 62000, 4, '2022-07-01'),
('Ethan Green', 'M', '1988-02-15', 'System Admin', 78000, 2, '2020-09-12'),
('Fiona Gray', 'F', '1995-05-05', 'Operations Executive', 67000, 5, '2018-06-23'),
('George Wilson', 'M', '1993-03-21', 'Research Engineer', 91000, 6, '2019-11-18'),
('Hannah Lee', 'F', '1996-01-19', 'Legal Advisor', 85000, 7, '2021-02-25'),
('Ian Thomas', 'M', '1994-07-09', 'Customer Support Lead', 58000, 8, '2019-09-01'),
('Julia Roberts', 'F', '1997-08-25', 'Software Developer', 80000, 2, '2022-01-15'),
('Kevin Parker', 'M', '1989-12-12', 'Finance Manager', 92000, 3, '2017-04-10'),
('Laura Adams', 'F', '1991-10-14', 'Recruiter', 62000, 1, '2021-09-20'),
('Michael Clark', 'M', '1990-06-30', 'DevOps Engineer', 88000, 2, '2020-05-10'),
('Natalie Green', 'F', '1993-09-11', 'Marketing Executive', 61000, 4, '2018-08-16'),
('Oliver King', 'M', '1987-03-28', 'Operations Head', 95000, 5, '2016-11-04');

-- Insert Data into Project
INSERT INTO Project (Proj_Name, Start_Date, End_Date, Dept_ID, Budget) VALUES
('Website Redesign', '2024-01-01', '2024-12-31', 2, 150000),
('Recruitment Drive', '2024-03-01', '2024-09-30', 1, 60000),
('Budget Planning FY25', '2024-04-01', '2024-11-30', 3, 120000),
('Ad Campaign 2024', '2024-05-01', '2024-10-30', 4, 95000),
('Process Optimization', '2024-02-01', '2024-08-15', 5, 110000),
('AI Research Initiative', '2024-01-15', '2025-01-15', 6, 250000),
('Legal Compliance Update', '2024-07-01', '2024-12-01', 7, 80000),
('Customer Feedback Portal', '2024-03-15', '2024-09-15', 8, 70000);

-- Insert Data into Works_On
INSERT INTO Works_On (Emp_ID, Proj_ID, Role, Hours_Worked) VALUES
(2, 1, 'Developer', 200),
(10, 1, 'Developer', 180),
(13, 1, 'DevOps Engineer', 150),
(1, 2, 'Manager', 120),
(12, 2, 'Recruiter', 90),
(3, 3, 'Accountant', 130),
(11, 3, 'Finance Manager', 160),
(4, 4, 'Analyst', 200),
(14, 4, 'Executive', 180),
(6, 5, 'Coordinator', 170),
(15, 5, 'Operations Head', 190),
(7, 6, 'Research Engineer', 220),
(5, 1, 'System Admin', 100),
(8, 7, 'Advisor', 150),
(9, 8, 'Support Lead', 210);

-- Insert Data into Client
INSERT INTO Client (Client_Name, Industry, Contact_Email, City) VALUES
('TechNova Inc.', 'Technology', 'contact@technova.com', 'San Francisco'),
('BrightFinance LLC', 'Finance', 'info@brightfinance.com', 'Chicago'),
('GlobalReach Media', 'Marketing', 'sales@globalreach.com', 'Boston'),
('HealthPlus Corp.', 'Healthcare', 'support@healthplus.com', 'New York'),
('EcoBuild Ltd.', 'Construction', 'projects@ecobuild.com', 'Los Angeles'),
('RetailEdge', 'Retail', 'contact@retailedge.com', 'Seattle'),
('SkyLegal Group', 'Legal', 'services@skylegal.com', 'Houston'),
('GreenPlanet Co.', 'Environment', 'info@greenplanet.com', 'Miami');

-- Link Projects to Clients
INSERT INTO Project_Client (Proj_ID, Client_ID) VALUES
(1, 1),
(2, 4),
(3, 2),
(4, 3),
(5, 5),
(6, 1),
(7, 7),
(8, 8);

-- Insert Data into Salary_History
INSERT INTO Salary_History (Emp_ID, Old_Salary, New_Salary, Change_Date) VALUES
(2, 75000, 85000, '2023-04-01'),
(3, 52000, 60000, '2023-06-15'),
(4, 56000, 62000, '2023-09-01'),
(5, 72000, 78000, '2023-02-10'),
(7, 85000, 91000, '2024-01-01'),
(11, 88000, 92000, '2023-11-10'),
(15, 88000, 95000, '2024-03-20');
