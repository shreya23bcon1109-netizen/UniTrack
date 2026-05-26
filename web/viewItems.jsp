<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<link rel="stylesheet" href="style.css">

<h1 class="main-title">Lost & Found Records</h1>

<%
String user = (String)session.getAttribute("user");
%>

<!-- TOP RIGHT USER + LOGOUT -->
<p style="text-align:right; margin-right:20px;">
Welcome, <%= user %> |
<a href="logout.jsp" class="logout-link">Logout</a>
</p>

<!-- TOTAL COUNT -->
<%
Statement st2 = con.createStatement();
ResultSet rs2 = st2.executeQuery("select count(*) from items");
rs2.next();
%>

<p style="text-align:center;">
Total Items: <%= rs2.getInt(1) %>
</p>

<!-- SEARCH + FILTER (ONE BUTTON) -->
<form method="get" class="top-bar">
    <input type="text" name="search" placeholder="Search item...">

    <select name="filter">
        <option value="">All</option>
        <option value="Lost">Lost</option>
        <option value="Found">Found</option>
    </select>

    <button>Search</button>
</form>

<%
/* DELETE */
String deleteId = request.getParameter("delete");

if(deleteId != null){
    PreparedStatement psd = con.prepareStatement("delete from items where id=?");
    psd.setInt(1, Integer.parseInt(deleteId));
    psd.executeUpdate();
}

/* SEARCH + FILTER LOGIC */
String search = request.getParameter("search");
String filter = request.getParameter("filter");

PreparedStatement ps;
ResultSet rs;

if((search != null && !search.equals("")) && (filter != null && !filter.equals(""))){
    ps = con.prepareStatement("select * from items where name like ? and type=?");
    ps.setString(1, "%" + search + "%");
    ps.setString(2, filter);
}
else if(search != null && !search.equals("")){
    ps = con.prepareStatement("select * from items where name like ?");
    ps.setString(1, "%" + search + "%");
}
else if(filter != null && !filter.equals("")){
    ps = con.prepareStatement("select * from items where type=?");
    ps.setString(1, filter);
}
else{
    ps = con.prepareStatement("select * from items");
}

rs = ps.executeQuery();
%>

<!-- CARD UI -->
<div class="card-container">

<%
while(rs.next()){
%>

<div class="card">

    <h3><%= rs.getString("name") %></h3>

    <p><b>Type:</b> 
        <span style="color:<%= rs.getString("type").equals("Lost") ? "red" : "green" %>">
            <%= rs.getString("type") %>
        </span>
    </p>

    <p><b>Description:</b> <%= rs.getString("description") %></p>
    <p><b>Location:</b> <%= rs.getString("location") %></p>
    <p><b>Contact:</b> <%= rs.getString("contact") %></p>

    <div class="card-btns">
        <a href="editItem.jsp?id=<%= rs.getInt("id") %>">
            <button class="edit-btn">Edit</button>
        </a>

        <a href="viewItems.jsp?delete=<%= rs.getInt("id") %>">
            <button class="delete-btn">Delete</button>
        </a>
    </div>

</div>

<%
}
%>

</div>

<br>

<!-- BOTTOM BUTTONS -->
<div style="text-align:center;">
    <a href="addItem.jsp"><button>Add Item</button></a>
    <a href="dashboard.jsp"><button>Back</button></a>
</div>