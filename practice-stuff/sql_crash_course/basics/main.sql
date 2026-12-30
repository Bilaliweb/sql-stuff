SELECT * FROM employees;

-- Whatever is being done like creation, insertion in tables.sql file, is part of DDL (Data Definitaion Language)
-- Other than above 2 actions, Updating or deletion is also a part of DDL but actually the manipulations which we call as DML (Data Manipulation Language).
-- We define the structure of our table including the columns and their datatypes along with constraints when it comes to DDL.

-- Let's say we need to add a new column after sometime
-- This will add a new column with default value 'N/A' for each row
ALTER TABLE employees
ADD COLUMN internal_notes VARCHAR(20) NOT NULL DEFAULT 'N/A';

-- Let's say we want to rename a column
ALTER TABLE employees
RENAME COLUMN internal_notes TO hr_notes;

-- Let's say we don't need this column
ALTER TABLE employees
DROP COLUMN hr_notes;

-- Let's empty a specific column 'manager_id'
-- This will throw error, because TRUNCATE is specifically used for tables only not individual columns
ALTER TABLE employees
TRUNCATE COLUMN manager_id;


-- Products
SELECT * FROM products;

-- Update the price of Air Fryer
UPDATE products
SET price = 92.50
WHERE product_id = 8;

-- Departments
SELECT * FROM departments;

-- Delete one department
-- If the department to be deleted is actually associated with any of employees, it would throw an error as:
-- update or delete on table "departments" violates foreign key constraint "employees_department_id_fkey" on table "employees"

-- In order to delete that department, we would need to update the employees table first to make that department_id as null wherever used and then this delete would work.
DELETE FROM departments
WHERE department_id = 1;


-- We utilise 'ON DELETE CASCASE' only when specific data in child table becomes garbage due to deleting the dependent 'id' from parent table which was the foreign key in child table.


-- Orders
SELECT * FROM orders;

-- Deleting order
-- Due to CASCADE, order_items having this order_id would also be deleted by sql/database. 
DELETE FROM orders
WHERE order_id = 2;

-- Order Items
SELECT * FROM order_items;

-- Products
SELECT * FROM products;