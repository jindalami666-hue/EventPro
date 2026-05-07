<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
String eventName=request.getParameter("event");
String orgName=request.getParameter("org");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("delete from event_data where event_name=?");
ps.setString(1,eventName);
ps.executeUpdate();
response.sendRedirect("comhome.jsp");
con.close();

%>