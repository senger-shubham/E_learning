<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-Learning Navbar</title>
<link rel="stylesheet" href="css/bootstrap.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark sticky-top " style="background-color: #6d28d9; color: #fff;">
  <div class="container-fluid">
    <!-- Brand -->
    <a class="navbar-brand fw-bold text-white" href="Home.jsp">Shubham</a>

    <!-- Toggler button for mobile -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Navbar links -->
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link active" href="Home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="About.jsp">About</a></li>
        <li class="nav-item"><a class="nav-link" href="Services.jsp">Services</a></li>
        <li class="nav-item"><a class="nav-link" href="signup.jsp">Online Registration</a></li>
        <li class="nav-item"><a class="nav-link" href="Contact.jsp">Contact</a></li>
        <li class="nav-item"><a class="nav-link" href="FAQ.jsp">FAQ</a></li>
        <li class="nav-item"><a class="nav-link" href="session.jsp">Login</a></li>
      </ul>

      <!-- Search Form -->
      <form class="d-flex ms-lg-3 mt-2 mt-lg-0" role="search">
        <input class="form-control me-2" type="search" placeholder="Search courses..." aria-label="Search">
        <button class="btn btn-light text-primary" type="submit">Search</button>
      </form>
    </div>
  </div>
</nav>

<script src="js/bootstrap.bundle.js"></script>
</body>
</html>
