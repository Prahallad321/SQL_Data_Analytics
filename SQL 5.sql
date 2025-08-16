
--Drop the table if it already exists
DROP TABLE IF EXISTS users;

--Create the users table 
CREATE TABLE IF NOT EXISTS users(
    user_id SERIAL PRIMARY KEY,
	username VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL,
	age INT,
	city VARCHAR(50)
);

SELECT*FROM users;

INSERT INTO users (username, email, age, city) VALUES
('Rajesh','rajesh@gamil.com',30, 'Mumbai'),
('Priya', 'priya@yahoo.com',30, 'Delhi'),
('Ankit', 'ankit@gmail.com',28, 'Bangalore'),
('Sneha','sneha@hotmail.com', 35, 'Pune'),
('vikram','vikram@gmail.com',22,'Hyderabad');

SELECT username, city FROM users;

UPDATE users SET age = 26 WHERE user_id = 1;

SELECT*FROM users ORDER BY user_id ASC;

UPDATE users SET city = 'Chennai' Where age>=30;

UPDATE users SET age=31, city ='kolkata' WHERE username='Priya';

UPDATE users SET age=age+1 WHERE email LIKE '%@gmail.com';
--To Rename the username column to Full_Name
ALTER TABLE users RENAME COLUMN username TO full_name;
SELECT*FROM users ORDER BY user_id ASC;
--To change the age columns data type from INT to SMALLINT
ALTER TABLE users ALTER COLUMN age TYPE SMALLINT;

-- To add a NOT NULL CONSTRAINT to city column
ALTER TABLE users ALTER COLUMN city SET NOT NULL;

--Adding CHECK constraint to age column
ALTER TABLE users DROP CONSTRAINT age;

ALTER TABLE users ADD CONSTRAINT age CHECK(age>=18);

INSERT INTO users (full_name, email, age, city) VALUES
('Vinod','rajesh@gamil.com',18, 'Mumbai');

ALTER TABLE users RENAME TO customers;

SELECT*FROM customers ORDER BY user_id ASC;

