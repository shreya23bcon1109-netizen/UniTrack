<%@ page import="java.sql.*" %>

<link rel="stylesheet" href="style.css">

<h1 class="main-title">College Lost & Found Portal</h1>

<div class="container">
<h2>Register</h2>

<%
String message = "";

if("POST".equalsIgnoreCase(request.getMethod())){

    try {

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lostfound", "root", "mysqlpassword");

        String u = request.getParameter("uname");
        String p = request.getParameter("pass");

        if(u != null && !u.equals("") && p != null && !p.equals("")){

            PreparedStatement ps = con.prepareStatement(
            "insert into users(username,password) values(?,?)");

            ps.setString(1, u);
            ps.setString(2, p);

            ps.executeUpdate();

            message = "Registered Successfully";

        } else {
            message = "Please fill all fields";
        }

    } catch(Exception e){
        message = "Error: " + e;
    }
}
%>

<form method="post">

    <input type="text" name="uname" placeholder="Username"><br>
    <input type="password" name="pass" placeholder="Password"><br>

    <!-- ? MESSAGE ABOVE REGISTER -->
    <% if(!message.equals("")) { %>
    <p style="color:green; font-size:14px; margin:4px 0;"><%= message %></p>
    <% } %>

    <!-- REGISTER BUTTON -->
    <button type="submit">Register</button>

    <!-- LOGIN BUTTON -->
    <button type="button" class="login-btn"
        onclick="window.location='login.jsp'">
        Login
    </button>

</form>

</div>