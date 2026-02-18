CREATE TABLE dim_movie (
    title          varchar(256) PRIMARY KEY,
    year           int,
    rated          varchar(16),
    released       date,
    runtime        varchar(16),
    genre          varchar(128),
    director       varchar(256),
    writer         varchar(512),
    actors         varchar(1024),
    plot           text,
    language       varchar(128),
    country        varchar(128),
    awards         varchar(256),
    poster         varchar(512),
    ratings        jsonb,
    metascore      int,
    imdb_rating    numeric,
    imdb_votes     int,
    imdb_id        varchar(16) UNIQUE,
    type           varchar(32),
    dvd            varchar(32),
    box_office     bigint,
    production     varchar(128),
    website        varchar(256)
);

CREATE TABLE dim_distributor (
    id             uuid PRIMARY KEY,
    name           varchar(256) UNIQUE
);

CREATE TABLE fact_daily_revenue (
    id              uuid PRIMARY KEY,
    movie_title     varchar(256) REFERENCES dim_movie (title),
    distributor_id  uuid REFERENCES dim_distributor (id),
    revenue_date    date,
    theaters        int,
    revenue_amount  bigint
);
