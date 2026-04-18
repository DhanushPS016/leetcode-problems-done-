/* Write your PL/SQL query statement below */
select name 
from SalesPerson
where   sales_id not in (
    SELECT o.sales_id
    FROM Orders o   left JOIN Company c 
    ON o.com_id = c.com_id
    WHERE c.name = 'RED');
