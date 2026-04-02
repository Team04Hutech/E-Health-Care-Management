<html>
<head><title>Bill Generation</title></head>
<body bgcolor="#f09970">
<%@ page import="java.sql.*" %>
<%
int bamount = Integer.parseInt(request.getParameter("amount"));
int pamount = Integer.parseInt(request.getParameter("phrb"));
int total = bamount + pamount;
String pid = (String)session.getAttribute("pid");
java.util.Date d = new java.util.Date();
int year = d.getYear() + 1900;
int month = d.getMonth() + 1;

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con1 = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
    "health_app","123456");

Statement stmt = con1.createStatement();
ResultSet rs = stmt.executeQuery("select count(*) from pay_details");
int no = 1;
if(rs.next()) no = rs.getInt(1) + 1;

PreparedStatement pstm = con1.prepareStatement(
    "select First_Name, Last_Name from Patients where PatientID=?");
pstm.setInt(1, Integer.parseInt(pid));
ResultSet rs2 = pstm.executeQuery();
String pname = "";
if(rs2.next()) pname = rs2.getString(1) + " " + rs2.getString(2);

PreparedStatement pstm2 = con1.prepareStatement(
    "select category, concession from category_details where P_id=?");
pstm2.setString(1, pid);
ResultSet rs3 = pstm2.executeQuery();
String cate = "General";
int conc = 0;
if(rs3.next()) {
    cate = rs3.getString(1);
    conc = rs3.getInt(2);
}

int concession = (int)((conc * bamount) / 100);
int net = total - concession;

java.sql.Date sd = new java.sql.Date(d.getTime());
PreparedStatement pstm4 = con1.prepareStatement(
    "insert into pay_details(bill_no,P_id,bill_date,P_name,category,total_amount,concession,net_amount,pharmacy_bill) values(?,?,?,?,?,?,?,?,?)");
pstm4.setString(1, "B" + no);
pstm4.setString(2, pid);
pstm4.setDate(3, sd);
pstm4.setString(4, pname);
pstm4.setString(5, cate);
pstm4.setInt(6, total);
pstm4.setInt(7, concession);
pstm4.setInt(8, net);
pstm4.setInt(9, pamount);
pstm4.executeUpdate();
con1.close();
%>
<br><br>
<center>
<h2><font color="blue">Bill Generation</font></h2>
<table align="center" border="1">
<tr>
  <td>Bill No:</td><td>B<%=no%></td>
  <td>Category:</td><td><%=cate%></td>
</tr>
<tr>
  <td>Patient Id:</td><td><%=pid%></td>
  <td>Total Bill:</td><td><%=total%></td>
</tr>
<tr>
  <td>Bill Date:</td><td><%=d.getDate()+"-"+month+"-"+year%></td>
  <td>Concession:</td><td><%=concession%></td>
</tr>
<tr>
  <td>Patient Name:</td><td><%=pname%></td>
  <td>Net Bill:</td><td><%=net%></td>
</tr>
<tr>
  <td><a href="./AdminHome.jsp">Back</a></td>
  <td><b>Bill Generated!</b></td>
  <td><a href="./logout.jsp">Logout</a></td>
</tr>
</table>
</center>
</body>
</html>