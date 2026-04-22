# Running Steps and Database Manual Operations

This file outlines exactly how to manually run the project, connect to the database, and verify your data.

## 1. How to Run the Project
1. Open a Command Prompt (cmd) or PowerShell in this exact directory (`c:\Users\lenovo\OneDrive\Desktop\model_lab`).
2. Run the provided batch file by simply typing `run.bat` and pressing Enter.
   - Alternatively, if you want to use the raw Maven command, type: `mvn clean tomcat7:run`.
3. Wait for the terminal to download any needed plugins and display: `Starting ProtocolHandler ["http-bio-8080"]`.
4. Open your web browser (Chrome, Edge, etc.) and go to: `http://localhost:8080/`.

## 2. Connect to the Database Manually
1. Open your terminal or Command Prompt.
2. Type the following command to connect to MySQL using your user and password:
   `mysql -u root -pNaresh@2006`
3. You should now see a `mysql>` prompt.

## 3. View the Database Manually
Once you are connected to the `mysql>` prompt (from the step above), you can run these SQL commands to inspect your data:

1. **Select the database**:
   `USE booking_management;`

2. **Check if the table exists**:
   `SHOW TABLES;`

3. **View all records (all books) in the table**:
   `SELECT * FROM books;`
   
4. **(Optional) Filter records**:
   `SELECT * FROM books WHERE price > 10.00;`

5. To safely exit the MySQL prompt, simply type:
   `exit;`
