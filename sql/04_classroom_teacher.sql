use student_management;

create table class(
	id int primary key auto_increment,
	name char(60) unique not null,
    start_date date not null,
    classroom char(15) unique not null,
    teacher_id int,
    foreign key (teacher_id) references teacher(id)
);

create table teacher(
	id int primary key auto_increment,
    full_name character(100) not null,
    date_of_birth date not null,
    email character(100) unique not null,
    specialization character(100) not null
);

alter table student add column class_id int;
alter table student add foreign key (class_id) references class(id);

INSERT INTO teacher (full_name, date_of_birth, email, specialization)
VALUES
('Nguyen Van An', '1985-05-12', 'an@gmail.com', 'Java'),
('Tran Thi Binh', '1990-08-20', 'binh@gmail.com', 'Database');

INSERT INTO class (name, start_date, classroom, teacher_id)
VALUES
('Java K01', '2026-01-10', 'A101', 1),
('Java K02', '2026-02-15', 'A102', 1),
('SQL K01', '2026-03-01', 'B201', 2);

-- INSERT cố ý trùng tên lớp
INSERT INTO classroom (name, start_date, room, teacher_id)
VALUES ('Java K01', '2026-04-01', 'C301', 1);

