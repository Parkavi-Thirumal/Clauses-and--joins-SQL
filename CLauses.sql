Create database Employee_db;
Use Employee_db;
Create table Departments
(
Dept_id int primary key,
Dept_name varchar(50) Not null unique
);
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');
Select* from Departments;
Create table Locations
(
Loc_id int primary key auto_increment,
Location varchar(20) Not null unique
);
INSERT INTO Locations(location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');
Select* from Locations;
Create Table Emp_details( Emp_id Int Primary key,Emp_name Varchar(20) not null, Gender enum('M','F'), Age int check(age>=18), 
Hire_date date Default(Current_date),
Designation varchar(100),
Dept_id int,foreign key(dept_id) references Departments(Dept_id),
Loc_id int,Foreign key(Loc_id) References locations(Loc_id),
Salary decimal(10,2));
INSERT INTO Emp_details(emp_id, emp_name, gender, age, hire_date, designation, dept_id, loc_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);
Select* from Emp_details;

-- //DISTINCT SALARIES FROM EMP_DETAILS//
Select distinct Salary from Emp_details;

-- //AS Command for Age and Salary//
Select Emp_name,Age as Emp_age, Salary As Emp_salary from Emp_details;
-- //Alternate way//
Select Emp_name,Age Emp_age, Salary Emp_salary from Emp_details;

-- // Where clause for higher salary and hire date 01/01/2016//
Select* from Emp_details Where
Salary>50000 and
Hire_date<'2016-01-01';

-- // Replace the null value into Data scientist in designation//
Update Emp_details set designation='Data Scientist' where designation is NULL;

-- // Sorting the table based on department ID in ascending order and salary in descending order//
Select * from Emp_details order by Dept_id,Salary Desc;

-- // Displaying the 5 employees hired in 2018//
Select* from Emp_details where hire_date between '2018-01-01' and '2018-12-31' limit 5;

-- //displaying sum of all salaries in the Finance department//
Select sum(salary) finance_Dept_salary from emp_details where Dept_id=7;
-- // Crosschecking salary//
Select dept_id, Salary from emp_details where Dept_id=7;

-- // Minimum age of all employees with details//
Select  min(age) Minimum_age_employee from Emp_details;
Select distinct age from emp_details order by age;

-- //maximum salary by location//
Select max(salary) Maximum_salary,Loc_id from Emp_details group by loc_id;
Select loc_id, Salary from Emp_details order by Loc_id asc,salary desc;

-- //average salary for each designation containing the word 'Analyst'//
Select avg(salary) Analyst_avg_salary from emp_details where Designation like '%Analyst%';
Select salary, designation from Emp_details where Designation like '%Analyst%';

-- //departments with less than 3 employees//
Select Count(Emp_id) emp_count_less_3, dept_id,
(
Select Dept_name from departments 
where departments.Dept_id=emp_details.Dept_id
) Dept_name
 from emp_details group by dept_id having count(Emp_id)<3;
 
 -- //Find locations with female employees whose average age is below 30//
 select avg(age) avg_age,Loc_id,
 (
 select Location from Locations
 Where Locations.Loc_id=Emp_details.Loc_id
 ) Location
 from Emp_details group by loc_id having avg(age)<30;
 
 -- //List employee names, their designations, and department names where employees are assigned to a department//
 Select e.Emp_name,designation,d.Dept_name from emp_details e
 inner join departments d on e.dept_id=d.dept_id;
 
 -- //List all departments along with the total number of employees in each department, including departments with no employees//
 Select d.Dept_name,count(e.emp_id) no_of_Employees from departments d
 left join emp_details e on e.dept_id=d.dept_id group by d.Dept_name;
 Update Emp_details set DEPT_id=Null where DEPT_id=1;
 Select distinct dept_id from Emp_details;
 
 -- //Display all locations along with the names of employees assigned to each location//
Update Emp_details set Loc_id=Null where Loc_id=4;
Select Emp_id ,Emp_name,Loc_id from Emp_details;
Select l.location,e.Emp_name from Emp_details e
right join locations l On e.loc_id=l.loc_id; 
