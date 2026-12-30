WITH CTE as (

    select

    t.*, w.*


    from {{ ref('trip_fact') }} t
    left join
    {{ ref('daily_weather') }} w
    on t.TRIP_DATE = W.daily_weather

)

select *
FROM CTE