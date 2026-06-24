# 🎬 Netflix Data Analysis — SQL Portfolio Project

> A complete, end-to-end SQL analytics project built on a simulated Netflix-style streaming platform database.  
> Covers **30 real-world business questions** across 7 skill levels — from basic retrieval to advanced funnel analysis and user health dashboards.

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791?logo=postgresql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-success)
![Queries](https://img.shields.io/badge/Analytical_Queries-30-blue)
![Tables](https://img.shields.io/badge/Tables-6-orange)
---
![Library_project](https://github.com/saif146/-Netflix-Data-Analysis-SQL-Portfolio-Project/blob/main/title_photo.png)
## 📌 Table of Contents

- [Project Overview](#-project-overview)
- [Business Objectives](#-business-objectives)
- [Database Schema](#-database-schema)
- [Entity Relationship Diagram](#-entity-relationship-diagram)
- [Project Structure](#-project-structure)
- [SQL Topics Covered](#-sql-topics-covered)
- [Analysis — All 30 Queries](#-analysis--all-30-queries)
  - [A. Basic Retrieval & Filtering](#a-basic-retrieval--filtering)
  - [B. Aggregation & Grouping](#b-aggregation--grouping)
  - [C. Joins](#c-joins)
  - [D. Subqueries](#d-subqueries)
  - [E. CTEs — Common Table Expressions](#e-ctes--common-table-expressions)
  - [F. Window Functions](#f-window-functions)
  - [G. Advanced Analytics](#g-advanced-analytics)
- [Key Insights](#-key-insights)
- [Tools Used](#-tools-used)
- [How to Run](#-how-to-run)
- [Author](#-author)

---

## 🧭 Project Overview

This project simulates the analytics work done inside a streaming platform like Netflix.  
The database contains **6 interconnected tables** tracking users, content, watch behavior, reviews, search activity, and recommendations.

The goal was to write structured, layered SQL — starting from simple filters and building up to multi-CTE dashboards — demonstrating the full range of skills required for a **Data Analyst or SQL Developer** role.

Every query in this project solves a real business question that a streaming platform's analytics team would actually ask.

---

## 🎯 Business Objectives

| # | Business Question |
|---|-------------------|
| 1 | Who are our highest-spending Premium users? |
| 2 | Which new, highly-rated content has recently joined the platform? |
| 3 | Where are users downloading and binge-watching content? |
| 4 | Which verified reviews carry negative sentiment? |
| 5 | Which devices drive the most watch time? |
| 6 | What genres have the highest-rated content? |
| 7 | How is monthly revenue trending by subscription plan? |
| 8 | Which movies are most critically rated by users? |
| 9 | What does a full enriched watch history look like? |
| 10 | Which users have never left a review? |
| 11 | Which recommended movies were never actually watched? |
| 12 | Which movies have the best recommendation click-through rate? |
| 13 | Who spends more than the platform average? |
| 14 | What is the #1 most-watched movie in each country? |
| 15 | Which movies outperform their genre's average IMDb rating? |
| 16 | Who are the top 10 most active users by total watch time? |
| 17 | Which active users are at churn risk (no watch in 30 days)? |
| 18 | What is the sentiment breakdown per genre (pivot)? |
| 19 | What is each user's overall engagement score? |
| 20 | How do movies rank within their genre by watch time? |
| 21 | What does cumulative platform revenue look like over time? |
| 22 | What were each user's previous 2 watched movies? |
| 23 | What is the spend distribution (percentiles) per subscription plan? |
| 24 | What are the top 3 most-watched movies per subscription tier? |
| 25 | What is the month-over-month watch session growth rate? |
| 26 | Which age group watches the most and rates content highest? |
| 27 | Who searched for content but never watched anything related? |
| 28 | Which movies have the highest content completion rate (≥80%)? |
| 29 | How effective are recommendations at converting clicks to watches? |
| 30 | What does each user's full health dashboard look like? |

---

## 🗄️ Database Schema

The database consists of **6 tables** with proper foreign key relationships.

### `users`
Stores subscriber profile and plan information.

| Column | Type | Description |
|--------|------|-------------|
| `user_id` | VARCHAR(20) PK | Unique user identifier |
| `full_name` | VARCHAR(100) | User's full name |
| `gender` | VARCHAR(20) | Gender |
| `country` | VARCHAR(100) | Country of residence |
| `city` | VARCHAR(100) | City of residence |
| `subscription_plan` | VARCHAR(50) | Plan type (Basic / Standard / Premium) |
| `subscription_start_date` | DATE | When the user subscribed |
| `is_active` | BOOLEAN | Whether the account is currently active |
| `monthly_spend` | NUMERIC(10,2) | Monthly subscription fee paid |
| `primary_device` | VARCHAR(50) | Main device used to watch |
| `age` | INT | User age |

### `movies`
Stores all content available on the platform.

| Column | Type | Description |
|--------|------|-------------|
| `movie_id` | VARCHAR(20) PK | Unique content identifier |
| `title` | VARCHAR(255) | Content title |
| `content_type` | VARCHAR(30) | Movie or TV Series |
| `genre_primary` | VARCHAR(100) | Primary genre |
| `release_year` | INT | Year the content was released |
| `duration_minutes` | INT | Total runtime in minutes |
| `rating` | VARCHAR(20) | Age rating (PG, R, etc.) |
| `language` | VARCHAR(50) | Primary language |
| `country_of_origin` | VARCHAR(100) | Country where content was produced |
| `imdb_rating` | NUMERIC(3,1) | IMDb score out of 10 |
| `added_to_platform` | DATE | When content was added to Netflix |

### `watch_history`
Records every individual watch session.

| Column | Type | Description |
|--------|------|-------------|
| `session_id` | VARCHAR(30) PK | Unique session identifier |
| `user_id` | VARCHAR(20) FK | References `users.user_id` |
| `movie_id` | VARCHAR(20) FK | References `movies.movie_id` |
| `watch_date` | DATE | Date of the watch session |
| `device_type` | VARCHAR(50) | Device used in this session |
| `watch_duration_minutes` | NUMERIC(10,2) | How long the user watched |
| `action` | VARCHAR(30) | Play / Pause / Stop |
| `quality` | VARCHAR(20) | Stream quality (HD, 4K, SD) |
| `location_country` | VARCHAR(100) | Country where watching occurred |
| `is_download` | BOOLEAN | Whether content was downloaded |

### `reviews`
Stores user ratings and sentiment for watched content.

| Column | Type | Description |
|--------|------|-------------|
| `review_id` | VARCHAR(30) PK | Unique review identifier |
| `user_id` | VARCHAR(20) FK | References `users.user_id` |
| `movie_id` | VARCHAR(20) FK | References `movies.movie_id` |
| `rating` | NUMERIC(2,1) | User's rating (0–10) |
| `review_date` | DATE | When the review was submitted |
| `device_type` | VARCHAR(50) | Device used when reviewing |
| `is_verified_watch` | BOOLEAN | Whether the user actually watched before reviewing |
| `sentiment` | VARCHAR(20) | Positive / Neutral / Negative |

### `search_log`
Logs every search query performed on the platform.

| Column | Type | Description |
|--------|------|-------------|
| `search_id` | VARCHAR(30) PK | Unique search identifier |
| `user_id` | VARCHAR(20) FK | References `users.user_id` |
| `search_query` | VARCHAR(355) | The text the user searched for |
| `search_date` | DATE | Date of the search |
| `used_filters` | VARCHAR(255) | Any filters applied (genre, language, etc.) |
| `location_country` | VARCHAR(100) | Country where search happened |

### `recommendation_logs`
Tracks every recommendation served and whether it was clicked.

| Column | Type | Description |
|--------|------|-------------|
| `recommendation_id` | VARCHAR(30) PK | Unique recommendation identifier |
| `user_id` | VARCHAR(20) FK | References `users.user_id` |
| `movie_id` | VARCHAR(20) FK | References `movies.movie_id` |
| `recommendation_date` | DATE | When the recommendation was served |
| `recommendation_type` | VARCHAR(50) | Type (Trending / Because You Watched / etc.) |
| `was_clicked` | BOOLEAN | Whether the user clicked on it |
| `time_of_day` | VARCHAR(20) | Morning / Afternoon / Evening / Night |

---

## 🔗 Entity Relationship Diagram

```
users (1) ──────────────────────────────────────────────────────┐
  │                                                              │
  ├──< watch_history >──── movies (1)                           │
  │                                                              │
  ├──< reviews >────────── movies (1)                           │
  │                                                              │
  ├──< search_log                                               │
  │                                                              │
  └──< recommendation_logs >── movies (1) ─────────────────────┘
```
![ERD](https://github.com/saif146/-Netflix-Data-Analysis-SQL-Portfolio-Project/blob/main/erd.png)

- `users` is the central table — every other table links back to it via `user_id`
- `movies` is referenced by `watch_history`, `reviews`, and `recommendation_logs`
- `search_log` only links to `users` (no direct movie FK — search is free text)

---

## 📁 Project Structure

```
netflix-sql-analysis/
│
├── table_create.sql                               # DDL: all 6 table definitions with FK constraints
│
├── 1_Basic_retrieval.sql                          # Q1–Q4   : WHERE, filters, boolean, date arithmetic
├── 2_Aggregation_grouping.sql                     # Q5–Q8   : GROUP BY, COUNT, SUM, AVG, HAVING
├── 3_joins_problem.sql                            # Q9–Q12  : INNER JOIN, LEFT JOIN, anti-join, CTR
├── 4_Subqueries_and_Bonus_window.sql              # Q13–Q15 : Scalar, correlated subqueries + bonus window
├── 5_CTEs_Common_Table_Expressions.sql            # Q16–Q19 : Single CTE, multi-step CTE, COALESCE
├── 6_window_function.sql                          # Q20–Q24 : RANK, SUM OVER, LAG, PERCENTILE_CONT
├── 7_advance_query.sql                            # Q25–Q30 : MoM growth, age buckets, funnel, dashboard
│
└── README.md                                      # This file
```

---

## 📚 SQL Topics Covered

| Topic | Queries |
|-------|---------|
| `WHERE`, `AND`, `ORDER BY` | Q1, Q2, Q3, Q4 |
| Date arithmetic (`INTERVAL`, `CURRENT_DATE`) | Q2, Q3, Q17, Q25 |
| `GROUP BY`, `COUNT`, `SUM`, `AVG`, `ROUND` | Q5, Q6, Q7, Q8 |
| `HAVING` | Q6, Q8 |
| `DATE_TRUNC`, `TO_CHAR` | Q7, Q21, Q25 |
| `INNER JOIN` (multi-table) | Q3, Q4, Q9, Q12 |
| `LEFT JOIN` + anti-join pattern | Q10, Q11, Q17, Q27 |
| Conditional aggregation (`CASE WHEN`) | Q12, Q18, Q28, Q29, Q30 |
| Scalar subquery | Q13 |
| Correlated subquery | Q14, Q15 |
| Derived table (subquery in `FROM`) | Q14, Q24 |
| `NULLIF` (safe division) | Q12, Q25, Q28, Q29 |
| `COALESCE` (null handling) | Q19, Q30 |
| Single CTE (`WITH`) | Q16, Q17, Q21, Q25, Q28 |
| Multi-step chained CTEs | Q18, Q19, Q29, Q30 |
| `RANK() OVER(PARTITION BY)` | Q14-bonus, Q20, Q24 |
| `SUM() OVER()` — running total | Q21 |
| `LAG()` window function | Q22, Q25 |
| `PERCENTILE_CONT() WITHIN GROUP` | Q23 |
| `AVG() OVER(PARTITION BY)` | Q15-bonus |
| `ILIKE` pattern matching | Q27 |
| `CASE WHEN` bucketing | Q26, Q30 |
| Funnel analysis | Q29 |
| Composite dashboard (all concepts) | Q30 |

---

## 📊 Analysis — All 30 Queries

---

## A. Basic Retrieval & Filtering

---

### Q1. List all active users on the Premium plan, sorted by monthly spend descending

**Business question:** Who are our highest-value Premium subscribers right now?

**Concepts:** `WHERE`, `AND`, `ORDER BY`

```sql
SELECT user_id,
       full_name,
       subscription_plan,
       monthly_spend
FROM users
WHERE is_active = TRUE
  AND subscription_plan = 'Premium'
ORDER BY monthly_spend DESC;
```

---

### Q2. Find all movies added to the platform in the last 12 months with an IMDb rating above 8.0

**Business question:** What high-quality content has recently arrived on the platform?

**Concepts:** `WHERE`, `INTERVAL`, `AND`, date arithmetic

```sql
SELECT movie_id,
       title,
       genre_primary,
       imdb_rating,
       added_to_platform
FROM movies
WHERE added_to_platform > CURRENT_DATE - INTERVAL '12 months'
  AND imdb_rating >= 8
ORDER BY imdb_rating DESC;
```

---

### Q3. Find all watch sessions where the user downloaded content and watched for more than 90 minutes

**Business question:** Which long-form downloaded sessions are happening — and on which devices?

**Concepts:** `JOIN`, `WHERE`, `BOOLEAN` filter, numeric comparison

```sql
SELECT w.session_id,
       w.user_id,
       w.movie_id,
       m.title,
       w.watch_duration_minutes,
       w.device_type
FROM watch_history AS w
JOIN movies AS m ON w.movie_id = m.movie_id
WHERE w.is_download = TRUE
  AND w.watch_duration_minutes > 90
ORDER BY w.watch_duration_minutes DESC;
```

---

### Q4. Retrieve all reviews that are verified watches with a negative sentiment

**Business question:** Which verified users had a bad experience — and what did they watch?

**Concepts:** `JOIN`, `WHERE`, `AND`, `BOOLEAN` filter, string match

```sql
SELECT r.review_id,
       r.user_id,
       r.movie_id,
       m.title,
       r.rating,
       r.review_date,
       r.sentiment
FROM reviews AS r
JOIN movies AS m ON m.movie_id = r.movie_id
WHERE r.is_verified_watch = TRUE
  AND r.sentiment = 'negative'
ORDER BY r.review_date DESC;
```

---

## B. Aggregation & Grouping

---

### Q5. Total watch sessions, total watch time, and average session length per device type

**Business question:** Which devices are users watching the most on?

**Concepts:** `GROUP BY`, `COUNT`, `SUM`, `AVG`, `ROUND`

```sql
SELECT device_type,
       COUNT(*)                             AS total_session,
       ROUND(SUM(watch_duration_minutes),2) AS total_watch_minutes,
       ROUND(AVG(watch_duration_minutes),2) AS avg_watch_time
FROM watch_history
GROUP BY 1
ORDER BY 3 DESC;
```

---

### Q6. Number of movies per genre with average IMDb rating — only genres with more than 10 titles

**Business question:** Which genres have enough content depth and the best average quality?

**Concepts:** `GROUP BY`, `COUNT`, `AVG`, `HAVING`

```sql
SELECT genre_primary,
       COUNT(*)                   AS movies_per_genre,
       ROUND(AVG(imdb_rating),2)  AS average_imdb_rating
FROM movies
GROUP BY genre_primary
HAVING COUNT(*) > 10
ORDER BY 3 DESC;
```

---

### Q7. Monthly revenue trend — total monthly spend from active users by subscription start month

**Business question:** How is new subscriber revenue growing month over month, broken down by plan?

**Concepts:** `DATE_TRUNC`, `TO_CHAR`, `GROUP BY`, `SUM`, time-series aggregation

```sql
-- Option 1: DATE_TRUNC — returns a proper date, best for further date calculations
SELECT DATE_TRUNC('month', subscription_start_date) AS subscription_month,
       subscription_plan,
       COUNT(*)                                      AS new_users,
       ROUND(SUM(monthly_spend),2)                   AS total_monthly_revenue
FROM users
WHERE is_active = TRUE
GROUP BY 1, 2
ORDER BY 1, 2;

-- Option 2: TO_CHAR — returns 'YYYY-MM' string, best for clean display
SELECT TO_CHAR(subscription_start_date, 'YYYY-MM') AS subscription_month,
       subscription_plan,
       COUNT(*)                                     AS new_users,
       ROUND(SUM(monthly_spend),2)                  AS total_monthly_revenue
FROM users
WHERE is_active = TRUE
GROUP BY 1, 2
ORDER BY 1, 2;
```

> 💡 Both queries return the same result. Use `DATE_TRUNC` when the result feeds into further date math; use `TO_CHAR` when it's going into a report or chart label.

---

### Q8. Average review rating per movie — only show movies with at least 5 reviews

**Business question:** Which movies are genuinely well-rated with enough review volume to be meaningful?

**Concepts:** `GROUP BY`, `AVG`, `HAVING`, `COUNT`, `JOIN`

```sql
SELECT r.movie_id,
       m.title,
       COUNT(r.review_id)     AS total_reviews,
       ROUND(AVG(r.rating),2) AS avg_rating
FROM reviews AS r
JOIN movies AS m ON r.movie_id = m.movie_id
GROUP BY 1, 2
HAVING COUNT(r.review_id) >= 5
ORDER BY 4 DESC;
```

---

## C. Joins

---

### Q9. Full watch history enriched with user and movie details

**Business question:** Build a single enriched view of every watch session with user and content context.

**Concepts:** Multi-table `INNER JOIN`

```sql
SELECT w.session_id,
       u.full_name,
       u.subscription_plan,
       m.title,
       m.genre_primary,
       w.watch_date,
       w.watch_duration_minutes,
       w.device_type,
       w.quality
FROM watch_history AS w
JOIN users  AS u ON w.user_id  = u.user_id
JOIN movies AS m ON m.movie_id = w.movie_id
ORDER BY 6 DESC;
```

---

### Q10. Users who have NEVER written a review (anti-join)

**Business question:** Which users are watching content but never engaging with reviews — potential re-engagement targets?

**Concepts:** `LEFT JOIN ... WHERE NULL` — anti-join pattern

```sql
SELECT u.user_id,
       u.full_name,
       u.subscription_plan,
       u.country
FROM users AS u
LEFT JOIN reviews AS r ON u.user_id = r.user_id
WHERE r.review_id IS NULL;
```

> 💡 **Interview note:** The `LEFT JOIN ... WHERE x IS NULL` pattern is the standard anti-join. It finds every row in the left table that has no matching row in the right table. Always check the primary key column (not a nullable column) in the `WHERE` clause.

---

### Q11. Movies that were recommended but never watched

**Business question:** Which movies are being recommended but not converting to watches?

**Concepts:** `LEFT JOIN`, anti-join, multi-table join

```sql
SELECT DISTINCT
       m.movie_id,
       m.title,
       m.genre_primary,
       m.imdb_rating
FROM recommendation_logs AS r
JOIN movies AS m ON r.movie_id = m.movie_id
LEFT JOIN watch_history AS w
       ON r.user_id  = w.user_id
      AND r.movie_id = w.movie_id
WHERE w.session_id IS NULL;
```

---

### Q12. Recommendation click-through rate per movie

**Business question:** Which movies get clicked on most when recommended — and which get ignored?

**Concepts:** `JOIN`, `GROUP BY`, conditional aggregation (`CASE WHEN`), `NULLIF` for safe division, `ROUND`

```sql
SELECT m.movie_id,
       m.title,
       COUNT(r.recommendation_id)                                                  AS total_recommendation,
       SUM(CASE WHEN r.was_clicked THEN 1 ELSE 0 END)                             AS clicked,
       ROUND(
           SUM(CASE WHEN r.was_clicked THEN 1 ELSE 0 END) * 100.0
           / NULLIF(COUNT(r.recommendation_id), 0),
           2
       )                                                                            AS click_through_rate_pct
FROM recommendation_logs AS r
JOIN movies AS m ON r.movie_id = m.movie_id
GROUP BY 1, 2
ORDER BY 5 DESC;
```

> 💡 `NULLIF(x, 0)` prevents division-by-zero errors. It returns `NULL` instead of throwing an error when the denominator is 0 — always use this in percentage calculations.

---

## D. Subqueries

---

### Q13. Users whose monthly spend is above the platform average

**Business question:** Who are our above-average spenders — the most commercially valuable user segment?

**Concepts:** Scalar subquery in `WHERE`

```sql
SELECT full_name,
       user_id,
       subscription_plan,
       monthly_spend
FROM users
WHERE monthly_spend > (
    SELECT AVG(monthly_spend) FROM users WHERE is_active = TRUE
)
ORDER BY monthly_spend DESC;
```

---

### Q14. The single most-watched movie per country

**Business question:** What content is most popular in each country — useful for regional content strategy?

**Concepts:** Correlated subquery, derived table, `GROUP BY`, `MAX` + bonus window function solution

```sql
-- Method 1: Correlated subquery
SELECT location_country,
       movie_id,
       total_watches
FROM (
    SELECT location_country,
           movie_id,
           COUNT(*) AS total_watches
    FROM watch_history
    GROUP BY location_country, movie_id
) ranked
WHERE total_watches = (
    SELECT MAX(cnt)
    FROM (
        SELECT movie_id,
               COUNT(*) AS cnt
        FROM watch_history AS wh2
        WHERE wh2.location_country = ranked.location_country
        GROUP BY movie_id
    ) sub
)
ORDER BY location_country;

-- Method 2 (Bonus): Cleaner solution using Window Function
SELECT *
FROM (
    SELECT location_country,
           movie_id,
           COUNT(*) AS cnt,
           RANK() OVER (
               PARTITION BY location_country
               ORDER BY COUNT(*) DESC
           ) AS rnk
    FROM watch_history
    GROUP BY 1, 2
    ORDER BY 3 DESC
)
WHERE rnk = 1;
```

> 💡 Both return the same result. The window function approach (Method 2) is cleaner and faster — it's the preferred solution in modern SQL interviews.

---

### Q15. Movies that have a higher IMDb rating than the average for their genre

**Business question:** Which movies are the stand-out performers within their own genre?

**Concepts:** Correlated subquery in `WHERE` + bonus window function solution

```sql
-- Method 1: Correlated subquery
SELECT m.movie_id,
       m.title,
       m.genre_primary,
       m.imdb_rating
FROM movies AS m
WHERE m.imdb_rating > (
    SELECT AVG(m2.imdb_rating)
    FROM movies AS m2
    WHERE m.genre_primary = m2.genre_primary
)
ORDER BY m.genre_primary, m.imdb_rating DESC;

-- Method 2 (Bonus): Cleaner solution using Window Function
SELECT *
FROM (
    SELECT genre_primary,
           movie_id,
           title,
           imdb_rating,
           ROUND(AVG(imdb_rating) OVER (PARTITION BY genre_primary), 1) AS avg_imdb
    FROM movies
)
WHERE imdb_rating > avg_imdb
ORDER BY genre_primary, imdb_rating DESC;
```

> 💡 Q14 and Q15 both teach the same lesson: correlated subqueries run once per row, window functions compute in a single pass. For large tables, the window function version is significantly faster.

---

## E. CTEs — Common Table Expressions

---

### Q16. Top 10 most active users by total watch time, with their subscription plan

**Business question:** Who are our power users — the engaged core we need to retain at all costs?

**Concepts:** CTE, `JOIN`, `GROUP BY`, `LIMIT`

```sql
WITH user_watch_totals AS (
    SELECT user_id,
           COUNT(*)                           AS total_session,
           ROUND(SUM(watch_duration_minutes)) AS total_minutes
    FROM watch_history
    GROUP BY user_id
)

SELECT u.user_id,
       u.full_name,
       u.subscription_plan,
       u.country,
       uwt.total_session,
       uwt.total_minutes
FROM user_watch_totals AS uwt
JOIN users AS u ON uwt.user_id = u.user_id
ORDER BY uwt.total_minutes DESC
LIMIT 10;
```

---

### Q17. Churn risk users — active users who have not watched anything in the last 30 days

**Business question:** Which paying subscribers haven't opened the app in a month — prime re-engagement candidates?

**Concepts:** CTE, `LEFT JOIN`, date filter, `IS NULL`

```sql
WITH recent_watches AS (
    SELECT DISTINCT user_id
    FROM watch_history
    WHERE watch_date > CURRENT_DATE - INTERVAL '30 days'
)

SELECT u.user_id,
       u.full_name,
       u.subscription_plan,
       u.monthly_spend,
       u.country
FROM users AS u
LEFT JOIN recent_watches AS rw ON u.user_id = rw.user_id
WHERE u.is_active = TRUE
  AND rw.user_id IS NULL
ORDER BY u.monthly_spend DESC;
```

---

### Q18. ⭐ Sentiment breakdown per genre — pivot from rows to columns

**Business question:** Which genres generate the most positive vs negative audience reactions?

**Concepts:** CTE, `JOIN`, conditional aggregation (`CASE WHEN`), `GROUP BY`, **row-to-column pivot**

```sql
WITH genre_sentiment AS (
    SELECT m.genre_primary,
           r.sentiment,
           COUNT(*) AS review_count
    FROM reviews AS r
    JOIN movies AS m ON r.movie_id = m.movie_id
    GROUP BY 1, 2
)

SELECT genre_primary,
       SUM(CASE WHEN sentiment = 'positive' THEN review_count ELSE 0 END) AS positive,
       SUM(CASE WHEN sentiment = 'negative' THEN review_count ELSE 0 END) AS negative,
       SUM(CASE WHEN sentiment = 'neutral'  THEN review_count ELSE 0 END) AS neutral,
       SUM(review_count)                                                    AS total_review
FROM genre_sentiment
GROUP BY genre_primary
ORDER BY 5 DESC;
```

> 💡 This is a classic **pivot / transpose** pattern — converting row values into columns. It comes up constantly in real analytics work and is a guaranteed interview topic.

---

### Q19. ⭐ Multi-step CTE: User engagement score (watch time + reviews + searches combined)

**Business question:** Which users are truly engaged across all platform dimensions?

**Concepts:** Multiple CTEs chained together, `COALESCE`, composite metric calculation

```sql
WITH watch_score AS (
    SELECT user_id,
           ROUND(SUM(watch_duration_minutes) / 60.0, 2) AS watch_hours
    FROM watch_history
    GROUP BY user_id
),
review_score AS (
    SELECT user_id,
           COUNT(*) AS review_count
    FROM reviews
    GROUP BY user_id
),
search_score AS (
    SELECT user_id,
           COUNT(*) AS search_count
    FROM search_log
    GROUP BY user_id
)

SELECT u.user_id,
       u.full_name,
       u.subscription_plan,
       COALESCE(ws.watch_hours,  0) AS watch_hours,
       COALESCE(rs.review_count, 0) AS reviews,
       COALESCE(ss.search_count, 0) AS searches,
       ROUND(
           COALESCE(ws.watch_hours,  0) * 1.0
         + COALESCE(rs.review_count, 0) * 5.0
         + COALESCE(ss.search_count, 0) * 2.0,
           2
       ) AS engagement_score
FROM users AS u
LEFT JOIN watch_score  AS ws ON u.user_id = ws.user_id
LEFT JOIN review_score AS rs ON u.user_id = rs.user_id
LEFT JOIN search_score AS ss ON u.user_id = ss.user_id
ORDER BY 7 DESC;
```

> 💡 **Scoring logic:** Watch hours × 1 + Reviews × 5 + Searches × 2. Reviews are weighted highest because they indicate the deepest content engagement.

---

## F. Window Functions

---

### Q20. Rank movies by total watch time within each genre

**Business question:** Within each genre, which titles are winning the audience?

**Concepts:** `RANK() OVER(PARTITION BY ... ORDER BY ...)`

```sql
SELECT m.genre_primary,
       m.title,
       COUNT(*)                                 AS total_session,
       ROUND(SUM(wh.watch_duration_minutes),2)  AS total_watch_minutes,
       RANK() OVER (
           PARTITION BY m.genre_primary
           ORDER BY SUM(wh.watch_duration_minutes) DESC
       ) AS genre_rnk
FROM watch_history AS wh
JOIN movies AS m ON wh.movie_id = m.movie_id
GROUP BY 1, 2
ORDER BY 1, 5;
```

---

### Q21. Running total of monthly revenue over time (cumulative sum)

**Business question:** How has total platform revenue accumulated since launch?

**Concepts:** `SUM() OVER(ORDER BY ...)` — running total window function, nested aggregate

```sql
SELECT DATE_TRUNC('month', subscription_start_date) AS month,
       SUM(monthly_spend)                            AS monthly_revenue,
       SUM(SUM(monthly_spend)) OVER (
           ORDER BY DATE_TRUNC('month', subscription_start_date)
       )                                             AS cumulative_revenue
FROM users
WHERE is_active = TRUE
GROUP BY 1
ORDER BY 1;
```

> 💡 `SUM(SUM(...)) OVER(...)` — the double SUM is intentional. The inner `SUM` aggregates per month via `GROUP BY`; the outer `SUM() OVER()` runs a cumulative total across all months. This is one of the most asked window function patterns in SQL interviews.

---

### Q22. For each user, show their previous 2 watched movies and days since last watch

**Business question:** What was each user watching before their current session — useful for sequence and recommendation analysis?

**Concepts:** `LAG()` window function, `PARTITION BY`, date difference

```sql
SELECT user_id,
       movie_id,
       watch_date,
       LAG(movie_id,   1) OVER (PARTITION BY user_id ORDER BY watch_date) AS prev_movie_1,
       LAG(movie_id,   2) OVER (PARTITION BY user_id ORDER BY watch_date) AS prev_movie_2,
       LAG(watch_date, 1) OVER (PARTITION BY user_id ORDER BY watch_date) AS prev_watch_date,
       watch_date - LAG(watch_date, 1) OVER (
           PARTITION BY user_id ORDER BY watch_date
       )                                                                    AS days_since_last_watch
FROM watch_history
ORDER BY user_id, watch_date;
```

---

### Q23. Percentile distribution of user monthly spend by subscription plan

**Business question:** What does the spending distribution look like within each plan — where are the outliers?

**Concepts:** `PERCENTILE_CONT() WITHIN GROUP`, `GROUP BY`, statistical aggregation

```sql
SELECT subscription_plan,
       COUNT(*)                                                         AS users,
       ROUND(AVG(monthly_spend))                                        AS avg_spend,
       PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY monthly_spend)      AS spend_p25,
       PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY monthly_spend)      AS spend_median,
       PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY monthly_spend)      AS spend_p75,
       MAX(monthly_spend)                                                AS spend_max
FROM users
WHERE is_active = TRUE
GROUP BY subscription_plan
ORDER BY avg_spend DESC;
```

> 💡 An average alone can be misleading. `PERCENTILE_CONT` reveals whether spend is evenly distributed or skewed by outliers — critical for pricing strategy decisions.

---

### Q24. Top 3 most-watched movies per subscription plan

**Business question:** Does content preference vary by subscription tier?

**Concepts:** `RANK() OVER(PARTITION BY)`, derived table subquery, filter on rank

```sql
SELECT subscription_plan,
       title,
       total_watch,
       rnk
FROM (
    SELECT u.subscription_plan,
           m.title,
           COUNT(wh.session_id) AS total_watch,
           RANK() OVER (
               PARTITION BY u.subscription_plan
               ORDER BY COUNT(wh.session_id) DESC
           ) AS rnk
    FROM watch_history AS wh
    JOIN users  AS u ON wh.user_id  = u.user_id
    JOIN movies AS m ON wh.movie_id = m.movie_id
    GROUP BY 1, 2
)
WHERE rnk < 4
ORDER BY 1, 4;
```

---

## G. Advanced Analytics

---

### Q25. Month-over-month watch session growth rate

**Business question:** Is platform engagement growing, declining, or flat? By how much each month?

**Concepts:** CTE + `LAG()`, percentage change, `NULLIF` for safe division

```sql
WITH monthly_session AS (
    SELECT DATE_TRUNC('month', watch_date) AS month,
           COUNT(*)                        AS sessions
    FROM watch_history
    GROUP BY 1
)

SELECT month,
       sessions,
       LAG(sessions) OVER (ORDER BY month)                              AS prev_month_session,
       ROUND(
           (sessions - LAG(sessions) OVER (ORDER BY month)) * 100.0
           / NULLIF(LAG(sessions) OVER (ORDER BY month), 0),
           2
       )                                                                 AS mom_growth
FROM monthly_session
ORDER BY month;
```

---

### Q26. Age group analysis — which age group watches the most and rates content highest?

**Business question:** Who is our core demographic? Which age segments are most engaged and most critical?

**Concepts:** `CASE WHEN` bucketing, `GROUP BY`, multi-metric aggregation, `LEFT JOIN`

```sql
SELECT
    CASE
        WHEN u.age BETWEEN 13 AND 24 THEN '13-24 Gen Z'
        WHEN u.age BETWEEN 25 AND 34 THEN '25-34 Millennials'
        WHEN u.age BETWEEN 35 AND 44 THEN '35-44 Gen X'
        WHEN u.age BETWEEN 45 AND 60 THEN '45-60 Boomers'
        ELSE '60+ Seniors'
    END                                          AS age_group,
    COUNT(DISTINCT u.user_id)                    AS total_users,
    COUNT(wh.session_id)                         AS total_sessions,
    ROUND(AVG(wh.watch_duration_minutes), 2)     AS avg_watch_minutes,
    ROUND(AVG(r.rating), 2)                      AS avg_review_rating
FROM users AS u
LEFT JOIN watch_history AS wh ON u.user_id = wh.user_id
LEFT JOIN reviews       AS r  ON u.user_id = r.user_id
GROUP BY 1
ORDER BY 2;
```

---

### Q27. Find users who searched for something but never watched anything related

**Business question:** Where is the search experience failing to convert into watches — content gaps or poor search results?

**Concepts:** CTE, `LEFT JOIN`, anti-join, `ILIKE` text pattern matching

```sql
WITH search_attempts AS (
    SELECT user_id,
           search_query,
           search_date
    FROM search_log
),
matched_watches AS (
    SELECT sa.search_id,
           sa.user_id,
           sa.search_query
    FROM search_log AS sa
    JOIN watch_history AS wh ON sa.user_id  = wh.user_id
    JOIN movies        AS m  ON wh.movie_id = m.movie_id
    WHERE m.title ILIKE '%' || sa.search_query || '%'
)

SELECT sa.user_id,
       sa.search_query,
       sa.search_date
FROM search_attempts AS sa
LEFT JOIN matched_watches AS mw
       ON sa.user_id      = mw.user_id
      AND sa.search_query = mw.search_query
WHERE mw.search_id IS NULL
ORDER BY sa.search_date DESC;
```

---

### Q28. Content completion rate — % of views where users watched ≥80% of the movie

**Business question:** Which movies hold attention all the way through — and which ones cause drop-offs?

**Concepts:** CTE, `JOIN`, conditional aggregation, percentage calculation, `NULLIF`

```sql
WITH session_completion AS (
    SELECT wh.session_id,
           wh.user_id,
           wh.movie_id,
           wh.watch_duration_minutes,
           m.duration_minutes                                                           AS movie_duration,
           ROUND(wh.watch_duration_minutes * 100.0 / NULLIF(m.duration_minutes, 0), 2) AS completion_pct
    FROM watch_history AS wh
    JOIN movies AS m ON wh.movie_id = m.movie_id
    WHERE m.duration_minutes IS NOT NULL
)

SELECT movie_id,
       COUNT(*)                                                               AS total_watches,
       SUM(CASE WHEN completion_pct >= 80 THEN 1 ELSE 0 END)                 AS completed_watch,
       ROUND(
           SUM(CASE WHEN completion_pct >= 80 THEN 1 ELSE 0 END) * 100
           / NULLIF(COUNT(*), 0),
           2
       )                                                                       AS completion_rate_pct
FROM session_completion
GROUP BY 1
ORDER BY 4 DESC;
```

---

### Q29. Recommendation effectiveness — click → watch conversion funnel

**Business question:** Of the users who clicked a recommendation, how many actually went on to watch the movie? Which recommendation types convert best?

**Concepts:** Multiple CTEs, `LEFT JOIN`, conditional aggregation, funnel analysis, conversion rate

```sql
WITH clicked_recs AS (
    SELECT user_id,
           movie_id,
           recommendation_date,
           recommendation_type
    FROM recommendation_logs
    WHERE was_clicked = TRUE
),
post_click_watches AS (
    SELECT cr.user_id,
           cr.movie_id,
           cr.recommendation_type,
           cr.recommendation_date,
           ws.session_id,
           ws.watch_date
    FROM clicked_recs AS cr
    LEFT JOIN watch_history AS ws
           ON cr.user_id  = ws.user_id
          AND cr.movie_id = ws.movie_id
          AND ws.watch_date > cr.recommendation_date
)

SELECT recommendation_type,
       COUNT(*)                                           AS total_clicks,
       COUNT(session_id)                                  AS led_to_watch,
       ROUND(
           COUNT(session_id) * 100.0 / NULLIF(COUNT(*), 0),
           2
       )                                                  AS watch_conversion_pct
FROM post_click_watches
GROUP BY recommendation_type
ORDER BY 4 DESC;
```

---

### Q30. ⭐ Full user health dashboard — one row per user, all key metrics combined

**Business question:** Give me a single, complete view of every user's activity, engagement, and churn risk level.

**Concepts:** 4 chained CTEs, multiple `LEFT JOIN`, `COALESCE`, `CASE WHEN` churn scoring, composite dashboard

```sql
WITH watch_stats AS (
    SELECT user_id,
           COUNT(*)                              AS total_sessions,
           ROUND(SUM(watch_duration_minutes),2)  AS total_watch_minutes,
           MAX(watch_date)                        AS last_watch_date
    FROM watch_history
    GROUP BY user_id
),
review_stats AS (
    SELECT user_id,
           COUNT(*)              AS total_reviews,
           ROUND(AVG(rating),2)  AS avg_rating_given
    FROM reviews
    GROUP BY user_id
),
search_stats AS (
    SELECT user_id,
           COUNT(*) AS total_search
    FROM search_log
    GROUP BY user_id
),
rec_stats AS (
    SELECT user_id,
           COUNT(*)                                            AS total_recom_recv,
           SUM(CASE WHEN was_clicked THEN 1 ELSE 0 END)       AS recom_clicked
    FROM recommendation_logs
    GROUP BY user_id
)

SELECT
    u.user_id,
    u.full_name,
    u.subscription_plan,
    u.monthly_spend,
    u.country,
    u.age,
    u.is_active,

    -- Activity
    COALESCE(ws.total_sessions,      0) AS total_watch_sessions,
    COALESCE(ws.total_watch_minutes, 0) AS total_watch_minutes,
    ws.last_watch_date,
    CURRENT_DATE - ws.last_watch_date   AS days_since_last_watch,

    -- Reviews
    COALESCE(rs.total_reviews,       0) AS total_reviews,
    COALESCE(rs.avg_rating_given,    0) AS avg_rating_given,

    -- Discovery
    COALESCE(ss.total_search,        0) AS total_searches,
    COALESCE(res.total_recom_recv,   0) AS total_recs_received,
    COALESCE(res.recom_clicked,      0) AS recs_clicked,

    -- Churn risk flag
    CASE
        WHEN ws.last_watch_date < CURRENT_DATE - INTERVAL '30 days' THEN 'High Risk'
        WHEN ws.last_watch_date < CURRENT_DATE - INTERVAL '14 days' THEN 'Medium Risk'
        ELSE 'Healthy'
    END AS churn_risk

FROM users AS u
LEFT JOIN watch_stats  AS ws  ON u.user_id = ws.user_id
LEFT JOIN review_stats AS rs  ON u.user_id = rs.user_id
LEFT JOIN search_stats AS ss  ON u.user_id = ss.user_id
LEFT JOIN rec_stats    AS res ON u.user_id = res.user_id
ORDER BY churn_risk, total_watch_minutes DESC;
```

> 💡 **Why Q30 is the capstone:** It combines every concept in the project — 4 CTEs, 4 LEFT JOINs, COALESCE for null safety, CASE WHEN for business logic, and a composite churn risk flag. In a real job, this powers a CRM dashboard or a weekly retention report sent to the product team.

---

## 💡 Key Insights

These are the analytical patterns this project demonstrates — what an interviewer is really testing:

**1. The anti-join pattern** (`LEFT JOIN ... WHERE x IS NULL`) is used in Q10, Q11, Q17, and Q27. Anytime you need "records with NO match in another table," this is your tool.

**2. `NULLIF` for safe division** appears in Q12, Q25, Q28, Q29. Never write a percentage calculation without protecting the denominator.

**3. Correlated subqueries vs window functions** — Q14 and Q15 each show both approaches side-by-side. Window functions are always preferred in production for performance reasons.

**4. Multi-CTE architecture** (Q19, Q30) — breaking complex logic into named, readable steps is how professional analysts write SQL that teams can maintain.

**5. The running total pattern** (`SUM(SUM()) OVER`) in Q21 uses a nested aggregate. The inner `SUM` collapses rows per group, the outer `SUM OVER` accumulates across the window.

**6. Funnel analysis** (Q29) — building a click → watch conversion funnel is a core product analytics pattern used at every streaming, e-commerce, and SaaS company.

**7. The pivot pattern** (Q18) — converting rows to columns with `CASE WHEN` inside `SUM()` is used in almost every real dashboard or report.

---

## 🛠️ Tools Used

| Tool | Purpose |
|------|---------|
| **PostgreSQL 15** | Database engine — all queries written and tested in PostgreSQL |
| **pgAdmin 4** | GUI for writing, running, and debugging queries |
| **Git & GitHub** | Version control and portfolio hosting |

---

## 🚀 How to Run

**1. Clone the repository**
```bash
git clone https://github.com/saif146/-Netflix-Data-Analysis-SQL-Portfolio-Project.git

```

**2. Create the database**
```bash
psql -U postgres -c "CREATE DATABASE netflix_analysis;"
```

**3. Create all tables**
```bash
psql -U postgres -d netflix_analysis -f table_create.sql
```

**4. Load your data** into the 6 tables (CSV files matching the schema above)

**5. Run any query file**
```bash
psql -U postgres -d netflix_analysis -f 1_Basic_retrieval.sql
```
Or open any `.sql` file directly in **pgAdmin** and run interactively.

> ⚠️ All queries use **PostgreSQL syntax** — `DATE_TRUNC`, `INTERVAL`, `PERCENTILE_CONT`, `ILIKE`. Minor adjustments are needed for MySQL or SQL Server.

---

## 👤 Author

**[Saiful Islam]**  
Data Analyst | SQL · PostgreSQL · Data Visualization

- 🔗 **LinkedIn:** [linkedin.com/in/your-profile](https://www.linkedin.com/in/saiful-islam-7b7a64268/)
- 💻 **GitHub:** [github.com/your-username](https://github.com/saif146)
- 📧 **Email:** saifulislam170104146@gmail.com

---

*If you found this project useful, please ⭐ star the repository — it helps others discover it.*
