
--create table users
CREATE TABLE users (
    user_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    country VARCHAR(100),
    city VARCHAR(100),
    subscription_plan VARCHAR(50),
    subscription_start_date DATE,
    is_active BOOLEAN,
    monthly_spend NUMERIC(10,2),
    primary_device VARCHAR(50),
    age INT
);

select * from users


--create table movies
CREATE TABLE movies (
    movie_id VARCHAR(20) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content_type VARCHAR(30),
    genre_primary VARCHAR(100),
    release_year INT,
    duration_minutes INT,
    rating VARCHAR(20),
    language VARCHAR(50),
    country_of_origin VARCHAR(100),
    imdb_rating NUMERIC(3,1),
    added_to_platform DATE
);

select * from movies

--create watch_history

CREATE TABLE watch_history (
    session_id VARCHAR(30) PRIMARY KEY,
    user_id VARCHAR(20) NOT NULL,
    movie_id VARCHAR(20) NOT NULL,
    watch_date DATE,
    device_type VARCHAR(50),
    watch_duration_minutes NUMERIC(10,2),
    action VARCHAR(30),
    quality VARCHAR(20),
    location_country VARCHAR(100),
    is_download BOOLEAN,

    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
);

select * from watch_history

--create table reviews
CREATE TABLE reviews (
    review_id VARCHAR(30) PRIMARY KEY,
    user_id VARCHAR(20) NOT NULL,
    movie_id VARCHAR(20) NOT NULL,
    rating NUMERIC(2,1),
    review_date DATE,
    device_type VARCHAR(50),
    is_verified_watch BOOLEAN,
    sentiment VARCHAR(20),

    CONSTRAINT fk_review_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_review_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
);

select * from reviews

--create table search_logs
CREATE TABLE search_log (
    search_id VARCHAR(30) PRIMARY KEY,
    user_id VARCHAR(20) NOT NULL,
    search_query VARCHAR(355),
    search_date DATE,
    used_filters VARCHAR(255),
    location_country VARCHAR(100),

    CONSTRAINT fk_search_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);
select * from search_log


--create table recommandation_logs
CREATE TABLE recommendation_logs (
    recommendation_id VARCHAR(30) PRIMARY KEY,
    user_id VARCHAR(20) NOT NULL,
    movie_id VARCHAR(20) NOT NULL,
    recommendation_date DATE,
    recommendation_type VARCHAR(50),
    was_clicked BOOLEAN,
    time_of_day VARCHAR(20),

    CONSTRAINT fk_recommendation_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_recommendation_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
);

select * from recommendation_logs
