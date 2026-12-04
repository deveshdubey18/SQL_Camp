create DATABASE IF NOT EXISTS learnDB;
USE learnDB;  

### Creating Employees table

CREATE table employees (
    ID INTEGER primary KEY AUTO_INCREMENT,
    F_NAME VARCHAR(50) NOT NULL,
    L_NAME VARCHAR(50) NOT NULL,
    DEPT VARCHAR(20) CHECK (DEPT in ('HR','Sales')) DEFAULT 'Sales',
    CONTACT VARCHAR(12) UNIQUE,
    SALARY DECIMAL(10,2),
    ADDRESS VARCHAR(100)
);

DESC EMPLOYEES;

INSERT INTO employees (ID, F_NAME, L_NAME, DEPT, CONTACT, SALARY, ADDRESS) VALUES
(1, 'Ava', 'Patel', 'HR', '5550000001', 62000.00, '12 Oak Street'),
(2, 'Noah', 'Shah', 'Sales', '5550000002', 54000.00, '8 Pine Road'),
(3, 'Mia', 'Garcia', 'Sales', '5550000003', 58000.00, '41 Lake Avenue'),
(4, 'Liam', 'Chen', 'HR', '5550000004', 62000.00, NULL),
(5, 'Emma', 'Patel', 'Sales', '5550000005', 71000.00, '12 Oak Street'),
(6, 'Oliver', 'Brown', 'Sales', '5550000006', 54000.00, '9 Cedar Lane'),
(7, 'Sophia', 'Jones', 'HR', '5550000007', 68000.00, '17 Maple Drive'),
(8, 'Elijah', 'Davis', 'Sales', '5550000008', NULL, '25 Hill Street'),
(9, 'Isabella', 'Miller', 'HR', '5550000009', 62000.00, '3 Birch Court'),
(10, 'Lucas', 'Wilson', 'Sales', '5550000010', 58000.00, NULL),
(11, 'Amelia', 'Moore', 'Sales', '5550000011', 71000.00, '8 Pine Road'),
(12, 'James', 'Taylor', 'HR', '5550000012', 68000.00, '14 River Road'),
(13, 'Harper', 'Anderson', 'Sales', '5550000013', 54000.00, '6 Park Place'),
(14, 'Benjamin', 'Thomas', 'HR', '5550000014', 62000.00, NULL),
(15, 'Evelyn', 'Jackson', 'Sales', '5550000015', 58000.00, '19 Sunset Blvd'),
(16, 'Henry', 'White', 'Sales', '5550000016', NULL, '9 Cedar Lane'),
(17, 'Abigail', 'Harris', 'HR', '5550000017', 68000.00, '22 Garden Way'),
(18, 'Alexander', 'Martin', 'Sales', '5550000018', 71000.00, '31 King Street'),
(19, 'Ella', 'Thompson', 'HR', '5550000019', 62000.00, '3 Birch Court'),
(20, 'Daniel', 'Garcia', 'Sales', '5550000020', 54000.00, NULL),
(21, 'Scarlett', 'Martinez', 'Sales', '5550000021', 58000.00, '42 Elm Street'),
(22, 'Michael', 'Robinson', 'HR', '5550000022', 68000.00, '14 River Road'),
(23, 'Grace', 'Clark', 'Sales', '5550000023', 71000.00, '6 Park Place'),
(24, 'Ethan', 'Rodriguez', 'HR', '5550000024', 62000.00, NULL),
(25, 'Chloe', 'Lewis', 'Sales', '5550000025', 54000.00, '19 Sunset Blvd'),
(26, 'William', 'Lee', 'Sales', NULL, 58000.00, '55 North Street'),
(27, 'Lily', 'Walker', 'HR', NULL, 68000.00, '22 Garden Way'),
(28, 'Jack', 'Hall', 'Sales', NULL, 71000.00, NULL),
(29, 'Zoe', 'Allen', 'HR', NULL, 62000.00, '12 Oak Street'),
(30, 'Owen', 'Young', 'Sales', NULL, 54000.00, '31 King Street');

SELECT * FROM EMPLOYEES;

