<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<link rel="stylesheet" href="style.css">

<h1 class="main-title">All Items</h1>

<%
String deleteId = request.getParameter("delete");

if(deleteId != null){
    PreparedStatement ps = con.prepareStatement("delete from items where id=?");
    ps.setInt(1, Integer.parseInt(deleteId));
    ps.executeUpdate();
}
%>

<div class="card-container">

<%
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("select * from items");

while(rs.next()){
%>

<div class="card">

<h3><%= rs.getString("name") %></h3>
<p><b>Type:</b> <%= rs.getString("type") %></p>
<p><b>Location:</b> <%= rs.getString("location") %></p>

<a href="adminViewItems.jsp?delete=<%= rs.getInt("id") %>">
<button class="delete-btn">Delete</button>
</a>

</div>

<%
}
%>

</div>