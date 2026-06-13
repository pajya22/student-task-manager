create database student_task_manager;

use student_task_manager;

create table students(	
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(100),
email varchar(100),
course_name varchar(100),
admission_date date
);

insert into students(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date
)
values(
'dhruv',
'mehta',
'male',
'7972781586',
'dhruv@gmail.com',
'java',
curdate()
),
(
'prajwal',
'parit',
'male',
'8888999101',
'prajwal@gmail.com',
'backend',
curdate()
),
(
'shreyash',
'nandyalakar',
'male',
'8788799130',
'shreyash@gmail.com',
'python',
curdate()
),
(
'sonali',
'mangute',
'female',
'885991524',
'sonali@gmail.com',
'c+-/',
curdate()
);

CREATE TABLE attendence(
attendence_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
attendence_date DATE,
attendence_status VARCHAR(20),
FOREIGN KEY (student_id)
REFERENCES students(student_id)
);

SHOW TABLES;

CREATE TABLE tasks
(
task_id INT PRIMARY KEY AUTO_INCREMENT,
task_name VARCHAR(200),
task_description TEXT,
maximum_marks INT
);

INSERT INTO tasks
(
task_name,
task_description,
maximum_marks
)
VALUES
(
'Python Assgnment',
'Basic Java Practice',
80
);

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    obtained_marks INT,
    submission_date DATE,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

show tables;

ALTER TABLE student_tasks
ADD COLUMN submission_status VARCHAR(50);

describe student_tasks;

ALTER TABLE student_tasks
ADD COLUMN remarks TEXT;

describe student_tasks;

use student_task_manager;

CREATE TABLE users
(
user_id INT PRIMARY KEY AUTO_INCREMENT,
username VARCHAR(100),
password VARCHAR(100),
full_name VARCHAR(200)
);

INSERT INTO users
(
  username,
  password,
  full_name
)
VALUES
(	
  'admin',
  'admin123',	
  'system Administrator'
);

show tables; 

SELECT * FROM students;
SELECT * FROM tasks;
SELECT * FROM users;
