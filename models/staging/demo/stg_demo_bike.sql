with 

source as (

    select * from {{ source('demo', 'bike') }}

),

renamed as (

    select
        ride_id,
        started_at,
        ended_at,
        start_station_name,
        start_statio_id,
        end_station_name,
        end_station_id,
        start_lat,
        start_lng,
        end_lat,
        end_lng,
        member_csual

    from source

)

select * from renamed