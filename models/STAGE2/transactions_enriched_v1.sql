{{ config(
    materialized='incremental',
    incremental_strategy='append',
    on_schema_change='append_new_columns'
) }}


select
T.HASH,
T.BLOCK_NUMBER,
T.DATE,
T.FROM_ADDRESS,
T.TO_ADDRESS,
T.VALUE,
T.RECEIPT_CONTACT_ADDRESS,
T.INPUT,
TT.TOKEN_TRANSFER_COUNT,

CASE WHEN T.RECEIPT_CONTACT_ADDRESS != '' THEN 'CREATE_CONTRACT'
WHEN TT.TRANSACTION_HASH IS NOT NULL THEN 'TOKEN_TRANSFER'
WHEN T.VALUE > 0 AND T.INPUT = '0x' THEN 'PLAIN_ETH_TRANSFER'
ELSE 'OTHERS' 
END AS TRANSACTION_CATEGORY

from {{ ref('stg_transactions') }} T
LEFT JOIN

(
Select
TRANSACTION_HASH,
COUNT(*) as TOKEN_TRANSFER_COUNT
from {{ ref('stg_token_transfers') }}
GROUP BY 1
 ) TT

 ON T.HASH = TT.TRANSACTION_HASH


 {% if is_incremental() %}
 WHERE T.DATE >= (SELECT MAX(DATE) FROM {{ this }})
 {% endif %}