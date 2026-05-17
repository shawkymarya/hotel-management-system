# 🗂️ Relational Schema (Mapping)

## 🏨 HOTEL

HOTEL (
id PRIMARY KEY,
name,
city,
address,
state,
manager_id FOREIGN KEY → EMPLOYEE(id)
)

---

## 🛏️ ROOM

ROOM (
id PRIMARY KEY,
type,
price,
hotel_id FOREIGN KEY → HOTEL(id)
)

---

## 👤 GUEST

GUEST (
id PRIMARY KEY,
name,
phone,
email
)

---

## 📅 RESERVATION

RESERVATION (
id PRIMARY KEY,
check_in_date,
check_out_date,
status,
guest_id FOREIGN KEY → GUEST(id),
room_id FOREIGN KEY → ROOM(id)
)

---

## 👨‍💼 EMPLOYEE

EMPLOYEE (
id PRIMARY KEY,
name,
position,
hotel_id FOREIGN KEY → HOTEL(id)
)

---

## 💳 PAYMENT (Weak Entity)

PAYMENT (
reservation_id,
payment_number,
amount,
payment_date,
payment_method,

```
PRIMARY KEY (reservation_id, payment_number),
FOREIGN KEY (reservation_id) → RESERVATION(id)
```

)

---

# 📌 Notes

* PAYMENT is a **Weak Entity**
* Primary Key of PAYMENT is a **Composite Key**
* All relationships are enforced using **Foreign Keys**
* Manager relationship is represented using:

  * `manager_id` in HOTEL → references EMPLOYEE(id)
