--1. DATABASE CREATION
CREATE DATABASE IF NOT EXISTS P1;
USE P1;

SHOW DATABASES;

-- 2. TABLE CREATION
CREATE TABLE IF NOT EXISTS movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_title VARCHAR(255),
    num_critic_for_reviews INT,
    duration FLOAT,
    DIRECTOR_facebook_likes FLOAT,
    actor_3_facebook_likes FLOAT,
    ACTOR_1_facebook_likes FLOAT,
    gross BIGINT,
    num_voted_users INT,
    Cast_Total_facebook_likes INT,
    facenumber_in_poster FLOAT,
    num_user_for_reviews INT,
    budget BIGINT,
    title_year INT,
    ACTOR_2_facebook_likes FLOAT,
    imdb_score FLOAT
);

-- 3. TABLE INSPECTION
DESCRIBE movies;

SELECT * FROM movies;

SELECT COUNT(*) AS total_movies
FROM movies;

-- 4. FILTERING DATA (WHERE)
SELECT movie_title, imdb_score
FROM movies
WHERE imdb_score > 7;

SELECT movie_title, title_year
FROM movies
WHERE title_year > 2007;

SELECT movie_title, duration
FROM movies
WHERE duration > 120;

SELECT movie_title, imdb_score
FROM movies
WHERE imdb_score BETWEEN 6 AND 8;

-- 5. AGGREGATE FUNCTIONS
SELECT COUNT(*) AS total_movies
FROM movies;

SELECT AVG(imdb_score) AS avg_imdb_score
FROM movies;

SELECT
    MIN(imdb_score) AS low_score,
    MAX(imdb_score) AS high_score
FROM movies;

-- 6. GROUP BY
SELECT
    title_year,
    AVG(budget) AS avg_budget
FROM movies
GROUP BY title_year;

-- 7. SELF JOIN
-- Movies released in the same year
SELECT
    a.movie_title,
    b.movie_title,
    a.title_year
FROM movies AS a
JOIN movies AS b
    ON a.title_year = b.title_year
WHERE a.id < b.id;

-- Compare ratings of movies released in the same year
SELECT
    a.movie_title,
    a.imdb_score,
    b.movie_title,
    b.imdb_score
FROM movies AS a
JOIN movies AS b
    ON a.title_year = b.title_year
WHERE a.id < b.id
  AND a.imdb_score != b.imdb_score;

-- 8. SUBQUERIES
-- Movies with budget greater than yearly average
SELECT
    a.movie_title,
    a.title_year,
    a.budget
FROM movies AS a
JOIN (
    SELECT
        title_year,
        AVG(budget) AS avg_budget
    FROM movies
    GROUP BY title_year
) AS b
ON a.title_year = b.title_year
WHERE a.budget > b.avg_budget;

-- 9. WINDOW FUNCTIONS

-- Rank movies based on IMDb score
SELECT
    movie_title,
    imdb_score,
    RANK() OVER (
        ORDER BY imdb_score DESC
    ) AS rnk
FROM movies;

-- Row number based on budget
SELECT
    movie_title,
    budget,
    ROW_NUMBER() OVER (
        ORDER BY budget DESC
    ) AS num
FROM movies;

-- Overall average IMDb score
SELECT
    movie_title,
    imdb_score,
    AVG(imdb_score) OVER () AS average
FROM movies;

-- Rank movies within each year based on IMDb score
SELECT
    movie_title,
    title_year,
    imdb_score,
    RANK() OVER (
        PARTITION BY title_year
        ORDER BY imdb_score DESC
    ) AS rnk
FROM movies;

-- 10. COMMON TABLE EXPRESSIONS (CTEs)

-- Movies with above-average IMDb ratings
WITH AvgRating AS (
    SELECT AVG(imdb_score) AS avg_score
    FROM movies
)
SELECT
    movie_title,
    imdb_score
FROM movies
WHERE imdb_score > (
    SELECT avg_score FROM AvgRating
);

-- Movies with budget greater than 100 million
WITH HighBudget AS (
    SELECT movie_title, budget
    FROM movies
    WHERE budget > 100000000
)
SELECT *
FROM HighBudget;

-- Highest-rated movie in each year
WITH HighRated AS (
    SELECT
        movie_title,
        title_year,
        imdb_score,
        RANK() OVER (
            PARTITION BY title_year
            ORDER BY imdb_score DESC
        ) AS rnk
    FROM movies
)
SELECT *
FROM HighRated
WHERE rnk = 1;

-- Yearly gross revenue
WITH Revenue AS (
    SELECT
        title_year,
        SUM(gross) AS gross_revenue
    FROM movies
    GROUP BY title_year
)
SELECT *
FROM Revenue
ORDER BY gross_revenue DESC;

-- Movies with above-average votes
WITH VoteList AS (
    SELECT AVG(num_voted_users) AS avg_vote
    FROM movies
)
SELECT
    movie_title,
    num_voted_users
FROM movies
WHERE num_voted_users > (
    SELECT avg_vote FROM VoteList
);

-- Add an extra column if required:
ALTER TABLE movies ADD COLUMN title_year_1 INT;

-- Delete all records from the table:
TRUNCATE TABLE movies;
