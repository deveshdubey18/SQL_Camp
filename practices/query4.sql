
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





