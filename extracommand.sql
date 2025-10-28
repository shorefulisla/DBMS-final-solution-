// alter operation ;;;;

-- a. Add a new column to a table
ALTER TABLE employee ADD COLUMN age INT;

-- b. Add multiple columns at once
ALTER TABLE employee 
ADD COLUMN department VARCHAR(30),
ADD COLUMN join_date DATE;

-- c. Modify the datatype of a column
ALTER TABLE employee MODIFY COLUMN age DECIMAL(4,1);

-- d. Change column name and datatype
ALTER TABLE employee CHANGE COLUMN age emp_age INT;

-- e. Rename a table
ALTER TABLE employee RENAME TO staff;

-- f. Drop (remove) a column
ALTER TABLE staff DROP COLUMN department;

-- g. Add a primary key
ALTER TABLE staff ADD PRIMARY KEY (employee_id);

-- h. Drop (remove) primary key
ALTER TABLE staff DROP PRIMARY KEY;

-- i. Add a foreign key
ALTER TABLE works 
ADD CONSTRAINT fk_employee
FOREIGN KEY (employee_name) REFERENCES staff(employee_name);

-- j. Drop a foreign key
ALTER TABLE works DROP FOREIGN KEY fk_employee;

-- k. Add a unique constraint
ALTER TABLE staff ADD CONSTRAINT uq_email UNIQUE (email);

-- l. Drop unique constraint
ALTER TABLE staff DROP INDEX uq_email;

-- m. Add a NOT NULL constraint
ALTER TABLE staff MODIFY COLUMN sname VARCHAR(50) NOT NULL;

-- n. Remove NOT NULL constraint (make column nullable)
ALTER TABLE staff MODIFY COLUMN sname VARCHAR(50) NULL;

-- o. Add a default value to a column
ALTER TABLE staff ALTER COLUMN city SET DEFAULT 'Dhaka';

-- p. Remove default value from a column
ALTER TABLE staff ALTER COLUMN city DROP DEFAULT;

-- q. Rename a column (MySQL 8+ syntax)
ALTER TABLE staff RENAME COLUMN sname TO emp_name;

-- r. Add CHECK constraint
ALTER TABLE staff ADD CONSTRAINT chk_gpa CHECK (gpa BETWEEN 0 AND 4.00);

-- s. Drop CHECK constraint
ALTER TABLE staff DROP CHECK chk_gpa;

-- t. Set auto increment for a column
ALTER TABLE staff MODIFY COLUMN employee_id INT AUTO_INCREMENT;

-- u. Change table engine (e.g., from MyISAM to InnoDB)
ALTER TABLE staff ENGINE = InnoDB;

-- v. Rename index
ALTER TABLE staff RENAME INDEX uq_email TO unique_email;

-- w. Drop all foreign keys and constraints (carefully)
-- (No single command, must drop each constraint by name)
-- Example:
ALTER TABLE works DROP FOREIGN KEY fk_employee;
ALTER TABLE staff DROP CHECK chk_gpa;

-- x. Reorder column position
ALTER TABLE staff MODIFY COLUMN emp_name VARCHAR(50) AFTER employee_id;

-- y. Move column to first position
ALTER TABLE staff MODIFY COLUMN emp_name VARCHAR(50) FIRST;

-- z. Add comment to a column
ALTER TABLE staff MODIFY COLUMN emp_name VARCHAR(50) COMMENT 'Employee full name';



//// DELETE operation ;;;;

-- a. Delete all rows from a table (but keep the structure)
DELETE FROM employee;

-- b. Delete a specific row using a condition
DELETE FROM employee WHERE employee_id = 5;

-- c. Delete multiple rows matching a condition
DELETE FROM employee WHERE city = 'Dhaka';

-- d. Delete rows where a column value is NULL
DELETE FROM employee WHERE department IS NULL;

-- e. Delete rows with salary less than a certain amount
DELETE FROM works WHERE salary < 10000;

-- f. Delete employees who work in 'Sonali'
DELETE FROM works WHERE company_name = 'Sonali';

-- g. Delete employees earning more than average salary
DELETE FROM works
WHERE salary > (
  SELECT AVG(salary)
  FROM works
);

-- h. Delete employees not working for 'Agrani'
DELETE FROM works WHERE company_name <> 'Agrani';

-- i. Delete records using IN operator
DELETE FROM works
WHERE company_name IN ('Sonali', 'Janata');

-- j. Delete records using NOT IN operator
DELETE FROM works
WHERE company_name NOT IN ('Sonali', 'Janata');

-- k. Delete records using BETWEEN operator
DELETE FROM works
WHERE salary BETWEEN 5000 AND 10000;

-- l. Delete rows with pattern matching (LIKE)
DELETE FROM employee
WHERE sname LIKE 'A%';   -- deletes all names starting with 'A'

-- m. Delete employees living in same city as company
DELETE FROM employee
WHERE city IN (
  SELECT city
  FROM company
);

-- n. Delete employees not found in works table
DELETE FROM employee
WHERE employee_name NOT IN (
  SELECT employee_name
  FROM works
);

-- o. Delete using JOIN (MySQL specific)
DELETE e
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Sonali';

-- p. Delete all rows from a table and reset auto increment
TRUNCATE TABLE employee;

-- q. Delete from multiple related tables (foreign key ON DELETE CASCADE must exist)
-- Example: deleting from parent table will also delete from child
DELETE FROM company WHERE company_name = 'Sonali';

-- r. Delete duplicate rows based on specific column
DELETE e1 FROM employee e1
JOIN employee e2
WHERE e1.employee_id > e2.employee_id
AND e1.sname = e2.sname;

-- s. Delete top N rows (MySQL supports LIMIT)
DELETE FROM works ORDER BY salary DESC LIMIT 3;

-- t. Delete all employees whose GPA < 2.50
DELETE FROM student WHERE gpa < 2.50;







/// //// EXTRA COMMANDS ;;;;

-- ========== DATABASE AND TABLE CREATION ==========

-- Create a new database
CREATE DATABASE companyDB;

-- Use the created database
USE companyDB;

-- Create table: Employee
CREATE TABLE employee (
  employee_id INT PRIMARY KEY AUTO_INCREMENT,
  employee_name VARCHAR(50),
  street VARCHAR(50),
  city VARCHAR(50)
);

-- Create table: Company
CREATE TABLE company (
  company_name VARCHAR(50) PRIMARY KEY,
  city VARCHAR(50)
);

-- Create table: Works
CREATE TABLE works (
  employee_name VARCHAR(50),
  company_name VARCHAR(50),
  salary DECIMAL(10,2),
  FOREIGN KEY (employee_name) REFERENCES employee(employee_name),
  FOREIGN KEY (company_name) REFERENCES company(company_name)
);

-- Create table: Manages
CREATE TABLE manages (
  employee_name VARCHAR(50),
  manager_name VARCHAR(50)
);

-- ========== INSERT RECORDS ==========

INSERT INTO employee VALUES
(1, 'Rafi', 'Lake Rd', 'Dhaka'),
(2, 'Hasan', 'Main St', 'Chittagong'),
(3, 'Sumon', 'Hill Rd', 'Dhaka');

INSERT INTO company VALUES
('Sonali', 'Dhaka'),
('Agrani', 'Chittagong'),
('Janata', 'Dhaka');

INSERT INTO works VALUES
('Rafi', 'Sonali', 12000),
('Hasan', 'Agrani', 9000),
('Sumon', 'Janata', 15000);

INSERT INTO manages VALUES
('Rafi', 'Sumon'),
('Hasan', 'Sumon');

-- ========== SELECT (QUERIES) ==========

-- a. Employees working at Sonali
SELECT employee_name FROM works WHERE company_name = 'Sonali';

-- b. Employees at Agrani with address
SELECT e.employee_name, e.street, e.city
FROM employee e JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Agrani';

-- c. Employees at Sonali earning > 10,000
SELECT e.employee_name, e.street, e.city
FROM employee e JOIN works w ON e.employee_name = w.employee_name
WHERE w.company_name = 'Sonali' AND w.salary > 10000;

-- d. Employees in same city as company
SELECT e.employee_name
FROM employee e
JOIN works w ON e.employee_name = w.employee_name
JOIN company c ON w.company_name = c.company_name
WHERE e.city = c.city;

-- e. Employees living on same street and city as their manager
SELECT e.employee_name
FROM employee e
JOIN manages m ON e.employee_name = m.employee_name
JOIN employee mgr ON m.manager_name = mgr.employee_name
WHERE e.city = mgr.city AND e.street = mgr.street;

-- f. Employees not working for Sonali
SELECT * FROM works WHERE company_name <> 'Sonali';

-- g. Employees earning more than all at Janata
SELECT w1.employee_name
FROM works w1
WHERE w1.salary > ALL (
  SELECT salary FROM works WHERE company_name = 'Janata'
);

-- h. Employees earning more than average of their company
SELECT w1.employee_name
FROM works w1
WHERE salary > (
  SELECT AVG(salary)
  FROM works w2
  WHERE w2.company_name = w1.company_name
);

-- i. Company with most employees
SELECT company_name
FROM works
GROUP BY company_name
ORDER BY COUNT(*) DESC
LIMIT 1;

-- j. Company with smallest payroll
SELECT company_name
FROM works
GROUP BY company_name
ORDER BY SUM(salary) ASC
LIMIT 1;

-- k. Companies with higher avg salary than Agrani
SELECT company_name
FROM works
GROUP BY company_name
HAVING AVG(salary) > (
  SELECT AVG(salary)
  FROM works
  WHERE company_name = 'Agrani'
);

-- ========== UPDATE OPERATIONS ==========

-- a. Increase salary by 10%
UPDATE works SET salary = salary * 1.10;

-- b. Increase salary of Sonali employees by 5%
UPDATE works SET salary = salary * 1.05 WHERE company_name = 'Sonali';

-- c. Change city of Agrani employees to Dhaka
UPDATE employee e
JOIN works w ON e.employee_name = w.employee_name
SET e.city = 'Dhaka'
WHERE w.company_name = 'Agrani';

-- d. Set salary = 15000 for employees living in Dhaka
UPDATE works
SET salary = 15000
WHERE employee_name IN (
  SELECT employee_name FROM employee WHERE city = 'Dhaka'
);

-- e. Update company name Janata → JanataBank
UPDATE company SET company_name = 'JanataBank' WHERE company_name = 'Janata';

-- ========== DELETE OPERATIONS ==========

-- a. Delete all employees from Agrani
DELETE FROM works WHERE company_name = 'Agrani';

-- b. Delete employees earning less than 10000
DELETE FROM works WHERE salary < 10000;

-- c. Delete employee living in Dhaka
DELETE FROM employee WHERE city = 'Dhaka';

-- d. Delete top 2 highest earners
DELETE FROM works ORDER BY salary DESC LIMIT 2;

-- e. Delete employees not working for Sonali
DELETE FROM works WHERE company_name <> 'Sonali';

-- f. Delete all records but keep table structure
TRUNCATE TABLE works;

-- ========== ALTER OPERATIONS ==========

-- a. Add new column
ALTER TABLE employee ADD COLUMN age INT;

-- b. Modify column datatype
ALTER TABLE employee MODIFY COLUMN age DECIMAL(4,1);

-- c. Rename column
ALTER TABLE employee RENAME COLUMN employee_name TO emp_name;

-- d. Drop column
ALTER TABLE employee DROP COLUMN age;

-- e. Rename table
ALTER TABLE employee RENAME TO staff;

-- f. Add primary key
ALTER TABLE staff ADD PRIMARY KEY (employee_id);

-- g. Drop primary key
ALTER TABLE staff DROP PRIMARY KEY;

-- h. Add foreign key
ALTER TABLE works
ADD CONSTRAINT fk_emp FOREIGN KEY (employee_name) REFERENCES staff(emp_name);

-- i. Drop foreign key
ALTER TABLE works DROP FOREIGN KEY fk_emp;

-- j. Add CHECK constraint
ALTER TABLE works ADD CONSTRAINT chk_salary CHECK (salary > 0);

-- k. Drop CHECK constraint
ALTER TABLE works DROP CHECK chk_salary;

-- l. Add DEFAULT value
ALTER TABLE company ALTER COLUMN city SET DEFAULT 'Dhaka';

-- ========== DROP OPERATIONS ==========

-- a. Drop a table
DROP TABLE manages;

-- b. Drop entire database
DROP DATABASE companyDB;

-- ========== TRUNCATE OPERATION ==========

-- a. Remove all rows and reset AUTO_INCREMENT
TRUNCATE TABLE works;

-- ========== VIEW OPERATIONS ==========

-- a. Create a view of employees and salaries
CREATE VIEW emp_salary AS
SELECT e.employee_name, w.salary
FROM employee e JOIN works w ON e.employee_name = w.employee_name;

-- b. Select from view
SELECT * FROM emp_salary;

-- c. Drop view
DROP VIEW emp_salary;

-- ========== TRIGGER EXAMPLE ==========

DELIMITER //
CREATE TRIGGER salary_log
AFTER UPDATE ON works
FOR EACH ROW
BEGIN
  INSERT INTO audit_table(employee_name, old_salary, new_salary, changed_at)
  VALUES (OLD.employee_name, OLD.salary, NEW.salary, NOW());
END;
//
DELIMITER ;
