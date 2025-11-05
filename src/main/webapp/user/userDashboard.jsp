<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="useNav.jsp" %>
</head>
<body>
<%
session =request.getSession();
String email=(String)session.getAttribute("email").toString();
%>
<center> Welcome User: <%=email %></center>
</body>
</html>