<%@include file="security_guard.jsp" %>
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
                    
                    <td style="font-size:14px"><a href="destroysession.jsp">SIGN OUT</a></td>
                    <td style="font-size:14px"><a href="deleteevent.jsp">DELETE EVENT</a></td>
                    <td style="font-size:14px"><a href="deleteorgacc.jsp">DELETE ACCOUNT</a></td>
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
                <form action="comhome_code.jsp">
                <table border="0" width="30%"  cellspacing="20px"  style="background-color:rgba(122, 56, 2);border-radius: 60px ;color:white;font-family:arial;font-size: 18px;margin-left:451px;margin-top:-520px">
                    <tr align="center">
                        <td colspan="4" ><h2>EVENT REGISTRATION</h2></td>
                    </tr>
                    
                    <tr>
                       

                        <td>event_name</td>
                        <td><input type="text" name="name" placeholder="Enter event name here" class="texttheme"</td>
                        <td>Category</td>
                        <td><select class="texttheme"   name="cat"> 
                                    <option>Select Category</option>
                                    <option>Entertainment</option>
                                    <option>Food & Drinks</option>
                                    <option>Education</option>
                                    <option>Arts</option>
                                    </select> </td>
                        
                        </tr>
                        <tr>
                        <td>Date_of_event</td>
                        <td><input type="date" name="doe" placeholder="Enter date here" class="texttheme"></td>
                   
                        <td>org_name</td>
                        <td><input type="text" name="orgnm" placeholder="Enter organisation name" class="texttheme"></td>
                         </tr>
                        
                    
                        <tr> 
                        <td>Time_of_event</td>
                        <td><input type="time" name="toe" placeholder="Enter time of event" class="texttheme"></td>
                    
                            <td>total_duration</td>
                            <td><input type="text" name="duration" placeholder="enter total duration here"   class="texttheme">  </td>                            
                    
                                </tr>
                    
                    
                    <tr>

                            <td>Amount</td>
                        <td><input type="text" name="amt" placeholder="enter amount here"  class="texttheme"></td>
                    
                        <td>Location</td>
                        <td><textarea name="add" placeholder="Enter location of event" class="texttheme" style="height:50px"></textarea></td>
                   
                    </tr>
                     
                    <tr>    
                        <td>City</td>
                                <td><select class="texttheme"   name="city"> 
                                    <option>select city</option>
                                    <option>Indore</option>
                                    <option>Ujjain</option>
                                    <option>Dewas</option>
                                    </select> </td>
                        <td>contact_person</td>
                        <td><input type="text" name="cont_person" placeholder="Enter contact person name here"   class="texttheme">  </td>
                      
                        </tr>
                    
                    <tr>
                        
                        <td>Contact</td>
                         <td><input type="text" name="cont" placeholder="Enter contact here"   class="texttheme">  </td>
                         
                    </tr>
                    
                     <tr align="center">
                        <td colspan="4">
                            <input type="submit" value="CREATE" class="buttontheme">
                        
                    </td>
                     </tr>

                </table>
                  </form>
         </div>
                 </div>
                
                        </div>
             
    </body>
</html>