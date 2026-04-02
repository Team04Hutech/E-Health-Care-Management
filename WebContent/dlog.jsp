<html>
<head></head>
<body bgcolor="#f09970">
<br><br><br>
<h2><center>Welcome&nbsp;<%=session.getAttribute("uname")%></center></h2>
<html>
<head>
<title>Doctor Home</title>

<style>
body{
    background:#f09970;
    font-family: Arial, sans-serif;
}

h2{
    margin-top:40px;
}

.container{
    width:80%;
    margin:auto;
    text-align:center;
}

table{
    border-collapse:collapse;
    margin:auto;
    background:white;
}

th,td{
    padding:10px 18px;
    text-align:center;
}

th{
    background:#ff884d;
    color:white;
}

select{
    padding:6px;
}

input[type=submit]{
    padding:6px 14px;
    background:#ff884d;
    border:none;
    color:white;
    cursor:pointer;
}
</style>

</head>

<body>

<div class="container">


<%@ page import="java.sql.*" %>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
"health_app",
"123456"
);

String dname = (String)session.getAttribute("uname");

PreparedStatement stmt = con.prepareStatement(
"select * from Appointments where DoctorName=?"
);

stmt.setString(1,dname);

ResultSet rs = stmt.executeQuery();

String pid[] = new String[1000];
int no = 0;
%>

<br><br>

<table border="2">

<tr>
<th>Patient ID</th>
<th>Problem</th>
<th>Status</th>
</tr>

<%
while(rs.next())
{
pid[no] = String.valueOf(rs.getInt("PatientId"));
%>

<tr>
<td><%=pid[no]%></td>
<td><%=rs.getString("Problem")%></td>
<td><%=rs.getString("Appointment_Status")%></td>
</tr>

<%
no++;
}

if(no==0){
%>

<tr>
<td colspan="3">No patients found</td>
</tr>

<%
}
%>

</table>

<br><br><br>

<table>

<tr>
<th>Check Diagnostic Report:</th>

<form action="./doctdiag.jsp" method="post">

<td>
<select name="pidd">

<%
for(int i=0;i<no;i++){
%>

<option value="<%=pid[i]%>"><%=pid[i]%></option>

<%
}
%>

</select>
</td>

<td>
<input type="submit" value="Submit">
</td>

</form>

</tr>

</table>

</div>

</body>
</html>

</select></td>
&nbsp;&nbsp;
</form>
</tr>
</table>
</body>
</html>