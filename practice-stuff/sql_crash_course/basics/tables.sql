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