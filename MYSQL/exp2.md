# Experiment 2: Core Technologies & Algorithm

This document explains the primary technologies used in this Booking Management System, crucial syntaxes, and the step-by-step algorithm driving the system.

---

## Project Algorithm
1. Start the Tomcat web server to begin hosting the application on port `8080`.
2. Initialize the Database Connection directly to MySQL using the JDBC Driver.
3. Display the main `index.jsp` page featuring the HTML form and the books record table.
4. If a user submits new book details, catch the HTTP POST `add` request.
5. Extract the title, author, and price parameters and execute an SQL `INSERT` query.
6. If a user clicks 'Edit', fetch the existing book details via SQL `SELECT` and populate the form.
7. Wait for the user to modify values, then execute an SQL `UPDATE` query upon form submission.
8. If a user clicks 'Delete', retrieve the matching book ID and execute an SQL `DELETE` query.
9. Automatically re-query the database using `SELECT *` to fetch the newly updated book list.
10. Render the resulting rows back into HTML table data, securely close all JDBC connections, and await the next action.

---

## Key Syntaxes

### JSP (JavaServer Pages) Syntax
**Syntax**: `<% String name = request.getParameter("title"); %>`
**What it does**: This scriptlet tag embeds raw Java functionality right inside the web page to intercept and read real-time input data submitted by the user's web browser.

### JDBC (Java Database Connectivity) Syntaxes
1. **Connection Syntax**: `Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPwd);`
   - **What it does**: Physically establishes the authenticated network tunnel and live data bridge between your Java application and the active MySQL Database server.

2. **Statement Syntax (`stmt`)**: `Statement stmt = conn.createStatement();`
   - **What it does**: Creates a basic query carrier object that is used to send standard SQL queries (like `SELECT * FROM books`) to the database.

3. **PreparedStatement Syntax (`pstmt`)**: `PreparedStatement pstmt = conn.prepareStatement("INSERT INTO books...");`
   - **What it does**: Creates a highly secure, pre-compiled SQL query object. It allows you to safely inject variables representing user data (using `?` placeholders) into the query, which prevents malicious SQL Injection attacks.

4. **Execute Query Syntax**: `ResultSet rs = stmt.executeQuery(sql);`
   - **What it does**: Executes a query that is expected to strictly read and return data (like a `SELECT` statement). It returns a `ResultSet` object, containing the raw rows of table data retrieved.

5. **Execute Update Syntax**: `int rows = pstmt.executeUpdate();`
   - **What it does**: Executes a query that alters the database (like `INSERT`, `UPDATE`, or `DELETE`). It doesn't return table data; instead, it simply returns the number of rows successfully modified.

---

## Technology Definitions

### 1. JSP (JavaServer Pages)
* **What it is**: A server-side technology wrapper for Java used to create dynamic web pages.
* **What it does**: It allows Java code to be embedded directly into standard HTML. When requested, the server runs that Java logic and converts the merged result into pure HTML.
* **Why it is used**: It is incredibly fast for lab environments, allowing us to combine UI design and backend processor logic into a single file without heavy frameworks.
* **Where located**: `src/main/webapp/index.jsp`.

### 2. JDBC (Java Database Connectivity)
* **What it is**: A standard Java API used to connect Java programs to relational databases like MySQL.
* **What it does**: It connects Java to MySQL port 3306. It then transmits raw SQL strings from Java strings into the database and pulls table data back out.
* **Why it is used**: Java natively has no system to communicate with SQL. JDBC acts as the rigid translator bridging the data gap.
* **Where located**: Logic mapped directly inside the `index.jsp` file.

### 3. Maven
* **What it is**: A powerful project management, dependency mapping, and build tool.
* **What it does**: Automatically downloads all necessary external libraries (JDBC MySQL driver plugin) from the internet and compiles everything.
* **Why it is used**: Prevents the exhausting manual process of finding, downloading, and hooking up `.jar` library binaries manually.
* **Where located**: Governed by the `pom.xml` configuration file at your root directory.

### 4. Embedded Apache Tomcat (Tomcat7 Maven Plugin)
* **What it is**: A Java Servlet Container web server.
* **What it does**: Listens on port `8080`, processes the JSP files seamlessly, runs their specific Java operations, and renders pages onto your browser.
* **Why it is used**: Browsers solely understand HTML/CSS, not Java code. Tomcat acts as the host translator wrapping the web logic up for Google Chrome to display.
* **Where located**: Configured as a `<plugin>` element near the bottom of `pom.xml`.
