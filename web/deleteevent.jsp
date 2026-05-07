<html>
    <style>
          .tab{
             box-shadow: 0 10px 10px rgba(0,0,0,0.5);
        }
        .eventtheme{
            margin-top:50px;
           
        }
          a{
            text-decoration: none;
            color:black;
            
        }
          .formtheme{
            width:450px;
         height:200px;
         color:black;
         margin-left:540px;
         margin-top:140px;
         box-shadow: 0 0 50px rgba(0, 0, 0, 0.8);
         background-color:rgba(255,255,255,0.8);
            
            border-color: darkgray;
     
          }
          .outer{
               width:100%;
         height:100%;
         margin-top:-689px;
               backdrop-filter: blur(3px);
               position: fixed;
          }
    </style>
    
    
    <body>
       <div class="tab">
            <table width="10%" border="0" height="50px" style="margin-top:-15px;margin-left:215px">
                <tr>
                    <td><img src="images/Eventpro.png" width="200px" height="100px"></td>
                </tr>
            </table>
           

            <table width="200px" height="50px" cellspacing="10px" border="0" colspace="10px" style="margin-top:-76px;margin-left:1100px"> 
                <tr>
                    
                    <td style="font-size:18px"><a href="destroysession.jsp">SIGN OUT</a></td>
                    <td style="font-size:18px"><a href="deleteevent.jsp">DELETE EVENT</a></td>
                    
                </tr>
                
            </table>
        </div>
        
        <div class="outer"></div>
        <div  class="formtheme">        
                <form action="deleteevent_code.jsp">
                <table align="center" border="0" width="80%"  cellspacing="15px"  style="color:black;font-family:arial ">


                    <tr align="center">
                        <td colspan="4" ><h2>DELETE EVENT</h2></td>
                        
                    </tr>

                    <tr>
                        <td>Enter event name</td>
                        <td><input type="text" name="event" placeholder="Enter event name" class="texttheme"></td>
                            
                    </tr>
                    
                    <tr>
                        <td>Enter organization name</td>
                        <td><input type="text" name="org" placeholder="Enter organization name" class="texttheme"></td>
                            
                    </tr>
                    
                    
                    
                    
                     <tr align="center">
                        <td colspan="4">
                            <input type="submit" value="DELETE" class="buttontheme">
                        </td> 
                        </tr>
                        
                </table>
                </form>
        
        </div>
        
    </body>
</html>