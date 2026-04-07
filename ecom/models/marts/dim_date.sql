{{ config(materialized= 'table') }}

with date_spine as(
    {{
        dbt_utils.date_spine(
            datepart="day",
            start_date="cast('2016-01-01' as date)",
            end_date="cast('2019-01-01' as date)"
        )
    }}
)
select
    date_day as full_date,

    to_number(to_char(date_day, 'YYYYMMDD')) as date_key,

    extract(day from date_day) as day,
    extract(month from date_day) as month,
    extract(year from date_day) as year,

    to_char(date_day, 'Day') as day_name,
    to_char(date_day, 'Month') as month_name,

    case 
        when extract(dow from date_day) in (0,6) then true 
        else false 
    end as is_weekend

from date_spine