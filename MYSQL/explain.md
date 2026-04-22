# Explanation of `index.jsp` Code

This file explains every section and key line of logic inside `src/main/webapp/index.jsp`.

### 1. Page Configuration & Imports
- `<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>`: Tells the server this is a JSP file rendering HTML.
- `<%@ page import="java.sql.*" %>`: Imports Java's SQL library necessary to use JDBC (`Connection`, `Statement`, `ResultSet`).

### 2. HTML Structure & CSS
- `<!DOCTYPE html>`, `<html>`, `<head>`, `<body>`: Standard HTML5 boilerplate.
- `<link rel="stylesheet" type="text/css" href="style.css">`: Connects our external CSS file for styling to keep the layout neat and basic.

### 3. Database Connection Details (JSP Scriptlet `<% ... %>`)
- `String dbUrl = "...";`: The URL telling JDBC where the MySQL database is located (`localhost:3306`) and the database name (`booking_management`).
- `String dbUser = "root";`: The default MySQL username.
- `String dbPwd = "Naresh@2006";`: Your specific MySQL password for authentication.
- `Connection conn = null; Statement stmt = null;`: Setting up empty SQL objects to be populated inside our try-catch block.

### 4. Establishing the Database Connection
- `Class.forName("com.mysql.cj.jdbc.Driver");`: Loads the MySQL JDBC Driver into memory.
- `conn = DriverManager.getConnection(...)`: Attempts to actively login and connect to MySQL.
- `stmt = conn.createStatement();`: Prepares a statement object that can send basic queries.

### 5. Handling Actions (Add, Delete, Update)
- `String action = request.getParameter("action");`: Checks the URL (`?action=X`) to see if the user clicked a specific button or form.
- **Add**: If `action` is `"add"`, the page fetches `title`, `author`, `price` from the form payload. It then runs `INSERT INTO books...` using a `PreparedStatement` to securely drop the item into the database.
- **Delete**: If `action` is `"delete"`, it fetches the `id` from the URL, and executes `DELETE FROM books WHERE id = ?`.
- **Update**: If `action` is `"update"`, it fetches the updated textual values from the form and executes `UPDATE books SET...`.
- `pstmt.executeUpdate()`: This function physically triggers the DML action (insert/update/delete) directly on MySQL.

### 6. Displaying the "Edit Book" Form
- `String editId = request.getParameter("editId");`: Checks if the user clicked "Edit" button.
- If `editId != null`: It runs a `SELECT * FROM books WHERE id=?` to grab the single book's data and pre-fills its data into HTML `<input>` boxes using `<%= ... %>` inline output tags. It overrides the layout to show the Edit UI instead of the Add UI.

### 7. Displaying the "Add Book" Form
- The `else` block: If no edit action was triggered, we simply render an empty HTML form that sends an HTTP POST request to `index.jsp?action=add`.

### 8. Fetching and Listing All Books (Read/View)
- `ResultSet rs = stmt.executeQuery("SELECT * FROM books ORDER BY id DESC");`: Queries the database for every single row in the `books` table, ordering by newest first.
- `while (rs.next()) { ... }`: A Java loop that repeatedly creates a new HTML table row `<tr>` for every book returned.
- `<%= rs.getInt("id") %>`: Extracts the current row's ID and prints it securely directly into the HTML block.
- **Edit/Delete Links**: Each row builds a custom URL link (`href="index.jsp?action=delete&id=..."`) matching the book ID so the backend knows exactly which item to process when clicked.
 
### 9. Closing Resources (Exception Catch / Finally)
- `catch (Exception e)`: Ensures the page doesn't fatally crash on the user if there's a database failure, but instead prints an error message.
- `finally { if(stmt != null) stmt.close(); if(conn != null) conn.close(); }`: Critically closes the database connection object. This stops your database from running out of connections and crashing or hanging open unexpectedly.
