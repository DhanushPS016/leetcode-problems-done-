SELECT customer_number
FROM (select rownum slno ,customer_number
from (select distinct customer_number
from  Orders
group by customer_number
order by count(customer_number) desc)
) 
where slno = 1
