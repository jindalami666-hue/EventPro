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
            margin-top: 251px;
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
        .jointheme{
            width:450px;
         height:621px;
         color:black;
         margin-left:540px;
         margin-top:170px;
         box-shadow: 0 0 50px rgba(0, 0, 0, 0.8);
         background-color:white;
            border-radius: 20px;
            border-color: darkgray;
     
        }
        .outerdiv{
            width:100%;
         height:100%;
         margin-top:-690px;

            backdrop-filter: blur(5px);
            position: fixed;
        }
        .texttheme{
            width:300px;
            height: 30px; 
            border:outset;
            border-radius: 10px;
        }
        .passtheme{
            border:outset;
            width:300px;
            height: 30px;
            border-radius: 10px;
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
                    <td><a href="community.jsp">JOIN COMMUNITY</a></td>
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
        <div class="jointheme" >
                <form action="communitycode.jsp">
                <table align="center"  width="60%"  cellspacing="2px"  style="color:black;font-family:arial;margin-left: 10px" cellpadding="7px"  border="0">
                    <tr align="center" >
                        <td colspan="2" ><h2>REGISTER COMMUNITY</h2></td>
                    </tr>
                    
                    <tr align="center" style="font-family: verdana">
                        <td>UserId:</td>
                        <td><input type="text" name="oid" placeholder="Enter id here"  class="texttheme"></td>
                        </tr>
                        
                        <tr  align="center" style="font-family: verdana">
                            <td>Password:</td>
                        <td><input type="password" name="pass" placeholder="Enter password here" class="passtheme"</td>
                    </tr>
                    
                    <tr align="center" style="font-family: verdana">
                        <td>Organisation Name:</td>
                        <td><input type="text" name="orgnm" placeholder="Enter Name here" class="texttheme"></td>
                        </tr>
                        
                        <tr align="center" style="font-family: verdana">
                            <td>Address:</td>
                        <td><textarea name="add" placeholder="Enter Address here" class="texttheme" style="height:50px"></textarea></td>
                    </tr>
                    
                    <tr align="center" style="font-family: verdana">
                        <td>City:</td>
                        <td><select class="texttheme"   name="city"> 
                                    <option>Select city</option>
                                    <option>Indore</option>
                                    <option>Ujjain</option>
                                    <option>Dewas</option>
                            </select> </td>
                            </tr>
                            <tr align="center" style="font-family: verdana">
                                <td>Contact No.:</td>
                            <td><input type="number" name="cont" placeholder="enter contact here"   class="passtheme">  </td>                            
                    </tr>
                    
                    <tr align="center" style="font-family: verdana">
                        <td>Mail Id:</td>                        
                        <td><input type="email" name="mail" placeholder="Enter mailId here"   class="passtheme">  </td>
                     </tr>                     
                 <tr align="center" style="font-family: verdana">
                     <td>Website:</td>
                        <td><input type="website" name="web" placeholder="Emter Website here"   class="passtheme">  </td>
                    </tr>
                    
                    <tr align="center" style="font-family: verdana">
                        <td>Director Name:</td>                        
                        <td><input type="text" name="direct" placeholder="Enter director name here"   class="texttheme">  </td>
                     </tr>                  
                     <tr align="center" style="font-family: verdana">
                         <td>Popular Events:</td>
                        <td><textarea name="popular" placeholder="enter popular events here"   class="texttheme" style="height:px"></textarea></td>
                    </tr>
                    
                     <tr align="center">
                        <td colspan="2">
                            <input type="submit" value="REGISTER" class="buttontheme">
                        
                    </td>
                     </tr>

                </table>
            </form>
            </div>    
            
        
        
</div>        
    </body>
</html>