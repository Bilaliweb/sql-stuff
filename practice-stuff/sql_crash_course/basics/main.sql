SELECT * FROM departments;
SELECT * FROM employees;

-- Whatever is being done like creation, insertion in tables.sql file, is part of DDL (Data Definitaion Language)
-- Other than above 2 actions, Updating or deletion is also a part of DDL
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