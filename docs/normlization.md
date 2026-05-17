# 📊 Normalization

## 📌 Overview

The database schema for the **Hotel Reservation System** has been normalized to eliminate redundancy and ensure data integrity.
The design follows normalization rules up to **Third Normal Form (3NF)**.

---

# 🔹 First Normal Form (1NF)

### Rule:

* All attributes must be atomic (no repeating groups or multi-valued attributes).

### Application:

* All tables contain atomic values.
* Each entity (Hotel, Room, Guest, etc.) is stored in a separate table.

✔️ All tables satisfy **1NF**

---

# 🔹 Second Normal Form (2NF)

### Rule:

* The table must be in 1NF.
* No partial dependency on a composite key.

### Application:

* All tables have a single primary key, except:

## 💳 PAYMENT

* Primary Key = (reservation_id, payment_number)

✔️ Other attributes:

* amount
* payment_date
* payment_method

👉 These attributes depend on the entire composite key, not part of it.

✔️ No partial dependency → **2NF satisfied**

---

# 🔹 Third Normal Form (3NF)

### Rule:

* The table must be in 2NF.
* No transitive dependency.

### Application:

## 🏨 HOTEL

* Attributes (name, city, address, state) depend only on `id`.

---

## 🛏️ ROOM

* All attributes depend only on `room_id`.

---

## 👤 GUEST

* All attributes depend only on `id`.

---

## 📅 RESERVATION

* All attributes depend only on `id`.
* No indirect dependencies.

---

## 👨‍💼 EMPLOYEE

* All attributes depend only on `id`.
* `hotel_id` is a foreign key, not a transitive dependency.

---

## 💳 PAYMENT

* All attributes depend on the composite key
  (`reservation_id`, `payment_number`)
* No transitive dependency.

---

# ✅ Final Result

All tables satisfy:

* **1NF ✔️**
* **2NF ✔️**
* **3NF ✔️**

---

# 🎯 Conclusion

The database is fully normalized up to **Third Normal Form (3NF)**, ensuring:

* Minimal redundancy
* No update anomalies
* Improved data consistency
* Efficient and scalable design

---
