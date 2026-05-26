<link rel="stylesheet" href="style.css">

<%
String admin = (String)session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<h1 class="main-title">College Lost & Found Portal</h1>

<div class="container">

<h2>Welcome Admin</h2>

<a href="adminViewItems.jsp"><button>View All Items</button></a>
<a href="adminUsers.jsp"><button>View Users</button></a>
<a href="logout.jsp"><button>Logout</button></a>

</div>