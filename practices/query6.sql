
use learndb;

## transactions in SQL

start transaction;  -- Begin a new transaction


 -- Insert a new employee record
insert into employees (f_name,l_name,dept,contact,salary,address)
values('Rahul','kumar','Sales',null,null,null);
commit;


-- Display all records in the employees table
select * from employees;

## deletinga record from the employees table in transaction
start transaction;

delete from employees
where id=30;

## saving the changes made in the transaction
commit;

## rollback the changes made in the transaction
start transaction;

delete from employees
where id=31;

SELECT * from employees;

rollback;
-- Rollback the changes made in the transaction

## savepoints in Transactions
