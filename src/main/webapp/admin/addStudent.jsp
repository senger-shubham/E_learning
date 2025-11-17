<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="adminNav.jsp" %>
<link rel="stylesheet" href="../css/bootstrap.css">

</head>

<body style="background-color: #f3e8ff;">

<div class="container mt-4 " style="background-color: #6d28d9; color: #fff;">
  <h2 class="mb-3">Online Resistation Form</h2>
  <form action="addData.jsp" method="post">
   <div class="row">
    <div class="mb-3 col-6">
      <label>User Name:</label>
      <input type="text" name="user" placeholder="Enter user name" required class="form-control">
    </div>

    <div class="mb-3 col-6">
      <label>Email:</label>
      <input type="email" name="email" placeholder="Enter email" required class="form-control">
    </div>
   
   
   </div>

   <div class="row">
    <div class="mb-3 col-6">
      <label>Course:</label> 
      <select name="course" class="form-select">
    <option value="java">Java</option>
    <option value="java fullstack">Java FullStack</option>
    <option value=".net">.NET</option>
    <option value="mern">MERN</option>
</select>
    </div>

    <div class="mb-3 col-6">
      <label>Phone:</label>
      <input type="text" name="phone" placeholder="Enter phone number" required class="form-control">
    </div>
   </div>

  

<div class="row">
    <div class="mb-3 col-6">
      <label>Password:</label>
      <input type="password" name="password" placeholder="Enter password" required class="form-control">
    </div>
    
    <div class="mb-3 col-6">
      <label>City:</label>
      <input type="text" name="city" placeholder="Enter city" required class="form-control">
    </div>
   </div>
    
    
    <div class="row">
    <div class="mb-3 col-6">
      <label>Fee/Amount:</label>
      <input type="number" name="fee" placeholder="Enter fee" required class="form-control">
    </div>
    
    
    <div class="mb-3 col-6">
      <label>State:</label>
     <select name="state" class="form-select">
    <option value="delhi">Delhi</option>
    <option value="up">UP</option>
    <option value="bihar">Bihar</option>
    <option value="mp">MP</option>
</select>
    </div>
   </div>
   
   
   <div class="mb-3">
    <label class="form-level" for="address" >Address</label>
    <textarea rows="2" cols="20" name="address" id="address"></textarea>
</div>

    <div class="mb-3">
      <button type="submit" class="btn btn-success">Add Course</button>
    </div>

 </form>
</div>
 
</body>
</html>