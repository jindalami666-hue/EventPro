<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
String userId=request.getParameter("user");
String oldpass=request.getParameter("opass");
String newpass=request.getParameter("npass");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement  ps=con.prepareStatement("select * from candidate_details where candidate_id=? and candidate_pass=?");
ps.setString(1,userId);
ps.setString(2,oldpass);
ResultSet rs = ps.executeQuery();
if(rs.next())
{
PreparedStatement  ps1=con.prepareStatement("update candidate_details set candidate_pass=? where candidate_id=?");
ps1.setString(1,newpass);
ps1.setString(2,userId);
ps1.executeUpdate();
con.close();
response.sendRedirect("main.jsp");   
}
else
{
    out.println("invalid id/old password");
}
%>
