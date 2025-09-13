<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #1c92d2, #f2fcfe);
        margin: 0;
        padding: 30px;
        color: #333;
    }

    h3 {
        color: #222;
        text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.1);
    }

    form {
        margin-top: 20px;
    }

    button {
        background-color: #4caf50;
        color: white;
        padding: 10px 20px;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }

    button:hover {
        background-color: #45a049;
        transform: scale(1.05);
        box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    }

    span {
        display: block;
        margin-top: 15px;
        font-size: 18px;
        padding: 10px;
        background-color: #ffffffcc;
        border-radius: 6px;
        width: fit-content;
        margin-left: auto;
        margin-right: auto;
        transition: background-color 0.3s ease, transform 0.2s;
    }

    span:hover {
        background-color: #e0f7fa;
        transform: scale(1.03);
    }
</style>
</head>
<body>
<center>
<h3>Admin opertaions</h3>
<form action="getAllUserDetails">
<button type="Submit">Get all bank user details</button>
</form>
<br>
<span>Get all pending details</span>
<br>
<span>Get all closing request</span>
</center>
</body>
</html>
