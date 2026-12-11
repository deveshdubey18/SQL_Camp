
use learndb;

## transactions in SQL

start transaction;  -- Begin a new transaction


 -- Insert a new employee record
insert into employees (f_name,l_name,dept,contact,salary,address)
values('Rahul','kumar','Sales',null,null,null);
commit;


-- Display all records in the employees table
select * from employees;
