<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
String user_ID=request.getParameter("userId");
String event_ID=request.getParameter("eventId");
String query=request.getParameter("mess");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("insert into query_table (candidate_id,event_id,message)values(?,?,?)");
ps.setString(1,user_ID);
ps.setString(2,event_ID);
ps.setString(3,query);
ps.executeUpdate();
response.sendRedirect("main.jsp");
con.close();

%>