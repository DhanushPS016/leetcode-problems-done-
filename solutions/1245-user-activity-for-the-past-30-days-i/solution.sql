/* Write your PL/SQL query statement below */
select to_char(activity_date, 'yyyy-mm-dd') day,count(DISTINCT user_id) as active_users
from Activity
where activity_date between  to_date('28-06-2019','dd-mm-yyyy') and to_date('27-07-2019' ,'dd-mm-yyyy')
group by activity_date ;
