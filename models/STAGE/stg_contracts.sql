{{ config(
    materialized='table',
    tags=['stg', 'contracts']
) 
}}


select 
ADDRESS,
BLOCK_HASH,
BLOCK_NUMBER,
DATE

from {{ source('ETH', 'CONTRACTS') }}
