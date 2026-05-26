<%@ page import="java.sql.*" %>

<link rel="stylesheet" href="style.css">

<%
String message = "";

if("POST".equalsIgnoreCase(request.getMethod())){

    String u = request.getParameter("uname");
    String p = request.getParameter("pass");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lostfound", "root", "mysqlpassword");

        PreparedStatement ps = con.prepareStatement(
        "select * from users where username=? and password=?");

        ps.setString(1, u);
        ps.setString(2, p);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            session.setAttribute("user", u);
            response.sendRedirect("dashboard.jsp");
            return;
        } else {
            message = "Invalid Username or Password";
        }

    } catch(Exception e){
        message = "Server Error!";
    }
}
%>

<h1 class="main-title">College Lost & Found Portal</h1>

<div class="container">

<h2>Login</h2>

<form method="post">

    <input type="text" name="uname" placeholder="Username"><br>
    <input type="password" name="pass" placeholder="Password"><br>

    <button type="submit">Login</button>

    <button type="button" class="register-btn"
        onclick="window.location='register.jsp'">
        Register
    </button>

</form>

<% if(!message.equals("")) { %>
<p style="color:red; text-align:center;"><%= message %></p>
<% } %>

</div>