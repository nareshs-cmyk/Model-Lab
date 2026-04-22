# Booking Management System (JSP + JDBC)

This is a very simple browser-based CRUD application for managing books using **JSP** (JavaServer Pages) and **JDBC** (Java Database Connectivity) connected to a **MySQL** database. It uses a very simple file structure managed by Maven framework.

## Project Structure

```
model_lab/
 ├── pom.xml                 # Maven configuration and dependencies (MySQL, Servlet API, Tomcat plugin)
 ├── database.sql            # MySQL Database schema creation script
 ├── run.bat                 # Batch script to run the project automatically
 ├── README.md               # Instructions file
 └── src/
      └── main/
           └── webapp/
                └── index.jsp # The main application containing HTML, UI, and JSP scriptlets with JDBC logic
```

## Where are JSP and JDBC used?

1. **JSP (JavaServer Pages)**: The main file is `src/main/webapp/index.jsp`. JSP is used to create the dynamic HTML structure. Java code (Scriptlets `<% ... %>`) is embedded directly within the HTML to handle logic such as checking requested actions (add, edit, delete).
2. **JDBC (Java Database Connectivity)**: JDBC is used within the `index.jsp` file. Specifically:
   - `Class.forName("com.mysql.cj.jdbc.Driver")` registers the driver.
   - `DriverManager.getConnection(...)` creates the connection to the MySQL database.
   - `PreparedStatement` and `Statement` are used to execute `INSERT`, `SELECT`, `UPDATE`, and `DELETE` SQL queries to perform CRUD operations on the `books` table.

## Prerequisites

1. **Java JDK** installed and path configured.
2. **Maven** installed and path configured (`mvn` command must be accessible).
3. **MySQL Server** installed and running on default port `3306`.

## How to use the Database

1. Open your MySQL client (like MySQL Workbench, phpMyAdmin, or Command Line).
2. Login as the root user.
3. Open the `database.sql` file provided in this folder.
4. Copy its contents and execute the code to create the `booking_management` database and the `books` table:
   ```sql
   CREATE DATABASE IF NOT EXISTS booking_management;
   USE booking_management;
   CREATE TABLE IF NOT EXISTS books (
       id INT AUTO_INCREMENT PRIMARY KEY,
       title VARCHAR(255) NOT NULL,
       author VARCHAR(255),
       price DECIMAL(10,2)
   );
   ```
5. **CRITICAL STEP**: Open `src/main/webapp/index.jsp` and find lines `40-42`. Adjust the database username and password to perfectly match your local MySQL configuration:
   ```java
   String dbUser = "root";
   String dbPwd = "Naresh@2006"; // <-- CHANGE THIS TO YOUR ACTUAL MYSQL PASSWORD
   ```

## How to Run the Project

The easiest way to run the project is using the provided `.bat` file which leverages the embedded Tomcat server via Maven plugin:

1. Double-click the `run.bat` file in the main folder.
2. It will download the necessary dependencies and start a local Tomcat server. (It may take a minute or two on the first run).
3. Wait until you see a message like `Starting ProtocolHandler ["http-bio-8080"]`.
4. Open your web browser and navigate to:
   **[http://localhost:8080/](http://localhost:8080/)**
5. You can now View, Add, Edit, and Delete books. The application will reflect the results immediately from the MySQL Database!
