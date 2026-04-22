<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Management System</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <h1>Booking Management System</h1>
    <%
       
        String dbUrl = "jdbc:mysql:
        String dbUser = "root";
        String dbPwd = "Naresh@2006"; 
        
        Connection conn = null;
        Statement stmt = null;
        String message = "";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(dbUrl, dbUser, dbPwd);
            stmt = conn.createStatement();
            
            //  Actions (Create, Update, Delete)
            String action = request.getParameter("action");
            if (action != null) {
                if ("add".equals(action)) {
                    String title = request.getParameter("title");
                    String author = request.getParameter("author");
                    String price = request.getParameter("price");
                    
                    String sql = "INSERT INTO books (title, author, price) VALUES (?, ?, ?)";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, title);
                    pstmt.setString(2, author);
                    pstmt.setString(3, price);
                    int rows = pstmt.executeUpdate();
                    if(rows > 0) message = "<p><i>Book added successfully!</i></p>";
                    pstmt.close();
                } 
                else if ("delete".equals(action)) 
                {
                    String id = request.getParameter("id");
                    String sql = "DELETE FROM books WHERE id = ?";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, id);
                    int rows = pstmt.executeUpdate();
                    if(rows > 0) message = "<p><i>Book deleted successfully!</i></p>";
                    pstmt.close();
                } else if ("update".equals(action)) {
                    String id = request.getParameter("id");
                    String title = request.getParameter("title");
                    String author = request.getParameter("author");
                    String price = request.getParameter("price");
                    
                    String sql = "UPDATE books SET title=?, author=?, price=? WHERE id=?";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, title);
                    pstmt.setString(2, author);
                    pstmt.setString(3, price);
                    pstmt.setString(4, id);
                    int rows = pstmt.executeUpdate();
                    if(rows > 0) message = "<p><i>Book updated successfully!</i></p>";
                    pstmt.close();
                }
            }
            
            // Display Action Messages
            if (!message.isEmpty()) out.println(message);
    %>

    <%
            // editing a record
            String editId = request.getParameter("editId");
            if (editId != null) {
                String sql = "SELECT * FROM books WHERE id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, editId);
                ResultSet rsEdit = pstmt.executeQuery();
                if (rsEdit.next()) {
    %>
    <h2>Edit Book</h2>
    <form method="POST" action="index.jsp?action=update">
        <input type="hidden" name="id" value="<%= rsEdit.getInt("id") %>" />
        Title: <input type="text" name="title" value="<%= rsEdit.getString("title") %>" required /><br/><br/>
        Author: <input type="text" name="author" value="<%= rsEdit.getString("author") %>" required /><br/><br/>
        Price: <input type="number" step="0.01" name="price" value="<%= rsEdit.getString("price") %>" required /><br/><br/>
        <input type="submit" value="Update Book" />
        <a href="index.jsp">Cancel Edit</a>
    </form>
    <hr/>
    <%
                }
                rsEdit.close();
                pstmt.close();
            } else {
    %>
    <h2>Add a New Book</h2>
    <form method="POST" action="index.jsp?action=add">
        Title: <input type="text" name="title" required /><br/><br/>
        Author: <input type="text" name="author" required /><br/><br/>
        Price: <input type="number" step="0.01" name="price" required /><br/><br/>
        <input type="submit" value="Add Book" />
    </form>
    <hr/>
    <%
            }
    %>

    <h2>List of Books</h2>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Price</th>
            <th>Actions</th>
        </tr>
    <%
            // Read records (View)
            ResultSet rs = stmt.executeQuery("SELECT * FROM books ORDER BY id DESC");
            while (rs.next()) {
    %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>
            <td>$<%= rs.getString("price") %></td>
            <td>
                <a href="index.jsp?editId=<%= rs.getInt("id") %>">Edit</a> |
                <a href="index.jsp?action=delete&id=<%= rs.getInt("id") %>" onclick="return confirm('Delete?');">Delete</a>
            </td>
        </tr>
    <%
            }
            rs.close();
        } catch (Exception e) {
            out.println("<p><b>Error connecting to database:</b><br/>" + e.getMessage() + "</p>");
            e.printStackTrace();
        } finally {
            if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
            if (conn != null) try { conn.close(); } catch (SQLException e) {}
        }
    %>
    </table>
</body>
</html>
