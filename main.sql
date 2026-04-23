WITH salary_rankings AS (
    SELECT 
        e.id,
        e.name,
        e.department_id,
        e.salary,
        DENSE_RANK() OVER (
            PARTITION BY e.department_id
            ORDER BY e.salary DESC
        ) AS salary_rank
    FROM employees e
),

second_highest_salary AS (
    SELECT *
    FROM salary_rankings
    WHERE salary_rank = 2
)

SELECT 
    shs.id,
    shs.name,
    d.name AS department_name,
    shs.salary
FROM second_highest_salary shs
JOIN departments d
    ON shs.department_id = d.id;
