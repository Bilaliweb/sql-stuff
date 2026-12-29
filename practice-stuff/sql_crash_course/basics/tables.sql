-- Departments table
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- Inserting values only for department name cuz department id would be incremented automatically
INSERT INTO departments (department_name)
VALUES 
('sales'),
('tech'),
('admin'),
('support');

-- This will throw error cuz it will require values for each column in sequence
INSERT INTO departments VALUES 
('games'),
('BD');

-- This will work without issues cuz we mentioned the column for which we are providing the values
INSERT INTO departments (department_name)
VALUES
('games'),
('BD');

-- Employees table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    job_title VARCHAR(20) NOT NULL,
    bio TEXT,
    phone VARCHAR(20),
    salary INT NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (employee_status IN ('active', 'on-leave', 'terminated')),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)
);

-- Inserting employees
-- employee_id, is_active, employee_status and created_at use their defaults unless given
-- Managers are inserted first so that manager_id can refer to them
INSERT INTO employees
    (first_name, last_name, email, job_title, bio, phone, salary, is_active, hire_date, last_login, employee_status, department_id, manager_id)
VALUES
('Ali', 'Khan', 'ali.khan@example.com', 'Sales Manager', 'Leads the sales team', '0300-1111111', 150000, TRUE, '2020-03-15', '2026-12-28 09:15:00', 'active', 1, NULL),
('Sara', 'Ahmed', 'sara.ahmed@example.com', 'Tech Lead', 'Backend and databases', '0300-2222222', 220000, TRUE, '2019-07-01', '2026-12-28 10:05:00', 'active', 2, NULL),
('Usman', 'Raza', 'usman.raza@example.com', 'Sales Executive', NULL, '0300-3333333', 80000, TRUE, '2022-01-10', '2026-12-27 17:40:00', 'active', 1, 1),
('Ayesha', 'Malik', 'ayesha.malik@example.com', 'Software Engineer', 'Works on APIs', NULL, 160000, TRUE, '2021-09-20', '2026-12-28 11:30:00', 'active', 2, 2),
('Bilal', 'Hussain', 'bilal.hussain@example.com', 'Software Engineer', NULL, '0300-5555555', 140000, TRUE, '2023-05-02', NULL, 'on-leave', 2, 2),
('Hina', 'Iqbal', 'hina.iqbal@example.com', 'Admin Officer', 'Handles office operations', '0300-6666666', 90000, TRUE, '2021-02-18', '2026-12-26 08:50:00', 'active', 3, NULL),
('Omar', 'Farooq', 'omar.farooq@example.com', 'Support Agent', NULL, NULL, 65000, FALSE, '2020-11-05', '2025-06-30 16:00:00', 'terminated', 4, NULL),
('Zainab', 'Shah', 'zainab.shah@example.com', 'Game Developer', 'Builds 2D games', '0300-8888888', 130000, TRUE, '2024-08-12', '2026-12-28 12:10:00', 'active', 5, 2);

-- The queries below are meant to FAIL, each one breaks a single constraint
-- Run them one by one to see each error

-- PRIMARY KEY: employee_id 1 is already taken
-- ERROR: duplicate key value violates unique constraint "employees_pkey"
INSERT INTO employees
    (last_name, first_name, email, job_title, salary, hire_date)
VALUES
('Test', 'User', 'test.user@example.com', 'Intern', 30000, '2026-09-01');

-- NOT NULL: first_name cannot be NULL
-- ERROR: null value in column "first_name" of relation "employees" violates not-null constraint
INSERT INTO employees
    (first_name, last_name, email, job_title, salary, hire_date)
VALUES
(NULL, 'User', 'test.user@example.com', 'Intern', 30000, '2026-09-01');

-- UNIQUE: this email already belongs to Ali
-- ERROR: duplicate key value violates unique constraint "employees_email_key"
INSERT INTO employees
    (first_name, last_name, email, job_title, salary, hire_date)
VALUES
('Test', 'User', 'ali.khan@example.com', 'Intern', 30000, '2026-09-01');

-- CHECK: salary must be greater than 0
-- ERROR: new row for relation "employees" violates check constraint "employees_salary_check"
INSERT INTO employees
    (first_name, last_name, email, job_title, salary, hire_date)
VALUES
('Test', 'User', 'test.user@example.com', 'Intern', -5000, '2026-09-01');

-- CHECK: employee_status must be 'active', 'on-leave' or 'terminated'
-- ERROR: new row for relation "employees" violates check constraint "employees_employee_status_check"
INSERT INTO employees
    (first_name, last_name, email, job_title, salary, hire_date, employee_status)
VALUES
('Test', 'User', 'test.user@example.com', 'Intern', 30000, '2026-09-01', 'retired');

-- FOREIGN KEY: there is no department with ID 99
-- ERROR: insert or update on table "employees" violates foreign key constraint "employees_department_id_fkey"
INSERT INTO employees
    (first_name, last_name, email, job_title, salary, hire_date, department_id)
VALUES
('Test', 'User', 'test.user@example.com', 'Intern', 30000, '2026-09-01', 99);

-- FOREIGN KEY: there is no employee with ID 99 to be the manager
-- ERROR: insert or update on table "employees" violates foreign key constraint "employees_manager_id_fkey"
INSERT INTO employees
    (first_name, last_name, email, job_title, salary, hire_date, manager_id)
VALUES
('Test', 'User', 'test.user@example.com', 'Intern', 30000, '2026-09-01', 99);


-- Matter of sequence
-- Error: invalid input syntax for type integer: "Test"
-- Because, columns sequence does matter when giving values if columns are not mentioned before 'VALUES'.
-- If we mention columns, it's not necessary at what sequence columns are mentioned before 'VALUES' but we have to follow the mentioned sequence of columns for sure when giving the values for those columns.
INSERT INTO employees
VALUES
('Test', 'User', 'Intern', 'test.user@example.com', '2026-09-01', 30000);