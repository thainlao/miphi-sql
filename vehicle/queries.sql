-- Задача 1
SELECT v.maker, m.model
FROM Motorcycle m
JOIN Vehicle v ON v.model = m.model
WHERE m.horsepower > 150
  AND m.price < 20000
  AND m.type = 'Sport'
ORDER BY m.horsepower DESC;

-- Задача 2
SELECT v.maker, c.model, c.horsepower, c.engine_capacity, 'Car'
FROM Car c JOIN Vehicle v USING(model)
WHERE c.horsepower > 150 AND c.engine_capacity < 3 AND c.price < 35000

UNION ALL

SELECT v.maker, m.model, m.horsepower, m.engine_capacity, 'Motorcycle'
FROM Motorcycle m JOIN Vehicle v USING(model)
WHERE m.horsepower > 150 AND m.engine_capacity < 1.5 AND m.price < 20000

UNION ALL

SELECT v.maker, b.model, NULL, NULL, 'Bicycle'
FROM Bicycle b JOIN Vehicle v USING(model)
WHERE b.gear_count > 18 AND b.price < 4000

ORDER BY horsepower DESC NULLS LAST;