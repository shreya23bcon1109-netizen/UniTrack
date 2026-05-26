<link rel="stylesheet" href="style.css">

<%
String user = (String)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<h1 class="main-title">College Lost & Found Portal</h1>

<div class="container">

<h2>Welcome, <%= user %></h2>

<!-- ? SAME OLD BUTTONS -->
<button onclick="window.location='addItem.jsp'">Add Item</button>

<button onclick="window.location='viewItems.jsp'">View Items</button>

<button onclick="window.location='logout.jsp'" style="background:#e74c3c;">
Logout
</button>

</div>