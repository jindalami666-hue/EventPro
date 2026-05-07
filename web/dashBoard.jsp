<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page import="java.sql.Connection,java.sql.ResultSet"%>
<%@page import="java.util.ArrayList" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement ps=con.prepareStatement("select * from event_data");
ResultSet rs=ps.executeQuery();
ArrayList list1=new ArrayList();
ArrayList list2=new ArrayList();
ArrayList list3=new ArrayList();
ArrayList list4=new ArrayList();
ArrayList list5=new ArrayList();
ArrayList list6=new ArrayList();
ArrayList list7=new ArrayList();
ArrayList list8=new ArrayList();
ArrayList list9=new ArrayList();
ArrayList list10=new ArrayList();
ArrayList list11=new ArrayList();
ArrayList list12=new ArrayList();
while(rs.next())
{
 list1.add(rs.getInt(1));
 list2.add(rs.getString(2));
 list3.add(rs.getString(3));
 list4.add(rs.getString(4));
 list5.add(rs.getString(5));
 list6.add(rs.getString(6));
 list7.add(rs.getString(7));
 list8.add(rs.getString(8));
 list9.add(rs.getString(9));
 list10.add(rs.getString(10));
 list11.add(rs.getString(11));
 list12.add(rs.getString(12));
}
%>

<html>
    <style>
         .box
        {
        background-image:url('images/Homepage.jpeg');
        background-size:100%;
        background-repeat:no-repeat;
        width:70%;
        height:327px;
        margin-top:120px;
        border-radius:30px;
        border:solid;
        margin-left:220px;
        
        }
        .lefttab{
        margin-top:-470px;
        margin-left:215px;
       
        }
        .righttab{
            margin-left:850px;
            margin-top:-80px;
        }
        .texttheme{
            border:outset;
            width:200px;
            height:30px;
            border-radius: 10px;
            background-image:url('images/search.png');
            background-size:12%;
            background-position-y:2px;
            background-position-x:168px;
            
            background-repeat: no-repeat;
        }
        .join{
            border:outset;
            width:230px;
            height:60px;
            border-radius:30px;
            margin-top: 230px;
            margin-left: 41px;
            border:solid;
            color:white;
            background-color: rgba(176, 74, 19);
            text-align: center;
            font-size:18px;
        }
        .tab{
            width :900px;    
            margin-left:230px;
            margin-top: 18px;
            text-align: center;
            
            
        }
        .link:hover{
            background-color: rgba(230, 101, 41);
            border-radius: 10px;
        }
        .popular{
            margin-top :370px;
            margin-left: 550px;
        }
        a{
            text-decoration: none;
            color:black;
            
        }
    </style>
    <body>
        
        <div class="box">
            <table class="join" border="0">
                <tr>
                    <td><a href="community.jsp" style="color: white">REGISTER YOUR COMMUNITY</a></td>
                    </tr>
                    </table>
            <table style="margin-top:-60px;background-color: rgba(176, 74, 19); border:outset; width:230px; height:60px; border-radius:30px; border:solid; color:white;margin-left:284px;text-align:center">
                    <tr>
                    <td><a href="comlogin.jsp" style="color: white">LOGIN TO COMMUNITY</a></td>

                </tr>
            </table>
        </div>
        <div class="lefttab">
            <table width="10%" border="0" height="50px" >
                <tr>
                    <td><img src="images/Eventpro.png" width="200px" height="100px"></td>
                </tr>
            </table>
            </div>
        
            <div class="righttab">
            <table width="200px" height="50px" cellspacing="10px" border="0" colspace="10px"> 
                <tr>
                    <td ><input type="text" placeholder="Search for events" class="texttheme"></td>
                    <td><img src="images/avatar.png" width="30px" height="30px"></td>
                    <td style="font-size:18px"><a href="signup.jsp">SIGNUP</a></td>
                    <td style="font-size:18px"><a href="login.jsp">SIGNIN</a></td>
                </tr>
                
            </table>
            </div>
        <div class="tab">
<table  width="115%" height="30px" border="0"  cellspacing="3px"  style="height:40px">
                <tr align="center">
                    <td class="link">HOME</td>
                    <td class="link">EDUCATION</td>
                    <td class="link">ARTS</td>
                    <td class="link">FOOD & DRINKS</td>
                    <td class="link"><a href="entertainment.jsp">ENTERTAINMENT</a></td>
                   

                </tr>
                
</table>

        </div>
        <div class="popular">
        <table width="40%" height="70px" border="0" style="background-color:rgb(176, 74, 19);border-radius:50px;color:white;box-shadow:0px 0px 50px gray; text-align:center;font-size:28px;font-style:arial">
            <tr>
                <td>UPCOMING EVENTS</td>
            </tr>
            
        </table>
            <table width="80%" border="0" cellspacing="10px"  style="box-shadow:2px 2px 2px gray;margin-left:-200px">
           
               <%for(int i=0;i<list1.size();i++)
               {%>
               
               <br>
               <br>
               
                <tr style="color:black;font-size:18px">
                   <td align=center rowspan="10" style="background-color:rgba(176, 74, 19);color:white">
                       Event id <%=list1.get(i)%><br>
                       
                       <a href="signup.jsp"><img src="images/registration.jpg" width="200px" height="80px"></a>
                       <br>Category: <%=list2.get(i)%><br>
                   </td>
                   <td align=center rowspan="10" style="background-color:rgba(176, 74, 19);color:white">
                   </td>
                   </tr>
                   
                   
                   
                    <tr style="color:black;font-size:18px">
                        <td>Event Name</td>
                        <td><%=list3.get(i)%></td>
                      </tr>
                      
                    <tr style="color:black;font-size:18px">
                        <td>Community Name</td>
                        <td><%=list5.get(i)%></td>
                   </tr>
                   
                   
                   <tr style="color:black;font-size:18px">
                        <td>Date</td>
                        <td><%=list4.get(i)%></td>
                   </tr>
                   
                   
                   
                   
                    <tr style="color:black;font-size:18px">
                        <td>Time & Duration</td>
                   <td><%=list6.get(i)%>   |  <%=list7.get(i)%></td>
                   </tr>
                   
                   
                   
                    
                        <tr style="color:black;font-size:18px">
                        <td>Amount</td>
                   <td><%=list8.get(i)%></td>
                   </tr>
                   
                        <tr style="color:black;font-size:18px">
                        <td>Address</td>
                   <td><%=list9.get(i)%></td>
                   </tr>
                   
                    <tr style="color:black;font-size:18px">
                        <td>city</td>
                   <td><%=list10.get(i)%></td>
                   </tr>
                   
                    <tr style="color:black;font-size:18px">
                        <td>Manager Name</td>
                   <td><%=list11.get(i)%></td>
                   </tr>
                   
                    <tr style="color:black;font-size:18px">
                        <td>Contact</td>
                   <td><%=list12.get(i)%></td>
                   
                </tr>
                <tr>
                    <td colspan="4"><hr></td>
                </tr>
                
                               <%}%>
                </table>
        </div>
        
    </body>
</html>