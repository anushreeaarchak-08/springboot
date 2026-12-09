<img width="1900" height="967" alt="Screenshot 2026-12-03 193740" src="https://github.com/user-attachments/assets/621264c2-958e-47af-b791-c5a5f999ac85" />
# Hospital Management System (Spring Boot + H2)

  ## Hospital Management System

A full-stack web application developed using **Java Spring Boot** to manage hospital patient records efficiently. It provides features to add, view, update, and delete patient details, search patient records, and generate reports based on admission dates, diseases, and assigned doctors.

The application includes an interactive dashboard to display patient statistics and doctor-wise patient counts. It uses **Spring Boot REST APIs, Spring Data JPA, and H2 Database** for backend operations, with HTML, CSS, Bootstrap, and JavaScript for the frontend.

**Technologies Used:** Java 21, Spring Boot, Spring Data JPA, REST API, H2 Database, MySQL, HTML, CSS, Bootstrap, JavaScript, Maven.
# Hospital Management System (Spring Boot + H2)

## Project Overview
A beginner-friendly full-stack web application for managing hospital patient records.
Backend: Spring Boot REST API with an embedded, **persistent H2 file database** (no MySQL or other install needed).
Frontend: HTML, CSS, Bootstrap 5 and vanilla JavaScript using the Fetch API.

## Features
- Add, view, update and delete patients (no page refresh) with auto-generated `PatientID`
- Doctor selection dropdown across Add Patient, Edit Patient, and Reports
- Disease / Ailment dropdown with an **Other** option to enter a custom disease name when not listed
- Search patient by Patient ID (with strict positive integer validation)
- Filter by admission date range
- Search by disease / ailment (dropdown or custom keyword, case-insensitive)
- Search by assigned doctor (dropdown, case-insensitive)
- Doctor-wise patient count
- Dashboard: Total Patients, Admitted Today, Number of Doctors, Recent Admissions
- Backend and frontend validation with clear messages

## Technologies
Java 21 · Spring Boot 3.5.7 · Spring Web · Spring Data JPA · H2 · Maven · HTML5 · CSS3 · Bootstrap 5 · JavaScript (Fetch API) · JUnit 5

## Java Requirements
- JDK 21 (check with `java -version`)
- Maven 3.9+ (or Eclipse's built-in Maven)
- Internet access for the first Maven build (dependencies) and for Bootstrap (loaded from a CDN)

## Project Structure
```
HospitalManagementSystem/
├── pom.xml
├── README.md
└── src/
    ├── main/
    │   ├── java/com/example/hospitalmanagement/
    │   │   ├── HospitalManagementApplication.java
    │   │   ├── controller/PatientController.java
    │   │   ├── dto/PatientDTO.java
    │   │   ├── entity/Patient.java
    │   │   ├── exception/ResourceNotFoundException.java
    │   │   ├── exception/GlobalExceptionHandler.java
    │   │   ├── repository/PatientRepository.java
    │   │   ├── service/PatientService.java
    │   │   └── service/PatientServiceImpl.java
    │   └── resources/
    │       ├── application.properties
    │       └── static/ (index.html, css/style.css, js/app.js)
    └── test/java/com/example/hospitalmanagement/
        ├── PatientRepositoryTest.java
        ├── PatientApiTest.java
        └── PatientServiceImplTest.java
```

## Import into Eclipse
1. Unzip `HospitalManagementSystem.zip`.
2. **File → Import → Maven → Existing Maven Projects**.
3. Browse to the `HospitalManagementSystem` folder → **Finish**.
4. Wait for dependencies to download. If you see red markers: right-click the project → **Maven → Update Project** (tick *Force Update*).
5. Make sure the project uses JDK 21 (Project → Properties → Java Compiler).

## How to Run
- Eclipse: right-click `HospitalManagementApplication.java` → **Run As → Java Application**.
- Command line:
  ```
  cd HospitalManagementSystem
  mvn spring-boot:run
  ```
Open **http://localhost:8082**.

Run the tests: `mvn test` (they use a separate in-memory H2 database and never touch your real data).

## H2 Database Details
- Type: persistent file database, stored in the `data/` folder created in the directory you start the app from
  (`data/hospitaldb.mv.db`). Records survive restarts. Delete the `data/` folder to start fresh.
- JDBC URL: `jdbc:h2:file:./data/hospitaldb`
- Username: `sa` · Password: *(empty)*
- The `Patients` table is created automatically (`spring.jpa.hibernate.ddl-auto=update`).
- Tip: if you run from Eclipse the data folder is inside the project folder; if you run a jar from another folder, a new `data/` is created there.

## H2 Console
1. Start the application.
2. Open **http://localhost:8082/h2-console**
3. Enter JDBC URL `jdbc:h2:file:./data/hospitaldb`, user `sa`, empty password → **Connect**.
   (Connect while the app is running; the console uses the app's own database.)
4. Try: `SELECT * FROM Patients;`

## REST API
Base URL: `http://localhost:8082/api/v1/patients`

| Operation | Method | Endpoint | Success |
|---|---|---|---|
| Add patient | POST | `/api/v1/patients` | 201 |
| List patients | GET | `/api/v1/patients` | 200 |
| Get patient | GET | `/api/v1/patients/{patientId}` | 200 (404 if missing) |
| Update patient | PUT | `/api/v1/patients/{patientId}` | 200 (404 if missing) |
| Delete patient (requires confirmation) | DELETE | `/api/v1/patients/{patientId}?confirm=true` | 204 (409 if `confirm=true` omitted, 404 if missing) |
| Admission report | GET | `/api/v1/patients/reports/admissions?start=2025-01-01&end=2025-03-31` | 200 |
| Ailment report | GET | `/api/v1/patients/reports/ailment?ailment=fever` | 200 |
| Doctor report | GET | `/api/v1/patients/reports/doctor?doctor=Dr.%20Sharma` | 200 |
| Doctor-wise count | GET | `/api/v1/patients/reports/doctor-count` | 200 |

Validation errors and bad parameters return **400**.

### Validation rules
Name required (max 100) · Age 0–120 · Gender Male/Female/Other · Admission date required, not in the future · Ailment required · Assigned doctor required.

### Sample JSON request (POST / PUT)
```json
{
  "patientName": "Ravi Kumar",
  "age": 45,
  "gender": "Male",
  "admissionDate": "2025-01-10",
  "ailment": "Diabetes",
  "assignedDoctor": "Dr. Sharma"
}
```
### Sample response (201)
```json
{ "patientId": 1, "patientName": "Ravi Kumar", "age": 45, "gender": "Male",
  "admissionDate": "2025-01-10", "ailment": "Diabetes", "assignedDoctor": "Dr. Sharma" }
```
### Doctor-wise count response
```json
[ { "doctor": "Dr. Mehta", "patientCount": 1 }, { "doctor": "Dr. Sharma", "patientCount": 2 } ]
```
### Sample validation error (400)
```json
{ "timestamp": "2025-03-01T10:15:30", "status": 400, "error": "Bad Request",
  "message": "Validation failed", "details": { "age": "Age must be at most 120" } }
```

### curl examples
```
curl -X POST http://localhost:8082/api/v1/patients -H "Content-Type: application/json" \
  -d '{"patientName":"Test","age":30,"gender":"Female","admissionDate":"2025-01-10","ailment":"Cold","assignedDoctor":"Dr. Iyer"}'
curl http://localhost:8082/api/v1/patients
# Without confirmation -> returns 409 Conflict asking for confirmation
curl -i -X DELETE http://localhost:8082/api/v1/patients/1
# With confirmation -> deletes patient and returns 204 No Content
curl -i -X DELETE "http://localhost:8082/api/v1/patients/1?confirm=true"
curl http://localhost:8082/api/v1/patients/reports/doctor-count
```



 

 <img width="1900" height="967" alt="Screenshot 2026-12-03 193740" src="https://github.com/user-attachments/assets/6a44a916-d7d0-4105-afc2-1ad6816bf545" />




 

<img width="1906" height="968" alt="Screenshot 2026-12-03 193755" src="https://github.com/user-attachments/assets/74230d6c-232e-45c8-a205-45fedf0af332" />



<img width="1906" height="968" alt="Screenshot 2026-12-03 193755" src="https://github.com/user-attachments/assets/e1a645e4-5fb0-425a-997e-bf5e6bb868b8" />
<img width="1900" height="967" alt="Screenshot 2026-12-03 193740" src="https://github.com/user-attachments/assets/f8de7c6a-8d15-4de5-8f55-8c47f799541b" />
<img width="1885" height="1003" alt="Screenshot 2026-12-03 193818" src="https://github.com/user-attachments/assets/5844894c-7a04-4341-90ec-9885537859f2" />
