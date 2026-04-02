<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML>
<HEAD><TITLE>Patient Registration</TITLE></HEAD>
<BODY bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");
Statement stmt = con.createStatement();
ResultSet rs = stmt.executeQuery("select count(*) from Patients");
int no = 0;
if(rs.next()) no = rs.getInt(1);
con.close();
%>
<h1><center>Patient Registration</center></h1>
<form name="f1" method="post" action="prreg.jsp">
<table>
<tr><td rowspan=11><img src="./images/Side Dosage.jpg"></td></tr>
<tr>
  <td>Patient Id:</td>
  <td><input type="text" name="pid" disabled="true" value="<%=no+1%>"></td>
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
  <td>Email:</td>
  <td><input type="text" name="email"></td>
</tr>
<tr>
  <td>Blood Group:</td>
  <td><input type="text" name="blood"></td>
</tr>
<tr>
  <td>Address:</td>
  <td><textarea cols="15" rows="5" name="add"></textarea></td>
</tr>
<tr>
  <td></td>
  <td><input type="submit" value="Submit"></td>
</tr>
</table>
</form>
</BODY>
</HTML>