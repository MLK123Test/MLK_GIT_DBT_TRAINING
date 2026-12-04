SELECT * 
FROM {{ ref('Eemp_incr_merge') }}
WHERE EMP_SALARY < 25000