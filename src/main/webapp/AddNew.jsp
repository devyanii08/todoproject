<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add ToDo</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<%
    // Handle form submission
    if("POST".equalsIgnoreCase(request.getMethod())) {
        String title = request.getParameter("title");
       
        String target_date= request.getParameter("target_date");
        String status = request.getParameter("status");
        String description = request.getParameter("description");
        

        Connection con = null;
        PreparedStatement st = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ToDoApp","root","");

            String sql = "INSERT INTO todo (title,target_date,status,description) VALUES (?, ?, ?,?)";
            st = con.prepareStatement(sql);
            st.setString(1, title);
          
            st.setDate(2, java.sql.Date.valueOf(target_date));
            
            st.setString(3, status);
            st.setString(4, description); 

            st.executeUpdate();
            response.sendRedirect("todo.jsp");

        } catch(Exception e) {
            out.println("<div class='alert alert-danger text-center'>Error: " + e.getMessage() + "</div>");
        } finally {
        	if(st != null) try { st.close(); } catch(Exception e) {}
            if(con != null) try { con.close(); } catch(Exception e) {}
        }
    }
%>

  <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
      <a class="navbar-brand" href="#">Todo App</a>
      <div>
        <a class="nav-link text-white d-inline" href="display.jsp">Todos</a>
        <a class="nav-link text-white d-inline" href="addtodo.jsp">Add New</a>
      </div>
      <div class="ms-auto">
        <a class="nav-link text-white d-inline" href="signin.jsp">Logout</a>
      </div>
    </div>
  </nav>

  <div class="container d-flex justify-content-center align-items-center" style="height: 80vh;">
    <div class="card shadow p-4" style="width: 450px;">
      <h3 class="text-center text-primary mb-3">Add New Task</h3>
      
      <!-- Form -->
      <form method="post">
        <div class="mb-3">
          <label>To-Do Title</label>
          <input type="text" class="form-control" name="title" placeholder="Enter title" required>
        </div>
        <div class="mb-3">
          <label>Description</label>
          <input type="text" class="form-control" name="description" placeholder="Enter description">
        </div>
        <div class="mb-3">
          <label>Target Date</label>
          <input type="date" class="form-control" name="target_date" required>
        </div>
        <div class="mb-3">
          <label>Status</label>
          <select class="form-select" name="status" required>
            <option value="">Select</option>
            <option value="Pending">Pending</option>
            <option value="Completed">Completed</option>
          </select>
        </div>
        <button type="submit" class="btn btn-primary w-100">Add</button>
      </form>
    </div>
  </div>

  <footer class="bg-primary text-white text-center py-2 fixed-bottom">
    © 2025 Todo App. All rights reserved.
  </footer>

</body>
</html>
