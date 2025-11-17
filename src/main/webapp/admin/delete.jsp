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


int i = 0;

try (Connection dbs = Conn.getCon()) {
    String q = "delete from student where id=?";
    PreparedStatement ps = dbs.prepareStatement(q);
   
    ps.setString(1, id);
    
    i = ps.executeUpdate();
    
} catch (Exception e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
}

if (i > 0) {
    response.sendRedirect("allData.jsp");
} else {
    out.println("<h2>Something went wrong. Please try again.</h2>");
    RequestDispatcher rd = request.getRequestDispatcher("allData.jsp");
    rd.include(request, response);
}
%>

</body>
</html>