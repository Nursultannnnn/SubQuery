create table movies
(
    movie_id         serial primary key,
    title            varchar(100) not null,
    genre            varchar(100) not null,
    duration_minutes int          not null check (duration_minutes > 0 ),
    rating           int check ( rating in (1, 2, 3, 4, 5)) default 3,
    release_year     int check ( release_year > 1900 )
);

create table cinema_halls
(
    hall_id         serial primary key,
    hall_name       varchar(50) not null unique,
    capacity        int         not null check (capacity > 0),
    has_3d          boolean default false,
    has_dolby_atmos boolean default false
);

create table sessions
(
    session_id   serial primary key,
    movie_id     int references movies (movie_id),
    hall_id      int references cinema_halls (hall_id),
    start_time   timestamp     not null,
    ticket_price decimal(8, 2) not null check ( ticket_price > 0 )
);
create table tickets
(
    ticket_id     serial primary key,
    session_id    int references sessions (session_id),
    seat_number   int not null,
    purchase_time timestamp default current_timestamp,
    is_used       boolean   default false

);

create table employees
(
    employee_id  serial primary key,
    full_name    varchar(100) not null,
    position     varchar(50) check (position IN ('Кассир', 'Контролер', 'Администратор', 'Уборщик')),
    hire_date    date default current_date,
    salary       decimal(10, 2) check (salary >= 0),
    phone_number varchar(20) unique
);

INSERT INTO movies (title, genre, duration_minutes, rating, release_year)
VALUES ('Интерстеллар', 'Фантастика', 169, 5, 2014),
       ('Крепкий орешек', 'Боевик', 132, 4, 1988),
       ('Титаник', 'Драма', 195, 5, 1997),
       ('Король Лев', 'Мультфильм', 88, 5, 1994),
       ('Один дома', 'Комедия', 103, 4, 1990),
       ('Побег из Шоушенка', 'Драма', 142, 5, 1994),
       ('Матрица', 'Фантастика', 136, 5, 1999),
       ('Начало', 'Триллер', 148, 4, 2010),
       ('Хатико', 'Драма', 93, 5, 2009),
       ('Джентльмены', 'Криминал', 113, 4, 2019);



INSERT INTO cinema_halls (hall_name, capacity, has_3d, has_dolby_atmos)
VALUES ('Красный зал', 150, TRUE, TRUE),
       ('Синий зал', 80, FALSE, TRUE),
       ('Зеленый зал', 120, TRUE, FALSE),
       ('VIP зал', 30, TRUE, TRUE),
       ('Детский зал', 60, FALSE, FALSE);

INSERT INTO sessions (movie_id, hall_id, start_time, ticket_price)
VALUES (1, 1, '2024-05-20 18:00:00', 350.00),
       (2, 2, '2024-05-20 20:30:00', 250.00),
       (3, 1, '2024-05-20 22:00:00', 300.00),
       (4, 3, '2024-05-21 10:00:00', 200.00),
       (5, 3, '2024-05-21 12:30:00', 200.00),
       (6, 2, '2024-05-21 15:00:00', 280.00),
       (7, 1, '2024-05-21 18:00:00', 350.00),
       (8, 4, '2024-05-21 20:00:00', 500.00),
       (9, 3, '2024-05-22 11:00:00', 220.00),
       (10, 1, '2024-05-22 19:00:00', 320.00);

INSERT INTO tickets (session_id, seat_number, purchase_time, is_used)
VALUES (1, 10, '2024-05-19 14:30:00', FALSE),
       (1, 11, '2024-05-19 14:31:00', FALSE),
       (1, 12, '2024-05-20 10:15:00', TRUE),
       (2, 25, '2024-05-20 11:20:00', FALSE),
       (3, 45, '2024-05-20 12:00:00', TRUE),
       (3, 46, '2024-05-20 12:05:00', TRUE),
       (4, 5, '2024-05-20 09:30:00', FALSE),
       (5, 18, '2024-05-20 10:45:00', FALSE),
       (6, 30, '2024-05-20 14:00:00', TRUE),
       (7, 22, '2024-05-21 16:30:00', FALSE),
       (8, 1, '2024-05-21 18:00:00', FALSE),
       (8, 2, '2024-05-21 18:05:00', FALSE),
       (9, 12, '2024-05-22 09:00:00', TRUE),
       (10, 35, '2024-05-22 15:00:00', FALSE);


INSERT INTO employees (full_name, position, hire_date, salary, phone_number)
VALUES ('Иванова Анна Сергеевна', 'Кассир', '2023-03-15', 45000.00, '+996550123456'),
       ('Петров Алексей Дмитриевич', 'Контролер', '2022-11-10', 40000.00, '+996700987654'),
       ('Сидорова Мария Кимовна', 'Администратор', '2021-05-20', 60000.00, '+996777555333'),
       ('Козлов Иван Петрович', 'Уборщик', '2023-08-01', 30000.00, '+996555444222'),
       ('Новикова Екатерина Олеговна', 'Кассир', '2024-01-12', 42000.00, '+996777888999'),
       ('Смирнов Дмитрий Андреевич', 'Контролер', '2022-06-30', 41000.00, '+996500111222');

