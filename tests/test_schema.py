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
