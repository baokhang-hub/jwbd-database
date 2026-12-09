USE student_management;

SET @fk_name = (
    SELECT CONSTRAINT_NAME
    FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'student'
      AND COLUMN_NAME = 'class_id'
      AND REFERENCED_TABLE_NAME IS NOT NULL
    LIMIT 1
);

SET @sql = IF(
    @fk_name IS NOT NULL,
    CONCAT('ALTER TABLE student DROP FOREIGN KEY `', @fk_name, '`'),
    'SELECT 1'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

DROP TABLE IF EXISTS classroom;
DROP TABLE IF EXISTS teacher;

CREATE TABLE teacher (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    specialization VARCHAR(100) NOT NULL
);


CREATE TABLE classroom (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(60) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    room VARCHAR(15) NOT NULL,
    teacher_id INT,

    FOREIGN KEY (teacher_id) REFERENCES teacher(id)
);

SET @column_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'student'
      AND COLUMN_NAME = 'class_id'
);

SET @sql = IF(
    @column_exists = 0,
    'ALTER TABLE student ADD COLUMN class_id INT',
    'SELECT 1'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

ALTER TABLE student
ADD FOREIGN KEY (class_id) REFERENCES classroom(id);

INSERT INTO teacher (full_name, date_of_birth, email, specialization)
VALUES
('Nguyen Van An', '1985-05-12', 'an@gmail.com', 'Java'),
('Tran Thi Binh', '1990-08-20', 'binh@gmail.com', 'Database');



INSERT INTO classroom (name, start_date, room, teacher_id)
VALUES
('Java K01', '2026-01-10', 'A101', 1),
('Java K02', '2026-02-15', 'A102', 1),
('SQL K01', '2026-03-01', 'B201', 2);


SELECT * FROM teacher;

SELECT * FROM classroom;

SELECT * FROM student;