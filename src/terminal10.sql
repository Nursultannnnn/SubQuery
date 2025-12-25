create table drivers
(
    driver_id        serial primary key,
    first_name       varchar(50)        not null,
    last_name        varchar(50)        not null,
    phone            varchar(40)        not null unique,
    license_number   varchar(40) unique not null,
    experience_years int     default 0,
    is_active        boolean default true
);

create table cars
(
    car_id serial primary key,
    brand  varchar(50) not null,
    model  varchar(50) not null,
    year   int check (year >= 2000
) ,
color varchar (30) not null,
is_available boolean default true
);

create table clients
(
    client_id         serial primary key,
    name              varchar(60)  not null,
    phone             varchar(30)  not null unique,
    email             varchar(100) not null unique,
    registration_date date default now()
);

create table rides
(
    ride_id     serial primary key,
    driver_id   int references drivers (driver_id),
    car_id      int references cars (car_id),
    client_id   int references clients (client_id),
    start_time  timestamp default now(),
    end_time    timestamp,
    distance_km decimal(6, 2) check (distance_km >= 0),
    fare_amount decimal(8, 2) check (fare_amount > 0 )
);


create table addresses
(
    address_id serial primary key,
    ride_id    int references rides (ride_id),
    address    varchar(60) not null
);

create table payments
(
    payment_id     serial primary key,
    ride_id        int references rides (ride_id),
    amount         decimal(8, 2) not null,
    payment_method varchar(30) default 'cash',
    payment_time   timestamp   default now(),
    is_paid        boolean     default false
);


create table maintenance
(
    maintenance_id    serial primary key,
    car_id            int references cars (car_id),
    maintenance_date  date default now(),
    service_type      varchar(50) not null,
    cost              decimal(8, 2) check (cost >= 0),
    next_service_date date
);


create table employees
(
    employee_id serial primary key,
    full_name   varchar(60)        not null,
    position    varchar(60)        not null,
    phone       varchar(30) unique not null,
    hire_date   date default now(),
    salary      decimal(10, 2) check ( salary > 0)
);


create table driver_shifts
(
    shift_id     serial primary key,
    driver_id    int references drivers (driver_id),
    shift_date   date default now(),
    start_time   time not null,
    end_time     time not null,
    hours_worked decimal(4, 2)
);


create table ratings
(
    rating_id     serial primary key,
    ride_id       int references rides (ride_id),
    driver_rating int check (driver_rating between 1 and 5),
    car_rating    int check (car_rating between 1 and 5),
    rating_date   date default now()
);


postgres
=# INSERT INTO drivers (first_name, last_name, phone, license_number, experience_years, is_active)
postgres-# VALUES
postgres-# ('Асан', 'Касымов', '996555112233', 'AB123456', 5, TRUE),
postgres-# ('Мария', 'Петрова', '996700445566', 'CD789012', 3, TRUE),
postgres-# ('Нурлан', 'Алиев', '996777889900', 'EF345678', 7, TRUE),
postgres-# ('Айгерим', 'Садыкова', '996550667788', 'GH901234', 2, FALSE),
postgres-# ('Дмитрий', 'Иванов', '996500334455', 'IJ567890', 4, TRUE);
INSERT
0 5
postgres=#
postgres=# INSERT INTO cars (brand, model, year, color, is_available)
postgres-# VALUES
postgres-# ('Toyota', 'Camry', 2020, 'Белый', TRUE),
postgres-# ('Hyundai', 'Sonata', 2022, 'Черный', TRUE),
postgres-# ('Kia', 'Rio', 2021, 'Серый', FALSE),
postgres-# ('Chevrolet', 'Spark', 2019, 'Красный', TRUE),
postgres-# ('Nissan', 'Almera', 2020, 'Синий', TRUE);
INSERT
0 5
postgres=#
postgres=# INSERT INTO clients (name, phone, email, registration_date)
postgres-# VALUES
postgres-# ('Айтурган Алиев', '996555111222', 'aiturgan@mail.com', '2024-01-15'),
postgres-# ('Мария Петрова', '996700333444', 'maria.p@email.com', '2024-02-10'),
postgres-# ('Кутман Касымов', '996777555666', 'kutman@gmail.com', '2024-01-20'),
postgres-# ('Айгерим Садыкова', '996550777888', 'aigerim.s@mail.com', '2024-03-05'),
postgres-# ('Алексей Иванов', '996500999000', 'alex.i@email.com', '2024-02-28'),
postgres-# ('Гульнара Муратова', '996558887776', 'gulnara.m@mail.com', '2024-01-30');
INSERT
0 6
postgres=#
postgres=# INSERT INTO rides (driver_id, car_id, client_id, start_time, end_time, distance_km, fare_amount)
postgres-# VALUES
postgres-# (1, 1, 1, '2024-05-20 10:30:00', '2024-05-20 10:50:00', 8.5, 250.00),
postgres-# (2, 2, 2, '2024-05-20 14:15:00', '2024-05-20 14:45:00', 12.3, 350.00),
postgres-# (3, 4, 3, '2024-05-20 18:00:00', '2024-05-20 18:30:00', 5.7, 180.00),
postgres-# (5, 5, 4, '2024-05-21 09:00:00', '2024-05-21 09:40:00', 15.2, 420.00),
postgres-# (1, 1, 5, '2024-05-21 12:30:00', '2024-05-21 13:00:00', 9.8, 280.00),
postgres-# (2, 2, 6, '2024-05-21 16:45:00', '2024-05-21 17:20:00', 11.5, 320.00);
INSERT
0 6
postgres=#

       postgres=# INSERT INTO addresses (ride_id, address)
postgres-# VALUES
postgres-# (1, 'ул. Чуйкова 125, ТРЦ Весна'),
postgres-# (1, 'ул. Токтогула 15, кв. 4'),
postgres-# (2, 'пр. Манаса 45, офис 12'),
postgres-# (2, 'пр. Чынгыза Айтматова 89'),
postgres-# (3, 'ул. Московская 78'),
postgres-# (3, 'мкр. Алматы 3, дом 45');
INSERT
0 6
postgres=#
postgres=# INSERT INTO payments (ride_id, amount, payment_method, payment_time, is_paid)
postgres-# VALUES
postgres-# (1, 250.00, 'card', '2024-05-20 10:55:00', TRUE),
postgres-# (2, 350.00, 'cash', '2024-05-20 14:50:00', TRUE),
postgres-# (3, 180.00, 'card', '2024-05-20 18:35:00', TRUE),
postgres-# (4, 420.00, 'card', '2024-05-21 09:45:00', TRUE),
postgres-# (5, 280.00, 'cash', '2024-05-21 13:05:00', TRUE),
postgres-# (6, 320.00, 'card', '2024-05-21 17:25:00', FALSE);
ОШИБКА
:  столбец "ride_id" в таблице "payments" не существует
СТРОКА 1: INSERT INTO payments (ride_id, amount, payment_method, payme...
                                ^
postgres=#
postgres=# INSERT INTO maintenance (car_id, maintenance_date, service_type, cost, next_service_date)
postgres-# VALUES
postgres-# (1, '2024-04-15', 'Замена масла', 5000.00, '2024-07-15'),
postgres-# (2, '2024-05-10', 'Техосмотр', 3000.00, '2025-05-10'),
postgres-# (3, '2024-03-20', 'Ремонт тормозов', 15000.00, '2024-06-20'),
postgres-# (4, '2024-05-05', 'Замена шин', 8000.00, '2024-11-05'),
postgres-# (5, '2024-02-28', 'Регулировка двигателя', 7000.00, '2024-08-28');
INSERT 0 5
postgres=#
postgres=# INSERT INTO employees (full_name, position, phone, hire_date, salary)
postgres-# VALUES
postgres-# ('Иванов Иван Иванович', 'Диспетчер', '996555000111', '2023-03-15', 45000.00),
postgres-# ('Петрова Анна Сергеевна', 'Бухгалтер', '996700222333', '2022-11-10', 55000.00),
postgres-# ('Сидоров Алексей Дмитриевич', 'Менеджер', '996777444555', '2021-05-20', 65000.00),
postgres-# ('Козлова Мария Кимовна', 'Оператор', '996550666777', '2023-08-01', 40000.00),
postgres-# ('Новиков Дмитрий Андреевич', 'Техник', '996500888999', '2024-01-12', 48000.00);
ОШИБКА:  столбец "phone" в таблице "employees" не существует
СТРОКА 1: INSERT INTO employees (full_name, position, phone, hire_date...
                                                      ^
postgres=#
postgres=# INSERT INTO driver_shifts (driver_id, shift_date, start_time, end_time, hours_worked)
postgres-# VALUES
postgres-# (1, '2024-05-20', '08:00:00', '16:00:00', 8.00),
postgres-# (2, '2024-05-20', '12:00:00', '20:00:00', 8.00),
postgres-# (3, '2024-05-20', '16:00:00', '00:00:00', 8.00),
postgres-# (1, '2024-05-21', '08:00:00', '16:00:00', 8.00),
postgres-# (2, '2024-05-21', '12:00:00', '20:00:00', 8.00),
postgres-# (5, '2024-05-21', '08:00:00', '16:00:00', 8.00);
INSERT 0 6
postgres=#

postgres=# INSERT INTO ratings (ride_id, driver_rating, car_rating, rating_date)
postgres-# VALUES
postgres-# (1, 5, 4, '2024-05-20'),
postgres-# (2, 4, 5, '2024-05-20'),
postgres-# (3, 5, 5, '2024-05-20'),
postgres-# (4, 4, 4, '2024-05-21'),
postgres-# (5, 5, 5, '2024-05-21'),
postgres-# (6, 3, 4, '2024-05-21');