<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%
String username=request.getParameter("name");
int eventId=Integer.parseInt(request.getParameter("eid"));
String contact=request.getParameter("cont");
String occupation=request.getParameter("occu");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement  ps=con.prepareStatement("insert into regis_table values(?,?,?,?)");
ps.setString(1,username);
ps.setInt(2,eventId);
ps.setString(3,contact);
ps.setString(4,occupation);
ps.executeUpdate();
con.close();
response.sendRedirect("main.jsp");
%>
