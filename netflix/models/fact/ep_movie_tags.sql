with fact_movie_tags as (
    select * from {{ ref("dim_movies_tags") }}
)
select * from fact_movie_tags