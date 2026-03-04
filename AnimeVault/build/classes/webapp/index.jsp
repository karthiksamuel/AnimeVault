<%@ include file="DBConnection.jsp" %>

<%
if(session.getAttribute("user")==null){
response.sendRedirect("login.jsp");
}
%>

<html>
<head>
<title>AnimeVault Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="navbar">
<div class="logo">AnimeVault</div>

<div class="nav-links">
<a href="addAnime.jsp">Add Anime</a>
<a href="logout.jsp">Logout</a>
</div>
</div>

<div class="container">

<%
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select * from anime");

while(rs.next()){
%>

<div class="card">

<img src="<%=request.getContextPath()%>/images/<%=rs.getString("image")%>" width="200">

<div class="card-body">

<h3><%=rs.getString("title")%></h3>

<p>Genre: <%=rs.getString("genre")%></p>

<p>Episodes: <%=rs.getInt("episodes")%></p>

<p> <%=rs.getFloat("rating")%></p>

<a class="btn" style="background:orange;" href="editAnime.jsp?id=<%=rs.getInt("id")%>">Edit</a>

<a class="btn" href="deleteAnime.jsp?id=<%=rs.getInt("id")%>">Delete</a>



</div>

</div>

<%
}
%>

</div>

</body>
</html>