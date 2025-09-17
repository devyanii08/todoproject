<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page contentType="text/html;charset=ISO-8859-1" language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>Sign Up</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
      <a class="navbar-brand" href="#">Todo App</a>
      <div>
        <a class="nav-link text-white d-inline" href="todo.jsp">Todos</a>
        <a class="nav-link text-white d-inline" href="AddNew.jsp">Add New</a>
      </div>
      <div class="ms-auto">
        <a class="nav-link text-white d-inline" href="#">Logout</a>
      </div>
    </div>
</nav>

<div class="container d-flex justify-content-center align-items-center" style="height:80vh;">
  <div class="card shadow p-4" style="width:400px;">
    <h3 class="text-center text-primary mb-3">Sign Up</h3>

    <%
    String message = null;
    String messageType = null; // success or error

    if(request.getParameter("firstName") != null){
        String firstName=request.getParameter("firstName");
        String lastName=request.getParameter("lastName");
        String username=request.getParameter("username");
        String password=request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con= DriverManager.getConnection("jdbc:mysql://localhost:3306/ToDoApp","root","");
            
            String sql="insert into users(firstName,lastName,username,password) values(?,?,?,?)";
            PreparedStatement st=con.prepareStatement(sql);
            st.setString(1,firstName);
            st.setString(2,lastName);
            st.setString(3,username);
            st.setString(4,password);
            
            int rows = st.executeUpdate();
            if(rows>0){
                message = "Registered Successfully! Redirecting...";
                messageType = "success";

                // Redirect after 3 seconds
                response.setHeader("Refresh", "1; URL=todo.jsp");
            }
            st.close();
            con.close();
        }catch(Exception e) {
            message = "Error: " + e.getMessage();
            messageType = "danger";
        }
    }
    %>

    <% if(message != null){ %>
      <div class="alert alert-<%=messageType%> text-center">
        <%=message%>
      </div>
    <% } %>

    <form method="post">
      <div class="mb-3">
        <label>First Name</label>
        <input type="text" class="form-control" name="firstName" required>
      </div>
       <div class="mb-3">
        <label>Last Name</label>
        <input type="text" class="form-control" name="lastName" required>
      </div>
      <div class="mb-3">
        <label>Username</label>
        <input type="text" class="form-control" name="username" required>
      </div>
      <div class="mb-3">
        <label>Password</label>
        <input type="password" class="form-control" name="password" required>
      </div>
      <button type="submit" class="btn btn-primary w-100">Register</button>
    </form>
    <p class="text-center mt-3">Already have an account? <a href="Signin.jsp">Sign In</a></p>
  </div>
</div>

<footer class="bg-primary text-white text-center py-2 fixed-bottom">
    © 2025 Todo App. All rights reserved.
</footer>

</body>
</html>
