--C. Joins

-- Q9. Full watch history enriched with user and movie details
-- Concepts used : Multi-table INNER JOIN

select * from watch_history


select w.session_id,
       u.full_name,
	   u.subscription_plan,
	   m.title,
	   m.genre_primary,
	   w.watch_date,
	   w.watch_duration_minutes,
	   w.device_type,
	   w.quality
from watch_history as w 
join users as u 
	on w.user_id = u.user_id 
join movies as m 
	on m.movie_id = w.movie_id
order by 6 desc;

-- Q10. Users who have NEVER written a review (anti-join)
-- Concepts user : LEFT JOIN ... WHERE NULL — anti-join pattern

select u.user_id,
       u.full_name,
	   u.subscription_plan,
	   u.country
from users as u 
left join reviews as r 
	on u.user_id = r.user_id 
where r.review_id is null

-- Q11. Movies that were recommended but never watched
-- Concepts used : LEFT JOIN, anti-join, multi-table
select distinct
       m.movie_id,
	   m.title,
	   m.genre_primary,
	   m.imdb_rating
from recommendation_logs as r 
join movies as m 
	on r.movie_id=m.movie_id 
left join watch_history as w 
   on r.user_id=w.user_id 
 and r.movie_id=w.movie_id
where w.session_id is null;

-- Q12. Recommendation click-through rate per movie
-- Concepts used : JOIN, GROUP BY, conditional aggregation, ROUND

select * from recommendation_logs

select * from movies


select m.movie_id,
       m.title,
	   count(r.recommendation_id) as total_recommandation,
	   sum(case when r.was_clicked then 1 else 0 end) as clicked,
	   round(sum(case when r.was_clicked then 1 else 0 end) * 100.0/nullif(count(r.recommendation_id),0),2) as  click_through_rate_pct
from recommendation_logs as r 
join movies as m 
on r.movie_id = m.movie_id
group by 1,2
order by 5 desc;





























