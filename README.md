# 🏨 Hotel Reservation System Database

A fully designed relational database system for managing hotel operations, built using database design principles including ER modeling, mapping, and normalization up to Third Normal Form (3NF).

---

## 📌 Overview

The **Hotel Reservation System** is designed to manage:

* Hotels and their locations
* Rooms and pricing
* Guests and reservations
* Payments (implemented as a weak entity)
* Employees and management structure

---

## 🎯 Objectives

* Design a complete **Entity-Relationship Diagram (ERD)**
* Convert ERD into a **Relational Schema**
* Implement the database using **MySQL**
* Perform data retrieval using **SQL queries**
* Apply **Normalization up to 3NF**

---

## 🧩 System Components

### 🏨 Hotel

Stores hotel information including name and location.

### 🛏️ Room

Represents rooms within each hotel, including type and price.

### 👤 Guest

Stores guest personal information.

### 📅 Reservation

Represents bookings made by guests for rooms.

### 💳 Payment (Weak Entity)

Stores payment details for reservations and depends on Reservation for existence.

### 👨‍💼 Employee

Represents staff working in hotels.

### 👔 Manager

Each hotel has exactly one manager (Employee).

---

## 🗂️ Project Structure

```bash
Database-Project/
│── README.md
│── hotel_system.sql 
│
├── docs/
│   │── case-study.md
│   │── mapping.md
│   │── normalization.md
│
├── diagrams/
│   │── ERD.png
│   │── relational-schema.png
│
└──
```

---

## 🗂️ Database Schema

The system consists of the following tables:

* HOTEL
* ROOM
* GUEST
* RESERVATION
* EMPLOYEE
* PAYMENT

> PAYMENT is implemented as a **Weak Entity** using a composite primary key.

---

## 🔗 Relationships

* Hotel → Room (1:M)
* Hotel → Employee (1:M)
* Employee → Hotel (Manager) (1:1)
* Guest → Reservation (1:M)
* Room → Reservation (1:M)
* Reservation → Payment (1:M)

---

## 🧱 Normalization

The database is normalized up to **Third Normal Form (3NF)**:

* ✔️ 1NF: Atomic attributes
* ✔️ 2NF: No partial dependency
* ✔️ 3NF: No transitive dependency

---

## 💻 SQL Implementation

The database is implemented using **MySQL**, including:

* Table creation
* Primary and Foreign Keys
* Constraints and relationships

---

## 🔍 Sample Queries

The system supports:

* SELECT statements
* INNER JOIN
* LEFT JOIN
* Aggregate functions (SUM, COUNT)
* GROUP BY and HAVING

---

## 🚀 Key Features

* Clean relational design
* Weak entity implementation
* Real-world modeling
* Scalable structure

---

## 👨‍💻 Author

**Shawky Mohamed**
---
