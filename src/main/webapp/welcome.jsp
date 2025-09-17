<%@ page language="java" contentType="text/html; charset=ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Welcome - Todo App</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="#">Todo App</a>
    <div class="ms-auto">
      <a class="nav-link text-white d-inline" href="Signin.jsp">Sign in</a>
      <a class="nav-link text-white d-inline" href="Signup.jsp">Signup</a>
    </div>
  </div>
</nav>

<div class="container d-flex justify-content-center align-items-center" style="height: 80vh;">
  <div class="text-center">
    <h1 class="text-primary mb-4">Welcome to Todo App</h1>
    <p class="lead">Manage your tasks easily and stay productive!</p>
    <a href="Signin.jsp" class="btn btn-primary btn-lg mt-3">Start Now</a>
  </div>
</div>

<footer class="bg-primary text-white text-center py-2 fixed-bottom">
  © 2025 Todo App. All rights reserved.
</footer>

</body>
</html>
