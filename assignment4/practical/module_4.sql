--  Create a new database named school_db and a table called students with the
-- following columns: student_id, student_name, age, class, and address.
create database School_db;
use School_db;
create table students(stu_id int primary key,student_name varchar(20),age int ,class int ,address varchar(20));

--  Insert five records into the students table and retrieve all records using the SELECT statement.
insert into students (stu_id,student_name,age,class,address) values(1,"saniya",15,9,"ahd"),(2,"mahek",17,10,"raj"),
(3,"mohan",17,10,"raj"),(4,"rahul",13,7,"surat"),(5,"kavya",14,9,"ahd");
select*from students;

-- Write SQL queries to retrieve specific columns (student_name and age) from the students table.
use school_db;
select student_name, age from students;

-- Write SQL queries to retrieve all students whose age is greater than 10.
select*from students where age>10; 

-- -- Create a table teachers with the following columns: teacher_id (Primary Key),
-- teacher_name (NOT NULL), subject (NOT NULL), and email (UNIQUE).

create table teacher(t_id int primary key,t_name varchar(20) NOT NULL,subject varchar(20) NOT NULL,
email varchar(25) UNIQUE);

--  Implement a FOREIGN KEY constraint to relate the teacher_id from the
-- teachers table with the students table.

alter table students add t_id int ,add foreign key(t_id) 
references teacher(t_id) on update cascade on delete cascade;

-- : Create a table courses with columns: course_id, course_name, and
-- course_credits. Set the course_id as the primary key.
create table courses(c_id int primary key,c_name varchar(20),c_credits int );

--  Use the CREATE command to create a database university_db
create database university_db;
use university_db;
--  Modify the courses table by adding a column course_duration using the ALTER
-- command.
alter table courses add c_duration int;
select*from courses;
-- : Drop the course_credits column from the courses table.
ALTER TABLE courses DROP COLUMN c_credits;


-- : Drop the teachers table from the school_db database
drop table teacher;

-- 2: Drop the students table from the school_db database and verify that the table has
-- been removed.
drop table students;

--  Insert three records into the courses table using the INSERT command.
insert into courses (c_id ,c_name ,c_duration) values(1,"saniya",2),(2,"dhwani",3),(3,"hemant",1);

-- : Update the course duration of a specific course using the UPDATE command\
update courses set c_duration=3 where c_duration=1;
select*from courses;
use university_db;
-- Delete a course with a specific course_id from the courses table using the DELETE command.
DELETE FROM courses WHERE c_id = 2;

-- : Retrieve all courses from the courses table using the SELECT statement.
select*from courses;

-- 2: Sort the courses based on course_duration in descending order using ORDER BY
select*from courses ORDER BY c_duration DESC;

-- : Limit the results of the SELECT query to show only the top two courses using LIMIT.
SELECT * 
FROM courses
ORDER BY c_duration DESC
LIMIT 2; 
select*from courses;

-- Create two new users user1 and user2 and grant user1 permission to SELECT
-- from the courses table.
 CREATE USER 'user1'@'localhost' IDENTIFIED BY 'password1';
CREATE USER 'user2'@'localhost' IDENTIFIED BY 'password2';

GRANT SELECT ON university_db.courses TO 'user1'@'localhost';

SHOW GRANTS FOR 'user1'@'localhost';
SHOW GRANTS FOR 'user2'@'localhost';
 
-- : Revoke the INSERT permission from user1 and give it to user2
REVOKE INSERT ON university_db.courses FROM 'user1'@'localhost';

GRANT INSERT ON university_db.courses TO 'user2'@'localhost';

SHOW GRANTS FOR 'user1'@'localhost';
SHOW GRANTS FOR 'user2'@'localhost';

-- Insert a few rows into the courses table and use COMMIT to save the changes.
start transaction;

INSERT INTO courses (c_id, c_name, c_duration)
VALUES 
(4, 'Database Systems', 5),
(5, 'Operating Systems', 5 ),
(6, 'Computer Networks', 4);

commit;

--  Lab 2: Insert additional rows, then use ROLLBACK to undo the last insert operation.
START TRANSACTION;

INSERT INTO courses (c_id, c_name, c_duration)
VALUES (7, 'Java', 3);

SAVEPOINT sp1;

INSERT INTO courses (c_id, c_name, c_duration)
VALUES (8, 'Python', 4);

ROLLBACK TO sp1;

COMMIT;

SELECT * FROM courses;

--  Lab 3: Create a SAVEPOINT before updating the courses table, and use it to roll back
-- specific changes.
START TRANSACTION;

UPDATE courses
SET c_name = 'DBMS'
WHERE c_id = 4;

SAVEPOINT sp1;

UPDATE courses
SET c_name = 'OS'
WHERE c_id = 5;

UPDATE courses
SET c_name = 'Networks'
WHERE c_id = 6;

ROLLBACK TO sp1;

COMMIT;

SELECT * FROM courses;

-- : Create two tables: departments and employees. Perform an INNER JOIN to
-- display employees along with their respective departments.
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
INSERT INTO departments (dept_id, dept_name)
VALUES 
(1, 'HR'),
(2, 'Finance'),
(3, 'IT');
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES
(101, 'Alice', 50000, 1),
(102, 'Bob', 60000, 2),
(103, 'Charlie', 75000, 3),
(104, 'David', 55000, 2);

SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

-- 2: Use a LEFT JOIN to show all departments, even those without employees
SELECT d.dept_id, d.dept_name, e.emp_id, e.emp_name, e.salary
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id;

-- Group employees by department and count the number of employees in each
-- department using GROUP BY.
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;

--  Lab 2: Use the AVG aggregate function to find the average salary of employees in each
-- department.
SELECT d.dept_name, AVG(e.salary) AS average_salary
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;

-- : Write a stored procedure to retrieve all employees from the employees table based
-- on department.
DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN dept INT)
BEGIN
    SELECT emp_id, emp_name, salary, dept_id
    FROM employees
    WHERE dept_id = dept;
END $$

DELIMITER ;
CALL GetEmployeesByDepartment(2);

-- Lab 2: Write a stored procedure that accepts course_id as input and returns the course
-- details.
DELIMITER $$

CREATE PROCEDURE GetCourseDetails(IN c_id INT)
BEGIN
    SELECT c_id, c_name, c_duration
    FROM courses
    WHERE c_id = c_id;
END $$

DELIMITER ;
 Call GetCourseDetails(4);
 
 use university_db;
 
 -- Create a view to show all employees along with their department names. 
 CREATE VIEW EmployeeDepartmentView AS
SELECT e.emp_id,
       e.emp_name,
       e.salary,
       d.dept_name
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id;
 -- Lab 2: Modify the view to exclude employees whose salaries are below $50,000
 ALTER VIEW EmployeeDepartmentView AS
SELECT e.emp_id,
       e.emp_name,
       e.salary,
       d.dept_name
FROM employees e
INNER JOIN departments d
    ON e.dept_id = d.dept_id
WHERE e.salary >= 50000;

-- 1: Create a trigger to automatically log changes to the employees table when a new
-- employee is added.
CREATE TABLE employee_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    emp_name VARCHAR(50),
    action VARCHAR(20),
    log_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$
CREATE TRIGGER trg_AfterInsert_Employees
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_log (emp_id, emp_name, action)
    VALUES (NEW.emp_id, NEW.emp_name, 'INSERT');
END$$
DELIMITER ;

-- Lab 2: Create a trigger to update the last_modified timestamp whenever an employee
-- record is updated.
ALTER TABLE employees
ADD last_modified DATETIME;

DELIMITER //
CREATE TRIGGER trg_UpdateLastModified
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    SET NEW.last_modified = CURRENT_TIMESTAMP;
END//
DELIMITER ;

-- Write a PL/SQL block to print the total number of employees from the employees table.
DELIMITER $$

CREATE PROCEDURE total_employees()
BEGIN
    DECLARE emp_count INT;

    -- Count total employees
    SELECT COUNT(*) INTO emp_count FROM employees;

    -- Display result
    SELECT CONCAT('Total number of employees: ', emp_count) AS result;
END$$

DELIMITER ;

CALL total_employees();
--  Lab 2: Create a PL/SQL block that calculates the total sales from an orders table.
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_amount DECIMAL(10,2)
);

-- Insert some sample data
INSERT INTO orders (order_id, order_amount) VALUES
(1, 100.50),
(2, 250.75),
(3, 400.00);
DELIMITER $$

CREATE PROCEDURE total_saless()
BEGIN
    DECLARE sales_total DECIMAL(10,2);

    -- Sum all sales
    SELECT SUM(order_amount) INTO sales_total FROM orders;

    -- Display result
    SELECT CONCAT('Total sales: $', sales_total) AS result;
END$$

DELIMITER ;

-- Run the procedure
CALL total_saless();

-- Write a PL/SQL block using an IF-THEN condition to check the department of an employee.
DELIMITER $$

CREATE PROCEDURE check_departments(IN empID INT)
BEGIN
    DECLARE dept VARCHAR(50);

    -- Get the department of the employee
    SELECT dept_id INTO dept 
    FROM employees 
    WHERE emp_id = empID;

    -- Check department using IF-THEN
    IF dept = 'Sales' THEN
        SELECT CONCAT('Employee ', empID, ' works in Sales.') AS result;
    ELSEIF dept = 'HR' THEN
        SELECT CONCAT('Employee ', empID, ' works in HR.') AS result;
    ELSE
        SELECT CONCAT('Employee ', empID, ' works in ', dept, '.') AS result;
    END IF;
END$$

DELIMITER ;



--  Lab 2: Use a FOR LOOP to iterate through employee records and display their names
DELIMITER $$

CREATE PROCEDURE list_employees()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_name VARCHAR(50);

    -- Cursor to fetch employee names
    DECLARE emp_cursor CURSOR FOR 
        SELECT emp_name FROM employees;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN emp_cursor;

    read_loop: LOOP
        FETCH emp_cursor INTO v_name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        SELECT v_name AS Employee_Name;
    END LOOP;

    CLOSE emp_cursor;
END$$

DELIMITER ;

-- Call procedure:
CALL list_employees();

-- : Write a PL/SQL block using an explicit cursor to retrieve and display employee details.
DELIMITER $$

CREATE PROCEDURE get_employee_details()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_emp_id INT;
    DECLARE v_emp_name VARCHAR(100);
    DECLARE v_salary DECIMAL(10,2);

    -- Declare cursor
    DECLARE emp_cursor CURSOR FOR 
        SELECT emp_id, emp_name, salary 
        FROM employees;

    -- Handler for end of cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN emp_cursor;

    read_loop: LOOP
        FETCH emp_cursor INTO v_emp_id, v_emp_name, v_salary;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Output row
        SELECT v_emp_id AS Employee_ID, v_emp_name AS Employee_Name, v_salary AS Salary;
    END LOOP;

    CLOSE emp_cursor;
END$$

DELIMITER ;

-- Call procedure
CALL get_employee_details();

-- Lab 2: Create a cursor to retrieve all courses and display them one by one.
DELIMITER $$

CREATE PROCEDURE get_coursess()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_course_id INT;
    DECLARE v_course_name VARCHAR(100);

    -- Declare cursor
    DECLARE course_cursor CURSOR FOR 
        SELECT c_id, c_name 
        FROM courses;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN course_cursor;

    course_loop: LOOP
        FETCH course_cursor INTO v_course_id, v_course_name;
        IF done = 1 THEN
            LEAVE course_loop;
        END IF;

        -- Output row
        SELECT v_course_id AS Course_ID, v_course_name AS Course_Name;
    END LOOP;

    CLOSE course_cursor;
END$$

DELIMITER ;

-- Call procedure
CALL get_coursess();

--  Perform a transaction where you create a savepoint, insert records, then rollback to
-- the savepoint.
-- First insert the department (if not already present)
INSERT INTO departments (dept_id, dept_name)
VALUES (10, 'Sales');
INSERT INTO departments (dept_id, dept_name)
VALUES(20,'ad'),(30,'hr');

-- Start a transaction
START TRANSACTION;

-- Insert record 1
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES (201, 'Alice', 45000, 10);

-- Create savepoint
SAVEPOINT before_more_inserts;

-- Insert record 2
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES (202, 'Bob', 50000, 20);

-- Insert record 3
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES (203, 'Charlie', 55000, 30);

-- Rollback to savepoint (removes Bob and Charlie, keeps Alice)
ROLLBACK TO before_more_inserts;

-- Commit the transaction (Alice’s insert is saved)
COMMIT;
-- Lab 2: Commit part of a transaction after using a savepoint and then rollback the remaining
-- changes.
-- Start a transaction
START TRANSACTION;

-- Insert record 1
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES (301, 'David', 60000, 10);

-- Insert record 2
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES (302, 'Eva', 62000, 20);

-- Create savepoint
SAVEPOINT after_two_inserts;

-- Insert record 3
INSERT INTO employees (emp_id, emp_name, salary, dept_id)
VALUES (303, 'Frank', 64000, 30);

-- Commit everything up to this point (David and Eva are permanently saved)
RELEASE SAVEPOINT after_two_inserts;
COMMIT;

-- Rollback Frank’s record (since not committed)
ROLLBACK;
