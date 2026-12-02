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
- Created tests/test-schema.py.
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
