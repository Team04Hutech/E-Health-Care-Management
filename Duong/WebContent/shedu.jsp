<%@ page import="java.sql.*" %>

<html>
<head>
<title>Schedule Appointment</title>
</head>

<body>

<%
try {

    String did = request.getParameter("did");
    String pid = (String) session.getAttribute("pid");
    String date = request.getParameter("date");
    String month = request.getParameter("month");
    String year = request.getParameter("year");

    // Kiểm tra dữ liệu null
    if(did == null || pid == null || date == null || month == null || year == null){
        out.println("<h3>Missing data. Please go back and try again.</h3>");
        return;
    }

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
        "health_app",
        "123456"
    );

    // Lấy thông tin doctor
    PreparedStatement ps = con.prepareStatement(
        "SELECT First_Name, Last_Name, Doctor_Type, Qualification, Entry_Charge FROM Doctors WHERE DoctorID=?"
    );

    ps.setInt(1, Integer.parseInt(did));

    ResultSet rs = ps.executeQuery();

    String dname = "";
    String dtype = "";
    String quali = "";
    int fees = 0;

    if(rs.next()){
        dname = rs.getString("First_Name") + " " + rs.getString("Last_Name");
        dtype = rs.getString("Doctor_Type");
        quali = rs.getString("Qualification");
        fees = rs.getInt("Entry_Charge");
    }

    rs.close();
    ps.close();

    // Tạo AppointmentID mới
    Statement stmt = con.createStatement();

    ResultSet rs2 = stmt.executeQuery("SELECT COUNT(*) FROM Appointments");

    int appId = 1;

    if(rs2.next()){
        appId = rs2.getInt(1) + 1;
    }

    rs2.close();
    stmt.close();

    // Insert appointment
    PreparedStatement pstm = con.prepareStatement(
        "INSERT INTO Appointments(AppointmentID,Problem,PatientId,DoctorName,DoctorID,DoctorType,Qualification,DoctorFees,PaymentStatus,Appointment_Status) VALUES(?,?,?,?,?,?,?,?,?,?)"
    );

    pstm.setInt(1, appId);
    pstm.setString(2, "Scheduled");
    pstm.setInt(3, Integer.parseInt(pid));
    pstm.setString(4, dname);
    pstm.setInt(5, Integer.parseInt(did));
    pstm.setString(6, dtype);
    pstm.setString(7, quali);
    pstm.setInt(8, fees);
    pstm.setString(9, "Pending");
    pstm.setString(10, date + "-" + month + "-" + year);

    pstm.executeUpdate();

    pstm.close();
    con.close();

    // Redirect về trang Admin
    response.sendRedirect("AdminHome.jsp");

}
catch(Exception e){

    out.println("<h3>Error occurred:</h3>");
    out.println(e.toString());

}
%>

</body>
</html>