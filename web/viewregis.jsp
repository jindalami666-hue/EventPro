 <%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page import="java.sql.Connection,java.sql.ResultSet"%>
<%@page import="java.util.ArrayList" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("select * from regis_table");
ResultSet rs=ps.executeQuery();
ArrayList list1=new ArrayList();
ArrayList list2=new ArrayList();
ArrayList list3=new ArrayList();
ArrayList list4=new ArrayList();
while(rs.next())
{
 list1.add(rs.getString(1));
 list2.add(rs.getInt(2));
 list3.add(rs.getString(3));
 list4.add(rs.getString(4));
 
  
}
%>



<%--<%@include file="security_guard.jsp" %>--%>
<html>
    <style>
             
        .tab{
            width: 101%;
            height:13%;
            margin-left:-7px;
            box-shadow: 2px 5px 10px rgba(0,0,0,0.8);
        }
        
          a{
            text-decoration: none;
            color:black;
        }
        
        .outer{
            background-image: url('images/Black and Blue Simple Dark Education Event Website.png');
            background-size: 100%;
            width:100%;
            height:88%;
            margin-top:700px;
                  }
        
        .outerdiv{
            width:100%;
         height:100%;
         margin-top:-689px;

            backdrop-filter: blur(5px);
            
        }
        
        .texttheme{
            width:300px;
            height: 30px;   
        }
        
        .passtheme{
            width:300px;
            height: 30px;
        }
        
        .buttontheme{
             width:30%;
            height: 40px;
            background-color:black;
            color:white;
            border-radius: 10px;
            font-size: 20px;
        }
         a{
            text-decoration: none;
            color:black;
            
        }
    </style>
    <body>
        
        <div class="tab">
            <table width="10%" border="0" height="50px" style="margin-top:-15px;margin-left:215px">
                <tr>
                    <td><img src="images/Eventpro.png" width="200px" height="100px"></td>
                </tr>
            </table>
           
              

            <table width="450px" height="50px" cellspacing="10px" border="0" colspace="10px" style="margin-top:-76px;margin-left:800px"> 
                <tr align="center">
                    
                    <td style="font-size:18px"><a href="destroysession.jsp">SIGN OUT</a></td>
                    <td style="font-size:18px"><a href="deleteevent.jsp">DELETE EVENT</a></td>
                    <td style="font-size:18px"><a href="deleteorgacc.jsp">DELETE ACCOUNT</a></td>
                </tr>
                
            </table>
        </div>
        
        
            
            <div class="outer">
            <div class="outerdiv">
        
                <div>
        <table border="1" width="20%" height="100%" style='background-color: rgba(122, 56, 2,0.8);color:white;margin-top:61px;font-size: 24px;font-family: verdana'>
            
            <tr>
                <td>Add Profile Picture<br>
                    <br><input type="file" placeholder="Enter profile picture"></td>
                
            </tr>
            <tr>
                <td><a href="viewregis.jsp">View All Registrations</a></td>
                </tr>
            <tr>
                <td><a href="viewquery.jsp">View Query</a></td>
            </tr>
            <tr>
                <td>Add Event Pictures</td>
            </tr>
            
        </table>
                </div>
        
        
     <div>
               
                <table border="0" width="64%"  cellspacing="20px"  style="background-color:rgba(122, 56, 2);border-radius: 60px ;color:white;font-family:arial;font-size: 18px;margin-left:451px;margin-top:-620px">
                    <tr align="center">
                        <td colspan="4" ><h2>REGISTRATIONS</h2></td>
                    </tr>

               <%for(int i=0;i<list1.size();i++)
               {%>
               
               <br>
               
               
               
                <tr style="color:black;font-size:18px">
                   <td align=center rowspan="4" style="background-color:rgba(176, 74, 19);color:white">
                       FULL NAME <br><%=list1.get(i)%><br>
                     
                   </td>
                   
                   </tr>
                   
                   
                   
                    <tr style="color:black;font-size:18px;color:white">
                        <td>EVENT ID</td>
                        <td><%=list2.get(i)%></td>
                      </tr>
                      
                    <tr style="color:black;font-size:18px;color:white">
                        <td>CONTACT</td>
                        <td><%=list3.get(i)%></td>
                   </tr>
                   
                   
                   <tr style="color:black;font-size:18px;color:white">
                            <td>OCCUPATION</td>
                        <td><%=list4.get(i)%></td>
                   </tr>
                   
                <tr>
                    <td colspan="4"><hr></td>
                </tr>
                
                               <%}%>
                </table>
                   

            
         </div>
                 </div>
                
                        </div>
             
    </body>
</html>