-- Join fact table daily revenue with dimension table distributor
SELECT
    f.id,
    f.movie_title,
    d.name AS distributor_name,
    f.revenue_date,
    f.theaters,
    f.revenue_amount
FROM fact_daily_revenue f
JOIN dim_distributor d ON d.id = f.distributor_id;

-- Join fact table daily revenue with dimension table movie (only imdb columns)
SELECT
    f.id,
    f.movie_title,
    m.imdb_rating,
    m.imdb_votes,
    m.imdb_id,
    f.revenue_date,
    f.theaters,
    f.revenue_amount
FROM fact_daily_revenue f
LEFT JOIN dim_movie m ON m.title = f.movie_title;

-- Join fact table daily revenue with dimension table movie and dimension table movie
SELECT
    f.id              AS fact_id,
    f.movie_title     AS fact_movie_title,
    f.distributor_id  AS fact_distributor_id,
    f.revenue_date    AS fact_revenue_date,
    f.theaters        AS fact_theaters,
    f.revenue_amount  AS fact_revenue_amount,
    d.id              AS distributor_id,
    d.name            AS distributor_name,
    m.title           AS movie_title,
    m.year            AS movie_year,
    m.rated           AS movie_rated,
    m.released        AS movie_released,
    m.runtime         AS movie_runtime,
    m.genre           AS movie_genre,
    m.director        AS movie_director,
    m.writer          AS movie_writer,
    m.actors          AS movie_actors,
    m.plot            AS movie_plot,
    m.language        AS movie_language,
    m.country         AS movie_country,
    m.awards          AS movie_awards,
    m.poster          AS movie_poster,
    m.ratings         AS movie_ratings,
    m.metascore       AS movie_metascore,
    m.imdb_rating     AS movie_imdb_rating,
    m.imdb_votes      AS movie_imdb_votes,
    m.imdb_id         AS movie_imdb_id,
    m.type            AS movie_type,
    m.dvd             AS movie_dvd,
    m.box_office      AS movie_box_office,
    m.production      AS movie_production,
    m.website          AS movie_website
FROM fact_daily_revenue f
JOIN dim_distributor d ON d.id = f.distributor_id
LEFT JOIN dim_movie m ON m.title = f.movie_title;
