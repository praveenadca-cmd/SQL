-- created a database.
create database employee;
use employee;
 
-- DDL Commands.
-- 1. Table Creation (CREATE) :
     -- created a table named Departments in employee database.
create table departments (
	department_id    int,
    department_name  varchar(100)
);

    -- created a table named Location in employee database.
create table location (
	location_id  int,
    location     varchar(30)
);

   -- created a table named Employees in employee database.
create table employees (
	employee_id    int,
    employee_name  varchar(50),
    gender         enum('M','F'),
    age            int,
    hire_date      date,
    designation    varchar(100),
    department_id  int,
    location_id    int,
    salary         decimal(10,2)
);

  -- 2. Table Alteration (ALTER):
        -- ALTER TABLE - ADD COLUMN -- Added a new column named "email" to the Employees table to store employee email addresses. 
alter table employees 
add column email varchar(100);

	-- ALTER TABLE - MODIFY COLUMN -- Modify the data type of the "designation" column in the Employees table to support a wider range of values.
alter table employees 
modify designation varchar(200);

     -- ALTER TABLE - DROP COLUMN -- Drop the “age” column from the Employees table.
alter table employees 
drop age;

    -- ALTER TABLE - RENAME COLUMN -- Rename the “hire_date” column to “date_of_joining” in the employees table. 
alter table employees rename column hire_date to date_of_joining;

-- 3. Table Renaming (RENAME):
    -- ALTER TABLE - RENAME TABLE -- Rename the "Departments" table to "Departments_Info".
alter table departments 
rename to department_info;  

    -- ALTER TABLE - RENAME TABLE --  Rename the "Location" table to "Locations". 
alter table location 
rename to locations;

-- 4. Table Truncation (TRUNCATE):
    --  TRUNCATE TABLE - Truncate the Employees table. 
truncate table employees;

-- 5. Database & Table Dropping (DROP):
	-- DROP TABLE - Drop the Employees table.
drop table employees;

    -- DROP DATABASE - Drop Employee Database.
drop database employee;

-- Constraints :
	-- 1. Database Recreation:
DROP DATABASE IF EXISTS employee;
CREATE DATABASE IF NOT EXISTS employee; 
USE employee;

create table departments (
	department_id    int unique,
    department_name  varchar(100) unique not null 
);
 drop table departments;
 -- 2. Departments Table:
         /* The "department_id" uniquely identifies each department. 
			Set up constraints on the "department_name" to avoid duplicate and null entries. 
		*/
create table departments (
	department_id    int primary key,                  -- Ensures the unique identifcation.
    department_name  varchar(100)  unique not null     -- Prevents Null Values.
);
-- 3. Location Table:
         /* Establish a mechanism to automatically generate unique identifiers for each location, ensuring that they are incremented sequentially.  
			Implement constraints to prevent the insertion of null and duplicate locations. 
		*/
create table location (
	location_id  int auto_increment primary key,   -- Sequential unique identifier
    location     varchar(30) not null unique       -- Prevents null and duplicates. 
);

-- 4. employees Table:
        /* Guarantee that each employee has a distinct identifier.   
		   Create a restriction to ensure that the employee's name is always provided.  
           Limit the acceptable values for the "gender" field to only 'M' or 'F'.
		   Enforce a condition to ensure that the employee's age is 18 or above.
		   Automatically assign the current date to the "hire_date" field if not specified.
		   Establish links between the "department_id" and "location_id" fields in the "employees" table and their respective tables.
		*/
create table employees (
	employee_id    int unique primary key,       -- distinct identifier.
    employee_name  varchar(50) not null,         -- Name must be provided.
    gender         enum('M','F'),                -- Only 'M' or 'F'.
    age            int check(age >= 18),         -- Age must be 18 or above.
    hire_date      date default (current_date),  -- Auto assign current date.
    designation    varchar(100) not null,
    department_id  int,                          -- link to departments table.
    location_id    int,                          -- link to location table.
    salary         decimal(10,2),
    foreign key (department_id) references departments (department_id),
    foreign key (location_id) references location (location_id)
);













 