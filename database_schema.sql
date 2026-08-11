-- 1. Create database
CREATE DATABASE movie_analyzer;
USE movie_analyzer;

-- 2. Create Movies table
CREATE TABLE Movies (
	movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INT NOT NULL,
    rating DECIMAL(3,1) NOT NULL,
    revenue BIGINT,
    genre_name VARCHAR(50) NOT NULL,
    genre_id INT
    );

-- 3. Create Genres table
CREATE TABLE Genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(40) NOT NULL UNIQUE
);

-- 4. Import movies.csv into the Movies table using MySQL Workbench

