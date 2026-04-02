<html>
<head></head>
<body>
<%@ page import="java.sql.*" %>
<%
try {
    String aname = request.getParameter("pname");
    String pwd = request.getParameter("pwd");
    String add = request.getParameter("add");
    String dob = request.getParameter("dob");
    String gen = request.getParameter("Gender");
    String role = request.getParameter("role");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    PreparedStatement pstmt = con.prepareStatement(
        "insert into admin_details(username,password,address,dob,gender,role) values(?,?,?,?,?,?)");
    pstmt.setString(1, aname);
    pstmt.setString(2, pwd);
    pstmt.setString(3, add);
    pstmt.setString(4, dob);
    pstmt.setString(5, gen);
    pstmt.setString(6, role);
    pstmt.executeUpdate();
    con.close();
    response.sendRedirect("./AdminHome.jsp");
} catch(Exception e) {
    out.println(e);
    out.println("<center><font color='red'><h1>Try Again</h1></font></center>");
}
%>
</body>
</html>