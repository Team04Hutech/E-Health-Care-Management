<html>
<head></head>
<body bgcolor="#f09970">
<center><h1>Welcome Administrator</h1></center>
<br><br>
<a href="./AdminHome.jsp">Back</a>
<a href="./logout.jsp">Logout</a>
<br><br>
<html>
<head>
<title>Authenticate Doctor</title>

<style>
body{
    background:#f09970;
    font-family: Arial, sans-serif;
}

h1{
    text-align:center;
    margin-top:30px;
}

.menu{
    text-align:center;
    margin-top:10px;
}

.menu a{
    margin:0 15px;
    text-decoration:none;
    font-weight:bold;
}

.container{
    width:50%;
    margin:40px auto;
}

.box{
    background:white;
    padding:30px;
    text-align:center;
    border-radius:6px;
}

select{
    padding:6px;
    width:200px;
}

input[type=submit]{
    padding:7px 16px;
    background:#ff884d;
    border:none;
    color:white;
    cursor:pointer;
    margin-left:10px;
}

h2{
    text-align:center;
}
</style>

</head>

<body>



<div class="container">

<%@ page import="java.sql.*" %>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/HealthcareMangaementSystem",
"health_app",
"123456"
);

Statement stmt = con.createStatement();

ResultSet rs = stmt.executeQuery(
"select * from Doctors where status='false' or status is null"
);

String dnames[] = new String[10000];

int count = -1;

while(rs.next()){
count++;
dnames[count] = rs.getString(1);
}

if(count == -1){
%>

<h2>No doctor available to authenticate</h2>

<%
}else{
%>

<div class="box">

<form action="./authenticate.jsp" method="post">

<label><b>Select Doctor to Authenticate</b></label>

<br><br>

<select name="doct">

<option value="">Select Doctor</option>

<%
for(int it=0; it<=count; it++){
%>

<option value="<%=dnames[it]%>">
<%=dnames[it]%>
</option>

<%
}
%>

</select>

<input type="submit" value="Authenticate">

</form>

</div>

<%
}

con.close();
%>

</div>

</body>
</html>

</form>
</body>
</html>