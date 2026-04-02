<html>
<head></head>
<body bgcolor="#f09970">

<html>
<head>
<title>Schedule Doctor Visit</title>

<style>
body{
    background:#f09970;
    font-family: Arial, sans-serif;
}

h1{
    text-align:center;
    margin-top:30px;
}

.container{
    width:60%;
    margin:auto;
}

table{
    margin:auto;
    background:white;
    border-collapse:collapse;
}

th,td{
    padding:12px 18px;
}

th{
    background:#ff884d;
    color:white;
}

select{
    padding:5px;
}

input[type=submit]{
    padding:6px 14px;
    background:#ff884d;
    border:none;
    color:white;
    cursor:pointer;
}

.home{
    text-align:center;
    margin-bottom:20px;
}

.home a{
    text-decoration:none;
    font-weight:bold;
}
</style>

<%@ page import="java.sql.*" %>

</head>

<body>

<h1>Welcome Administrator</h1>

<div class="home">
<a href="./AdminHome.jsp">Home</a>
</div>

<div class="container">

<%
String str = request.getParameter("pid");
session.setAttribute("pid", str);

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
"health_app",
"123456"
);
%>

<form name="f1" action="shedu.jsp" method="post">

<table border="2">

<tr>
<th colspan="2">Doctor Visit Schedule</th>
</tr>

<tr>
<td>Date to Visit:</td>

<td>

<select name="date">

<%
java.util.Date jd = new java.util.Date();

int date = jd.getDate();
int mm = jd.getMonth()+1;
int year = jd.getYear()+1900;

for(int i=1;i<32;i++){
%>

<option value="<%=i%>"><%=i%></option>

<%
}
%>

</select>

<select name="month">
<option value="<%=mm%>"><%=mm%></option>
<option value="<%=mm+1%>"><%=mm+1%></option>
</select>

<select name="year">
<option value="<%=year%>"><%=year%></option>
</select>

  dd-mm-yy

</td>

</tr>

<tr>

<td>Doctor:</td>

<td>

<select name="did">

<%
Statement stmt = con.createStatement();

ResultSet rs = stmt.executeQuery(
"select DoctorID, First_Name, Last_Name from Doctors where status='true'"
);

while(rs.next()){
%>

<option value="<%=rs.getString(1)%>">
<%=rs.getString(1)%> - <%=rs.getString(2)%> <%=rs.getString(3)%>
</option>

<%
}

con.close();
%>

</select>

</td>

</tr>

<tr>
<td></td>

<td>
<input type="submit" value="Schedule">
</td>

</tr>

</table>

</form>

</div>

</body>
</html>

    </select>
  </td>
</tr>

</table>
</form>
</body>
</html>