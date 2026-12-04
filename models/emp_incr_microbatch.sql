{{ config(
    materialized='incremental',
    incremental_strategy='microbatch',
    event_time= 'RCD_CREATED_DT',
    begin= '2026-11-10',
    batch_size= 'day',
    tags=['INCR', 'EMP_MICROBATCH'],
    lookback= 1,
    description='by default ook back is set to to 1(day, hour,month, year based on the batch size).',
    alias='emp_incr_microbatch'
) }}


SELECT 
EMP_ID, 
EMP_NAME, 
EMP_DEPARTMENT, 
EMP_SALARY, 
EMP_LOCATION, 
EMP_JOINING_DT, 
RCD_CREATED_DT
FROM {{ source('ETH', 'EMPLOYE_DETILS') }}

{% if is_incremental() %}
    WHERE RCD_CREATED_DT > (SELECT MAX(RCD_CREATED_DT) FROM {{ this }})
{% endif %}