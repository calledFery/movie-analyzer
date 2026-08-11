USE movie_analyzer;

-- 1. Insert genre names to establish the relationship between the Movies and Genres tables.
-- If you are using a different dataset, replace these genres with the genre names from your own dataset.
INSERT INTO Genres (genre_name)
VALUES
('Action'),
('Adventure'),
('Animation'),
('Comedy'),
('Crime'),
('Drama'),
('Family'),
('Fantasy'),
('History'),
('Horror'),
('Music'),
('Mystery'),
('Romance'),
('Science Fiction'),
('Thriller'),
('War'),
('Western');


-- 2. Connect existing genre_name in Movies table to genre_id in Genres table
SET SQL_SAFE_UPDATES = 0;
UPDATE movies 
JOIN genres 
    ON movies.genre_name = genres.genre_name
SET movies.genre_id = genres.genre_id;
SET SQL_SAFE_UPDATES = 1;

-- 3. Remove the genre_name column in Movie table 
ALTER TABLE Movies
DROP COLUMN genre_name;

-- 4. Add foreign key 
ALTER TABLE Movies
ADD CONSTRAINT ForeignKey_movies_genre
FOREIGN KEY (genre_id)
REFERENCES Genres(genre_id);
