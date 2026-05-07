<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
String org_ID=request.getParameter("orgId");
String org_pass=request.getParameter("pass");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("delete from org_table where org_id=?");
ps.setString(1,org_ID);
ps.executeUpdate();
response.sendRedirect("dashBoard.jsp");
con.close();

%>