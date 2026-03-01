create database temp1;
use temp1;

create table student(
id INT PRIMARY KEY,
name VARCHAR(50),
age INT NOT NULL,
marks int);

insert into student values( 1,"yashi",18,99);
insert into student values( 2,"yash",18,100);
insert into student values( 3,"arnav",18,89);
insert into student values( 4,"mouli",18,73);

select avg(marks) 
from student;


select * from student;
show databases;

insert into student
(id,name,age)
value
(101,"arjun",12),
(102,"karan",13);

select * from student;

alter table student
add column marks int;
select * from student;

alter table student
modify age varchar(2);

select * from student;

alter table student
change age stu_age int;

select * from student;

alter table student
drop column stu_age;

alter table student
rename to stu;

select name, avg(id)
from student
group by name
order by avg(id);

create table dept(
id int primary key,
name varchar(50)
);

create table teacher(
id int primary key,
name varchar(50),
dept_id int,
foreign key (dept_id) references dept(id)
on delete cascade
on update cascade
);

create table studentNew(
student_id int primary key,
name varchar(50));

insert into studentNew (student_id , name)
values
(101,"adam"),
(102,"bob"),
(103,"casey");

create table studentCourse(
student_id int primary key,
course varchar(50));

insert into studentCourse(student_id , course)
 values
(102,"english"),
(105,"math"),
(103,"science"),
(107,"cse");

select * from studentNew;
select * from studentCourse;

select * 
from studentNew
inner join studentCourse
on studentNew.student_id= studentCourse.student_id;

select *
from studentNew as a
right join studentCourse as b
on a.student_id=b.student_id;

select student_id from studentNew
union
select course from studentCourse;

create table student2(
id INT PRIMARY KEY,
name VARCHAR(50),
age INT NOT NULL,
marks int);

insert into student2 values( 1,"arsh",18,99);
insert into student2 values( 2,"harsh",18,100);
insert into student2 values( 3,"jaya",18,89);
insert into student2 values( 4,"vinamrta",18,73);

select name,marks
from student2
where marks>(select avg(marks) from student2);

