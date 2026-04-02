<html>
<head><title>Bill Generation</title></head>
<body bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<%
String pid = request.getParameter("pid1");
session.setAttribute("pid", pid);
java.util.Date d = new java.util.Date();
int year = d.getYear() + 1900;
int month = d.getMonth() + 1;

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con1 = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");

// Đếm số bill
Statement stmt = con1.createStatement();
ResultSet rs = stmt.executeQuery("select count(*) from pay_details");
int no = 1;
if(rs.next()) no = rs.getInt(1) + 1;

// Lấy thông tin bệnh nhân
PreparedStatement pstm = con1.prepareStatement(
    "select First_Name, Last_Name from Patients where PatientID=?");
pstm.setInt(1, Integer.parseInt(pid));
ResultSet rs2 = pstm.executeQuery();
String pname = "";
if(rs2.next()) pname = rs2.getString(1) + " " + rs2.getString(2);

// Lấy thông tin category
PreparedStatement pstm2 = con1.prepareStatement(
    "select category, concession from category_details where P_id=?");
pstm2.setString(1, pid);
ResultSet rs3 = pstm2.executeQuery();
String cate = "General";
int con = 0;
if(rs3.next()) {
    cate = rs3.getString(1);
    con = rs3.getInt(2);
}
con1.close();
%>
<br><br>
<center>
<h2><font color="blue">Bill Generation</font></h2>
<form action="./gbill2.jsp" method="post">
<table align="center">
<tr>
  <td>Bill No:</td>
  <td><input type="text" disabled="true" value="B<%=no%>"></td>
  <td>Category:</td>
  <td><input type="text" disabled="true" value="<%=cate%>"></td>
</tr>
<tr>
  <td>Patient Id:</td>
  <td><input type="text" disabled="true" value="<%=pid%>"></td>
  <td>Bill Amount:</td>
  <td><input type="text" name="amount"></td>
</tr>
<tr>
  <td>Bill Date:</td>
  <td><input type="text" disabled="true" value="<%=d.getDate()+"-"+month+"-"+year%>"></td>
  <td>Pharmacy Bill:</td>
  <td><input type="text" name="phrb"></td>
</tr>
<tr>
  <td>Patient Name:</td>
  <td><input type="text" disabled="true" value="<%=pname%>"></td>
  <td>Concession:(%):</td>
  <td><input type="text" disabled="true" value="<%=con%>"></td>
</tr>
<tr>
  <td><a href="./AdminHome.jsp">Back</a></td>
  <td><input type="submit" value="Submit"></td>
  <td><a href="./logout.jsp">Logout</a></td>
</tr>
</table>
</form>
</center>
</body>
</html>