-- F. Window Functions
-- Q20. Rank movies by total watch time within each genre
-- Concepts used : RANK() OVER(PARTITION BY ... ORDER BY ...)

select u.genre_primary,
       u.title,
	   count(*) as total_session,
	   round(sum(wh.watch_duration_minutes),2) as total_watch_minutes,
	   rank() over(
	    partition by u.genre_primary 
		order by sum(wh.watch_duration_minutes) desc
		) as genre_rnk
from watch_history as wh 
join movies as u 
	on wh.movie_id=u.movie_id 
group by 1,2
order by 1, 5;


-- Q21. Running total of monthly revenue over time (cumulative sum)
-- Concepts: SUM() OVER(ORDER BY ...) — running total window function
select date_trunc('month',subscription_start_date) as month,
       sum(monthly_spend) as monthly_revenue,
	   sum(sum(monthly_spend)) over(order by date_trunc('month',subscription_start_date)) as cumulative_revenue
from users 
where is_active=True
group by 1
order by 1



-- Q22. For each user, show their last 3 watched movies using LAG
-- Concepts: LAG() window function, partition by user
select user_id,
       movie_id,
	   watch_date,
	   lag(movie_id,1) over(partition by user_id order by watch_date) as prev_movie_1,
	   lag(movie_id,2) over(partition by user_id order by watch_date) as prev_movie_2,
	   lag(watch_date,1) over(partition by user_id order by watch_date) as prev_watch_date,
	   watch_date-lag(watch_date,1) over(partition by user_id order by watch_date) as days_since_last_watch
from watch_history 
order by user_id,watch_date


-- Q23. Percentile distribution of user monthly spend by subscription plan
-- Concepts: PERCENTILE_CONT() WITHIN GROUP, statistical window functions

select subscription_plan,
       count(*) 											       as users,
	   round(avg(monthly_spend))								   as avg_spend,
	   percentile_cont(0.25) within group (order by monthly_spend) as spend_p25,
	   percentile_cont(0.50) within group (order by monthly_spend) as spend_median,
	   percentile_cont(0.75) within group (order by monthly_spend) as spend_p75,
	   max(monthly_spend) as spend_max
from users 
where is_active=True
group by subscription_plan
order by avg_spend desc;



-- Q24. Top 3 most-watched movies per subscription plan
-- Concepts: RANK() OVER(PARTITION BY), filter on rank with subquery

select subscription_plan,
       title,
	   total_watch,
	   rnk
from(
	select u.subscription_plan,
	       m.title,
		   count(wh.session_id) as total_watch,
		   rank() over(partition by u.subscription_plan order by count(wh.session_id) desc) as rnk
	from watch_history as wh 
	join users as u 
		on wh.user_id=u.user_id 
	join movies as m 
	    on wh.movie_id=m.movie_id
	group by 1,2
) 
where rnk<4
order by 1,4





