<%@ include file="DBConnection.jsp" %>

<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%
String msg = request.getParameter("msg");

if("registered".equals(msg)){
%>

<p style="color:lightgreen;">Registration successful! Please login.</p>

<%
}
%>
<div class="box">

<h2>Login</h2>

<form method="post">

<input name="email" placeholder="Email" required>

<input type="password" name="password" placeholder="Password" required>

<input type="submit" value="Login">

</form>

<%

if(request.getMethod().equalsIgnoreCase("POST")){

PreparedStatement ps=con.prepareStatement(
"select * from users where email=? and password=?");

ps.setString(1,request.getParameter("email"));
ps.setString(2,request.getParameter("password"));

ResultSet rs=ps.executeQuery();

if(rs.next()){

session.setAttribute("user",rs.getString("email"));
response.sendRedirect("index.jsp");

}
else{
out.println("Invalid Login");
}

}
%>

</div>

</body>
</html>