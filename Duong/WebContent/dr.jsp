<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML>
<HEAD><TITLE>Doctor Registration</TITLE></HEAD>
<BODY bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");
Statement stmt = con.createStatement();
ResultSet rs = stmt.executeQuery("select count(*) from Doctors");
int no = 0;
if(rs.next()) no = rs.getInt(1);
con.close();
%>
<h1><center>Doctor Registration</center></h1>
<form method="post" action="drreg.jsp">
<table>
<tr><td rowspan=12><img src="./images/Side Dosage.jpg"></td></tr>
<tr>
  <td>Doctor Id:</td>
  <td><input type="text" name="did" disabled="true" value="<%=no+1%>"></td>
</tr>
<tr>
  <td>First Name:</td>
  <td><input type="text" name="fname"></td>
</tr>
<tr>
  <td>Last Name:</td>
  <td><input type="text" name="lname"></td>
</tr>
<tr>
  <td>Gender:</td>
  <td><input type="text" name="gender"></td>
</tr>
<tr>
  <td>Contact Number:</td>
  <td><input type="text" name="contact"></td>
</tr>
<tr>
  <td>Age:</td>
  <td><input type="text" name="age"></td>
</tr>
<tr>
  <td>Entry Charge:</td>
  <td><input type="text" name="charge"></td>
</tr>
<tr>
  <td>Specialization:</td>
  <td>
    <select name="spec">
      <option>Ear</option>
      <option>Lungs</option>
      <option>Eye</option>
      <option>Kidney</option>
      <option>Heart</option>
      <option>Bone</option>
      <option>General_Physicist</option>
    </select>
  </td>
</tr>
<tr>
  <td>Qualification:</td>
  <td><input type="text" name="quali"></td>
</tr>
<tr>
  <td>Email:</td>
  <td><input type="text" name="email"></td>
</tr>
<tr>
  <td></td>
  <td><input type="submit" value="Submit"></td>
</tr>
</table>
</form>
</BODY>
</HTML>