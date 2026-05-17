Problem: Hotel Reservation System

Prepare an E-R diagram for a Hotel Reservation System. The following describes the system:

• The hotel system includes a number of hotels located in different cities.
Attributes of hotel include id and name.
Each hotel has a location that consists of City, State, and Address.

• Each hotel contains one or more rooms.
Attributes of room include id, type, and price.
Each room must belong to one (and only one) hotel, while a hotel can have many rooms.

• The system stores information about guests.
Attributes of guest include id, name, Phone, and Email.

• A guest can make one or more reservations, and each reservation is made by one (and only one) guest.
Attributes of reservation include id, Check_in_Date, Check_out_Date, and Status.

• Each reservation is associated with one room, and a room can have zero or many reservations over time.

• The system records payments for reservations.
Each reservation can have one or more payments, and each payment is associated with only one reservation.

Payment depends on Reservation for its existence.

Attributes of payment include Payment_Number, Amount, Payment_Date, Payment_Method

• Each hotel employs a number of employees.
Attributes of employee include id, name, and Position.
Each employee must work in one hotel, while a hotel must have many employees.

• For each hotel, there is exactly one employee assigned as a manager.
A manager manages only one hotel and cannot manage multiple hotels at the same time.
