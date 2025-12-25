create table restaurants
(
    restaurant_id serial primary key,
    name          varchar(100)       not null,
    cuisine_type  varchar(100)       not null,
    address       varchar(100)       not null,
    phone         varchar(60) unique not null check (phone ~ '^[0-9]+$'
)
    );

create table customers
(
    customer_id serial primary key,
    full_name   varchar(100) not null,
    phone       varchar(100) unique check (phone ~ '^[0-9]+$'
) ,
address varchar (100) not null ,
email varchar(200) unique not null
);

create table menu_items
(
    item_id       serial primary key,
    restaurant_id int references restaurants (restaurant_id),
    name          varchar(100)  not null,
    category      varchar(50)   not null,
    price         decimal(8, 2) not null check (price > 0 )
);

create table orders
(
    order_id      serial primary key,
    customer_id   int references customers (customer_id),
    restaurant_id int references restaurants (restaurant_id),
    order_date    date default now(),
    total_amount  decimal(10, 2) not null check (total_amount >= 0)
);

create table order_items
(
    order_item_id serial primary key,
    order_id      int references orders (order_id),
    item_id       int references menu_items (item_id),
    quantity      int check (quantity > 0),
    price         decimal(10, 2) not null check (price >= 0)
);

create table couriers
(
    courier_id serial primary key,
    full_name  varchar(100) not null,
    phone      varchar(20) unique check (phone ~ '^[0-9]+$'
) ,
vehicle_type varchar(20) default 'bicycle',
is_active boolean default true
);

create table deliveries
(
    delivery_id   serial primary key,
    order_id      int references orders (order_id),
    courier_id    int references couriers (courier_id),
    delivery_time timestamp,
    address       varchar(100) not null
);

create table reviews
(
    review_id   serial primary key,
    order_id    int references orders (order_id),
    rating      int check (rating between 1 and 5),
    review_date date default now()
);

create table promotions
(
    promo_id         serial primary key,
    code             varchar(30) unique not null,
    discount_percent int check (discount_percent between 1 and 50),
    valid_until      date               not null default now(),
    is_active        boolean                     default true
);

create table payments
(
    payment_id serial primary key,
    order_id   int references orders (order_id),
    amount     decimal(10, 2) not null,
    method     varchar(44) default 'card'
);



INSERT INTO restaraunts (name, cuisine_type, address, phone)
VALUES ('Пицца Мария', 'Итальянская', 'ул. Чуйкова 125', '996555123456'),
       ('Восток Дели', 'Азиатская', 'пр. Манаса 45', '996700987654'),
       ('Бургер Кинг', 'Фастфуд', 'ул. Московская 78', '996777456789'),
       ('Суши Мастер', 'Японская', 'ул. Жибек Жолу 32', '996550112233'),
       ('Шашлычная №1', 'Грузинская', 'ул. Советская 12', '996500998877');


INSERT INTO customers (full_name, phone, address, email)
VALUES ('Айтурган Алиев', '996555111222', 'ул. Токтогула 15, кв. 4', 'aiturgan@mail.com'),
       ('Мария Петрова', '996700333444', 'пр. Чынгыза Айтматова 89', 'maria.p@email.com'),
       ('Кутман Касымов', '996777555666', 'мкр. Алматы 3, дом 45', 'kutman@gmail.com'),
       ('Айгерим Садыкова', '996550777888', 'ул. Ленина 56, кв. 12', 'aigerim.s@mail.com'),
       ('Алексей Иванов', '996500999000', 'ул. Киевская 34', 'alex.i@email.com'),
       ('Гульнара Муратова', '996558887776', 'пр. Эркиндик 21', 'gulnara.m@mail.com');


INSERT INTO menu_items (restoraunt_id, name, category, price)
VALUES (1, 'Пепперони', 'Пицца', 550.00),
       (1, 'Маргарита', 'Пицца', 450.00),
       (2, 'Курица с овощами', 'Основные блюда', 680.00),
       (2, 'Рис жареный', 'Гарниры', 250.00),
       (3, 'Чизбургер', 'Бургеры', 320.00),
       (3, 'Картофель фри', 'Закуски', 180.00),
       (4, 'Филадельфия ролл', 'Суши', 890.00),
       (4, 'Калифорния ролл', 'Суши', 750.00);


INSERT INTO orders (customer_id, restoraunt_id, order_date, total_amount)
VALUES (1, 1, '2024-05-15', 1000.00),
       (2, 2, '2024-05-16', 930.00),
       (3, 3, '2024-05-17', 500.00),
       (4, 4, '2024-05-18', 1640.00),
       (5, 1, '2024-05-19', 450.00),
       (6, 2, '2024-05-20', 1360.00),
       (1, 3, '2024-05-21', 820.00);


INSERT INTO order_items (order_id, item_id, quantity, price)
VALUES (1, 1, 1, 550.00),
       (1, 2, 1, 450.00),
       (2, 3, 1, 680.00),
       (2, 4, 1, 250.00),
       (3, 5, 1, 320.00),
       (3, 6, 1, 180.00),
       (4, 7, 1, 890.00),
       (4, 8, 1, 750.00);


INSERT INTO couriers (full_name, phone, vehicle_type, is_active)
VALUES ('Тимур Сагынбаев', '996555444333', 'Велосипед', TRUE),
       ('Айгерим Кожомова', '996700666777', 'Мотоцикл', TRUE),
       ('Нурлан Усенов', '996777888999', 'Автомобиль', FALSE),
       ('Салтанат Абаева', '996550222111', 'Велосипед', TRUE),
       ('Данияр Беков', '996500333222', 'Мотоцикл', TRUE);


INSERT INTO deliveries (order_id, courier_id, delivery_time, address)
VALUES (1, 1, '14:30', 'ул. Токтогула 15, кв. 4'),
       (2, 2, '18:45', 'пр. Чынгыза Айтматова 89'),
       (3, 4, '20:15', 'мкр. Алматы 3, дом 45'),
       (4, 5, '12:00', 'ул. Ленина 56, кв. 12'),
       (5, 1, '19:30', 'ул. Киевская 34'),
       (6, 2, '21:00', 'пр. Эркиндик 21');


INSERT INTO reviews (order_id, rating, review_date)
VALUES (1, 5, '2024-05-15'),
       (2, 4, '2024-05-16'),
       (3, 3, '2024-05-17'),
       (4, 5, '2024-05-18'),
       (5, 4, '2024-05-19'),
       (6, 5, '2024-05-20'),
       (7, 4, '2024-05-21');


INSERT INTO promotions (code, discount_percent, valid_until, is_active)
VALUES ('SUMMER2024', 15, '2024-08-31', TRUE),
       ('FIRSTORDER', 20, '2024-12-31', TRUE),
       ('WEEKENDSALE', 10, '2024-05-25', TRUE),
       ('LOYALTY10', 10, '2024-06-30', TRUE),
       ('BIRTHDAY', 25, '2024-12-31', FALSE);


INSERT INTO payments (order_id, amount, method)
VALUES (1, 1000.00, 'card'),
       (2, 930.00, 'cash'),
       (3, 500.00, 'card'),
       (4, 1640.00, 'card'),
       (5, 450.00, 'cash'),
       (6, 1360.00, 'card'),
       (7, 820.00, 'card');




