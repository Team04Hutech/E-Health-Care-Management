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
    String email = request.getParameter("email");
    String blood = request.getParameter("blood");
    String add = request.getParameter("add");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app","123456");
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("select count(*) from Patients");
    int count = 0;
    if(rs.next()) count = rs.getInt(1);

    PreparedStatement pstm = con.prepareStatement(
        "insert into Patients(PatientID,First_Name,Last_Name,Gender,ContactNumber,Age,EmailID,BloodGroup,Address) values(?,?,?,?,?,?,?,?,?)");
    pstm.setInt(1, count + 1);
    pstm.setString(2, fname);
    pstm.setString(3, lname);
    pstm.setString(4, gender);
    pstm.setString(5, contact);
    pstm.setInt(6, age);
    pstm.setString(7, email);
    pstm.setString(8, blood);
    pstm.setString(9, add);
    pstm.executeUpdate();
    con.close();
    response.sendRedirect("./AdminHome.jsp");
} catch(Exception e) {
    out.println("Error: " + e);
}
%>
</body>
</html>