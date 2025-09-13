<%@page import="com.bank.entity.BankUserDetails"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f2f5;
    }

    form {
        display: inline-block;
        text-align: left;
        padding: 25px 30px;
        background-color: #ffffff;
        border: 1px solid #ccc;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
    }

    form label {
        display: inline-block;
        width: 160px;
        font-weight: bold;
        margin-bottom: 6px;
        vertical-align: middle;
    }

    form input:not([type="hidden"]) {
        display: inline-block;
        width: 250px;
        padding: 8px 12px;
        margin-bottom: 10px;
        font-size: 14px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
        transition: border-color 0.3s, box-shadow 0.3s;
    }

    form input:not([type="hidden"]):hover {
        border-color: #007bff;
        box-shadow: 0 0 5px rgba(0, 123, 255, 0.2);
    }

    form input:not([type="hidden"]):focus {
        border-color: #0056b3;
        outline: none;
        box-shadow: 0 0 5px rgba(0, 86, 179, 0.3);
    }

    input[hidden] {
        display: none;
    }

    button[type="submit"] {
        margin-top: 14px;
        padding: 10px 25px;
        font-size: 15px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    button[type="submit"]:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>
<center>
<h1>update page</h1>
<form action="updateuser">
<%BankUserDetails bankUserDetails =(BankUserDetails)request.getAttribute("bankdetails"); %>
<%=bankUserDetails %>

<label>user id:</label>
<input value=<%=bankUserDetails.getUserid()%> hidden="true" name="userid">

<label>aadhar number:</label>
<input value=<%=bankUserDetails.getAadharnumber() %> placeholder="Enter the aadha number" name="aadharnumber">

<label>user amount:</label>
<input value=<%=bankUserDetails.getAmount() %> placeholder="Enter the amount" name="amount">

<label>user gender:</label>
<input value=<%=bankUserDetails.getGender() %> placeholder="Enter the gendeer" name="gender">

<label>user mobil number:</label>
<input value=<%=bankUserDetails.getMobilenumber() %> placeholder="Enter the mobile number" name="mobilenumber">

<label>user aadresss:</label>
<input value=<%=bankUserDetails.getAddress() %> placeholder="Enter the adress " name="address">

<label>user name:</label>
<input value=<%=bankUserDetails.getName()%> placeholder="Enter the name" name="name">
<label>user Emailid:</label>
<input value=<%=bankUserDetails.getEmailid()%> placeholder="Enter the emailid" name="emailid">


<button type="submit">Update</button>
</form>
</center>
</body>
</html>
