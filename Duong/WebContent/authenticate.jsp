<html>
<body bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<h1><center>Welcome Administrator</center></h1>
<%
String str = request.getParameter("doct");
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    PreparedStatement pstm = con.prepareStatement(
        "update Doctors set status='true' where DoctorID=?");
    pstm.setString(1, str);
    pstm.executeUpdate();
    con.close();
} catch(Exception e) {
    out.println("Error: " + e);
}
%>
<a href="./Idoct.jsp">Back</a>
<br><br><br>
<center><b><%=str%> is Authenticated</b></center>
</body>
</html>