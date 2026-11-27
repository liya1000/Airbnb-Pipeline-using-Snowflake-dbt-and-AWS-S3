{{
    config(
        materialized='incremental',
        unique_key='booking_id'
    )
}}

SELECT 
    booking_id, 
    listing_id, 
    booking_date, 
    (nights_booked * booking_amount) + cleaning_fee + service_fee AS booking_amount, 
    booking_status,
    created_at 
FROM {{ ref('bronze_bookings') }}

{% if is_incremental() %}
    WHERE created_at >= (SELECT MAX(created_at) FROM {{ this }})
{% endif %}
