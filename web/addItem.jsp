<link rel="stylesheet" href="style.css">

<h1 class="main-title">Add Item</h1>

<div class="container">

<form method="post">
<input type="text" name="name" placeholder="Item Name"><br>
<input type="text" name="desc" placeholder="Description"><br>

<select name="type">
<option>Lost</option>
<option>Found</option>
</select><br>

<input type="text" name="loc" placeholder="Location"><br>
<input type="text" name="contact" placeholder="Contact"><br>

<button>Add Item</button>
</form>

<%@ include file="db.jsp" %>

<%
String name = request.getParameter("name");

if(name != null && !name.equals("")){
    PreparedStatement ps = con.prepareStatement(
    "insert into items(name,description,type,location,contact) values(?,?,?,?,?)");

    ps.setString(1, name);
    ps.setString(2, request.getParameter("desc"));
    ps.setString(3, request.getParameter("type"));
    ps.setString(4, request.getParameter("loc"));
    ps.setString(5, request.getParameter("contact"));

    ps.executeUpdate();
%>

<p style="color:green;">Item Added Successfully!</p>

<a href="viewItems.jsp">
<button>View Items</button>
</a>

<%
}
%>

</div>
