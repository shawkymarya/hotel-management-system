create database Hotel_System;

create table HOTEL (
    id int primary key,
    name varchar(200) not null,
    city varchar(100),
    address varchar(100),
    state varchar(100),
    manager_id int
);

create table ROOM (
    id int primary key,
    type varchar(50),
    price decimal(10, 2),
    hotel_id int,
    foreign key (hotel_id) references HOTEL(id) ON DELETE CASCADE
);


create table GUEST (
    id int primary key,
    name varchar(200) not null,
    phone varchar(20) unique,
    email varchar(100) unique
);

create table RESERVATION (
    id int primary key,
    check_in_date date not null,
    check_out_date date not null,
    status varchar(50),
    guest_id int,
    room_id int,
    foreign key (guest_id) references GUEST(id) ON DELETE CASCADE,
    foreign key (room_id) references ROOM(id) ON DELETE CASCADE
);

create table EMPLOYEE (
    id int primary key,
    name varchar(200) not null,
    position varchar(100),
    hotel_id int,
    foreign key (hotel_id) references HOTEL(id)
);

alter table HOTEL 
add foreign key (manager_id) references EMPLOYEE(id);


create table PAYMENT (
    reservation_id int,
    payment_number int,
    amount decimal(10, 2) not null,
    payment_date date,
    payment_method varchar(50),
    primary key (reservation_id, payment_number),
    foreign key (reservation_id) references RESERVATION(id) ON DELETE CASCADE
);


INSERT INTO HOTEL (id, name, city, address, state, manager_id) VALUES
(101, 'Grand Nile Tower', 'Cairo', 'Garden City', 'Cairo', NULL),
(102, 'Sheraton Montazah', 'Alexandria', 'Corniche Road', 'Alexandria', NULL);

INSERT INTO ROOM (id, type, price, hotel_id) VALUES
(201, 'Single', 1500.00, 101),
(202, 'Double', 2500.00, 101),
(203, 'Suite', 5000.00, 102),
(204, 'Double', 2200.00, 102);

INSERT INTO GUEST (id, name, phone, email) VALUES
(1, 'Ahmed Ali', '01012345678', 'ahmed@email.com'),
(2, 'Sara Hassan', '01198765432', 'sara@email.com'),
(3, 'Mona Zaki', '01255544433', 'mona@email.com');

INSERT INTO RESERVATION (id, check_in_date, check_out_date, status, guest_id, room_id) VALUES
(1001, '2026-05-01', '2026-05-05', 'Confirmed', 1, 201),
(1002, '2026-06-10', '2026-06-15', 'Pending', 2, 203),
(1003, '2026-07-20', '2026-07-22', 'Cancelled', 3, 202);

INSERT INTO EMPLOYEE (id, name, position, hotel_id) VALUES
(501, 'Khaled Mansour', 'General Manager', 101),
(502, 'Omar Reda', 'Receptionist', 101),
(503, 'Laila Fouad', 'General Manager', 102),
(504, 'Hany Samir', 'Housekeeping', 102);

update HOTEL
set manager_id = 501
where id = 101;

update HOTEL
set manager_id = 503
where id = 102;


INSERT INTO PAYMENT (reservation_id, payment_number, amount, payment_date, payment_method) VALUES
(1001, 1, 750.00, '2026-04-15', 'Credit Card'),
(1001, 2, 750.00, '2026-05-01', 'Cash'),
(1002, 1, 5000.00, '2026-06-01', 'Online Transfer');

select * from GUEST;
select * from HOTEL;
select * from ROOM;
select * from RESERVATION;
select * from EMPLOYEE;
select * from PAYMENT;

select * from ROOM 
where price between 2500 and 5000;

select R.id, G.name, R.status
from RESERVATION R
inner join GUEST G 
on R.guest_id = G.id;

select H.name, E.name as Manager
from HOTEL H
left join EMPLOYEE E 
on H.manager_id = E.id;

select H.name as Hotel_name, E.name as Employee_name
from HOTEL H
right join EMPLOYEE E
on H.manager_id = E.id;

select count(*) as Total_Guests
from GUEST;

select sum(amount) as Total_Payments
from PAYMENT;

select avg(price) as Avg_Room_Price
from ROOM;

select max(amount) as Largest_Payment, min(amount) as Smallest_Payment 
from PAYMENT;

select reservation_id, sum(amount) as Total_Amount
from PAYMENT
group by reservation_id;
