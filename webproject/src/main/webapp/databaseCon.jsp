
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Database Connection</title>
</head>
<body>

<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");

    try {
        // Load MySQL Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Establish connection
        
        Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/mydata9494a",
    "root",
    "Ca@123456"
);

        // SQL query
        String s = "INSERT INTO orders(name,email) VALUES(?,?)";

        PreparedStatement ps = con.prepareStatement(s);

        ps.setString(1, name);
        ps.setString(2, email);

        int res = ps.executeUpdate();

        if (res > 0) {
            out.println("Registered successfully!");
        }

        ps.close();
        con.close();

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

</body>
</html>
