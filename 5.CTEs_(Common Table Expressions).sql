-- E. CTEs (Common Table Expressions)

-- Q16. Top 10 most active users by total watch time, with their subscription plan
-- Concepts used: CTE, JOIN, GROUP BY, LIMIT
with user_watch_totals as (
select user_id,
       count(*) as total_session,
	   round(sum(watch_duration_minutes)) as total_minutes
	   from watch_history
	   group by user_id
)

select u.user_id,
       u.full_name,
	   u.subscription_plan,
	   u.country,
	   uwt.total_session,
	   uwt.total_minutes
from user_watch_totals as uwt
join users as u
on uwt.user_id=u.user_id
order by uwt.total_minutes desc
limit 10

-- Q17. Churn risk users — active users who have not watched anything in the last 30 days
-- Concepts used : CTE, LEFT JOIN, date filter, IS NULL

select * from users
select * from watch_history

with recent_watches as (
	select distinct 
	       user_id 
	from watch_history
	where watch_date > current_date -interval '30 days'
)

select u.user_id,
       u.full_name,
	   u.subscription_plan,
	   u.monthly_spend,
	   u.country
from users as u
left join recent_watches as rw 
	on u.user_id=rw.user_id 
where u.is_active=True 
  and rw.user_id is null
order by u.monthly_spend desc;


-- Q18(important). Sentiment breakdown per genre — positive vs negative vs neutral review counts(row to column transfer)
-- Concepts used : CTE, JOIN, conditional aggregation (CASE WHEN), GROUP BY

with genre_sentiment as (
select m.genre_primary,
       r.sentiment,
	   count(*) as review_count 
from reviews as r
join movies as m 
	on r.movie_id = m.movie_id 
group by 1,2
)

select genre_primary,
       sum(case when sentiment='positive' then review_count else 0 end) as positive,
	   sum(case when sentiment='negative' then review_count else 0 end) as negative,
	   sum(case when sentiment='neutral' then review_count else 0 end)  as neutral,
	   sum(review_count)                                                as total_review
from genre_sentiment
group by genre_primary
order by 5 desc

-- Q19(important). Multi-step CTE: user engagement score (watch time + reviews + searches combined)
-- Concepts used : Multiple CTEs chained together

with watch_score as (
	select user_id,
	       round(sum(watch_duration_minutes)/60.0,2) as watch_hours 
	from watch_history 
	group by user_id
),
review_score as (
	select user_id,
	       count(*) as review_count 
	from reviews 
	group by user_id
),
search_score as (
select user_id,
       count(*) as search_count 
from search_log
group by user_id
)

select u.user_id,
       u.full_name,
	   u.subscription_plan,
	   coalesce(ws.watch_hours,0) as watch_hours,
	   coalesce(rs.review_count,0) as reviews,
	   coalesce(ss.search_count,0) as searches,
	   round(
			coalesce(ws.watch_hours,0)*1.0
			+coalesce(rs.review_count,0)*5
			+coalesce(ss.search_count,0)*2,2
	   ) as engagement_score
from users as u 
left join watch_score as ws on u.user_id=ws.user_id
left join review_score as rs on u.user_id=rs.user_id
left join search_score as ss on u.user_id=ss.user_id
order by 7 desc;





select * from watch_history
select * from movies
select * from reviews
select * from search_log












