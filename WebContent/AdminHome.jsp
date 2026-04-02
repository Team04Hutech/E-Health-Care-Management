<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML>
 <HEAD>
  <TITLE>Administrator</TITLE>
 </HEAD>
 <BODY bgcolor="#f09970">
<h1><center>Welcome Administrator</center></h1>
<table>
<tr>
<td rowspan=8><img src="./images/medicine.jpg"></td>
</tr>
<tr>
<td><a href="cna.jsp"><b>Create New Admin</b></a></td>
</tr>
<tr>
<td><a href="sp.jsp"><b>Schedule Patients</b></a></td>
</tr>
<tr>
<td><a href="Idoct.jsp"><b>Invite Doctors</b></a></td>
</tr>
<tr>
<td>
<form name="f1" method="post" action="./validatepatient.jsp">
<select name="pid">
<!DOCTYPE HTML>

<html>
<head>
<title>Administrator</title>

<style>
body{
    background:#f09970;
    font-family: Arial, sans-serif;
}

h1{
    text-align:center;
    margin-top:40px;
}

.container{
    width:80%;
    margin:auto;
}

table{
    margin:auto;
}

.menu{
    background:white;
    padding:15px;
}

.menu a{
    text-decoration:none;
    color:black;
    font-weight:bold;
}

.menu a:hover{
    color:#ff6600;
}

select{
    padding:5px;
}

input[type=submit]{
    padding:6px 12px;
    background:#ff884d;
    border:none;
    color:white;
    cursor:pointer;
}
</style>

<%@ page import="java.sql.*" %>

</head>

<body>

<h1>Welcome Administrator</h1>

<div class="container">

<table cellpadding="12">

<tr>

<td rowspan="7">
<img src="./images/medicine.jpg" width="260">
</td>

<td class="menu">
<a href="cna.jsp">Create New Admin</a>
</td>

</tr>

<tr>
<td class="menu">
<a href="sp.jsp">Schedule Patients</a>
</td>
</tr>

<tr>
<td class="menu">
<a href="Idoct.jsp">Invite Doctors</a>
</td>
</tr>

<tr>
<td class="menu">

<form method="post" action="./validatepatient.jsp">

<select name="pid">

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
"health_app",
"123456"
);

Statement stmt = con.createStatement();

ResultSet rs = stmt.executeQuery("select * from Patients");

while(rs.next()){
%>

<option value="<%=rs.getString(1)%>">
<%=rs.getString(2)%> <%=rs.getString(3)%>
</option>

<%
}

con.close();
%>

</select>

<input type="submit" value="Validate Patient">

</form>

</td>
</tr>

<tr>
<td class="menu">

<form method="post" action="./gbill.jsp">

<select name="pid1">

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con1 = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
"health_app",
"123456"
);

Statement stmt1 = con1.createStatement();

ResultSet rs1 = stmt1.executeQuery("select * from Patients");

while(rs1.next()){
%>

<option value="<%=rs1.getString(1)%>">
<%=rs1.getString(2)%> <%=rs1.getString(3)%>
</option>

<%
}

con1.close();
%>

</select>

<input type="submit" value="Generate Bill">

</form>

</td>
</tr>

<tr>
<td class="menu">
<a href="logout.jsp">Logout</a>
</td>
</tr>

</table>

</div>

</body>
</html>

%>
</select>
&nbsp;<input type="submit" value="Generate Bill">
</form>
</td>
</tr>
<tr>
<td><a href="logout.jsp"><b>Logout</b></a></td>
</tr>
</table>
</BODY>
</HTML>