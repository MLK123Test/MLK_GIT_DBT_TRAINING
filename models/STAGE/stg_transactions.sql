{{ config(
    materialized='table',
    tags=['stg', 'transactions']
    ) }}


select
HASH,
BLOCK_NUMBER,
DATE,
FROM_ADDRESS,
TO_ADDRESS,
VALUE,
RECEIPT_CONTACT_ADDRESS,
INPUT

from {{ source('ETH', 'TRANSACTIONS') }}