<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<link rel="stylesheet" href="style.css">

<%
String id = request.getParameter("id");

PreparedStatement ps = con.prepareStatement("select * from items where id=?");
ps.setInt(1, Integer.parseInt(id));
ResultSet rs = ps.executeQuery();

rs.next();
%>

<h1 class="main-title">Edit Item</h1>

<div class="container">

<h2>Edit Item</h2>

<form method="post">

<input type="hidden" name="id" value="<%= rs.getInt("id") %>">

<input type="text" name="name" placeholder="Item Name" value="<%= rs.getString("name") %>"><br>

<input type="text" name="desc" placeholder="Description" value="<%= rs.getString("description") %>"><br>

<select name="type">
<option <%= rs.getString("type").equals("Lost")?"selected":"" %>>Lost</option>
<option <%= rs.getString("type").equals("Found")?"selected":"" %>>Found</option>
</select><br>

<input type="text" name="loc" placeholder="Location" value="<%= rs.getString("location") %>"><br>

<input type="text" name="contact" placeholder="Contact" value="<%= rs.getString("contact") %>"><br>

<button>Update</button>

</form>

<br>

<a href="viewItems.jsp">
<button>Back</button>
</a>

</div>

<%
/* UPDATE LOGIC */
String name = request.getParameter("name");

if(name != null && !name.equals("")){
    PreparedStatement ps2 = con.prepareStatement(
    "update items set name=?, description=?, type=?, location=?, contact=? where id=?");

    ps2.setString(1, name);
    ps2.setString(2, request.getParameter("desc"));
    ps2.setString(3, request.getParameter("type"));
    ps2.setString(4, request.getParameter("loc"));
    ps2.setString(5, request.getParameter("contact"));
    ps2.setInt(6, Integer.parseInt(request.getParameter("id")));

    ps2.executeUpdate();

    response.sendRedirect("viewItems.jsp");
}
%>