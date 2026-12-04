# Healthcare Analyticas Learning Journal 

## November 6, 2026

### Task: Project Setup

Completed:
- Verified Python, SQLite, Git, VS Code, and Power BI Desktop.
- Created the healthcare-analytics project folder.
- Initialized a local Git repository.
- Created README.md and made the first Git commit.

### What I Learned 

- Git tracks changes to my project files.
- git init creates a local Git repository.
- git add prepares files for a commit.
- git commit saves a snapshot of my changes.
- git status shows the current state of my repository.
- Installed and verified pytest 9.2.0 using Python.
- Created and successfully ran my first automated Python test using pytest. 

## December 2, 2026

### Task: Database Schema and Automated Testing 

Completed:
- Created the initial SQL schema with six tables.
- Successfully executed the schema in an in-memory database.
- Created tests/test_schema.py.
- Verified SQLite foreign key enforcement setting using pytest.
- Tested both expected success and expected failure.
- Committed and pushed the verified test to GitHub.

### What I Learned 

- import allows me to reuse existing library functionality.
- sqlite3.connect() establishes a database connection.
- :memory: creates a temporary database in RAM.
- PRAGMA controls SQLite settings. 
- Foreign keys protect referential integrity.
- fetchone() retrieves one row from a query result.
- assert checks whether a condition is true.
- close() releases database connection resources.
- A good test should detect incorrect behavior.
- Small, Often, Smart helps me catch errors early.

### Pending 

- Verify the actual database constraints. 
- Commit the verified SQL schema. 

## December 4, 2026

### Task: Automated Schema Verifiction 

Completed:
- Created an automated test to verify all six expected table names.
- Retrieved table names from SQLite's system catalog.
- Used a for loop to extract table names from tuples. 
- Stored the extracted table names in a Pythons set.
- Replaced the table count assertion with a set comparison.
- Verified expected success and intentianal failure. 
- Restored the correct table name and confirmed both tests passed.
- Committed and pushed the initial schema and automated tests.

### What I Learned

- with open() automatically closes a file after use.
- read() returns the contents of a file as a string.
- executescript() executes multiple SQL statements.
- sqlite_master stores information about database objects.
- fetchall() retrieves all remaining rows from a query result. 
- Nested indexing accesses elements inside another collection. 
- A for loop processes each element in a collection.
- set() creates an empty set.
- A set stores unique elements without guaranteeing order.
- add() inserts an element into a set.
- Comparing sets verifies their elements regardless of order. 
- Verifying table count alone does not guarantee correct table names.
- A false positive occurs when a test passes despite an unmet requirement.
- Maintainability means making code easy to understand and modify. 
- Tests must evolve when project requirements intentionally change. 

### Verification Results 

- Correct table names: 2 passed.
- Intentional table name mismatch: 1 passed, 1 failed.
- Restored correct table name: 2 passed.

### Pending

- Verify actual foreign key constraints.
- Confirm that invalid foreign key references are rejected.
- Continue schema validation. 