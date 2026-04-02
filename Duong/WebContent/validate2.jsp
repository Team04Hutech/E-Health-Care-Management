<html>
<head></head>
<body bgcolor="#f09970">
<br><br><br>
<font align="right" size="3"><a href="./AdminHome.jsp">Back</a></font>
<br><br>
<%@ page import="java.sql.*" %>
<form action="validatepatient.jsp" method="post">
<%
String pid = (String)session.getAttribute("pid");
String pname = (String)session.getAttribute("pname");
String problem = (String)session.getAttribute("problem");
int age = Integer.parseInt((String)session.getAttribute("age"));
String cate = request.getParameter("cate");
String cone = request.getParameter("cone");

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    PreparedStatement pstm = con.prepareStatement(
        "insert into category_details(P_id,P_name,cat_name,cat_desc,category,concession) values(?,?,?,?,?,?)");
    pstm.setString(1, pid);
    pstm.setString(2, pname);
    pstm.setString(3, cate);
    pstm.setString(4, problem);
    pstm.setString(5, cate);
    pstm.setInt(6, Integer.parseInt(cone));
    pstm.executeUpdate();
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
  <td><input type="text" disabled="true" value="<%=cate%>"></td>
</tr>
<tr>
  <td>Concession: (%)</td>
  <td><input type="text" disabled="true" value="<%=cone%>"></td>
</tr>
<tr>
  <td colspan="2"><font color="blue"><h3>Patient Validated!</h3></font></td>
</tr>
<tr>
  <td colspan="2"><a href="./AdminHome.jsp">Back to Home</a></td>
</tr>
</table>
</form>
</body>
</html>