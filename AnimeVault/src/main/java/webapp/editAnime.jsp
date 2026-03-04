<%@ include file="DBConnection.jsp" %>

<%
/* Session check */
if(session.getAttribute("user")==null){
    response.sendRedirect("login.jsp");
    return;
}

/* Get anime id */
String idParam = request.getParameter("id");

if(idParam == null){
    response.sendRedirect("index.jsp");
    return;
}

int id = Integer.parseInt(idParam);


/* Handle UPDATE first */
if(request.getMethod().equalsIgnoreCase("POST")){

    PreparedStatement update = con.prepareStatement(
    "update anime set title=?, genre=?, episodes=?, rating=?, image=? where id=?");

    update.setString(1,request.getParameter("title"));
    update.setString(2,request.getParameter("genre"));
    update.setInt(3,Integer.parseInt(request.getParameter("episodes")));
    update.setFloat(4,Float.parseFloat(request.getParameter("rating")));
    update.setString(5,request.getParameter("image"));
    update.setInt(6,id);

    int x = update.executeUpdate();

    if(x>0){
        response.sendRedirect("index.jsp");
        return;
    }
}


/* Load anime data */
PreparedStatement ps = con.prepareStatement(
"select * from anime where id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(!rs.next()){
    response.sendRedirect("index.jsp");
    return;
}
%>


<html>
<head>
<title>Edit Anime</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="navbar">

<div class="logo">AnimeVault</div>

<div class="nav-links">
<a href="index.jsp">Dashboard</a>
<a href="logout.jsp">Logout</a>
</div>

</div>


<div class="box">

<h2>Edit Anime</h2>

<form method="post">

<input name="title" value="<%=rs.getString("title")%>" required>

<input name="genre" value="<%=rs.getString("genre")%>" required>

<input name="episodes" value="<%=rs.getInt("episodes")%>" required>

<input name="rating" value="<%=rs.getFloat("rating")%>" required>

<input name="image" value="<%=rs.getString("image")%>" required>

<input type="submit" value="Update Anime">

</form>

<br>
<a href="index.jsp">Back to Dashboard</a>

</div>

</body>
</html>