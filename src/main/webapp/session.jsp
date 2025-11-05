<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<link rel="stylesheet" href="css/bootstrap.css">
<%@ include file="Nav.jsp" %>
</head>
<body class="bg-light">

<div class="d-flex justify-content-center align-items-center  text-dark"   style=" background-color: #f3e8ff; min-height: calc(100vh - 80px);">

  <div class="container   p-4 rounded shadow w-25" style="background-color: #6d28d9; color: #fff;">
    
    <h2 class="text-center mb-4">Login</h2>

    <form action="processLogin.jsp" method="post">
      
      <div class="mb-3">
        <label class="form-label" for="email">Email</label>
        <input type="text" name="email" id="email" placeholder="Enter email..." class="form-control" required>
      </div>

      <div class="mb-3">
        <label class="form-label" for="password">Password</label>
        <input type="password" name="password" id="password" placeholder="Enter password..." class="form-control" required>
      </div>

      <div class="text-center">
        <button type="submit" class="btn btn-success w-100">Login</button>
      </div>

    </form>
  </div>
</div>

</body>
</html>
