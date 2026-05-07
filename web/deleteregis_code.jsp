<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
String fnm=request.getParameter("name");
String event=request.getParameter("eid");
String contact=request.getParameter("cont");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("delete from regis_table where contact=?");
ps.setString(1,contact);
ps.executeUpdate();
response.sendRedirect("main.jsp");
con.close();

%>