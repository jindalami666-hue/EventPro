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
        .signuptheme{
            width:450px;
         height:301px;
         color:black;
         margin-left:540px;
         margin-top:320px;
         box-shadow: 0 0 50px rgba(0, 0, 0, 0.8);
         background-color:rgba(255,255,255,0.8);
            border-radius:20px;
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
<table  width="115%" height="30px" border="0"  cellspacing="3px"  style="border:double;height:40px">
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

        
        
        <div   class="outerdiv">
            <div class="signuptheme">
       <form action="registration_code.jsp">
            <table align="center"  border="0"  width="70%"  cellspacing="12px"  style="color:black;font-family:arial">
                
                <tr align="center">
                    <td colspan="2" ><h2>REGISTER NOW!!!!</h2></td>
                    </tr>
                        
                        
                <tr>    
                    <td align="center" style="font-family:verdana">Your Name:</td> 
                    <td><input type="text" name="name" placeholder="Enter your name here"  class="texttheme"></td>
                </tr>
                <tr>
                    <td align="center" style="font-family:verdana">Event_Id:</td>
                    <td><input type="text"  name="eid" placeholder="Enter id here"   class="texttheme">  </td>
                </tr>
                
                
                <tr>
                    <td align="center" style="font-family:verdana">Contact:</td>
                    <td><input type="text" name="cont" placeholder="Enter contact here"  class="texttheme"></td>
                </tr>
                <tr>
                     <td align="center" style="font-family:verdana">Occupation:</td>
                                <td><select class="texttheme"   name="occu">  
                                    <option>Select occupation</option>
                                    <option>Student</option>
                                    <option>Employee</option>
                                    <option>Manager</option>
                                   
                                    </select> </td>
                   
                </tr>
                 
                
                <tr align="center">
                        <td colspan="4">
                            <input type="submit" value="SUBMIT" class="buttontheme">
                    </td>
                </tr>
                    
            </table>
                </form>
        </div>
            </div>
         
    </body>
</html>