{{
  config(
    materialized = 'ephemeral',
    )
}}

with host as 
(
    select 
        host_id,
        host_name,
        host_since,
        response_rate_category,
        host_created_at
    from {{ref('obt')}}
)
select * from host