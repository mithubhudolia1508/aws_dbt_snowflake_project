{{ config(
      materialized = 'incremental', 
      keys = 'BOOKING_ID'
    )
}}

select 
    booking_id,
    listing_id,
    booking_date,
    {{ multiply('nights_booked','booking_amount',2) }} as Total_amount,
    cleaning_fee,
    service_fee,
    booking_status,
    created_at
from {{ ref('bronze_bookings') }}