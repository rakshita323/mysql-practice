CREATE DATABASE employee_db;
use employee_db;
CREATE TABLE employees (
emp_name VARCHAR(55) NOT NULL,
emp_id INT auto_increment PRIMARY KEY,
department VARCHAR(55));
INSERT INTO employees(emp_name,emp_id,department)VALUES
('Rakshita',10,'HR'),
('Tamanna',11,'IT'),
('Deepu',12,'Finance');
SELECT * FROM employees;
SELECT emp_id,department FROM employees WHERE emp_id>11;
SELECT emp_id,department FROM employees WHERE emp_id>=11;
UPDATE employees
SET department='Lawyer'
WHERE emp_name='deepu';
SELECT emp_id FROM employees WHERE emp_name = 'deepu';
UPDATE employees
SET department='Lawyer'
WHERE emp_id=12;
SELECT * FROM employees;



show databases;
create database company1_db;
use company1_db;
create table department2_tb(
dno int primary key,
dname char(20) not null,
mgrssn int not null,
dlocation char(20));
desc department2_tb;
create table employee2_tb(
ssn int primary key,
ename char(20) not null,
age int check(age>=18),
salary float not null,
address char(30),
dno int,
foreign key(dno) references department2_tb(dno));
#check the schema of table employee
desc employee2_tb;
#inserting the values into department table
insert into department2_tb values
(1,"IT",01,"blore"),
(2,"Dev",02,"blore"),
(3,"HR",03,"blore"),
(4,"Maintenance",04,"Delhi"),
(5,"Manager",05,"blore");
#show the table entries
select * from department2_tb;
#insert  values into employee_tb
insert into employee2_tb values
(10,"rakshita",21,25000.0,"blore",1),
(11,"tamanna",22,27000.0,"blore",1),
(12,"sirisha",26,32000.0,"blore",2),
(13,"raksha",23,29000.0,"hyd",3),
(14,"rachita",21,25000.0,"blore",3),
(15,"ram",27,45000.0,"hyd",3),
(16,"sita",25,40000.0,"blore",4),
(17,"krishn",26,55000.0,"blore",4),
(18,"balram",29,45000.0,"blore",5);
select * from employee2_tb;
select * from employee2_tb natural join department2_tb;
#outer join
#demo of right outer join
select * from employee2_tb
right outer join department2_tb on employee2_tb.dno = department2_tb.dno;
select * from employee2_tb
inner join department2_tb
on employee2_tb.dno=department2_tb.dno;
#insert one more tuple into emplyee table 
insert into employee2_tb values(
20,"siri",19,25000.0,"banglore",null);
select * from employee2_tb;
select * from employee2_tb
left outer join department2_tb
on employee2_tb.dno=department2_tb.dno;
select * from employee2_tb
right outer join department2_tb
on employee2_tb.dno=department2_tb.dno;
select * from employee2_tb
left outer join department2_tb
on employee2_tb.dno=department2_tb.dno
union
select * from employee2_tb
right outer join department2_tb
on employee2_tb.dno=department2_tb.dno;
#cross join
select * from employee2_tb 
cross join department2_tb;
#natural join
select * from employee2_tb 
natural join department2_tb;



create database trigger_db7;
use trigger_db7;
create table customer(
	id int primary key,
    name char(20),
    age int,
    address char(50),
    salary double
);
desc customer;
drop table trigger_log;
create table trigger_log(
	trigger_id int primary key auto_increment,
    operations char(20),
    old_sal double,
    new_sal double,
    diff_sal double,
    log_message char(225),
    id int
);
desc trigger_log;

delimiter &&
create trigger cust_insert_t1
after insert on customer
for each row
begin
	declare operations char(20);
    declare old_sal double;
    declare new_sal double;
    declare diff_sal double;
    declare log_message char(225);
    declare id int;
    set old_sal=0;
    set new_sal=new.salary;
    set diff_sal=new_sal;
    set id=new.id;
    set log_message=concat("INSERT OPERATION:New Salary=",new_sal);
    insert into trigger_log(operations,old_sal,new_sal,diff_sal,log_message,id)
    values
    ("INSERT",old_sal,new_sal,diff_sal,log_message,id);
end&&
delimiter ;
drop trigger cust_insert_t1;
insert into customer
values
(101,"AAA",21,"Banglore",25000);
insert into customer
values
(102,"BBB",21,"Chennai",35000);
select * from customer;
select * from trigger_log;

delimiter &&
create trigger cust_update_t2
after update on customer
for each row
begin
	declare operations char(20);
    declare old_sal double;
    declare new_sal double;
    declare diff_sal double;
    declare log_message char(225);
    declare id int;
    set old_sal=old.salary;
    set new_sal=new.salary;
    set diff_sal=new_sal-old_sal;
    set log_message=concat("UPDATE OPERATION:New Salary=",new_sal);
    set id=old.id;
    insert into trigger_log(operations,old_sal,new_sal,diff_sal,log_message,id)
    values
    ("UPDATE",old_sal,new_sal,diff_sal,log_message,id);
end&&
delimiter ;
update customer
set salary=50000
where id=101; 
select * from customer;
select * from trigger_log;

delimiter &&
create trigger cust_delete_t3
after delete on customer
for each row
begin
	declare operations char(20);
    declare old_sal double;
    declare new_sal double;
    declare diff_sal double;
    declare log_message char(225);
    declare id int;
    set old_sal=old.salary;
    set new_sal=0;
    set diff_sal=old_sal;
    set log_message=concat("DELETE OPERATION:New Salary=",new_sal);
    set id=old.id;
    insert into trigger_log(operations,old_sal,new_sal,diff_sal,log_message,id)
    values
    ("DELETE",old_sal,new_sal,diff_sal,log_message,id);
end&&
delimiter ;
delete from customer
where id=101;
select * from customer;
select * from trigger_log;




create database trigger_db;
use trigger_db;
create table customers(
   id int primary key,
   name char(50),
   age int,
   address char(50),
   salary double);
desc customers;
create table trigger_log(
   trigger_id int primary key auto_increment,
   operations char(50),
   old_sal double,
   new_sal double,
   diff_sal double,
   log_message char(255),
   id int,
   timestamp int);
desc trigger_log;
show triggers;
delimiter $$
create trigger cust_insert_t1
after insert on customers
for each row
begin
     declare operations char(10);
     declare old_sal double;
     declare new_sal double;
     declare diff_sal double;
     declare log_message char(255);
     declare id int;
     set operations ="INSERT";
     set old_sal=0;
     set new_sal=new.salary;
     set diff_sal=new_sal;
     set log_message=concat("INSERTION PERFORMED:New Sal=",new_sal);
     set id=new.id;
     insert into trigger_log(operations ,old_sal,new_sal,diff_sal,log_message,id)values
     (operations,old_sal,new_sal,diff_sal,log_message,id);
	end $$
    delimiter ;
    show triggers;
drop trigger cust_trigger_t1;
drop trigger cust_insert_t1;
insert into customers values(101,'rakshitaa',21,'banglore',25000);
select * from trigger_log;



