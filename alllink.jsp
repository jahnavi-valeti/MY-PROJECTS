<%@ include file="connect.jsp" %>

<html>
<style type="text/css">
<!--
.style3 {color: #0000FF; font-weight: bold; font-size: 18px; }
.style4 {
	font-size: 24px;
	font-weight: bold;
	color: #FF3300;
}
.style5 {color: #FF6600}
-->
</style>

<body bgcolor=#FFFFFF >
<p align="center" class="style4 style5">ALL REQUEST AND RESPONSES </p>
<table width="924" border="1" align="center">
  <tr>
  <td width="241"><div align="center"><span class="style3">Id </span></div></td>
  <td width="241"><div align="center"><span class="style3">Requested User </span></div></td>
    <td width="241"><div align="center"><span class="style3">Requested User Name </span></div></td>
    <td width="241"><div align="center"><span class="style3">User Request To </span></div></td>
    <td width="168"><div align="center"><span class="style3">User Name Request To </span></div></td>
    <td width="109"><div align="center"><span class="style3">Status</span></div></td>
    <td width="154"><div align="center"><span class="style3">Date & Time</span></div></td>
     
   
  </tr>
<%
 
      	
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9,s10,s11,s12,s13;
	int i=0,j=0,k=0;

      	try 
	{
           
           String query="select * from follow "; 
           Statement st=connection.createStatement();
           ResultSet rs=st.executeQuery(query);
	  while( rs.next() )
	   {
		
		i=rs.getInt(1);
		s2=rs.getString(2);
		s3=rs.getString(3);
		s4=rs.getString(4);
		s5=rs.getString(5);
		
		String query1="select * from user where uname='"+s2+"'"; 
        Statement st1=connection.createStatement();
        ResultSet rs1=st1.executeQuery(query1);
	  while( rs1.next() )
	  {
			j=rs1.getInt(1);  
			
			String query2="select * from user where uname='"+s3+"'"; 
	        Statement st2=connection.createStatement();
	        ResultSet rs2=st2.executeQuery(query2);
		  while( rs2.next() )
		  {
				k=rs2.getInt(1);  
		
		
%>


  <tr>
  	<td><div align="center"><%=i%></div></td>
    <td><div align="center"><input  name="image" type="image" src="images.jsp?imgid=<%=j%>" width="100" height="100" alt="Submit"></div></td>
    <td><div align="center"><%=s2 %></div></td>
     <td><div align="center"><input  name="image" type="image" src="images.jsp?imgid=<%=k%>" width="100" height="100" alt="Submit"></div></td>
    <td><div align="center"><%=s3 %></div></td>
    <td><div align="center"><%= s4%></div></td>
    <td><div align="center"><%= s5%></div></td>
    
  </tr>

<%
		  }
	  }
		
	   }
	 

           connection.close();
          }
         
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
%>

<p>&nbsp;</p>
<p>&nbsp;</p>
<p>&nbsp;</p>
</table>
</body>
</html>