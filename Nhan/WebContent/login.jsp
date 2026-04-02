<%@ page import="java.sql.*" %>
<%
    // Only process login when form is submitted
    String username = request.getParameter("user");
    String password = request.getParameter("pwd");
    String utype = request.getParameter("utype");
    boolean flag = false;

    if(username != null && password != null && utype != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
                "health_app","123456");
            Statement stmt = con.createStatement();

            if(utype.equals("Administrator")) {
                ResultSet rs = stmt.executeQuery("SELECT * FROM admin_details");
                while(rs.next()) {
                    if(username.equals(rs.getString(1)) && password.equals(rs.getString(2)))
                        flag = true;
                }
                if(flag) {
                    session.setAttribute("uname", username);
                    response.sendRedirect(request.getContextPath() + "/AdminHome.jsp");
                } else response.sendRedirect(request.getContextPath() + "/unsuccess.html");
            }
            else if(utype.equals("Patient")) {

                ResultSet rs = stmt.executeQuery(
                    "SELECT * FROM Users WHERE userType='Patient'"
                );

                while(rs.next()) {

                    if(username.equals(rs.getString("username")) &&
                       password.equals(rs.getString("Password")))
                    {
                        flag = true;
                        session.setAttribute("uname", rs.getString("userID"));
                    }
                }

                if(flag)
                    response.sendRedirect(request.getContextPath() + "/plog.jsp");
                else
                    response.sendRedirect(request.getContextPath() + "/unsuccess.html");
            }
            else if(utype.equals("Doctor")) {

                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM Users WHERE username=? AND Password=? AND userType='Doctor'"
                );

                ps.setString(1, username);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if(rs.next()){
                    session.setAttribute("uname", username);
                    response.sendRedirect(request.getContextPath() + "/dlog.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/unsuccess.html");
                }
            }
            else if(utype.equals("Pharmacy")) {

                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM pharmacy_details WHERE username=? AND ph_password=?"
                );

                ps.setString(1, username);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if(rs.next()){
                    session.setAttribute("uname", username);
                    response.sendRedirect(request.getContextPath() + "/pharmhome.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/unsuccess.html");
                }
            }
            con.close();
        } catch(Exception e) {
            response.sendRedirect(request.getContextPath() + "/unsuccess.html");
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Healthcare System Login</title>
    <style>
        /* Reset and body styling */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #001F3F, #003F7F);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Login container */
        .login-container {
            background: white;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            width: 350px;
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #333;
        }

        input, select {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background-color: #3A8DFF;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        button:hover {
            background-color: #1F5CC8;
        }

        /* Responsive text */
        @media(max-width: 400px){
            .login-container { width: 90%; padding: 30px 20px; }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Login to Healthcare System</h2>
        <form action="login.jsp" method="post">
            <input type="text" name="user" placeholder="Username" required>
            <input type="password" name="pwd" placeholder="Password" required>
            <select name="utype" required>
                <option value="">Select Account Type</option>
                <option value="Administrator">Administrator</option>
                <option value="Patient">Patient</option>
                <option value="Doctor">Doctor</option>
                <option value="Pharmacy">Pharmacy</option>
            </select>
            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html>