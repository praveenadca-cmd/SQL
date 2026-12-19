-- *************************************************************
--         Analysing E-Learning Platform Purchases
-- *************************************************************
-- 1) Create the database and schema.
-- 1.1) created a database for e-learning purchase
create database e_learning;
use e_learning;

-- Learners table
create table learners (
    learner_id int auto_increment primary key,
    full_name  varchar(100) not null,
    country    varchar(50)
);

-- Courses table
create table courses (
    course_id   varchar(50)  primary key,
    course_name varchar(150) not null,
    category    varchar(150) not null,
    unit_price  Decimal(10,2) check(unit_price>=0)
);

-- Purchases table
create table purchases (
	purchase_id   int auto_increment primary key,
    learner_id    int not null,
    course_id     varchar(50) not null,
    quantity      int check(quantity>0) not null,
    purchase_date date,
    foreign key (learner_id) references learners(learner_id),
    foreign key (course_id) references courses(course_id)
);

-- 1.2) Insert sample data
-- insert sample data in learners table.
insert into learners ( learner_id, full_name,country) 
values               ( 1001, 'Mahalakshmi', 'India');
insert into learners (full_name,country) 
values               ('Priya Dharshini','India'),
					 ('Lakshmi Priya', 'India'),
                     ('Lee Min Ho', 'South-Korea'),
                     ('Arun Balaji', 'India'),
                     ('Sakura Chan','China'),
                     ('Park Shin Hi' , 'South-Korea'),
                     ('Ron Weasley', 'UK'),
                     ('Steve Lucas', 'Italy'),
                     ('Sofia Smith', 'Brazil');

select * from learners;

-- insert sample data in courses table.
insert into courses (course_id, course_name, category, unit_price) 
values              ('ANB10', 'Python Basics', 'Programming', 50.00),
					('ANB11', 'Advanced SQL', 'Data Analytics', 75.00), 
                    ('ANB12', 'Digital Marketing 101', 'Marketing', 40.00), 
                    ('ANB13', 'Machine Learning Intro', 'AI', 100.00), 
                    ('ANB14', 'Excel for Business', 'Productivity', 30.00),
                    ('ANB15', 'Power BI', 'Productivity', 25.00);
                    
select * from courses;

-- insert sample data in purchases table.
insert into purchases (purchase_id, learner_id, course_id, quantity, purchase_date)
values                (5001, 1001, 'ANB10', 2, '2025-01-10');
insert into purchases (learner_id, course_id, quantity, purchase_date)
values	              (1001, 'ANB11', 1, '2025-01-15'), 
                      (1002, 'ANB12', 3, '2025-01-12'), 
                      (1003, 'ANB13', 1, '2025-01-20'), 
                      (1004, 'ANB10', 1, '2025-01-22'), 
                      (1004, 'ANB14', 2, '2025-01-23'), 
                      (1005, 'ANB11', 2, '2025-01-25'), 
                      (1005, 'ANB12', 1, '2025-07-25'),
                      (1006, 'ANB13', 3, '2025-07-07'), 
                      (1007, 'ANB14', 2, '2025-10-19'),
                      (1008, 'ANB11', 1, '2025-05-17'), 
                      (1009, 'ANB12', 4, '2025-12-12'),
                      (1010, 'ANB13', 2, '2025-01-28');
                      
select * from purchases;

-- 2) Data Exploration using joins
 -- 2.1) inner join : fetching learners purchase details.
select l.full_name, l.country, 
		c.course_name, c.category,
        p.quantity, round(p.quantity * c.unit_price, 2) as total_amount_$, p.purchase_date
from purchases as p 
inner join courses as c on p.course_id = c.course_id
inner join learners as l on p.learner_id = l.learner_id
order by total_amount_$ desc;

 -- 2.2) left join : Each learners Purchase details.
select l.full_name, c.course_name,
	   p.quantity, p.purchase_date
from learners l
left join purchases p on l.learner_id = p. learner_id
left join courses c on c.course_id = p.course_id;

 -- 2.2) right join : Each course details.
select c.course_name, l.full_name, p.quantity
from courses c
right join purchases p on c.course_id = p.course_id
right join learners l on p.learner_id = l.learner_id;

-- Analytical Queries
-- Q1. Display each learner’s total spending (quantity × unit_price) along with their country.
select l.full_name, l.country,
       c.course_id, round(sum(p.quantity * c.unit_price),2) as Total_Spending_$
from purchases p
join learners l on l.learner_id = p.learner_id
join courses c on c.course_id = p.course_id
group by l.learner_id, l.full_name, l.country, c.course_id
order by Total_Spending_$ desc;

-- Q2. Find the top 3 most purchased courses based on total quantity sold. 
select c.course_id, c.course_name,
       sum(p.quantity) as Total_Quantity_Sold
from purchases p
join courses c on p.course_id = c.course_id
group by c.course_id, c.course_name
order by Total_Quantity_Sold desc 
limit 3;

-- Q3. Show each course category’s total revenue and the number of unique learners who purchased from that category. 
select c.category, ROUND(SUM(p.quantity * c.unit_price), 2) AS Total_Revenue_$, 
count(distinct p.learner_id) as Unique_Learners 
from purchases p 
join courses c on p.course_id = c.course_id 
group by c.category 
order by Total_Revenue_$ desc;

--  Q4. List all learners who have purchased courses from more than one category. 
select l.full_name, count(distinct c.category) as category_count 
from purchases p 
join learners l on p.learner_id = l.learner_id 
join courses c on p.course_id = c.course_id 
group by l.learner_id, l.full_name 
having category_count > 1;

-- Q5. Identify courses that have not been purchased at all.
select c.course_name
from courses c
left join purchases p on p.course_id = c.course_id
where p.course_id is null;




        
 





                     

		
		