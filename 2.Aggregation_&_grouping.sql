-- B. Aggregation & Grouping

-- Q5. Total watch sessions, total watch time, and average session length per device type
-- Concepts used : GROUP BY, COUNT, SUM, AVG, ROUND

select * from watch_history
 
select device_type,   
       count(*)                              as total_session,
	   round(sum(watch_duration_minutes),2)  as total_watch_minutes,
	   round(avg(watch_duration_minutes),2)  as avg_watch_time
from watch_history
group by 1 
order by 3 desc;


-- Q6. Number of movies per genre with average IMDb rating — only genres with more than 10 titles
-- Concepts used : GROUP BY, COUNT, AVG, HAVING



select genre_primary,
       count(*)                    as movies_per_genre,
	   round(avg(imdb_rating),2)   as average_imdb_rating
from movies 
group by genre_primary 
having count(*)>10
order by 3 desc;

-- Q7. Monthly revenue trend — total monthly spend from active users by subscription start month
-- Concepts used : DATE_TRUNC, GROUP BY, SUM, time-series aggregation



select date_trunc('month',subscription_start_date) as subscription_month,
       subscription_plan,
	   count(*)                                    as new_users,
	   round(sum(monthly_spend),2)                 as total_monthly_revenue
from users
where is_active=true
group by 1,2
order by 1,2
-- _______________________________________ or
select to_char(subscription_start_date,'YYYY-MM') as subscription_month,
       subscription_plan,
	   count(*)                                   as new_users,
	   round(sum(monthly_spend),2)                as total_monthly_revenue
from users
where is_active=true
group by 1,2
order by 1,2


-- Q8. Average review rating per movie — only show movies with at least 5 reviews
-- Concepts used : GROUP BY, AVG, HAVING, COUNT

select * from movies;
select * from reviews

select r.movie_id,
       m.title,
	   count(r.review_id)     as total_reviews,
	   round(avg(r.rating),2) as avg_rating
from reviews as r 
join movies as m 
	on r.movie_id = m.movie_id 
group by 1,2 
having count(r.review_id) >=5
order by 4 desc;





