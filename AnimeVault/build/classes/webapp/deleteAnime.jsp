<%@ include file="DBConnection.jsp" %>

<%

int id=Integer.parseInt(request.getParameter("id"));

PreparedStatement ps=con.prepareStatement(
"delete from anime where id=?");

ps.setInt(1,id);

ps.executeUpdate();

response.sendRedirect("index.jsp");

%>