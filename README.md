# 🚗 Easy Car Rental — Relational Database Management System

A fully normalized MySQL database designed for a car rental business in Niagara Falls, Ontario. The project models the full operational scope of a rental company — vehicles, customers, staff, rentals, invoices, promotions, insurance, and maintenance — through **11 interconnected tables** and supports day-to-day operations with **19 business-ready SQL queries**.

> **Academic context:** Final project for *SQL Databases (CPSC-500-1)* at the University of Niagara Falls, Canada — March 2025. Group project completed with teammates (see [Team](#-team)).

---

## 📌 Project Overview

The database supports a fictional rental company, *Easy Car Rentals*, with four core objectives:

- **Data management** — centralized records for cars, customers, rentals, promotions, and finances
- **Operational insights** — real-time vehicle availability, rental trends, and revenue reporting
- **Scalability** — schema designed to accommodate new vehicle classes, promotions, and business expansion
- **Data integrity** — referential integrity enforced through primary and foreign key constraints across all relationships

---

## 🗂️ Database Schema

The schema consists of **11 tables** with carefully designed relationships:

| Table | Purpose |
|---|---|
| `car` | Vehicle inventory with brand, model, daily rate, and status |
| `car_type` | Sedan / SUV / Truck classification |
| `customer` | Customer master records |
| `staff` | Employee records with role-based access |
| `rental` | Rental transactions linking customer ↔ car ↔ staff |
| `invoice` | Financial transactions for both rentals and maintenance |
| `promotion` | Discount campaigns tied to specific cars or car types |
| `maintenance` | Service history per vehicle |
| `insurance` | Insurance plan catalog (Basic → Platinum) |
| `rental_insurance` | Many-to-many junction between rentals and insurance plans |
| `company_info` | Standalone metadata about the company |

### Entity Relationship Diagram

![Entity Relationship Diagram](docs/ERD.png)

### Key Relationships

- **`car → car_type`** — Many-to-One *(many cars belong to one type)*
- **`rental → customer`** — Many-to-One
- **`rental → car`** — Many-to-One
- **`rental → staff`** — Many-to-One *(each rental handled by one staff member)*
- **`invoice → rental`** / **`invoice → maintenance`** — Optional One-to-One
- **`rental_insurance`** — Many-to-Many junction between `rental` and `insurance`
- **`promotion → car`** / **`promotion → car_type`** — Optional Many-to-One

---

## ⚙️ Operations Implemented

The repository includes **19 production-ready SQL queries** covering daily and monthly operations:

**Reporting & Analytics**
1. Check active promotions and associated cars
2. Cars to be returned today
3. Currently rented cars
4. Available cars for rent
5. Monthly revenue
6. Most rented cars this month
7. Most rented cars of all time
8. Top customers by rental count
9. Unpaid invoices
10. Daily income report (rolling 7-day)

**Transactional Operations**

11. Record a new rental *(insert + update car status)*
12. Process a rental return *(complete + free up car)*
13. Mark invoice as paid
14. Add a promotion
15. Delete a promotion
16. Extend a promotion period
17. Add a new car to inventory
18. Remove a car from inventory
19. Record a car maintenance event

Each query is documented with sample output in the [project report](docs/Project_Report.pdf).

📊 **For a visual walkthrough of the design and implementation**, see the [project presentation](docs/Project_Presentation.pdf).

---

## 🚀 How to Run This Project

### Prerequisites
- MySQL 8.0 or higher
- A SQL client (MySQL Workbench, DBeaver, or the `mysql` CLI)

### 1. Restore the database
Open MySQL and run the dump file — this creates the `easy_car_rental` schema and populates all tables with sample data:

```bash
mysql -u your_username -p < sql/easy_car_rental_dump.sql
```

Or from inside MySQL Workbench: **Server → Data Import → Import from Self-Contained File** → select `sql/easy_car_rental_dump.sql`.

### 2. Run the operational queries
```bash
mysql -u your_username -p easy_car_rental < sql/operations.sql
```

Or open `sql/operations.sql` in your SQL client and run any query individually.

### 3. Sample data included
- **50 cars** across Toyota, Honda, Ford, Nissan, Chevrolet (Sedan / SUV / Truck)
- **42 customers**, **10 staff**, **5 insurance plans**, **14 active promotions**
- **80+ rental transactions**, **83 maintenance records**, **150+ invoices**

---

## 📁 Repository Structure

```
car-rental-management-system/
├── README.md
├── LICENSE
├── .gitignore
├── sql/
│   ├── easy_car_rental_dump.sql      # Full schema + sample data
│   └── operations.sql                 # 19 business queries
└── docs/
    ├── ERD.png                        # Entity Relationship Diagram
    ├── Project_Report.pdf             # Full design document
    ├── Project_Presentation.pdf       # Slide deck (PDF — previews on GitHub)
    └── Project_Presentation.pptx      # Slide deck (editable PowerPoint)
```

---

## 🛠️ Tech Stack

- **Database:** MySQL 8.0
- **Design tools:** MySQL Workbench (schema & ERD)
- **Concepts:** Relational design, normalization (3NF), referential integrity, transactional SQL, aggregate reporting

---

## 💡 Key Learnings

- Translating real-world business requirements into a normalized relational schema
- Designing junction tables for many-to-many relationships (`rental_insurance`)
- Handling optional foreign keys for shared invoice flows (rental *or* maintenance)
- Writing analytical SQL using joins, aggregates, date functions, and subqueries
- Distinguishing read-only reporting queries from transactional state-changing operations

---

## 👥 Team

This was a **group project** completed as part of *SQL Databases (CPSC-500-1)*:

- Hilfritz Camallere
- **Shraddha Ginoya** *(this repository owner)*
- Rushil Jani
- Akash Joy

**Instructor:** Professor Sundus Shanef — University of Niagara Falls, Canada

---

## 📄 License

This project is released under the [MIT License](LICENSE). The sample data is entirely synthetic.

---

## 📬 Contact

**Shraddha Ginoya** — Data Analytics M.S. candidate
🔗 [LinkedIn](https://www.linkedin.com/in/shraddha-ginoya/) • 📧 shraddhaginoya09@gmail.com
