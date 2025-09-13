<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #c2e9fb, #a1c4fd);
    }
    center {
        margin-top: 100px;
    }
    h2 {
        color: #003366;
        margin-bottom: 30px;
    }
    form {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        width: 300px;
    }
    input {
        width: 90%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }
    input[type="submit"] {
        background-color: #00529B;
        color: white;
        border: none;
        cursor: pointer;
        font-weight: bold;
        transition: background-color 0.3s ease;
    }
    input[type="submit"]:hover {
        background-color: #003f7d;
    }
</style>
</head>
<body>
<center>
<h2>Adnim registartion page</h2>
<form action="adminregistration">
<input placeholder="Enter the emailid" name="emailid">
<br>
<input placeholder="Enter the admin password" name="password">
<br>
<input placeholder="Enter the role" name="role">
<br>
<input type="submit">
</form>
<%String res=(String)request.getAttribute("Exception"); %>
<%if(res!=null){ %>
<%=res %>
<%  } %>
</center>
</body>
</html>
