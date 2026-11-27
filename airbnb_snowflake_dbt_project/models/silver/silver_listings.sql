{{ config(
    materialized='incremental',
    unique_key='listing_id'
) }}

SELECT 
    listing_id, 
    host_id,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    bathrooms,
    price_per_night,
    {{ tag('CAST(price_per_night AS INT)') }} AS price_tag,
    created_at
FROM {{ ref('bronze_listings') }}

{% if is_incremental() %}
    WHERE created_at >= (SELECT MAX(created_at) FROM {{ this }})
{% endif %}
