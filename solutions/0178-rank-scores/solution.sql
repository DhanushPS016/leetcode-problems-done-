# Write your MySQL query statement 
SELECT score,
DENSE_RANK()OVER(ORDER BY score DESC ) as "rank"
from Scores
ORDER BY score DESC;


