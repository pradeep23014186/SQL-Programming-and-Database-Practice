-- SQL Practice Database: schema and sample data
-- Target: MySQL 8.0+
CREATE DATABASE IF NOT EXISTS pradeep_sql_practice;
USE pradeep_sql_practice;

DROP TABLE IF EXISTS code_reviews;
DROP TABLE IF EXISTS document_queries;
DROP TABLE IF EXISTS documents;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(60) NOT NULL UNIQUE,
    location VARCHAR(60)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    department_id INT,
    job_title VARCHAR(60),
    salary DECIMAL(10,2) NOT NULL,
    joining_date DATE,
    manager_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id)
        REFERENCES departments(department_id),
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    project_type VARCHAR(50),
    start_date DATE,
    status VARCHAR(30) DEFAULT 'Planned',
    budget DECIMAL(12,2)
);

CREATE TABLE project_members (
    project_id INT NOT NULL,
    employee_id INT NOT NULL,
    member_role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE documents (
    document_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    file_name VARCHAR(150) NOT NULL,
    file_type VARCHAR(20),
    page_count INT,
    uploaded_at DATETIME,
    processing_status VARCHAR(30),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE document_queries (
    query_id INT PRIMARY KEY AUTO_INCREMENT,
    document_id INT NOT NULL,
    question_text VARCHAR(500) NOT NULL,
    answer_text TEXT,
    response_time_seconds DECIMAL(8,2),
    asked_at DATETIME,
    FOREIGN KEY (document_id) REFERENCES documents(document_id)
);

CREATE TABLE code_reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    project_id INT,
    language_name VARCHAR(30),
    quality_score DECIMAL(5,2),
    issue_count INT DEFAULT 0,
    reviewed_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

INSERT INTO departments (department_name, location) VALUES
('Engineering','Chennai'),('Data Science','Bengaluru'),
('Quality Assurance','Hyderabad'),('Support','Chennai');

INSERT INTO employees
(employee_name,email,department_id,job_title,salary,joining_date,manager_id,is_active) VALUES
('Arun Kumar','arun@example.com',1,'Developer',55000,'2022-06-15',NULL,TRUE),
('Meena Ravi','meena@example.com',2,'Data Analyst',62000,'2021-03-10',NULL,TRUE),
('Karthik S','karthik@example.com',1,'Junior Developer',38000,'2023-08-01',1,TRUE),
('Divya M','divya@example.com',3,'QA Engineer',45000,'2022-11-20',NULL,TRUE),
('Rahul P','rahul@example.com',4,'Support Engineer',35000,'2024-01-05',NULL,TRUE),
('Nisha V','nisha@example.com',2,'ML Engineer',70000,'2020-09-12',2,TRUE),
('Sanjay R','sanjay@example.com',1,'Developer',48000,'2023-02-18',1,FALSE),
('Priya K','priya@example.com',3,'Senior QA',68000,'2019-07-22',NULL,TRUE);

INSERT INTO projects (project_name,project_type,start_date,status,budget) VALUES
('Code Review Assistant','Web Application','2025-01-10','Completed',150000),
('Document Q&A Assistant','AI Application','2025-04-01','In Progress',200000),
('Face Similarity Application','Computer Vision','2024-08-15','Completed',100000),
('Database Practice Portal','Learning Tool','2025-06-01','Planned',50000);

INSERT INTO project_members (project_id,employee_id,member_role) VALUES
(1,1,'Backend Developer'),(1,3,'Developer'),(1,4,'Tester'),
(2,2,'Data Engineer'),(2,6,'ML Engineer'),(3,1,'Developer'),
(3,7,'Developer'),(4,3,'Developer');

INSERT INTO users (full_name,email,created_at,account_status) VALUES
('Pradeep Kumar','pradeep@example.com','2025-01-02 09:00:00','Active'),
('Anu S','anu@example.com','2025-01-05 10:30:00','Active'),
('Vijay R','vijay@example.com','2025-02-11 12:00:00','Active'),
('Sara M','sara@example.com','2025-03-18 15:45:00','Inactive'),
('Manoj K','manoj@example.com','2025-04-22 08:20:00','Active');

INSERT INTO documents (user_id,file_name,file_type,page_count,uploaded_at,processing_status) VALUES
(1,'resume.pdf','PDF',3,'2025-01-03 09:10:00','Completed'),
(1,'sql_notes.docx','DOCX',12,'2025-01-04 11:00:00','Completed'),
(2,'project_report.pdf','PDF',25,'2025-01-06 14:20:00','Processing'),
(3,'manual.txt','TXT',5,'2025-02-12 10:00:00','Completed'),
(4,'assignment.pdf','PDF',8,'2025-03-19 16:00:00','Failed'),
(5,'database_guide.pdf','PDF',18,'2025-04-23 09:30:00','Completed');

INSERT INTO document_queries (document_id,question_text,answer_text,response_time_seconds,asked_at) VALUES
(1,'What are the technical skills?','The document lists programming and database skills.',2.40,'2025-01-03 09:30:00'),
(1,'Summarise education','The document contains education details.',1.80,'2025-01-03 09:35:00'),
(2,'Explain joins','Joins combine rows from related tables.',3.10,'2025-01-04 11:20:00'),
(3,'Summarise the project','The document describes an academic project.',4.20,'2025-01-06 14:45:00'),
(4,'What is SQL?','SQL is used to work with relational databases.',1.50,'2025-02-12 10:15:00'),
(6,'Explain primary key','A primary key uniquely identifies a row.',2.10,'2025-04-23 10:00:00');

INSERT INTO code_reviews (user_id,project_id,language_name,quality_score,issue_count,reviewed_at) VALUES
(1,1,'Python',88.50,2,'2025-01-10 10:00:00'),
(2,1,'Java',76.00,5,'2025-01-11 11:00:00'),
(3,2,'Python',92.00,1,'2025-02-01 12:00:00'),
(1,2,'JavaScript',81.50,3,'2025-02-05 09:30:00'),
(5,3,'Java',67.00,8,'2025-03-10 14:00:00'),
(2,3,'Python',95.00,0,'2025-03-12 16:30:00'),
(3,1,'Java',84.00,2,'2025-04-01 10:15:00');
