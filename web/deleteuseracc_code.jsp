<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
String cand_ID=request.getParameter("userId");
String pass=request.getParameter("pass");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("delete from candidate_details where candidate_id=?");
ps.setString(1,cand_ID);
ps.executeUpdate();
response.sendRedirect("dashBoard.jsp");
con.close();

%>