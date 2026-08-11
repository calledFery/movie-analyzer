# SQL Movie Analyzer 

This project is a simple movie database designed to practice SQL database design, data preparation, table relationships, and data analysis.

             movies.csv
                 │
                 ▼
        ┌─────────────────┐
        │      MySQL      │
        │                 │
        │ Movie           │
        │ Genre           │
        └─────────────────┘
                 │
                 ▼
           queries.sql
                 │
       ┌─────────┼─────────┐
       ▼         ▼         ▼
     Query 1   Query 2   Query 3
       │         │         │
       ▼         ▼         ▼
    Result 1  Result 2  Result 3

## Input Dataset

To use this project correctly, you need a CSV file with the following columns:

       {movie_id, title, release_year, rating, revenue, genre_name}

The CSV file should follow this structure so that it can be imported into the Movies table.

## How the Data Is Processed

The project processes the movie data through the following steps:

### 1. Create the Database

Run `database_schema.sql` to create the `movie_analyzer` database and the `Movies` and `Genres` tables.

### 2. Import the CSV Data

Import your CSV file into the `Movies` table using MySQL Workbench.

At this stage, `genre_name` is temporarily stored in the `Movies` table so that each movie can be matched with its corresponding genre.

### 3. Prepare the Data

Run `setup_data.sql`. This script:

* Inserts the predefined genres into the `Genres` table, storing each genre only once with a unique `genre_id`.
* Matches each movie's `genre_name` with the corresponding `genre_id`.
* Removes the temporary `genre_name` column from the `Movies` table.
* Creates a foreign key relationship between `Movies.genre_id` and `Genres.genre_id`.

After this step, the database stores genre relationships using `genre_id` instead of repeating genre names for every movie.

The resulting structure is:

              Movies
              ------
              movie_id
              title
              release_year
              rating
              revenue
              genre_id

                     |
                     | genre_id
                     ↓
              Genres
              ------
              genre_id
              genre_name

### 4. Run the Queries

Run the queries in `queries.sql` to analyze the prepared movie data and generate the project's results.


## Analysis

The project can be used to answer questions such as:

* What is the highest-rated movie?
* What is the average rating for each genre?
* Which movies have a rating 7.5 or above?
* Which release years have an average rating above 8?
* Which genre has the highest total revenue?
* Which genres contain the most and which contain the least movies?
* Which movies were released this year?
