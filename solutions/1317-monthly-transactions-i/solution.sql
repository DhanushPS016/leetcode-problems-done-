/* Write your PL/SQL query statement below */
SELECT 
    TO_CHAR(trans_date, 'yyyy-mm') AS month,
    country,
    
     count(*) AS trans_count,
    
   count(case when state='approved' then 1  else null end) AS approved_count,
    
    sum(amount) AS trans_total_amount,
    
    sum(case when state='approved' then amount else 0 end) AS approved_total_amount

FROM Transactions

GROUP BY 
    TO_CHAR(trans_date, 'yyyy-mm'),
    country;
