create table instructors
(
    instructor_id    serial primary key,
    first_name       varchar(50)         not null,
    last_name        varchar(50)         not null,
    email            varchar(100) unique not null,
    specialization   varchar(100)        not null,
    years_experience int check ( years_experience >= 0 ),
    hourly_rate      decimal(8, 2) check ( hourly_rate >= 0 )
);

create table courses
(
    course_id      serial primary key,
    course_title   varchar(150) not null,
    instructor_id  int references instructors (instructor_id) on delete cascade,
    category       varchar(100) not null,
    price          decimal(8, 2) check ( price >= 0 ),
    duration_hours int check (duration_hours > 0 ),
    is_published   boolean default false,
    created_date   date    default current_date
);

create table students
(
    student_id        serial primary key,
    username          varchar(50) unique  not null,
    full_name         varchar(100)        not null,
    email             varchar(100) unique not null,
    country           varchar(50),
    registration_date timestamp default current_timestamp,
    subscription_type varchar(20) check (subscription_type in ('Free', 'Basic', 'Premium'))
);

create table enrollments
(
    enrollment_id    serial primary key,
    student_id       int references students (student_id) on delete cascade,
    course_id        int references courses (course_id) on delete cascade,
    enrollment_date  timestamp default current_timestamp,
    progress_percent int       default 0 check ( progress_percent between 0 and 100 ),
    completed        boolean   default false,
    unique (student_id, course_id)
);

create table lessons
(
    lesson_id        serial primary key,
    course_id        int references courses (course_id) on delete cascade,
    lesson_title     varchar(200) not null,
    lesson_order     int          not null check ( lesson_order > 0),
    duration_minutes int check (duration_minutes > 0),
    video_url        varchar(500),
    has_homework     boolean default false
);


INSERT INTO instructors (first_name, last_name, email, specialization, years_experience, hourly_rate)
VALUES ('Алексей', 'Иванов', 'alexey.ivanov@codeacademy.com', 'Java Development', 10, 45.00),
       ('Мария', 'Петрова', 'maria.petrova@codeacademy.com', 'Data Science', 7, 55.00),
       ('Дмитрий', 'Сидоров', 'dmitry.sidorov@codeacademy.com', 'Web Development', 8, 40.00),
       ('Екатерина', 'Козлова', 'ekaterina.kozlova@codeacademy.com', 'Python Programming', 6, 50.00),
       ('Антон', 'Новиков', 'anton.novikov@codeacademy.com', 'Mobile Development', 9, 60.00);


INSERT INTO courses (course_title, instructor_id, category, price, duration_hours, is_published, created_date)
VALUES ('Java для начинающих', 1, 'Programming', 299.99, 40, TRUE, '2024-01-15'),
       ('Машинное обучение на Python', 2, 'Data Science', 499.99, 60, TRUE, '2024-02-10'),
       ('Fullstack JavaScript разработка', 3, 'Web Development', 399.99, 50, TRUE, '2024-01-20'),
       ('Python для анализа данных', 4, 'Data Science', 349.99, 45, TRUE, '2024-02-01'),
       ('Разработка Android приложений', 5, 'Mobile Development', 449.99, 55, TRUE, '2024-01-30'),
       ('Продвинутый Java', 1, 'Programming', 599.99, 65, FALSE, '2024-03-01'), -- не опубликован
       ('Основы SQL', 2, 'Databases', 199.99, 25, TRUE, '2024-02-15');


INSERT INTO students (username, full_name, email, country, subscription_type, registration_date)
VALUES ('john_doe', 'Джон Доу', 'john.doe@email.com', 'USA', 'Premium', '2024-01-10 09:30:00'),
       ('alisa_smith', 'Алиса Смит', 'alisa.smith@email.com', 'UK', 'Basic', '2024-01-25 14:15:00'),
       ('mike_wilson', 'Майк Уилсон', 'mike.wilson@email.com', 'Canada', 'Free', '2024-02-05 11:45:00'),
       ('sarah_jones', 'Сара Джонс', 'sarah.jones@email.com', 'Australia', 'Premium', '2024-01-18 16:20:00'),
       ('tom_brown', 'Том Браун', 'tom.brown@email.com', 'Germany', 'Basic', '2024-02-12 10:00:00'),
       ('anna_taylor', 'Анна Тейлор', 'anna.taylor@email.com', 'France', 'Premium', '2024-01-30 13:30:00'),
       ('robert_green', 'Роберт Грин', 'robert.green@email.com', 'Spain', 'Free', '2024-02-08 15:45:00');


INSERT INTO enrollments (student_id, course_id, enrollment_date, progress_percent, completed)
VALUES (1, 1, '2024-01-16 10:00:00+03', 85, FALSE),
       (1, 3, '2024-01-22 11:30:00+03', 100, TRUE),
       (2, 2, '2024-02-11 14:20:00+03', 45, FALSE),
       (2, 4, '2024-02-05 09:15:00+03', 60, FALSE),
       (3, 1, '2024-02-06 12:45:00+03', 30, FALSE),
       (4, 2, '2024-02-12 16:30:00+03', 90, FALSE),
       (4, 5, '2024-02-01 10:45:00+03', 100, TRUE),
       (5, 3, '2024-02-13 13:20:00+03', 15, FALSE),
       (5, 7, '2024-02-16 11:00:00+03', 75, FALSE),
       (6, 4, '2024-02-02 15:40:00+03', 50, FALSE),
       (6, 5, '2024-02-10 10:30:00+03', 40, FALSE),
       (7, 1, '2024-02-09 14:00:00+03', 10, FALSE);


INSERT INTO lessons (course_id, lesson_title, lesson_order, duration_minutes, video_url, has_homework)
VALUES
-- Уроки для курса 1 (Java для начинающих)
(1, 'Введение в Java', 1, 45, 'https://video.platform.com/java-intro', TRUE),
(1, 'Основы синтаксиса', 2, 60, 'https://video.platform.com/java-syntax', TRUE),
(1, 'Объектно-ориентированное программирование', 3, 75, 'https://video.platform.com/java-oop', TRUE),
(1, 'Работа с коллекциями', 4, 65, 'https://video.platform.com/java-collections', TRUE),

-- Уроки для курса 2 (Машинное обучение)
(2, 'Введение в ML', 1, 55, 'https://video.platform.com/ml-intro', TRUE),
(2, 'Линейная регрессия', 2, 70, 'https://video.platform.com/linear-regression', TRUE),
(2, 'Классификация', 3, 80, 'https://video.platform.com/classification', TRUE),

-- Уроки для курса 3 (Fullstack JavaScript)
(3, 'HTML и CSS основы', 1, 50, 'https://video.platform.com/html-css', FALSE),
(3, 'JavaScript ES6+', 2, 65, 'https://video.platform.com/js-es6', TRUE),
(3, 'React основы', 3, 70, 'https://video.platform.com/react-basics', TRUE),

-- Уроки для курса 4 (Python для анализа данных)
(4, 'Установка и настройка', 1, 30, 'https://video.platform.com/python-setup', FALSE),
(4, 'Pandas для анализа', 2, 60, 'https://video.platform.com/pandas-intro', TRUE),
(4, 'Визуализация данных', 3, 55, 'https://video.platform.com/data-viz', TRUE),

-- Уроки для курса 7 (Основы SQL)
(7, 'Введение в базы данных', 1, 40, 'https://video.platform.com/db-intro', FALSE),
(7, 'SELECT запросы', 2, 55, 'https://video.platform.com/select-queries', TRUE),
(7, 'JOIN операции', 3, 60, 'https://video.platform.com/join-operations', TRUE);

