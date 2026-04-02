<html>
<head></head>
<body bgcolor="#f09970">
<br><br><br>
<font align="right"><a href="./AdminHome.jsp">Back</a></font>
<br><br>
<%@ page import="java.sql.*" %>
<form action="validate2.jsp" method="post">
<%
String pid = request.getParameter("pid");
String pname = "";
String problem = "";
int age = 0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    PreparedStatement pstm = con.prepareStatement(
        "select * from Patients where PatientID=?");
    pstm.setInt(1, Integer.parseInt(pid));
    ResultSet rs = pstm.executeQuery();
    while(rs.next()) {
        pname = rs.getString("First_Name") + " " + rs.getString("Last_Name");
        age = rs.getInt("Age");
        problem = "General";
    }
    session.setAttribute("pid", pid);
    session.setAttribute("pname", pname);
    session.setAttribute("age", Integer.toString(age));
    session.setAttribute("problem", problem);
    con.close();
} catch(Exception e) {
    out.println("Error: " + e);
}
%>
<table align="center">
<tr>
  <td>Patient ID:</td>
  <td><input type="text" disabled="true" value="<%=pid%>"></td>
</tr>
<tr>
  <td>Patient Name:</td>
  <td><input type="text" disabled="true" value="<%=pname%>"></td>
</tr>
<tr>
  <td>Age:</td>
  <td><input type="text" disabled="true" value="<%=age%>"></td>
</tr>
<tr>
  <td>Problem:</td>
  <td><input type="text" disabled="true" value="<%=problem%>"></td>
</tr>
<tr>
  <td>Category:</td>
  <td>
    <select name="cate">
      <option>General</option>
      <option>HalfYear</option>
      <option>Senior</option>
    </select>
  </td>
</tr>
<tr>
  <td>Concession: (%)</td>
  <td><input type="text" name="cone"></td>
</tr>
<tr>
  <td></td>
  <td><input type="submit" value="Validate"></td>
</tr>
</table>
</form>
</body>
</html>