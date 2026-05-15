with raw_movies as (
--    select * from netflix.raw.raw_movies
    select * from {{source("netflix", "movies")}}
)
select movieId as movie_id,
title, genres from raw_movies 