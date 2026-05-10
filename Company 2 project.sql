-- create company123 database
create database company123;
drop database company123;
use company123;
show tables;
-- create table 1 employees----------------------------------------------
create table employees (
sr_no int,
employee_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
date_of_birth date not null,
salary decimal(10,2) not null default 10000.00,
position varchar(50) not null
); 

drop table employees;

insert into employees (sr_no,first_name,last_name,date_of_birth,salary,position)
values
(1,'dhiraj','padave','1989-12-01',50000.00,'manager'),
(2,'suraj','padave','1990-01-01',45000.00,'sr officer'),
(3,'shyam','sunder','1992-11-01',45000.00,'sr officer'),
(4,'gaurav','mishra','1993-10-01',45000.00,'sr officer'),
(5,'yogesh','mishra','1995-09-01',35000.00,'jr officer'),
(6,'sunil','nagarji','1996-03-01',35000.00,'jr officer'),
(7,'pratibha','katare','1996-04-01',25000.00,'clerk'),
(8,'mueez','mapari','1996-05-01',25000.00,'clerk'),
(9,'akshata','ghodke','1997-07-01',15000.00,'computer operator'),
(10,'akshay','pawar','1999-11-01',12000.00,'peon');

-- (1) command,clauses and operators

select * from employees;
select employee_id,salary,position from employees order by salary desc limit 5 offset 2;
select distinct salary from employees;
select first_name,last_name from employees where salary between 15000.00 and 25000.00;
select date_of_birth from employees where not position = 'sr officer';
select first_name,last_name from employees where position like 'm%';
select salary from employees where salary > 40000.00;

alter table employees add column mobile_no varchar(20);
alter table employees drop column mobile_no;
alter table employees modify column position varchar(100);

update employees set salary = 32000.00 where employee_id = 6;
update employees set salary = 35000.00 where first_name = 'sunil';

delete from employees;
delete from employees where salary < 10000.00;

truncate employees;
-- ---------------------------------
set foreign_key_check=0;
set foreign_key_check=1;
-- -------------------------------
set sql_safe_updates=0;
set sql_safe_updates=1;
-- --------------------------------
-- (3) user defined functions
delimiter //
create function add_numbers(a int,b int)
returns int
deterministic
begin
	return a + b;
end //
delimiter ;

select add_numbers(22,44) as sum;

drop function if exists add_numbers;

delimiter //
create function fullname(first_name varchar(50),last_name varchar(50))
returns varchar(100)
deterministic
begin
	return concat(first_name,' ',last_name);
end //
delimiter ;

drop function if exists fullname;

select fullname('shalini','verma') as fullname;

-- ---------------------------------------------------------------------
-- (6) view
create or replace view fullname_with_salary as
	select first_name,last_name,salary
    from employees;
select * from fullname_with_salary;

drop view if exists fullname_with_salary;

-- view with alias
create or replace view employees_table_alias as
	select first_name as fn,last_name as ln,salary as income
    from employees;
select * from employees_table_alias;

-- (6) cte
with high_salary_employee as (
	select employee_id,first_name,last_name
    from employees
    where salary >= 35000.00
    )

select * from high_salary_employee;

with high_position as (
	select employee_id,first_name,last_name
    from employees
    where position in ('manager','sr officer')
	)
select * from high_position;

-- (7) stored procedure
-- ex 1
delimiter //
create procedure low_salary()
begin
	select * from employees where salary < 16000;
end
//
delimiter ;

drop procedure if exists low_salary;

call low_salary();

-- ex 2
delimiter //
create procedure specificname(in employee_name varchar(50))
begin
	select * from employees where employee_name = first_name;
end
//
delimiter ;

drop procedure if exists specificname;

call specificname('dhiraj');
call specificname('pratibha');

-- create table 2 projects----------------------------------------------
create table projects (
sr_no int,
project_id int auto_increment primary key,
project_name varchar(50) not null,
project_submission date not null,
project_employee_id int,
foreign key (project_employee_id) references employees(employee_id)
); 

drop table projects;
select * from projects;
select * from employees;

insert into projects (sr_no,project_name,project_submission,project_employee_id)
values
(1,'alfa laval','2025-01-11',1),
(2,'zindal','2024-01-11',2),
(3,'reliance','2024-12-11',3),
(4,'tcs','2025-02-10',4),
(5,'siemens','2025-02-15',5),
(6,'uk12','2023-01-15',6),
(7,'usa34','2024-02-13',7),
(8,'korea56','2025-02-01',8),
(9,'canada78','2025-01-25',9),
(10,'germany90','2024-01-20',10);

-- (3) built in
select * from projects;
select count(sr_no) from projects;
select max(project_employee_id) from projects;
select min(project_employee_id) from projects;
select avg(project_employee_id) from projects group by sr_no;

-- (4) joins and alias
-- joins
select employees.employee_id,employees.salary,projects.project_name
from employees
inner join projects on projects.project_employee_id = employees.employee_id;

select employees.employee_id,employees.salary,projects.project_name
from employees
left join projects on projects.project_employee_id = employees.employee_id;

select employees.employee_id,employees.salary,projects.project_name
from employees
right join projects on projects.project_employee_id = employees.employee_id;

select employees.employee_id,employees.salary,projects.project_name
from employees
cross join projects;

select employees.employee_id,employees.salary,projects.project_name
from employees
left join projects on projects.project_employee_id = employees.employee_id
union
select employees.employee_id,employees.salary,projects.project_name
from employees
right join projects on projects.project_employee_id = employees.employee_id;

-- alias

select e.first_name,e.last_name,e.salary,p.project_name
from employees e,projects p;

select e.employee_id as id,e.position as designation,p.project_id
from employees as e,projects as p;

-- (5) subquery
select employee_id,first_name
from employees where employee_id > (select avg(employee_id) from employees);

select project_id,project_name
from projects where project_employee_id in (select employee_id from employees where employee_id = 5);

select first_name,last_name
from employees
where employee_id = (select max(employee_id) from employees);

select e.employee_id,e.first_name,e.last_name
from employees e where e.employee_id = (select sum(employee_id) from employees);

-- (8) miscellanious query is included above
