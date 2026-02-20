# Part A: Hospital Database Design

## 1. Entity-Relationship (ER) Diagram

### Entities and Relationships

Based on the scenario, the following entities and relationships are identified:

1.  **Department**:
    *   Attributes: `DepartmentID` (PK), `DepartmentName`, `FloorNumber`.
    *   Relationships:
        *   Has many Doctors (Doctors work in Departments).
        *   Has many Staff (Staff assigned to Departments).

2.  **Doctor**:
    *   Attributes: `DoctorID` (PK), `FullName`, `Specialization`, `AcademicRank`.
    *   Relationships:
        *   Works in many Departments (Many-to-Many).
        *   Has many Appointments (One-to-Many).

3.  **Patient**:
    *   Attributes: `PatientID` (PK), `Name`, `DateOfBirth`, `ContactDetails`.
    *   Relationships:
        *   Books many Appointments (One-to-Many).
        *   Receives many Treatments (Many-to-Many through Appointments).

4.  **Appointment**:
    *   Attributes: `AppointmentID` (PK), `Date`, `Time`, `Purpose`, `Status` (extended), `Feedback` (extended).
    *   Relationships:
        *   Belongs to one Patient.
        *   Belongs to one Doctor.
        *   Includes many Treatments (Many-to-Many).

5.  **Treatment**:
    *   Attributes: `TreatmentID` (PK), `Name`, `Description`, `Cost`.
    *   Relationships:
        *   Administered in many Appointments.

6.  **Staff**:
    *   Attributes: `StaffID` (PK), `Name`, `Role`.
    *   Relationships:
        *   Assigned to many Departments (Many-to-Many).

7.  **Prescription** (Extended Requirement):
    *   Attributes: `PrescriptionID` (PK), `MedicationName`, `Dosage`.
    *   Relationships:
        *   Linked to Treatments/Appointments.

### ER Diagram (Mermaid)

```mermaid
erDiagram
    DEPARTMENT ||--|{ WORKS_IN : "has doctors"
    DOCTOR }|--|| WORKS_IN : "works in"
    DEPARTMENT ||--|{ STAFF_ASSIGNMENT : "has staff"
    STAFF }|--|| STAFF_ASSIGNMENT : "assigned to"
    
    DOCTOR ||--o{ APPOINTMENT : "attends"
    PATIENT ||--o{ APPOINTMENT : "books"
    
    APPOINTMENT ||--|{ APPOINTMENT_TREATMENT : "includes"
    TREATMENT ||--o{ APPOINTMENT_TREATMENT : "administered in"
    
    DEPARTMENT {
        int DepartmentID PK
        string DepartmentName
        int FloorNumber
    }
    
    DOCTOR {
        int DoctorID PK
        string FullName
        string Specialization
        string AcademicRank
    }
    
    PATIENT {
        int PatientID PK
        string Name
        date DateOfBirth
        string ContactDetails
    }
    
    APPOINTMENT {
        int AppointmentID PK
        date Date
        time Time
        string Purpose
        string Status
        string Feedback
        int PatientID FK
        int DoctorID FK
    }
    
    TREATMENT {
        int TreatmentID PK
        string Name
        string Description
        decimal Cost
    }
    
    STAFF {
        int StaffID PK
        string Name
        string Role
    }
    
    WORKS_IN {
        int DoctorID PK, FK
        int DepartmentID PK, FK
    }

    STAFF_ASSIGNMENT {
        int StaffID PK, FK
        int DepartmentID PK, FK
        date StartDate
        date EndDate
    }

    APPOINTMENT_TREATMENT {
        int AppointmentID PK, FK
        int TreatmentID PK, FK
    }
```

## 2. Relational Schema Generation

### Normalized Tables

1.  **Department**
    *   `DepartmentID` (PK, INT)
    *   `DepartmentName` (VARCHAR)
    *   `FloorNumber` (INT)

2.  **Doctor**
    *   `DoctorID` (PK, INT)
    *   `FullName` (VARCHAR)
    *   `Specialization` (VARCHAR)
    *   `AcademicRank` (VARCHAR)

3.  **Patient**
    *   `PatientID` (PK, INT)
    *   `Name` (VARCHAR)
    *   `DateOfBirth` (DATE)
    *   `ContactDetails` (VARCHAR) - *Ideally decomposed in further normalization (Phone, Email, Address).*

4.  **Staff**
    *   `StaffID` (PK, INT)
    *   `Name` (VARCHAR)
    *   `Role` (VARCHAR)

5.  **Treatment**
    *   `TreatmentID` (PK, INT)
    *   `Name` (VARCHAR)
    *   `Description` (TEXT)
    *   `Cost` (DECIMAL)

6.  **Appointment**
    *   `AppointmentID` (PK, INT)
    *   `PatientID` (FK, INT) -> Patient(PatientID)
    *   `DoctorID` (FK, INT) -> Doctor(DoctorID)
    *   `Date` (DATE)
    *   `Time` (TIME)
    *   `Purpose` (VARCHAR)
    *   `Status` (VARCHAR) - *Extended*
    *   `Feedback` (TEXT) - *Extended*

7.  **Doctor_Department** (Associative Entity for Many-to-Many)
    *   `DoctorID` (PK, FK, INT) -> Doctor(DoctorID)
    *   `DepartmentID` (PK, FK, INT) -> Department(DepartmentID)

8.  **Staff_Department_Assignment** (Associative Entity for Many-to-Many)
    *   `AssignmentID` (PK, INT) - *Surrogate key useful for tracking history*
    *   `StaffID` (FK, INT) -> Staff(StaffID)
    *   `DepartmentID` (FK, INT) -> Department(DepartmentID)
    *   `StartDate` (DATE)
    *   `EndDate` (DATE, Nullable)

9.  **Appointment_Treatment** (Associative Entity for Many-to-Many)
    *   `AppointmentID` (PK, FK, INT) -> Appointment(AppointmentID)
    *   `TreatmentID` (PK, FK, INT) -> Treatment(TreatmentID)

### Conversion Process & Rationale

1.  **Entity Identification**: Mapped main nouns (Doctor, Patient, Department, etc.) to entities.
2.  **Normalization**: Ensure 1NF (atomic values), 2NF (remove partial dependencies), and 3NF (remove transitive dependencies).
    *   *Example*: Doctor attributes depend only on `DoctorID`.
3.  **Many-to-Many Relationships**:
    *   **Doctors <-> Departments**: A doctor works in multiple departments, and a department has multiple doctors. Created `Doctor_Department` bridge table.
    *   **Staff <-> Departments**: Staff can be assigned to multiple departments over time. Created `Staff_Department_Assignment` table including `StartDate` and `EndDate`.
    *   **Appointments <-> Treatments**: An appointment can involve multiple treatments, and a treatment type is used in many appointments. Created `Appointment_Treatment` bridge table.
4.  **Referential Integrity**: Enforced using Foreign Keys (FK). For example, `Appointment` references existing `PatientID` and `DoctorID`.
