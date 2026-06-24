
--A. Basic Retrieval & Filtering

--Q1. List all active users on the Premium plan, sorted by monthly spend descending
--Concept used: WHERE, AND, ORDER BY

select user_id,
       full_name,
	   subscription_plan,
	   monthly_spend
from users 
where is_active=true 
  and subscription_plan='Premium' 
order by monthly_spend desc;


select * from movies

-- Q2. Find all movies added to the platform in the last 12 months with an IMDb rating above 8.0
-- Concept used: WHERE, INTERVAL, AND, date arithmetic

select movie_id,
       title,
	   genre_primary,
	   imdb_rating,
	   added_to_platform
from movies 
where added_to_platform > current_date - interval '12 months' 
 and imdb_rating >=8
order by imdb_rating desc;


-- Q3. Find all watch sessions where the user downloaded content and watched for more than 90 minutes

-- Concepts used: JOIN,WHERE, BOOLEAN filter, numeric comparison

select * from watch_history

select w.session_id,
       w.user_id,
	   w.movie_id,
	   m.title,
	   w.watch_duration_minutes,
	   w.device_type
from watch_history as w 
join movies as m 
	on w.movie_id = m.movie_id 
where w.is_download=true 
  and w.watch_duration_minutes>90
order by w.watch_duration_minutes desc;


-- Q4. Retrieve all reviews that are verified watches with a negative sentiment
-- Concepts used :JOIN, WHERE, AND, BOOLEAN filter, string match

select * from reviews

select r.review_id,
       r.user_id,
	   r.movie_id,
	   m.title,
	   r.rating,
	   r.review_date,
	   r.sentiment
from reviews as r 
join movies as m 
	on m.movie_id = r.movie_id 
where r.is_verified_watch=true 
 and r.sentiment='negative'
order by 6 desc;






























































