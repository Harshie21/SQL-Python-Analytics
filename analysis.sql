CREATE DATABASE P1;
USE P1;
SHOW DATABASES;
CREATE TABLE movies (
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
alter table movies add column title_year_1 int;
SELECT COUNT(*) FROM movies;
DESCRIBE movies;
SELECT * FROM movies;
SELECT COUNT(*) FROM movies;
SELECT movie_title, title_year, imdb_score
FROM movies;
truncate table movies;
SELECT movie_title,imdb_score FROM movies where imdb_score>7;
SELECT movie_title,title_year FROM movies where title_year>2007;
SELECT movie_title,duration FROM movies where duration>120;
SELECT movie_title,imdb_score FROM movies where imdb_score between 6 and 8;
select count(*) as total_movies from movies;
select avg(imdb_score) as avd_imdb_score from movies;
select min(imdb_score) as low_score,max(imdb_score) as high_score from movies;
select title_year,avg(budget) as avg_budget from movies group by title_year;
select a.movie_title,b.movie_title,a.title_year from movies as a join movies as b on a.title_year=b.title_year;
select a.movie_title,a.imdb_score,b.movie_title,b.imdb_score from movies as a join movies as b on a.title_year=b.title_year where  a.id < b.id and a.imdb_score!=b.imdb_score;
select a.movie_title,a.title_year,a.budget from movies as a join (select title_year,avg(budget) as avg_budget from movies group by title_year) as b on a.title_year=b.title_year where a.budget>b.avg_budget;
select movie_title,imdb_score,RANK() OVER(order by imdb_score desc) as rnk from movies;
select movie_title,budget,row_number() OVER(order by budget desc) as num from movies;
select movie_title,imdb_score,avg(imdb_score) OVER() as average from movies;
select movie_title,title_year,RANK() OVER(partition by title_year order by title_year desc) as rnk from movies;
with avgrating as(select avg(imdb_score) as avg_score from movies) select movie_title,imdb_score from movies where imdb_score>(select avg_score from avgrating);
with highbudget as (select movie_title,budget from movies where budget>100000000) select * from highbudget; 
with highrated as(select movie_title,title_year,imdb_score,rank() over(partition by title_year order by imdb_score desc) as rnk from movies) select * from highrated where rnk=1;
(select movie_title,title_year,imdb_score,rank() over(partition by title_year order by imdb_score desc) as rnk from movies);
with revenue as (select title_year,sum(gross) as gross_revenue from movies group by title_year) select * from revenue order by gross_revenue;
with vote_list as (select avg(num_voted_users) as avg_vote from movies) select movie_title,num_voted_users from movies where num_voted_users>(select avg_vote from vote_list);