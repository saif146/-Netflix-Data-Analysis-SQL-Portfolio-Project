-- D. Subqueries

-- Q13. Users whose monthly spend is above the platform average
-- Concepts used : Scalar subquery in WHERE

select full_name,
       user_id,
	   subscription_plan,
	   monthly_spend
from users
where monthly_spend > (select avg(monthly_spend)  from users where is_active=True)
order by monthly_spend desc;

-- Q14. The single most-watched movie per country (using a subquery)
-- Concepts used : Correlated subquery, GROUP BY, MAX

select location_country,
       movie_id,
	   total_watches
from(
select location_country,
       movie_id ,
	   count(*) as total_watches
from watch_history
group by location_country,movie_id
)ranked
where total_watches=(
select max(cnt)
from(
select movie_id,
       count(*) as cnt
	   from watch_history as wh2
	   where wh2.location_country=ranked.location_country
	   group by movie_id
)sub
)
order by location_country


-- Q14(Bonus). The single most-watched movie per country (using a window function)
-- Concepts used : Correlated subquery, GROUP BY,window function
select * from(select 
      location_country,
	  movie_id,
	  count(*) as cnt,
	  rank() over(partition by location_country order by count(*) desc ) as rnk
from watch_history group by 1,2
order by 3 desc) where rnk=1

-- Q15. Movies that have a higher IMDb rating than the average for their genre
-- Concepts: Correlated subquery in WHERE

select m.movie_id,
       m.title,
	   m.genre_primary,
	   m.imdb_rating
from movies as m
where m.imdb_rating > ( 
	select avg(m2.imdb_rating) 
	from movies as m2 
	where m.genre_primary=m2.genre_primary
)
order by m.genre_primary,m.imdb_rating desc;


-- Q15(Bonus). Movies that have a higher IMDb rating than the average for their genre
-- Concepts: subquery and Window Function
select * from (select 
       genre_primary,
	   movie_id,
	   title,
	   imdb_rating,
	   round(avg(imdb_rating) over(partition by genre_primary),1) as avg_imdb
from movies
) where imdb_rating > avg_imdb
order by genre_primary,imdb_rating desc;
	   







