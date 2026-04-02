<html>
<head></head>
<body bgcolor="#f09970">
<br><br>
<h2><center>Welcome&nbsp;<%=session.getAttribute("uname")%></center></h2>
<%@ page import="java.sql.*" %>
<%
String pid = (String)session.getAttribute("pid3");
String med = request.getParameter("med");
String pred = request.getParameter("pred");
String dosage = request.getParameter("dosage");
String fd = request.getParameter("fd");
String td = request.getParameter("td");
String ud = request.getParameter("ud");
String phrd = request.getParameter("phid");
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    PreparedStatement pstm = con.prepareStatement(
        "insert into diagnostic_details(p_id,predictions,medicines,dosage,from_date,to_date,usage_direction,pharmacy_id,report_id) values(?,?,?,?,?,?,?,?,?)");
    pstm.setString(1, pid);
    pstm.setString(2, pred);
    pstm.setString(3, med);
    pstm.setInt(4, Integer.parseInt(dosage));
    pstm.setString(5, fd);
    pstm.setString(6, td);
    pstm.setString(7, ud);
    pstm.setString(8, phrd);
    pstm.setString(9, phrd);
    pstm.executeUpdate();
    con.close();
} catch(Exception e) {
    out.println("Error: " + e);
}
%>
<center>
<h4><b><%=pid%> diagnostic details are updated</b></h4>
<a href="./logout.jsp">Logout</a>
</center>
</body>
</html>