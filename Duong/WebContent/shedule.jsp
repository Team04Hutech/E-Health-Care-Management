<html>
<head></head>
<body bgcolor="#f09970">
<center><h1>Welcome Administrator</h1></center>
<a href="./AdminHome.jsp">Home</a>
<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");
Statement stmt = con.createStatement();
ResultSet rs = stmt.executeQuery(
    "select p.PatientID, p.First_Name, p.Last_Name, a.Problem, a.Appointment_Status, a.DoctorName " +
    "from Patients p left join Appointments a on p.PatientID=a.PatientId");
%>
<br><br><br><br>
<table align="center" border="2">
<tr>
  <th>Patient ID</th>
  <th>Name</th>
  <th>Problem</th>
  <th>Status</th>
  <th>Doctor</th>
</tr>
<%
while(rs.next()) {
    out.println("<tr>");
    out.println("<td>" + rs.getString(1) + "</td>");
    out.println("<td>" + rs.getString(2) + " " + rs.getString(3) + "</td>");
    out.println("<td>" + (rs.getString(4)==null?"N/A":rs.getString(4)) + "</td>");
    out.println("<td>" + (rs.getString(5)==null?"To be scheduled":rs.getString(5)) + "</td>");
    out.println("<td>" + (rs.getString(6)==null?"To be scheduled":rs.getString(6)) + "</td>");
    out.println("</tr>");
}
%>
</table>
<br><br>
<center>Select Patient Id:&nbsp;&nbsp;&nbsp;
<form action="./shedule.jsp" method="post">
<select name="pid">
<%
ResultSet rs2 = stmt.executeQuery(
    "select p.PatientID, p.First_Name, p.Last_Name from Patients p " +
    "where p.PatientID not in (select PatientId from Appointments)");
while(rs2.next()) {
    out.println("<option value='" + rs2.getString(1) + "'>" +
        rs2.getString(1) + " - " + rs2.getString(2) + " " + rs2.getString(3) + "</option>");
}
con.close();
%>
</select>
<input type="submit" value="Schedule">
</form>
</center>
</body>
</html>