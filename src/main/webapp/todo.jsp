<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Todo List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<!-- Navbar -->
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

<!-- Main Content -->
<div class="container mt-5">
  <h2 class="text-center text-primary mb-4">All Tasks</h2>

  <div class="table-responsive">
    <table class="table table-bordered table-striped align-middle">
      <thead class="table-dark">
        <tr>
          <th>ID</th>
          <th>Title</th>
          <th>Target Date</th>
          <th>Status</th>
          <th>Description</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <%
          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ToDoApp","root","");
              Statement stmt = con.createStatement();
              ResultSet rs = stmt.executeQuery("SELECT * FROM todo ORDER BY id DESC");

              if(!rs.isBeforeFirst()) {
                  out.println("<tr><td colspan='6' class='text-center'>No tasks found</td></tr>");
              }

              while(rs.next()) {
        %>
        <tr>
          <td><%= rs.getInt("id") %></td>
          <td><%= rs.getString("title") %></td>
          <td><%= rs.getDate("target_date") %></td>
          <td><%= rs.getString("status") %></td>
          <td><%= rs.getString("description") %></td>
          <td>
              <a href="Edit.jsp?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-warning me-1 mb-1">Edit</a>
 <a href="delete?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-danger"
       onclick="return confirm('Are you sure you want to delete this task?');">Delete</a>          </td>
        </tr>
        <%
              }
              con.close();
          } catch(Exception e) {
              out.println("<tr><td colspan='6' class='text-danger text-center'>Error: " + e.getMessage() + "</td></tr>");
          }
        %>
      </tbody>
    </table>
  </div>
</div>

<!-- Footer -->
<footer class="bg-primary text-white text-center py-2 fixed-bottom">
  © 2025 Todo App. All rights reserved.
</footer>

</body>
</html>
