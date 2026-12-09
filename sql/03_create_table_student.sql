USE student_management;

CREATE TABLE student (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  full_name     VARCHAR(100) NOT NULL,
  date_of_birth DATE,
  email         VARCHAR(100) UNIQUE,
  country       VARCHAR(50)  DEFAULT 'Việt Nam',
  created_at    DATETIME     DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;
DESCRIBE student;
SHOW CREATE TABLE student;

INSERT INTO student (full_name, date_of_birth, email)
VALUES ('Nguyễn Văn An', '2004-05-12', 'an.nguyen@example.com');

-- Câu lệnh này sẽ BÁO LỖI vì trùng email (vi phạm UNIQUE)
INSERT INTO student (full_name, email)
VALUES ('Trần Thị Bình', 'an.nguyen@example.com');

-- Câu lệnh này sẽ BÁO LỖI vì thiếu full_name (vi phạm NOT NULL)
INSERT INTO student (email) VALUES ('binh.tran@example.com');

SELECT * FROM student;