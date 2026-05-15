{{ config(materialized='table') }}
with fact_ratings as(
    select * from {{ ref('fact_ratings') }}
),
seed_dates as (
    select * from {{ ref('seed_movie_release_dates') }}
)
select
    fr.*,
    case 
        when sd.release_date is null then 'unknown'
        else 'known'
    end as release_date_known
from fact_ratings fr
inner join seed_dates sd
    on fr.movie_id = sd.movie_id