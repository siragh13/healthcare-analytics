import sqlite3
import pytest 

def test_foreign_keys_enabled():
    conn = sqlite3.connect(":memory:")
    conn.execute("PRAGMA foreign_keys = ON")
    result = conn.execute("PRAGMA foreign_keys").fetchone()
    assert result[0] == 1
    conn.close()


def test_schema_creates_tables():
    conn = sqlite3.connect(":memory:")
    with open("sql/schema.sql") as file:
        conn.executescript(file.read())
    tables = conn.execute("SELECT name FROM sqlite_master WHERE type='table'").fetchall()
    table_names = set()
    for table in tables:
        table_names.add(table[0])
    expected_tables = {"Patients", "Departments", "ProviderPositions", "Providers", "Appointments", "Visits"}
    assert table_names == expected_tables
    conn.close()

def test_foreign_key_rejects_invalid_patient():
    conn = sqlite3.connect(":memory:")
    conn.execute("PRAGMA foreign_keys = ON")
    with open("sql/schema.sql") as file:
        conn.executescript(file.read())
    conn.execute("""
        INSERT INTO Departments (
            department_id,
            department_name,
            service_type,
            active_flag
        )
        VALUES (1, 'Emergency', 'emergency', 1)
        """)
    with pytest.raises(sqlite3.IntegrityError, match="FOREIGN KEY constraint failed"):
        conn.execute("""
            INSERT INTO Visits (
                visit_id,
                patient_id,
                department_id,
                visit_type,
                arrival_at,
                discharge_at,
                arrival_local_date,
                disposition,
                mental_health_flag,
                created_at
            )
        VALUES (
            1, 
            999, 
            1, 
            'emergency', 
            '2025-01-15T14:00:00Z',
            '2025-01-15T15:00:00Z',
            '2025-01-15',
            'left_without_being_seen',
            0,
            '2025-01-15T15:00:00Z'
            )
        """)
    conn.close()
