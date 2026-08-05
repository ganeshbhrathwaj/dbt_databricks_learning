SELECT 
    e.id,
    e.name,
    s.amount
FROM 
    {{ source('dbt_learning', 'employee') }} e
    INNER JOIN  {{ source('dbt_learning', 'salary') }} s
        ON e.id = s.id
