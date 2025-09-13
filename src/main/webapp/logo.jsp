<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>login page</title>
</head>
<body>
<center>
<form action="userloginrequest">
<input placeholder="Enter the emailid" name="adminid">
<br>
<input type="submit">
</form>
<%String msg=(String) request.getAttribute("Exceptionmsg1") ;%>
    <%=msg %>
</center>

</body>
</html>