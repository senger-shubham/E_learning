<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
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
<div class="container mt-4 p-4 rounded-4 shadow"
     style="background-color:#ede9fe; color:#4c1d95;">

<table class="table">
  <thead>
    <tr>
      <th scope="col">ID</th>
      <th scope="col">Name</th>
      <th scope="col">Email</th>
      <th scope="col">Course</th>
      <th scope="col">Phone</th>
      <th scope="col">Password</th>
      <th scope="col">City</th>
      <th scope="col">Fee/Amount</th>
      <th scope="col">State</th>
      <th scope="col">Address</th>
      <th scope="col">Action</th>

    </tr>
  </thead>
  <tbody>
  <%
  try{
	  Connection dbs=Conn.getCon();
	  String q="select*from student";
	  PreparedStatement ps = dbs.prepareStatement(q);
	  ResultSet rs= ps.executeQuery();
	  while(rs.next()){
		  
		%>
		<tr>
		<td><%=rs.getString("id") %> </td>
		<td><%=rs.getString("user") %> </td>
		<td><%=rs.getString("email") %> </td>
		<td><%=rs.getString("course") %> </td>
		<td><%=rs.getString("phone") %> </td>
		<td><%=rs.getString("password") %> </td>
		<td><%=rs.getString("city") %> </td>
		<td><%=rs.getString("fee") %> </td>
		<td><%=rs.getString("state") %> </td>
		<td><%=rs.getString("address") %> </td>
		<td> <a href="edit.jsp?id=<%=rs.getString("id") %>" type="button" class="btn btn-success">Edit</a>
		<td> <a href="delete.jsp?id=<%=rs.getString("id") %>" type="button" class="btn btn-warning">Delete</a>
		</td>
		</tr>
		<%
	  }
  }catch(Exception e){
  e.printStackTrace();
  }
  %>
  </tbody>

</table>
</div>
</body>
</html>