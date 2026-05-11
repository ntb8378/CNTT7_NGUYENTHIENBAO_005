create database hackathon_db;
use hackathon_db;
-- 1
create table Department(
	dept_id varchar(5) primary key not null,
    dept_name varchar(100) not null unique,
    location varchar(100) not null,
    manager_name varchar(50) not null
);

create table Employee (
	emp_id varchar(5) primary key not null,
    emp_name varchar(50) not null,
    dob date not null unique,
    email varchar(100) not null unique,
    phone varchar(15) not null unique,
    dept_id varchar(5) not null,
    foreign key (dept_id)
    references Department(dept_id)
);

create table Project (
	project_id varchar(5) primary key not null,
    project_name varchar(20) not null unique,
    start_date date not null,
    end_date date not null,
    budget decimal(10,2) not null
);

create table Assignment (
	assignment_id int primary key auto_increment,
    emp_id varchar(5) not null,
    project_id varchar(5) not null,
    role varchar(20) not null,
    hours_worked int not null,
    
    foreign key (emp_id)
    references Employee (emp_id),
    foreign key (project_id)
    references Project(project_id)
);

-- 2
insert into Department (dept_id, dept_name, location , manager_name )
values
('D01','IT','Floor 5', 'Nguyen Van An'),
('D02','HR','Floor 2', 'Tran Thi Binh'),
('D03','Sales','Floor 1', 'Le Van Cuong'),
('D04','Marketing','Floor 3', 'Pham Thi Duong'),
('D05','Finance','Floor 4', 'Hoang Van Tu');

insert into Employee (emp_id ,emp_name ,dob ,email ,phone ,dept_id )
values
('E001','Nguyen Van Tuan','1990-01-01', 'tuan@mail.com','0901234567','D01'),
('E002','NTran Thi Lan','1995-05-05', 'lan@mail.com','0902345678','D02'),
('E003','Le Minh Khoi','1992-10-10', 'khoi@mail.com','0903456789','D01'),
('E004','Pham Hoang Nam','1998-12-12', 'nam@mail.com','0904567890','D03'),
('E005','Vu Minh Ha','1996-07-07', 'ha@mail.com','0905678901','D01');

insert into Project (project_id,project_name ,start_date, end_date,budget  )
values 
('P001','Website Redesign','2025-01-01','2025-06-01','5000000'),
('P002','Mobile AppDev','2025-02-01','2025-08-01','8000000'),
('P003','HR System','2025-03-01','2025-09-01','3000000'),
('P004','Marketing Campaign','2025-04-01','2025-05-01','1000000'),
('P005','AI Research','2025-05-01','2025-12-31','10000000');

insert into Assignment  (assignment_id,emp_id ,project_id , role, hours_worked  )
values 
('1','E001','P001','Developer','150'),
('2','E003','P001','Tester','100'),
('3','E001','P002','Tech Lead','200'),
('4','E005','P005','Data Scientist','180'),
('5','E004','P004','Content Creator','50');

-- 3
update Department
set location = 'Floor 10'
where dept_id ='D01';

-- 4
update Project
set budget= budget *1.1,
-- tháng 11 không có ngày 31 nên lùi lại 1 tháng là 30 tháng 11
end_date = '2025-11-30'
where project_id = 'P005';

-- 5
delete from Assignment where hours_worked = '0' and role ='intern';

-- 6
select emp_id ,emp_name ,email 
from Employee
where dept_id = 'D01';

-- 7
select project_name ,start_date,budget
from Project
where project_name like'%System%';

-- 8
select project_name ,start_date,budget
from Project
order by budget desc;

-- 9
-- lọc theo thứ tự từ bé đến lớn thì năm sinh bé nhất thì tuổi sẽ cao nhất 
select * from Employee order by dob asc
limit 3;

-- 10
select project_id ,project_name
from Project
limit 3
offset 1;

-- 11
select a.assignment_id, e.emp_name, p.project_name
from Assignment a
join Employee e
on a.emp_id = e.emp_id 
join Project p
on a.project_id = p.project_id
where a.hours_worked > '100';

-- 12
select d.dept_id, d.dept_name, e.emp_name
from Employee e
right join Department d
on e.dept_id =d.dept_id;

-- 13
select p.project_name,  sum(hours_worked ) as Toltal_hours
from Assignment a
join Project p
on a.project_id = p.project_id ;




