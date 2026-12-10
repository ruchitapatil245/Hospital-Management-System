Hospital Management System

A console-based Hospital Management System developed using Core Java, Object-Oriented Programming (OOP), JDBC, and MySQL. This project helps manage patient records, doctor information, and hospital appointments through a menu-driven interface.

Technologies Used

- Java
- Object-Oriented Programming (OOP)
- JDBC (Java Database Connectivity)
- MySQL
- Eclipse IDE

Features

1. Patient Management

- Add new patient records.
- View patient details.
- Search patient records.
- Delete patient records.

2. Doctor Management

- Manage doctor information.
- Store and retrieve doctor details.

3. Appointment Management

- Book appointments for patients.
- View appointment details.
- Display appointment information using Patient ID and Doctor ID.
- Maintain relationships between patients, doctors, and appointments.

Database

Database Name: "hospital_db"

The project uses MySQL to store and manage hospital information.

Main database tables:

- Patient
- Doctor
- Appointment

Foreign key relationships are used to maintain connections between patients, doctors, and appointments.

Concepts Implemented

- Classes and Objects
- Encapsulation
- Constructors
- Inheritance and Polymorphism
- JDBC Connectivity
- PreparedStatement
- ResultSet
- SQL Queries
- Joins
- Foreign Keys
- CRUD Operations
- Menu-driven programming

Project Structure

Hospital-Management-System/
│
├── src/
│   └── practice/
│       ├── Patient.java
│       ├── PatientDAO.java
│       ├── Doctor.java
│       ├── DoctorDAO.java
│       ├── Appointment.java
│       ├── AppointmentDAO.java
│       ├── DBConnection.java
│       └── Hospitalmanagement.java
│
├── .classpath
├── .project
└── README.md

How to Run the Project

1. Clone or download this repository.
2. Open Eclipse IDE.
3. Import the project as an existing Java project.
4. Create a MySQL database named "hospital_db".
5. Create the required tables and configure their relationships.
6. Configure your MySQL connection details in "DBConnection.java".
7. Add the MySQL JDBC Connector to the project.
8. Run "Hospitalmanagement.java" as a Java Application.

Future Improvements

- Billing Management
- Improved user interface
- Additional hospital management functionalities

---

Developed using Java, JDBC and MySQL.
