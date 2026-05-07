<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%
String org_Id=request.getParameter("oid");
String password=request.getParameter("pass");
String org_Name=request.getParameter("orgnm");
String address=request.getParameter("add");
String city=request.getParameter("city");
String contact=request.getParameter("cont");
String mailID=request.getParameter("mail");
String website=request.getParameter("web");
String director_name=request.getParameter("direct");
String popular_events=request.getParameter("popular");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement  ps=con.prepareStatement("insert into org_table values(?,?,?,?,?,?,?,?,?,?)");
ps.setString(1,org_Id);
ps.setString(2,password);
ps.setString(3,org_Name);
ps.setString(4,address);
ps.setString(5,city);
ps.setString(6,contact);
ps.setString(7, mailID);
ps.setString(8, website);
ps.setString(9, director_name);
ps.setString(10, popular_events);   
ps.executeUpdate();
con.close();
response.sendRedirect("comhome.jsp");
%>
