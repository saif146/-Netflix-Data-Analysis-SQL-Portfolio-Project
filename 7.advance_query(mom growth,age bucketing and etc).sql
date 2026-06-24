-- Q25. Month-over-month watch session growth rate
-- Concepts: CTE + LAG(), percentage change calculation

with monthly_session as (
select date_trunc('month',watch_date) as month,
       count(*)                       as sessions
from watch_history
group by 1
)

select month,
       sessions,
	   lag(sessions) over(order by month) 																		   as prev_month_session,
	   round((sessions-lag(sessions) over(order by month))*100.0 / nullif(lag(sessions) over(order by month),0),2) as mom_growth
from monthly_session
order by month;


-- Q26. Age group analysis — which age group watches the most and rates highest
-- Concepts: CASE WHEN bucketing, GROUP BY, multi-metric aggregation

select 
      case 
	    WHEN u.age between 13 and 24 then '13-24 Gen Z'
		WHEN u.age BETWEEN 25 AND 34 THEN '25-34 Millennials'
        WHEN u.age BETWEEN 35 AND 44 THEN '35-44 Gen X'
        WHEN u.age BETWEEN 45 AND 60 THEN '45-60 Boomers'
        ELSE '60+ Seniors'
	 end as age_group,
	 count(distinct u.user_id) as total_users,
	 count(wh.session_id) as total_sessions,
	 round(avg(wh.watch_duration_minutes),2) as avg_watch_minutes,
	 round(avg(r.rating),2) as avg_review_rating
from users as u 
left join watch_history as wh 
	on u.user_id = wh.user_id
left join reviews as r
	on u.user_id = r.user_id
group by 1
order by 2



-- Q27. Find users who searched for something but never watched anything related (search-to-watch gap)
-- Concepts: CTE, LEFT JOIN, anti-join, text-based pattern matching with ILIKE



select * from search_log


with search_attemts as(
select user_id,
       search_query,
	   search_date
from search_log
),
matched_watches as (
select 
      sa.search_id,
	  sa.user_id,
	  sa.search_query
from search_log as sa 
join watch_history as wh 
	on sa.user_id=wh.user_id
join movies as m on wh.movie_id = m.movie_id
where m.title ilike '%' || sa.search_query || '%'
)

select sa.user_id,
       sa.search_query,
	   sa.search_date
from search_attemts as sa 
left join matched_watches  as mw 
	on sa.user_id=mw.user_id 
     and sa.search_query=mw.search_query
where mw.search_id is null
order by sa.search_date desc




-- Q28. Content completion rate — percentage of movies where users watched more than 80% of duration
-- Concepts used : CTE, JOIN, conditional aggregation, percentage calculation


with session_completion as (
select wh.session_id,
       wh.user_id,
	   wh.movie_id,
	   wh.watch_duration_minutes,
	   m.duration_minutes													  as movie_duration,
	   round(wh.watch_duration_minutes *100.0/nullif(m.duration_minutes,0),2) as completion_pct
from watch_history as wh 
join movies as m 
on wh.movie_id = m.movie_id 
where m.duration_minutes is not null
)


select movie_id,
       count(*) as total_watches,
	   sum(case when completion_pct>=80 then 1 else 0 end)         as completed_watch,
	   round(
	          sum(case when completion_pct>=80 then 1 else 0 end) 
			  *100/nullif(count(*),0),
			  2
		)											          	   as completion_rate_pct
from session_completion
group by 1
order by 4 desc;




-- Q29. Recommendation effectiveness — did users who clicked a recommendation actually watch the movie?
-- Concepts used : Multiple CTEs, LEFT JOIN, conditional aggregation, funnel analysis

with clicked_recs as (
select user_id,
       movie_id,
	   recommendation_date,
	   recommendation_type
from recommendation_logs 
where was_clicked=True
),
post_click_watches as (
select 
      cr.user_id,
	  cr.movie_id,
	  cr.recommendation_type,
	  cr.recommendation_date,
	  ws.session_id,
	  ws.watch_date
from clicked_recs as cr left join watch_history as ws 
	on cr.user_id=ws.user_id 
	and cr.movie_id=ws.movie_id 
	and ws.watch_date > cr.recommendation_date
)

select recommendation_type,
       count(*) as total_click,
	   count(session_id) as led_to_watch,
	   round(
	       count(session_id)*100.0/nullif(count(*),0),
		   2
		 ) as watch_pct
from post_click_watches
group by recommendation_type
order by 4 desc;


-- Q30(important). Full user health dashboard — one row per user combining all key metrics
-- Concepts sued : Multiple CTEs, LEFT JOIN, COALESCE, CASE WHEN scoring, final composite metric

with watch_stats as (
	select user_id,
	       count(*) as total_sessions,
		   round(sum(watch_duration_minutes),2) as total_watch_minutes,
		   max(watch_date) as last_watch_date
	from watch_history
	group by user_id
),

review_stats as (
	select
	      user_id,
		  count(*) as total_reviews,
		  round(avg(rating),2) as avg_rating_given
	from reviews
	group by user_id
),

search_stats as (
	select 
	      user_id,
		  count(*) as total_search
	from search_log
	group by user_id
),

rec_stats as (
	select
	      user_id,
		  count(*) as total_recom_recv,
		  sum(case when was_clicked then 1 else 0 end ) as recom_clicked
	from recommendation_logs
	group by user_id
)

select u.user_id,
       u.full_name,
	   u.subscription_plan,
	   u.monthly_spend,
	   u.country,
	   u.age,
	   u.is_active,
	   --activity
	   coalesce(ws.total_sessions,0) as total_watch_sessions,
	   coalesce(ws.total_watch_minutes) as total_watch_minutes,
	   ws.last_watch_date,
	   current_date - ws.last_watch_date as days_since_last_watch,
	   --reviews
	   COALESCE(rs.total_reviews) as total_reviews,
	   COALESCE(rs.avg_rating_given) as avg_rating_given,
	   --Discovery
	   COALESCE(ss.total_search) as total_searches,
	   coalesce(res.total_recom_recv) as total_recs_received,
	   coalesce(res.recom_clicked) as recs_clicked,
	   --churn risk
	   case 
	       when ws.last_watch_date < current_date -interval '30 days ' then 'high risk'
		   when ws.last_watch_date < current_date -interval '14 days ' then 'medium risk'
		   else 'healthy'
	   end as churn_risk
	   

from users as u 
left join watch_stats as ws on u.user_id=ws.user_id
left join review_stats as rs on u.user_id=rs.user_id
left join search_stats as ss on u.user_id=ss.user_id
left join rec_stats as res on u.user_id=res.user_id
order by churn_risk,total_watch_minutes desc;















