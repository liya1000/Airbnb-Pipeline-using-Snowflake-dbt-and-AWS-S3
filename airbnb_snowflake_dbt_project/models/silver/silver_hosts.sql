{{
    config(
        materialized='incremental',
        unique_key='host_id'
    )
}}

SELECT
    host_id,
    REPLACE(host_name, ' ', '_') AS host_name,
    host_since,
    is_superhost,
    response_rate as host_response_rate,
    CASE
        WHEN host_response_rate > 95 THEN 'Excellent'
        WHEN host_response_rate > 80 THEN 'Good'
        WHEN host_response_rate > 60 THEN 'Average'
        ELSE 'Poor'
    END AS response_rate_tag,
    created_at
FROM {{ ref('bronze_hosts') }}

{% if is_incremental() %}
    WHERE created_at > (SELECT MAX(created_at) FROM {{ this }})
{% endif %}
