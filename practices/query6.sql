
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

start TRANSACTION;

insert into customers (id,f_name,l_name,contact,order_id)
values(33,'hari','g',null,30);

#creating a savepoint
savepoint s1;

delete from customers;    --  ## here we mistakenly deleted all the records from the customers table
savepoint s2;

select * from customers;

/*
rollback; 
If we use rollback here, it will rollback the entire transaction and we will lose the newly inserted record as well.
So, we will use rollback to savepoint s1 to undo the delete operation and keep the newly inserted record intact.
*/

rollback to s1;  -- Rollback to savepoint s1 to undo the delete operation



