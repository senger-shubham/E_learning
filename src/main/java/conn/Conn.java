package conn;

import java.sql.*;

public class Conn {
	public static Connection con;
	public static Connection getCon() {
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/e_learning","root","bangbang@1234");
			System.out.println("Connection is created");
		}catch(Exception e) {
			e.printStackTrace();
			return null;
		}
		return con;
	}

}
