-- Create Directors table
CREATE TABLE directors (
    director_id TEXT PRIMARY KEY,
    director_name VARCHAR(100) NOT NULL
);

INSERT INTO directors (director_id, director_name)
VALUES
('D1','Christopher Nolan'),
('D2','Sanjay Leela Bhansali'),
('D3','Rajkumar Hirani');

-- Create Movies table
CREATE TABLE movies (
    movie_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    year INT,
    director_id TEXT REFERENCES directors(director_id)
);

INSERT INTO movies (title, year, director_id)
VALUES
('Inception', 2010, 'D1'),
('Interstellar', 2014, 'D1'),
('Padmavat', 2018, 'D2'),
('3 Idiots', 2009, 'D3'),
('PK', 2014, 'D3');

SELECT m.title, m.year, d.director_name
FROM movies m
JOIN directors d ON m.director_id = d.director_id;
