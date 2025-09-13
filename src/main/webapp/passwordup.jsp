<%@page import="com.bank.entity.AdminDetails"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%AdminDetails adminDetails=new AdminDetails();%>
<center>

<form action="uppassword">
<input placeholder="Enter the admin id" name="useid">
<input placeholder="Enter the password" name="password">
<button>update</button>

</form>
</center>
</body>
</html>