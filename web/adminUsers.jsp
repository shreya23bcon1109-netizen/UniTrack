<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<link rel="stylesheet" href="style.css">

<h1 class="main-title">Registered Users</h1>

<div class="card-container">

<%
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("select * from users");

while(rs.next()){
%>

<div class="card">
<p><b>Username:</b> <%= rs.getString("username") %></p>
</div>

<%
}
%>

</div>