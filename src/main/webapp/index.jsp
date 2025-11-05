<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
</head>
<body>
<h2>hello jsp</h2>
<% 
System.out.println("hello world");%>


<div class="container mt-4">
  <h2 class="mb-3">Registration Form</h2>
  
  <form  method="post">
  
    <div class="mb-3">
      <label>User Name:</label>
      <input type="text" name="user" placeholder="Enter user name" required class="form-control">
    </div>

    <div class="mb-3">
      <label>Email:</label>
      <input type="email" name="email" placeholder="Enter email" required class="form-control">
    </div>


    <div class="mb-3">
      <button type="submit" class="btn btn-success">Register</button>
    </div>

  </form>
</div>

<%
String user=request.getParameter("user");
String email=request.getParameter("email");
out.print(user + ""+email);
%>

Name : <%=user %>
Email : <%=email %>
<%! 
int count=0;
%>
Page count is: <%=(++count)%>
</body>
</html>