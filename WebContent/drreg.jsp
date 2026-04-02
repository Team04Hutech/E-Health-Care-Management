<html>
<head></head>
<body>
<%@ page import="java.sql.*" %>
<%
try {
    String fname = request.getParameter("fname");
    String lname = request.getParameter("lname");
    String gender = request.getParameter("gender");
    String contact = request.getParameter("contact");
    int age = Integer.parseInt(request.getParameter("age"));
    int charge = Integer.parseInt(request.getParameter("charge"));
    String spec = request.getParameter("spec");
    String quali = request.getParameter("quali");
    String email = request.getParameter("email");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("select count(*) from Doctors");
    int count = 0;
    if(rs.next()) count = rs.getInt(1);

    PreparedStatement pstm = con.prepareStatement(
        "insert into Doctors(DoctorID,First_Name,Last_Name,Gender,ContactNumber,Age,Entry_Charge,Qualification,Doctor_Type,Email_Id,status) values(?,?,?,?,?,?,?,?,?,?,?)");
    pstm.setInt(1, count + 1);
    pstm.setString(2, fname);
    pstm.setString(3, lname);
    pstm.setString(4, gender);
    pstm.setString(5, contact);
    pstm.setInt(6, age);
    pstm.setInt(7, charge);
    pstm.setString(8, quali);
    pstm.setString(9, spec);
    pstm.setString(10, email);
    pstm.setString(11, "false");
    pstm.executeUpdate();
    con.close();
    response.sendRedirect("./AdminHome.jsp");
} catch(Exception e) {
    out.println("Error: " + e);
}
%>
</body>
</html>