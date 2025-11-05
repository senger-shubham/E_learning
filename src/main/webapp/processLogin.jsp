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
String email=request.getParameter("email");
String password=request.getParameter("password");

if((password.equals("1234"))&&(email.equals("admin@gmail.com"))){
	session =request.getSession();
	session.setAttribute("email",email);
	response.sendRedirect("admin/adminHome.jsp");
}else {
	
	try{
		Connection dbs=Conn.getCon();
		String q="select * from register where email=? and password=?";
		PreparedStatement ps = dbs.prepareStatement(q);
		ps.setString(1, email);
		ps.setString(2, password);
		
		
		ResultSet rs=ps.executeQuery();
		
		if(rs.next()){
			session =request.getSession();
			session.setAttribute("email",email);
			response.sendRedirect("user/userDashboard.jsp");
		}else{
			out.print("Error");
			RequestDispatcher rd=request.getRequestDispatcher("session.jsp");
			rd.include(request,response);
		}
	}catch(Exception e){
		e.printStackTrace();
	}
}
%>

</body>
</html>