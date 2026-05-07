<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection,java.lang.Exception"%>
<%
String eventNm=request.getParameter("name");
String date=request.getParameter("doe");
String orgName=request.getParameter("orgnm");
String time=request.getParameter("toe");
String duration=request.getParameter("duration");
String amount=request.getParameter("amt");
String location=request.getParameter("add");
String city=request.getParameter("city");
String person=request.getParameter("cont_person");
String contact=request.getParameter("cont");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement  ps=con.prepareStatement("insert into event_data (event_name,dateofevent,org_name,timeofevent,total_duration,amount,location,City,contact_person,contact)values(?,?,?,?,?,?,?,?,?,?)");
ps.setString(1,eventNm);
ps.setString(2,date);
ps.setString(3,orgName);
ps.setString(4,time);
ps.setString(5,duration);
ps.setString(6,amount);
ps.setString(7, location);
ps.setString(8, city);
ps.setString(9, person);
ps.setString(10, contact);
ps.executeUpdate();
con.close();
response.sendRedirect("comhome.jsp");
%>
