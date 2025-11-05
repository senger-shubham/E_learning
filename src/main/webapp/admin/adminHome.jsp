<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/bootstrap.css">
<%@include file="adminNav.jsp" %>
</head>
<body>
<%
session =request.getSession();
String email=(String)session.getAttribute("email").toString(); 
%>
<center><h4><%=email %></h4></center>
</body>
</html>