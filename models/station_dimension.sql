WITH BIKE AS (

    select 
    START_STATIO_ID as STATION_ID
    , START_STATION_NAME as STATION_NAME
    , START_LAT AS STATION_LAT
    , START_LNG AS STATION_LNG

    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'


)

select *
from bike