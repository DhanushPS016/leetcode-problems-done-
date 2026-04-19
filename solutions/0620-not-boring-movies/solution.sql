/* Write your PL/SQL query statement below */
select id,movie,description,rating
from Cinema
where description != 'boring' and id in(select id
from Cinema
where mod(id,2)=1 )
order by rating desc;
