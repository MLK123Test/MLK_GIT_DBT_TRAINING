
{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='EMP_ID',
    tags=['INCR', 'EMP_MERGE'],
    alias='emp_incr_merge',
    merge_exclude_columns=['EMP_LOCATION']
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