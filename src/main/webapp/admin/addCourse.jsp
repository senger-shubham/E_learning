<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Course</title>
<%@include file="adminNav.jsp" %>
<link rel="stylesheet" href="../css/bootstrap.css">
</head>

<body style="background-color: #f3e8ff;">

<div class="container mt-4 p-4 rounded" style="background-color:#6d28d9; color:#fff;">
  <h2 class="mb-4">Add Course</h2>

  <form action="addData.jsp" method="post">

  <div class="row">
    <div class="mb-3 col-6">
      <label>Course Title</label>
      <input type="text" placeholder="Enter course title..." name="courseTitle" required class="form-control">
    </div>

    <div class="mb-3 col-6">
      <label>Description</label>
      <input type="text" placeholder="Enter course description..." name="description" required class="form-control">
    </div>
 </div>
<div class="row">
    <div class="mb-3 col-6">
      <label>Duration</label>
      <select name="duration" required class="form-select">
        <option value="3months">3 Months</option>
        <option value="6months">6 Months</option>
        <option value="8months">8 Months</option>
        <option value="1year">1 Year</option>
        <option value="2year">2 Year</option>
      </select>
    </div>

    <div class="mb-3 col-6">
      <label>Fees</label>
      <input type="text" placeholder="Enter course fees..." name="fees" required class="form-control">
    </div>


  <div class="row">
    <div class="mb-3 col-6">
      <label>Project Type</label>
      <select name="projectType" required class="form-select">
        <option value="simple">Simple</option>
        <option value="minor">Minor</option>
        <option value="major">Major</option>
      </select>
    </div>
  
  
    <div class="mb-3 col-6">
      <label>Trainer Name</label>
      <input type="text" placeholder="Enter trainer name..." name="trainerName" required class="form-control">
    </div>
  </div>
  
  <div class="mb-3 col-6">
      <label>Admission Date</label>
      <input type="date" name="admissionDate" required class="form-control">
    </div>
  
  <div class="mb-3 col-6">
      <label> Batch End Date</label>
      <input type="date" name="endDate" required class="form-control">
    </div>
    <div>
      <button class="btn btn-success">Add</button>
    </div>

  </form>

</div>

</body>
</html>
