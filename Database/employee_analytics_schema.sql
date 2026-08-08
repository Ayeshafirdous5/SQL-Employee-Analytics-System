CREATE DATABASE employee_analytics_db;

USE employee_analytics_db;

SELECT DATABASE();

CREATE TABLE employees(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    job_title VARCHAR(50),
    department_id INT,
    salary INT,
    joining_date DATE,
    manager_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    project_status VARCHAR(20),
    start_date DATE
);

CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    role VARCHAR(50),

    PRIMARY KEY(employee_id, project_id),

    FOREIGN KEY(employee_id)
        REFERENCES employees(employee_id),

    FOREIGN KEY(project_id)
        REFERENCES projects(project_id)
);

INSERT INTO departments VALUES
(1,'Data Analytics'),
(2,'Sales'),
(3,'Human Resources'),
(4,'Marketing'),
(5,'Finance'),
(6,'IT Support'),
(7,'Software Development'),
(8,'Operations');

INSERT INTO projects VALUES
(201,'Sales Dashboard','Completed','2024-01-15'),
(202,'HR Analytics','Completed','2024-02-10'),
(203,'Customer Segmentation','In Progress','2024-03-20'),
(204,'Inventory Analysis','Completed','2024-01-05'),
(205,'Power BI Migration','In Progress','2024-04-12'),
(206,'AI Chatbot','Planning','2024-06-01'),
(207,'Executive KPI Dashboard','Completed','2024-02-18'),
(208,'CRM Upgrade','In Progress','2024-05-10'),
(209,'Website Redesign','Planning','2024-06-20'),
(210,'Financial Forecasting','Completed','2024-01-25');

INSERT INTO employees VALUES
(101,'Rahul','Sharma','Male','Data Analyst',1,58000,'2022-01-15',131),
(102,'Priya','Patel','Female','HR Executive',3,48000,'2023-03-10',133),
(103,'Arjun','Reddy','Male','Sales Executive',2,52000,'2021-06-12',132),
(104,'Sneha','Joshi','Female','Marketing Executive',4,55000,'2022-04-18',134),
(105,'Vikram','Singh','Male','Financial Analyst',5,65000,'2020-09-22',135),
(106,'Neha','Verma','Female','BI Developer',1,72000,'2021-11-08',131),
(107,'Karan','Mehta','Male','Software Engineer',7,76000,'2023-01-20',136),
(108,'Fatima','Khan','Female','Data Analyst',1,61000,'2022-08-15',131),
(109,'Rohan','Gupta','Male','Sales Executive',2,50000,'2023-05-12',132),
(110,'Ananya','Iyer','Female','HR Executive',3,49000,'2024-01-05',133),
(111,'Aditya','Nair','Male','Marketing Executive',4,56000,'2022-12-01',134),
(112,'Zoya','Ali','Female','Financial Analyst',5,64000,'2021-10-15',135),
(113,'Aman','Kapoor','Male','IT Support Engineer',6,47000,'2023-07-19',137),
(114,'Pooja','Shah','Female','Software Engineer',7,82000,'2020-02-10',136),
(115,'Mohit','Bansal','Male','Operations Executive',8,51000,'2022-09-14',138),
(116,'Sara','Ahmed','Female','Data Analyst',1,67000,'2021-03-22',131),
(117,'Nikhil','Jain','Male','Sales Executive',2,54000,'2022-05-09',132),
(118,'Meera','Rao','Female','Marketing Executive',4,58000,'2021-08-18',134),
(119,'Imran','Shaikh','Male','Financial Analyst',5,70000,'2020-11-11',135),
(120,'Divya','Menon','Female','Software Engineer',7,85000,'2019-07-07',136),
(121,'Ritesh','Yadav','Male','IT Support Engineer',6,46000,'2024-02-14',137),
(122,'Nisha','Kulkarni','Female','HR Executive',3,51000,'2023-10-09',133),
(123,'Harsh','Malhotra','Male','Data Analyst',1,62000,'2022-07-16',131),
(124,'Aarti','Desai','Female','Sales Executive',2,53000,'2021-01-21',132),
(125,'Deepak','Soni','Male','Marketing Executive',4,59000,'2020-06-13',134),
(126,'Komal','Arora','Female','Financial Analyst',5,71000,'2021-04-25',135),
(127,'Yash','Chauhan','Male','Software Engineer',7,88000,'2019-11-30',136),
(128,'Simran','Gill','Female','Operations Executive',8,52000,'2022-03-17',138),
(129,'Abhishek','Mishra','Male','Data Analyst',1,68000,'2021-05-05',131),
(130,'Riya','Kapoor','Female','HR Executive',3,50000,'2023-08-22',133),
(131,'Sandeep','Kumar','Male','Analytics Manager',1,110000,'2018-01-10',NULL),
(132,'Ajay','Verma','Male','Sales Manager',2,98000,'2017-04-19',NULL),
(133,'Sunita','Rao','Female','HR Manager',3,96000,'2018-09-15',NULL),
(134,'Anil','Mehra','Male','Marketing Manager',4,102000,'2017-06-11',NULL),
(135,'Kavita','Sharma','Female','Finance Manager',5,108000,'2016-12-01',NULL),
(136,'Rakesh','Patel','Male','Engineering Manager',7,120000,'2015-03-18',NULL),
(137,'Farhan','Ali','Male','IT Manager',6,95000,'2018-07-22',NULL),
(138,'Preeti','Gupta','Female','Operations Manager',8,97000,'2017-02-28',NULL),
(139,'Tanvi','Joshi','Female','Business Analyst',1,69000,'2022-10-20',131),
(140,'Manish','Agarwal','Male','Business Analyst',1,71000,'2021-09-12',131);


INSERT INTO employee_projects VALUES
(101,202,'Data Analyst'),
(101,205,'BI Developer'),
(102,202,'HR Executive'),
(103,201,'Sales Executive'),
(104,203,'Sales Executive'),
(105,210,'Financial Analyst'),
(106,205,'BI Developer'),
(106,207,'Team Lead'),
(107,206,'Software Engineer'),
(107,209,'Backend Developer'),
(108,202,'Data Analyst'),
(109,201,'Sales Executive'),
(110,202,'HR Executive'),
(111,207,'Marketing Analyst'),
(112,210,'Financial Analyst'),
(113,206,'IT Support'),
(114,206,'Software Engineer'),
(114,209,'Frontend Developer'),
(115,204,'Operations Executive'),
(116,205,'Data Analyst'),
(117,201,'Sales Executive'),
(118,203,'Marketing Executive'),
(119,210,'Financial Analyst'),
(120,209,'Software Engineer'),
(121,206,'IT Support'),
(122,202,'HR Executive'),
(123,207,'Data Analyst'),
(124,201,'Sales Executive'),
(125,203,'Marketing Executive'),
(126,210,'Financial Analyst'),
(127,206,'Software Engineer'),
(127,205,'Technical Lead'),
(128,204,'Operations Executive'),
(129,207,'Business Analyst'),
(130,202,'HR Executive'),
(131,205,'Analytics Manager'),
(131,207,'Project Sponsor'),
(132,201,'Sales Manager'),
(133,202,'HR Manager'),
(134,203,'Marketing Manager'),
(135,210,'Finance Manager'),
(136,206,'Engineering Manager'),
(136,209,'Project Manager'),
(137,206,'IT Manager'),
(138,204,'Operations Manager'),
(139,205,'Business Analyst'),
(140,207,'Business Analyst');

SELECT COUNT(*) AS Total_Employees
FROM employees;

SELECT COUNT(*) AS Total_Departments
FROM departments;

SELECT COUNT(*) AS Total_Projects
FROM projects;

SELECT COUNT(*) AS Total_Project_Assignments
FROM employee_projects;

SELECT * FROM employees;


SELECT * FROM departments;

SELECT * FROM projects;

SELECT * FROM employee_projects;