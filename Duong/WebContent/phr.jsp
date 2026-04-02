<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML>
<HEAD><TITLE>Pharmacy Registration</TITLE></HEAD>
<BODY bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");
Statement stmt = con.createStatement();
ResultSet rs = stmt.executeQuery("select count(*) from pharmacy_details");
int no = 0;
if(rs.next()) no = rs.getInt(1);
con.close();
%>
<h1><center>Pharmacy Registration</center></h1>
<form method="post" action="phrreg.jsp">
<table>
<tr><td rowspan=8><img src="./images/Side Dosage.jpg"></td></tr>
<tr>
  <td>Pharmacy Id:</td>
  <td><input type="text" name="phid" disabled="true" value="PHID<%=no+1%>"></td>
</tr>
<tr>
  <td>User Name:</td>
  <td><input type="text" name="phname"></td>
</tr>
<tr>
  <td>Password:</td>
  <td><input type="password" name="pwd"></td>
</tr>
<tr>
  <td>Confirm Password:</td>
  <td><input type="password" name="cpwd"></td>
</tr>
<tr>
  <td>Pharmacy Name:</td>
  <td><input type="text" name="Pname"></td>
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