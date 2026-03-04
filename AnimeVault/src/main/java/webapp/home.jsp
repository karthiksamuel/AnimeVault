<%@ include file="DBConnection.jsp" %>

<html>
<head>
<title>AnimeVault - Home</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">

<div class="logo">AnimeVault</div>

<div class="nav-links">

<a href="home.jsp">Home</a>
<a href="login.jsp">Login</a>
<a href="register.jsp">Register</a>

</div>

</div>


<!-- HERO SECTION -->
<div style="text-align:center; padding:50px;">

<h1>Welcome to AnimeVault</h1>

<p>Your personal anime collection manager</p>

<a href="login.jsp">
<button style="padding:10px 20px; font-size:16px;">Get Started</button>
</a>

</div>


<!-- FEATURED ANIME -->
<h2 style="text-align:center;">Featured Anime</h2>

<div class="container">

<%
Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT * FROM anime WHERE ROWNUM <= 3");

while(rs.next()){
%>

<div class="card">

<img src="<%=request.getContextPath()%>/images/<%=rs.getString("image")%>" width="200">

<div class="card-body">

<h3><%=rs.getString("title")%></h3>

<p>Genre: <%=rs.getString("genre")%></p>

<p>⭐ <%=rs.getFloat("rating")%></p>

</div>

</div>

<%
}
%>

</div>


<!-- FOOTER -->
<div style="text-align:center; padding:20px; margin-top:40px; background:#111;">

<p>© 2026 AnimeVault | Full Stack JSP Project</p>

</div>


</body>
</html>