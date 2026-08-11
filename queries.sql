USE movie_analyzer;

-- 1. What is the highest-rated movie?

SELECT 
	title,
    release_year,
    rating,
    revenue
    genre_name
FROM movies
JOIN genres
	USING (genre_id)
ORDER BY rating DESC
LIMIT 1;
    
-- 2. What is the average rating for each genre?

SELECT 
    genre_name,
	AVG(rating) AS rating_avg 
FROM movies
JOIN genres
	USING (genre_id)
GROUP BY genre_name
ORDER BY rating_avg DESC;

-- 3. Which movies have a rating 7.5 or above?

SELECT 
	title,
    release_year,
    rating,
    revenue
    genre_name 
FROM movies
JOIN genres 
	USING (genre_id)
WHERE rating >= 7.5 
ORDER BY rating DESC;

-- 4. Which release years have an average rating above 8?

SELECT 
    release_year,
    AVG(rating) AS average_rating
FROM movies
JOIN genres
	USING (genre_id)
GROUP BY release_year
HAVING average_rating > 7
ORDER BY release_year;

-- 5. Which genre has the highest total revenue?

SELECT 
    genre_name,
    SUM(revenue) AS total_revenue
FROM movies
JOIN genres
	USING (genre_id)
GROUP BY genre_name
ORDER BY total_revenue DESC
LIMIT 1;



-- 6. Which genres contain the most and which contain the least movies?

(SELECT 
    genre_name,
    COUNT(*) AS movie_count
FROM movies 
JOIN genres
	USING (genre_id)
GROUP BY genre_name
ORDER BY movie_count DESC
LIMIT 1)
UNION ALL
(SELECT 
    genre_name,
    COUNT(*) AS movie_count
FROM movies 
JOIN genres
	USING (genre_id)
GROUP BY genre_name
ORDER BY movie_count ASC
LIMIT 1);

-- 7. Which movies were released this year?

SELECT 
	title,
    release_year,
    rating,
    revenue
    genre_name
FROM movies 
JOIN genres 
	USING (genre_id)
WHERE release_year = YEAR(CURDATE());