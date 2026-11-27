{{ config(materialized='incremental') }}

select *
from {{ source('staging', 'bookings') }}

{% if is_incremental() %}
where CREATED_AT > (
    select coalesce(max(CREATED_AT), cast('1900-01-01' as timestamp))
    from {{ this }}
)
{% endif %}