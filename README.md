## 1. Setup environment

### 1.1 Get python uv

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

### 1.2 Setup uv env

```bash
uv venv 
uv sync
```

### 1.3 Create .env file with proper data

```bash
cp .envexample .env
```

### 1.4 Setup postgresql

```bash
docker compose up -d
```

### 1.5 Add revenues_per_day.csv to project directory

### 1.6 Connect with DBeaver or other database management tool to PostgreSQL (use credentials from `.env`)

```txt
Execute SQL for creating tables: sql/create_tables.sql
```

## 2. Run scripts

### 2.1. Run ETL.ipynb with proper venv and env

### 2.2. Run BI.ipynb with proper venv and env

## 3. Database diagrams

### Mermaid graph

```mermaid
erDiagram
    DIM_MOVIE {
        varchar(256) title PK
        int year
        varchar(16) rated
        date released
        varchar(16) runtime
        varchar(128) genre
        varchar(256) director
        varchar(512) writer
        varchar(1024) actors
        text plot
        varchar(128) language
        varchar(128) country
        varchar(256) awards
        varchar(512) poster
        jsonb ratings
        int metascore
        numeric imdb_rating
        int imdb_votes
        varchar(16) imdb_id
        varchar(32) type
        varchar(32) dvd
        bigint box_office
        varchar(128) production
        varchar(256) website
    }

    DIM_DISTRIBUTOR {
        uuid id PK
        varchar(256) name
    }

    FACT_DAILY_REVENUE {
        uuid id PK
        varchar(256) movie_title FK
        uuid distributor_id FK
        date revenue_date
        int theaters
        bigint revenue_amount
    }

    DIM_MOVIE ||--o{ FACT_DAILY_REVENUE : "movie_title -> title"
    DIM_DISTRIBUTOR ||--o{ FACT_DAILY_REVENUE : "distributor_id -> id"
```

### Diagram from DBeaver

<p align="center">
  <img src="doc/img/OMDB%20-%20public%20-%20fact_daily_revenue.png" alt="ERD: fact_daily_revenue, dim_distributor, dim_movie" />
</p>

## 4. Potential changes

- **4.1** Change pandas to Polars for better performance
- **4.2** Change pandas to DuckDB for better performance and integrity
- **4.3** Change pandas and PostgreSQL to Spark and Delta/Iceberg for better scalability and lake features
- **4.4** Change BI script to Superset and connect directly to PostgreSQL for better visualisation and dashboards