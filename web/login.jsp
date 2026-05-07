<%@page import="java.sql.DriverManager,java.sql.PreparedStatement" %>
<%@page  import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%
    
    
      int COUNT=0;
    String button=request.getParameter("btn");
    if(button!=null  && button.equals("LOGIN"))
    {
String userId=request.getParameter("uid");
String password=request.getParameter("pass");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
PreparedStatement  ps=con.prepareStatement("select * from candidate_details where candidate_id=? and candidate_pass=?");
ps.setString(1,userId);
ps.setString(2,password);
ResultSet rs = ps.executeQuery();
if(rs.next())
{
    String candidate_name=rs.getString(3);
    session.setAttribute("CALL_FNM",candidate_name);
    session.setAttribute("CALL",userId);
    
    Cookie ck=new Cookie("EventMania",userId);
            ck.setMaxAge(10000);
            response.addCookie(ck);
            
 response.sendRedirect("main.jsp");   
}
else
{
    COUNT=1;
}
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
            margin-left:900px;
            margin-top:-80px;
        }
        .join{
            border:outset;
            width:250px;
            height:60px;
            border-radius:30px;
            margin-top: 230px;
            margin-left: 70px;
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
            background-color: rgba(176, 74, 19);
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
        .logintheme{
         width:450px;
         height:375px;
         color:black;
         margin-left:540px;
         margin-top:140px;
         box-shadow: 0 0 50px rgba(0, 0, 0, 0.8);
         background-color:rgba(255,255,255,0.8);
            
            border-color: darkgray;
     
        }
        .outerdiv{
            width:100%;
         height:100%;
         margin-top:-689px;

            backdrop-filter: blur(5px);
            position:fixed;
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
                height: 30px;
                background-color:black;
                color:white;
                border-radius: 10px;
            }
    </style>
    <body>

        
        <div class="box">
            
            <table class="join" border="0">
                <tr>
                    <td><a href="community.jsp">REGISTER YOUR COMMUNITY</a></td>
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
                    <td class="link">ENTERTAINMENT</td>
                    <td class="link">QUERY</td>
                    <td class="link">FEEDBACK</td>

                </tr>
            </table>
<!--            <hr>-->
        </div>
            
                    
        <div class="popular">
        <table width="40%" height="70px" border="1" style="text-align:center;font-size:28px;font-style:arial">
            <tr>
                <td>POPULAR EVENTS</td>
            </tr>
        </table>
        </div>

        <%
        Cookie ck[]=request.getCookies();
        String name="";
        if(ck!=null){
            for(int i=0;i<ck.length;i++)
                if(ck[i].getName().equals("EventMania"))
                    name=ck[i].getValue();
                }
        %>
        
        <div   class="outerdiv">
            <div class="logintheme" style="border-radius:10px">
       <form action="" method="Post">
           <table align="center"  border="0"  width="80%"  cellspacing="5px"  style="color:black;font-family:arial; margin-top:301px;border-radius:11px" >
                <tr align="center">
                  <td><img src="images/login.png" width="80px" height="80px"></td>
                </tr>
                <tr align="center">
                   <td>ID:</td>
                    </tr>    
                    <tr align="center">
                        
                    <td><input type="text" value="<%=name%>" name="uid" placeholder="Enter id here"  class="texttheme"></td>
                </tr>
                
                    <tr align="center">
                            <td>PASSWORD:</td>
                    </tr>
                        
                    <tr align="center">
                    <td><input type="password" name="pass" placeholder="Enter password here"   class="passtheme">  </td>
                </tr>
                
                <tr align="center">
                    <td><br><input type="submit" value="LOGIN" name="btn" class="buttontheme"></td>
                </tr>

                    <tr ALIGN="CENTER ">
                    <td><br>New here? Sign up to create an account!!<a href="signup.jsp"  style="color:red"><br>Sign Up</a></td>
                </tr>
                  <%
                if( COUNT==1)
                {
                %>
                <tr align="center">
                    <td style="color:red">Invalid Id/Password</td>
                </tr>
                <%}%>
      
            </table>
       </form>
        </div>
            </div>
         
    </body>
</html>