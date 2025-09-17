<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*"%>
<%
    // Database connection info
    String dbURL = "jdbc:mysql://localhost:3306/ToDoApp";
    String dbUser = "root";
    String dbPass = "";

    String idStr = request.getParameter("id");
    if(idStr == null || idStr.trim().isEmpty()) {
        response.sendRedirect("todo.jsp"); // no id provided
        return;
    }
    int id = Integer.parseInt(idStr);

    // Handle form submission
    if("POST".equalsIgnoreCase(request.getMethod())) {
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String targetDate = request.getParameter("target_date");
        String status = request.getParameter("status");

        Connection con = null;
        PreparedStatement pst = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(dbURL, dbUser, dbPass);

            String sql = "UPDATE todo SET title=?, description=?, target_date=?, status=? WHERE id=?";
            pst = con.prepareStatement(sql);
            pst.setString(1, title);
            pst.setString(2, description);
            pst.setDate(3, java.sql.Date.valueOf(targetDate));
            pst.setString(4, status);
            pst.setInt(5, id);

            pst.executeUpdate();
            response.sendRedirect("todo.jsp"); // redirect after update
        } catch(Exception e) {
            out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        } finally {
            if(pst != null) try { pst.close(); } catch(Exception e) {}
            if(con != null) try { con.close(); } catch(Exception e) {}
        }
        return; // stop further execution
    }

    // Fetch task details to pre-fill form
    String title="", description="", targetDate="", status="";
    Connection con = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(dbURL, dbUser, dbPass);

        pst = con.prepareStatement("SELECT * FROM todo WHERE id = ?");
        pst.setInt(1, id);
        rs = pst.executeQuery();

        if(rs.next()) {
            title = rs.getString("title");
            description = rs.getString("description");
            targetDate = rs.getDate("target_date").toString();
            status = rs.getString("status");
        } else {
            response.sendRedirect("todo.jsp"); // task not found
        }
    } catch(Exception e) {
        out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
    } finally {
        if(rs != null) try { rs.close(); } catch(Exception e) {}
        if(pst != null) try { pst.close(); } catch(Exception e) {}
        if(con != null) try { con.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit ToDo</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="welcome.jsp">Todo App</a>
    <div>
      <a class="nav-link text-white d-inline" href="todo.jsp">Todos</a>
      <a class="nav-link text-white d-inline" href="AddNew.jsp">Add New</a>
    </div>
    <div class="ms-auto">
      <a class="nav-link text-white d-inline" href="Signin.jsp">Logout</a>
    </div>
  </div>
</nav>

<div class="container d-flex justify-content-center align-items-center" style="height: 80vh;">
  <div class="card shadow p-4" style="width: 450px;">
    <h3 class="text-center text-primary mb-3">Edit ToDo</h3>
    <form method="post">
      <input type="hidden" name="id" value="<%= id %>">
      <div class="mb-3">
        <label>To-Do Title</label>
        <input type="text" class="form-control" name="title" value="<%= title %>" required>
      </div>
      <div class="mb-3">
        <label>Description</label>
        <input type="text" class="form-control" name="description" value="<%= description %>">
      </div>
      <div class="mb-3">
        <label>Target Date</label>
        <input type="date" class="form-control" name="target_date" value="<%= targetDate %>" required>
      </div>
      <div class="mb-3">
        <label>Status</label>
        <select class="form-select" name="status" required>
          <option value="Pending" <%= "Pending".equals(status) ? "selected" : "" %>>Pending</option>
          <option value="Completed" <%= "Completed".equals(status) ? "selected" : "" %>>Completed</option>
        </select>
      </div>
      <button type="submit" class="btn btn-primary w-100">Update</button>
    </form>
  </div>
</div>

<footer class="bg-primary text-white text-center py-2 fixed-bottom">
  © 2025 Todo App. All rights reserved.
</footer>

</body>
</html>
