<%@ include file="DBConnection.jsp" %>

<%
if(session.getAttribute("user")==null){
response.sendRedirect("login.jsp");
}
%>

<html>
<head>
<title>Add Anime</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">

<div class="logo">AnimeVault</div>

<div class="nav-links">

<a href="index.jsp">Dashboard</a>

<a href="logout.jsp">Logout</a>

</div>

</div>

<!-- FORM -->
<div class="box">

<h2>Add Anime</h2>

<form method="post">

<input name="title" placeholder="Anime Title" required>

<input name="genre" placeholder="Genre" required>

<input name="episodes" placeholder="Episodes" required>

<input name="rating" placeholder="Rating" required>

<input name="image" placeholder="Image name (naruto.jpg)" required>

<input type="submit" value="Add Anime">

</form>

<%

if(request.getMethod().equalsIgnoreCase("POST")){

PreparedStatement ps = con.prepareStatement(
"insert into anime(title,genre,episodes,rating,image) values(?,?,?,?,?)");

ps.setString(1,request.getParameter("title"));
ps.setString(2,request.getParameter("genre"));
ps.setInt(3,Integer.parseInt(request.getParameter("episodes")));
ps.setFloat(4,Float.parseFloat(request.getParameter("rating")));
ps.setString(5,request.getParameter("image"));

int x = ps.executeUpdate();

if(x>0){
out.println("<p style='color:lightgreen;'>Anime Added Successfully</p>");
}

}

%>

<br>

<a href="index.jsp"> Back to Dashboard</a>

</div>

</body>
</html>