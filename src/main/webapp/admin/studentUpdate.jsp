<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
request.setCharacterEncoding("UTF-8");
String id = request.getParameter("id");
String user = request.getParameter("user");
String email = request.getParameter("email");
String course = request.getParameter("course");
String phone = request.getParameter("phone");
String password = request.getParameter("password");
String city = request.getParameter("city");
String fee = request.getParameter("fee");
String state = request.getParameter("state");
String address = request.getParameter("address");

int i = 0;

try (Connection dbs = Conn.getCon()) {
    String q = "update student set user=?, email=?, course=?, phone=?, password=?,city=?,fee=?, state=?, address=? where id=?";
    PreparedStatement ps = dbs.prepareStatement(q);
    ps.setString(1, user);
    ps.setString(2, email);
    ps.setString(3, course);
    ps.setString(4, phone);
    ps.setString(5, password);
    ps.setString(6,city );
    ps.setString(7, fee );
    ps.setString(8, state);
    ps.setString(9, address);
    ps.setString(10, id);
    
    i = ps.executeUpdate();
    
} catch (Exception e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
}

if (i > 0) {
    response.sendRedirect("allData.jsp");
} else {
    out.println("<h2>Something went wrong. Please try again.</h2>");
    RequestDispatcher rd = request.getRequestDispatcher("edit.jsp");
    rd.include(request, response);
}
%>
</body>
</html>