CREATE TABLE Patients (
    patient_id INTEGER PRIMARY KEY,
    date_of_birth TEXT NOT NULL,
    sex TEXT NOT NULL,
    home_region TEXT NOT NULL,
    created_at TEXT NOT NULL
);

CREATE TABLE Departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE,
    service_type TEXT NOT NULL,
    active_flag INTEGER NOT NULL CHECK (active_flag IN (0, 1))
);

CREATE TABLE ProviderPositions (
   position_id INTEGER PRIMARY KEY, 
   department_id INTEGER NOT NULL,
   authorized_fte REAL NOT NULL,
   role TEXT NOT NULL,
   position_start_date TEXT NOT NULL,
   position_end_date TEXT,
   CHECK (authorized_fte = 1.0),
   FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Providers (
    provider_id INTEGER PRIMARY KEY,
    position_id INTEGER NOT NULL,
    role TEXT NOT NULL,
    employment_start_date TEXT NOT NULL,
    employment_end_date TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (position_id) REFERENCES ProviderPositions(position_id)
);

CREATE TABLE Appointments (
    appointment_id INTEGER PRIMARY KEY, 
    patient_id INTEGER NOT NULL,
    department_id INTEGER NOT NULL,
    scheduled_at TEXT NOT NULL,
    status TEXT NOT NULL,
    cancelled_at TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Visits (
    visit_id INTEGER PRIMARY KEY,
    patient_id INTEGER NOT NULL,
    department_id INTEGER NOT NULL,
    provider_id INTEGER,
    appointment_id INTEGER,
    visit_type TEXT NOT NULL,
    arrival_at TEXT NOT NULL,
    provider_seen_at TEXT,
    discharge_at TEXT NOT NULL,
    arrival_local_date TEXT NOT NULL,
    disposition TEXT NOT NULL,
    mental_health_flag INTEGER NOT NULL,
    created_at TEXT NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (provider_id) REFERENCES Providers(provider_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);