<html>
<head></head>
<body bgcolor="#f09970">
<br><br>
<h2><center>Welcome&nbsp;<%=session.getAttribute("uname")%></center></h2>
<br><br><br>
<%@ page import="java.sql.*" %>
<%
String pid = request.getParameter("pidd");
session.setAttribute("pid3", pid);
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");
Statement stmt = con.createStatement();
ResultSet rs = stmt.executeQuery("select * from pharmacy_details");
%>
<table align="center">
<form action="./doctdiag2.jsp">
<tr>
  <th>Patient ID:</th>
  <td><input type="text" name="pid" disabled="true" value="<%=pid%>"></td>
</tr>
<tr>
  <th>Predictions:</th>
  <td><input type="text" name="pred"></td>
</tr>
<tr>
  <th>Medicines:</th>
  <td><input type="text" name="med"></td>
</tr>
<tr>
  <th>Dosage:</th>
  <td><input type="text" name="dosage"></td>
</tr>
<tr>
  <th>From Date:(dd-mm-yy)</th>
  <td><input type="text" name="fd"></td>
</tr>
<tr>
  <th>To Date:(dd-mm-yy)</th>
  <td><input type="text" name="td"></td>
</tr>
<tr>
  <th>Usage Direction:</th>
  <td><input type="text" name="ud"></td>
</tr>
<tr>
  <th>Pharmacy Id:</th>
  <td>
    <select name="phid">
    <%
    while(rs.next()) {
        out.println("<option value='" + rs.getString(1) + "'>" + rs.getString(1) + " - " + rs.getString(2) + "</option>");
    }
    con.close();
    %>
    </select>
  </td>
</tr>
<tr>
  <td></td>
  <td><input type="submit" value="Submit"></td>
</tr>
</form>
</table>
</body>
</html>