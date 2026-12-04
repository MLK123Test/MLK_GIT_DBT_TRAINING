
{{ config(
    materialized='table',
    tags=['stg', 'token_transfers']

    ) }}

select
DATE,
TRANSACTION_HASH,
TOKEN_ADDRESS,
VALUE

from {{ source('ETH', 'TOKEN_TRANSFERS') }}