<html>
<head></head>
<body>
<%@ page import="java.sql.*" %>
<%
try {
    String phn = request.getParameter("phname");
    String pwd = request.getParameter("pwd");
    String add = request.getParameter("add");
    String pname = request.getParameter("Pname");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("select count(*) from pharmacy_details");
    int count = 0;
    if(rs.next()) count = rs.getInt(1);

    PreparedStatement pstm = con.prepareStatement(
        "insert into pharmacy_details(ph_id,ph_name,ph_password,ph_address) values(?,?,?,?)");
    pstm.setString(1, "PHID" + (count+1));
    pstm.setString(2, phn);
    pstm.setString(3, pwd);
    pstm.setString(4, add);
    pstm.executeUpdate();
    con.close();
    response.sendRedirect("./AdminHome.jsp");
} catch(Exception e) {
    out.println("Error: " + e);
}
%>
</body>
</html>