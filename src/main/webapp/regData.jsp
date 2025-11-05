<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>
</head>
<body>

<%
request.setCharacterEncoding("UTF-8");

String user = request.getParameter("user");
String email = request.getParameter("email");
String course = request.getParameter("course");
String phone = request.getParameter("phone");
String password = request.getParameter("password");
String state = request.getParameter("state");
String address = request.getParameter("address");

int i = 0;

try (Connection dbs = Conn.getCon()) {
    String q = "INSERT INTO register(user, email, course, phone, password, state, address) VALUES (?, ?, ?, ?, ?, ?, ?)";
    PreparedStatement ps = dbs.prepareStatement(q);
    ps.setString(1, user);
    ps.setString(2, email);
    ps.setString(3, course);
    ps.setString(4, phone);
    ps.setString(5, password);
    ps.setString(6, state);
    ps.setString(7, address);
    
    i = ps.executeUpdate();
    
} catch (Exception e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
}

if (i > 0) {
    response.sendRedirect("session.jsp");
} else {
    out.println("<h2>Something went wrong. Please try again.</h2>");
    RequestDispatcher rd = request.getRequestDispatcher("signup.jsp");
    rd.include(request, response);
}
%>

</body>
</html>
