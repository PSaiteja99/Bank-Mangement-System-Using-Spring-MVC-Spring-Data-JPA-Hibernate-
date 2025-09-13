<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bank Registration Form</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #00c6ff, #0072ff);
        color: #fff;
        animation: bgFade 10s ease-in-out infinite alternate;
    }

    @keyframes bgFade {
        0% { background: linear-gradient(to right, #00c6ff, #0072ff); }
        100% { background: linear-gradient(to right, #0072ff, #00c6ff); }
    }

    form {
        background-color: rgba(0, 0, 0, 0.6);
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0px 0px 15px rgba(0,0,0,0.5);
        width: 350px;
        animation: popUp 1s ease;
    }

    @keyframes popUp {
        0% { transform: scale(0.8); opacity: 0; }
        100% { transform: scale(1); opacity: 1; }
    }

    input {
        width: 90%;
        padding: 10px;
        margin: 10px 0;
        border: none;
        border-radius: 10px;
        outline: none;
        font-size: 16px;
    }

    input[type="submit"] {
        background-color: #ffcc00;
        color: #000;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #ffaa00;
    }

    .logo {
        width: 120px;
        animation: float 3s ease-in-out infinite;
    }

    @keyframes float {
        0% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
        100% { transform: translateY(0); }
    }
</style>
</head>
<body>
<center>
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Bank Logo" class="logo">
    <h2>Bank Registration Form</h2>
    <form action="validate">
        <input placeholder="Enter the name" name="name">
        <br>
        <input placeholder="Enter the emailid" name="emailid">
        <br>
        <input placeholder="Enter the aadharnumber" name="aadharnumber">
        <br>
        <input placeholder="Enter the mobile number" name="mobilenumber">
        <br>
        <input placeholder="Enter the gender" name="gender">
        <br>
        <input placeholder="Enter the adress" name="address">
        <br>
        <input placeholder="Enter the amount" name="amount">
        <br>
        <input type="Submit">
    </form>
    <%String msg=(String) request.getAttribute("exceptionmsg") ;%>
    <%=msg %>
</center>
</body>
</html>
