WITH RECURSIVE emp_tree AS (
    SELECT * FROM Employees WHERE EmployeeID = 1
    UNION ALL
    SELECT e.*
    FROM Employees e
    JOIN emp_tree et ON e.ManagerID = et.EmployeeID
)
SELECT *
FROM emp_tree;