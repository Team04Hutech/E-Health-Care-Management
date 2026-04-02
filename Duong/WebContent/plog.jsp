<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Home</title>
</head>

<body bgcolor="#f09970">

<%
String pid = (String)session.getAttribute("uname");

if(pid == null){
    response.sendRedirect("login.jsp");
    return;
}

String dname = "Not scheduled";
String status = "Pending";

Connection con = null;
PreparedStatement stmt = null;
ResultSet rs = null;

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app",
        "123456"
    );

    stmt = con.prepareStatement(
        "SELECT DoctorName, Appointment_Status FROM Appointments WHERE PatientId=? LIMIT 1"
    );

    stmt.setInt(1, Integer.parseInt(pid));

    rs = stmt.executeQuery();

    if(rs.next()){
        dname = rs.getString("DoctorName");
        status = rs.getString("Appointment_Status");
    }

}catch(Exception e){
    out.println("Database Error: " + e.getMessage());
}
finally{
    if(rs!=null) rs.close();
    if(stmt!=null) stmt.close();
    if(con!=null) con.close();
}
%>

<h1><center>Welcome <%=pid%></center></h1>

<br><br><br>

<h3>
<center>
You are scheduled to meet Dr. <b><%=dname%></b>
<br><br>
Status: <b><%=status%></b>
</center>
</h3>

<br><br>

<center>
<a href="<%=request.getContextPath()%>/patdaig.jsp">Diagnostic Report</a>
&nbsp;&nbsp;&nbsp;
<a href="logout.jsp">Logout</a>
</center>

</body>
</html>