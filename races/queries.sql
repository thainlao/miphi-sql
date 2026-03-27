WITH stats AS (
    SELECT c.name, cl.class,
           AVG(r.position) avg_pos,
           COUNT(*) race_count
    FROM Cars c
    JOIN Classes cl USING(class)
    JOIN Results r ON r.car = c.name
    GROUP BY c.name, cl.class
)
SELECT *
FROM stats;