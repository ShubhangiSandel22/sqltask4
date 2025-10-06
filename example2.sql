-- Classes Table
CREATE TABLE classes (
    class_id TEXT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL
);

INSERT INTO classes (class_id, class_name)
VALUES
('C1','Science'),
('C2','Math'),
('C3','History');

-- Students Table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    class_id TEXT REFERENCES classes(class_id)
);

INSERT INTO students (student_name, class_id)
VALUES
('Ravi','C1'),
('Sita','C2'),
('Aman','C1'),
('Meena','C3');

-- JOIN query
SELECT s.student_name, c.class_name
FROM students s
JOIN classes c ON s.class_id = c.class_id;
