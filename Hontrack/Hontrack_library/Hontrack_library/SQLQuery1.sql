-- Drop the 'users' table if it exists
DROP TABLE IF EXISTS users;

-- Create the 'users' table
CREATE TABLE users
(
	id INT PRIMARY KEY IDENTITY(1,1),
	username VARCHAR(MAX) NULL,
	password VARCHAR(MAX) NULL,
	fullname VARCHAR(MAX) NULL,
	usertype VARCHAR(50) NULL,
	date_register DATE NULL
);

-- Insert data into the 'users' table
INSERT INTO users (username, password, fullname, usertype, date_register)
VALUES ('Admin', '@admin123', 'John Doe', 'Admin', GETDATE());

-- Select all rows from the 'users' table
SELECT * FROM users;

-- Drop the 'employee' table if it exists
DROP TABLE IF EXISTS employee;

-- Create the 'employee' table
CREATE TABLE employee
(
	id INT PRIMARY KEY IDENTITY(1,1),
	employee_id VARCHAR(MAX) NULL,
	fullname VARCHAR(MAX) NULL,
	username VARCHAR(MAX) NULL,
	password VARCHAR(MAX) NULL,
	usertype VARCHAR(50) NULL,
	insert_date DATE NULL,
	update_date DATE NULL,
	delete_date DATE NULL -- Removed the trailing comma here
);
ALTER TABLE employee
ADD 	date_register DATE NULL;

INSERT INTO employee (employee_id, username ,password, fullname, usertype, date_register)
VALUES ('001','Admin', '@Admin123', 'John Doe', 'Administrator', GETDATE());

-- Select all rows from the 'employee' table
SELECT * FROM employee;

SELECT * FROM employee WHERE delete_date IS NULL

DELETE FROM employee