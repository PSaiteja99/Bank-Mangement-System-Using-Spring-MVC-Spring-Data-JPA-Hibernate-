<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<center>
<form action="loginnnnn">
<input placeholder="Enter the emailid" name="emailid">
<br>
<input type="submit">
</form>
   <%String msgs=(String) request.getAttribute("exceptionmsgg") ;%>
    <%=msgs %>
</center>

</body>
</html>