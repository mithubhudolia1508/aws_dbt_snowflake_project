{{
  config(
    materialized = 'incremental', unique_key = 'HOST_ID'
  )
}}

select 
    host_id,
    replace(host_name,' ','_') as host_name,
    host_since as host_since,
    is_superhost as is_superhost,
    case
        when response_rate > 95 then 'very_good'
        when response_rate > 80 then 'good'
        when response_rate > 60 then 'fair'
        else 'poor'
    end as response_rate_category,
    created_at as host_created_at
from {{ ref('bronze_hosts') }}

{% if is_incremental() %}
    where created_at > (select coalesce(max(host_created_at), '1900-01-01') from {{ this }})
{% endif %}