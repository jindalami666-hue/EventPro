<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%
String userId=request.getParameter("uid");
String password=request.getParameter("pass");
String fullName=request.getParameter("fnm");
String gender=request.getParameter("gender");
String dob=request.getParameter("dob");
String city=request.getParameter("city");
String contact=request.getParameter("cont");
String mailId=request.getParameter("mail");
String qualification=request.getParameter("quali");
String occupation=request.getParameter("occ");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement  ps=con.prepareStatement("insert into candidate_details values(?,?,?,?,?,?,?,?,?,?)");
ps.setString(1,userId);
ps.setString(2,password);
ps.setString(3,fullName);
ps.setString(4,gender);
ps.setString(5,dob);
ps.setString(6,city);
ps.setString(7, contact);
ps.setString(8, mailId);
ps.setString(9, qualification);
ps.setString(10, occupation);
ps.executeUpdate();
con.close();
response.sendRedirect("dashBoard.jsp");
%>
