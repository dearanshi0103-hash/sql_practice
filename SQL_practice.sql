create database hlm;
use hlm;
create table student(
id int primary key,
name varchar(50),
course varchar(20),
marks int,
city varchar(20)
);
insert into student values
(1,"anshika","BCA",98,"ghaziabad"),
(2,"shika","MCA",78,"japur"),
(3,"vanshika","BBA",88,"raipur"),
(4,"rohan","BA",68,"ghaziabad"),
(5,"tarun","b.tech",88,"noida");
select*from student;

#agar hame sirf name and marks dikhane ho tho.
select name,marks from student;

#where clause #agar hame sirf bca student dekane h 
select*from student where course="BCA";

#hame sirf marks 75 se zyada wale student.
select *from student where marks>75;

#chalo hame aab delhi wale student dekhane h ;
select*from student where city="delhi";
select *from student where city="japur"or city= "raipur";

#jinka naam me "a"se start hota  h;
select*from student where name like "A%";

#jinke naam me "a" aata ho;
select*from student where name like"%a%";

#aggregate functions
#total student kitne h ;
select count(*) from student;

#highest marks 
select max(marks) from student;

#average marks 
select avg(marks)from student;

#group by
#course wise average marks 
select course ,avg (marks) from student group by course;

#update karne h tho jase ki anshika ke 90 marks kardo
update student set marks=90
where name="anshika";

#delete jinke marks 70 se kaam h unko delete karo
delete from student where marks<70;



