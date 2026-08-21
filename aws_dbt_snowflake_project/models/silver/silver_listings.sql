{{
  config(
    materialized = 'incremental',
    unique_key = 'listing_id'
    )
}}

select 
    listing_id,
    HOST_ID,
    property_type,
    room_type,
    city,
    country,
    accommodates,
    bedrooms,
    price_per_night,
    {{ tag('cast(price_per_night as int)') }} as price_per_night_tag,
    created_at as listing_created_at

from 
    {{ ref('bronze_listings') }}

{% if is_incremental() %}
    where created_at > (select coalesce(max(listing_created_at), '1900-01-01') from {{ this }})
{% endif %}    