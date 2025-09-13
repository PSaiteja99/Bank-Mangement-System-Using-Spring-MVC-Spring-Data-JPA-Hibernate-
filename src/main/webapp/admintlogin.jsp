<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bank Admin Page</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #004e92, #000428);
        color: white;
        height: 100vh;
        margin: 0;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    center {
        background-color: rgba(255, 255, 255, 0.1);
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        backdrop-filter: blur(6px);
    }

    input[type="text"], input[placeholder] {
        padding: 10px;
        width: 250px;
        border: none;
        border-radius: 8px;
        margin-bottom: 20px;
        font-size: 16px;
        color: #000;
    }

    input[type="submit"] {
        padding: 10px 20px;
        background-color: #00c6ff;
        border: none;
        border-radius: 8px;
        color: white;
        font-weight: bold;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #0072ff;
    }
</style>
</head>
<body>
<center>
<form action="adminloginrequest">
<input placeholder="Enter the admin id" name="id">
<br>
<input type="submit">
</form>
 <%String msg=(String) request.getAttribute("exception") ;%>
  <%if(msg!=null){ %>
<%=msg %>
<%  } %>
</center>
</body>
</html>
