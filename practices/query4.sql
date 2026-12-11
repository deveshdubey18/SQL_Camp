
## Joining tables using JOINS

## GIVE TOTAL SALES BY EACH EMPLOYEE WHOSE STATUS IS DELIVERED.

SELECT E.F_NAME,E.L_NAME,E.DEPT,S.Num_SALES,S.STATUS
FROM employees E 
JOIN orders S 
ON E.ID = S.EMP_ID 
WHERE S.STATUS = 'DELIVERED'
ORDER BY Num_SALES;



# PRINT DEPARTMENT WISE TOTAL SALES;

SELECT E.DEPT, SUM(S.Num_SALES)
FROM employees E 
JOIN orders S 
ON E.ID = S.EMP_ID
GROUP BY E.DEPT;


## employees whose order status is pending
SELECT E.F_NAME,E.L_NAME,E.DEPT,S.STATUS 
FROM employees E 
JOIN orders S 
ON E.ID = S.EMP_ID
WHERE S.STATUS = 'PENDING';



# category wise total sales amount generated for each employee
SELECT 
    E.F_NAME,
    E.L_NAME,
    P.CATEGORY,
    sum(S.Num_SALES*P.PRICE) 
OVER (PARTITION BY P.CATEGORY) AS 'TOTAL SALES PRICE'
FROM employees E
JOIN orders S 
    ON E.ID = S.EMP_ID
JOIN products P 
    ON S.PROD_ID = P.ID
ORDER BY (S.Num_SALES*P.PRICE) DESC;



## cross join

select *
from  employees
CROSS JOIN products;


# customers whose orders are pending

select c.f_name, c.l_name, o.status
from customers c
join orders o
on c.order_id = o.id
where o.status = 'Delivered';


# how many customers orders have by each employee

select e.f_name, e.l_name, count(o.emp_id) as 'Total Orders'
from employees e
left join orders o
on e.id = o.emp_id
group by e.f_name, e.l_name;

# customers whose orders are pending
# using subquery

select f_name,l_name
from customers
where ORDER_id in (select id from orders where status='DELIVERED');


# products whose price is greater than avg of all products price
select *
from products
where price > (select avg(price) from products);


# category wise total revenue/sales
-- select 
--     p.name,
--     p.category,
--     p.price,
--     o.num_sales,
--     (o.num_sales*p.price) as total_price
-- from products p
-- join orders o
-- on p.id = o.prod_id;


# derived table to get category wise total revenue/sales
select 
    *,
    sum(total_price) over (PARTITION BY t.cat) as 'TOTAL SALES PRICE'
from (select 
    p.name as name,
    p.category as cat,
    p.price,
    o.num_sales,
    (o.num_sales*p.price) as total_price
from products p
join orders o
on p.id = o.prod_id
) as t
;

# union / union all
select f_name,l_name from employees
union 
select f_name,l_name from customers;



