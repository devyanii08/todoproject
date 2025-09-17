<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=ISO-8859-1" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Sign In</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
      <a class="navbar-brand" href="#">Todo App</a>
      <div>
        <a class="nav-link text-white d-inline" href="#">Todos</a>
        <a class="nav-link text-white d-inline" href="#">Add New</a>
      </div>
      <div class="ms-auto">
        <a class="nav-link text-white d-inline" href="#">Logout</a>
      </div>
    </div>
</nav>

<%
String message = null;
String messageType = null; // success or danger

String username = request.getParameter("username");
String password = request.getParameter("password");

if(username != null && password != null){
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ToDoApp", "root", "");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username=? AND password=?");
        ps.setString(1, username);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            message = "Login Successfully! Redirecting...";
            messageType = "success";

            // Redirect after 2 seconds
            response.setHeader("Refresh", "2; URL=todo.jsp");
        } else {
            message = "Invalid Username or Password!";
            messageType = "danger";
        }
        con.close();
    } catch(Exception e){
        message = "Error: " + e.getMessage();
        messageType = "danger";
    }
}
%>

<div class="container d-flex justify-content-center align-items-center" style="height:80vh;">
  <div class="card shadow p-4" style="width:400px;">
    <h3 class="text-center text-primary mb-3">Sign In</h3>
    
    <!-- show alert if message exists -->
    <% if(message != null){ %>
      <div class="alert alert-<%= messageType %> text-center">
        <%= message %>
      </div>
    <% } %>
    
    <form method="post">
      <div class="mb-3">
        <label>Username</label>
        <input type="text" class="form-control" name="username" required>
      </div>
      <div class="mb-3">
        <label>Password</label>
        <input type="password" class="form-control" name="password" required>
      </div>
      <button type="submit" class="btn btn-primary w-100">Login</button>
    </form>
    <p class="text-center mt-3">Don't have an account? <a href="Signup.jsp">Sign Up</a></p>
  </div>
</div>

<footer class="bg-primary text-white text-center py-2 fixed-bottom">
  © 2025 Todo App. All rights reserved.
</footer>

</body>
</html>
