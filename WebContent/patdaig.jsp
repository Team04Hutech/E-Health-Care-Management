<html>
<head><title>Patient Diagnostic</title></head>
<body bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<%
String pid = (String)session.getAttribute("uname");
%>
<h2><center>Welcome&nbsp;<%=pid%></center></h2>
<br><br><br>
<table align="center" border="2">
<tr><th colspan="2">Diagnostic Details</th></tr>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");
PreparedStatement pstm = con.prepareStatement(
    "select * from diagnostic_details where p_id=?");
pstm.setString(1, pid);
ResultSet rs = pstm.executeQuery();
int no = 0;
while(rs.next()) {
    if(no < 1) {
        out.println("<tr><td>Patient ID</td><td>" + rs.getString(1) + "</td></tr>");
        out.println("<tr><td>Predictions</td><td>" + rs.getString(2) + "</td></tr>");
        out.println("<tr><td>Medicines</td><td>" + rs.getString(3) + "</td></tr>");
        out.println("<tr><td>Dosage</td><td>" + rs.getInt(4) + "</td></tr>");
        out.println("<tr><td>From Date</td><td>" + rs.getString(5) + "</td></tr>");
        out.println("<tr><td>To Date</td><td>" + rs.getString(6) + "</td></tr>");
        out.println("<tr><td>Usage Directions</td><td>" + rs.getString(7) + "</td></tr>");
        out.println("<tr><td>Pharmacy ID</td><td>" + rs.getString(8) + "</td></tr>");
    }
    no++;
}
if(no == 0) out.println("<tr><td colspan='2'>No diagnostic records found</td></tr>");
con.close();
%>
</table>
<center><h4><a href="./logout.jsp">Logout</a></h4></center>
</body>
</html>