{% test incrtest_unq(model, column_name) %}

SELECT {{column_name}}, COUNT(*) AS CNT
FROM {{ model }}
GROUP BY {{column_name}}
HAVING COUNT(*) > 1


{% endtest%}