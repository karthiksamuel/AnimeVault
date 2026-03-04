<%@ include file="DBConnection.jsp" %>

<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="box">

<h2>Create Account</h2>

<form method="post">

<input name="username" placeholder="Username" required>

<input name="email" placeholder="Email" required>

<input type="password" name="password" placeholder="Password" required>

<input type="submit" value="Register">

</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")){

PreparedStatement ps=con.prepareStatement(
"insert into users(username,email,password) values(?,?,?)");

ps.setString(1,request.getParameter("username"));
ps.setString(2,request.getParameter("email"));
ps.setString(3,request.getParameter("password"));

int x=ps.executeUpdate();

if(x>0){

response.sendRedirect("login.jsp?msg=registered");

}

}
%>

<a href="login.jsp">Already have account? Login</a>

</div>

</body>
</html>