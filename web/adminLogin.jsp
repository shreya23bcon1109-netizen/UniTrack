<link rel="stylesheet" href="style.css">

<h1 class="main-title">Admin Login</h1>

<div class="container">

<form method="post">
<input type="text" name="user" placeholder="Admin Username"><br>
<input type="password" name="pass" placeholder="Password"><br>

<button>Login</button>
</form>

<%
String u = request.getParameter("user");
String p = request.getParameter("pass");


if("admin".equals(u) && "admin123".equals(p)){
    session.setAttribute("admin", u);
    response.sendRedirect("adminDashboard.jsp");
}
%>

</div>