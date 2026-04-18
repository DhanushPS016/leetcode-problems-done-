SELECT id, visit_date, people
FROM (
    SELECT id, to_char(visit_date,'yyyy-mm-dd') as visit_date, people,
           COUNT(*) OVER(PARTITION BY grp) as cnt
    FROM (
        SELECT id, visit_date, people,
               id - ROW_NUMBER() OVER(ORDER BY id) as grp
        FROM Stadium
        WHERE people >= 100
    )
)
WHERE cnt >= 3
ORDER BY visit_date;

