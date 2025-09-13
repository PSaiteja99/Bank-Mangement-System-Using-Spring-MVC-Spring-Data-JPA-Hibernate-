<%@page import="com.bank.entity.BankUserDetails"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    /* ---- existing styles (unchanged) ---- */
    body {
        margin: 0;
        padding: 30px;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #e0eafc, #cfdef3); /* Light banking blue gradient */
        color: #333;
    }

    h1 {
        color: #0a3d62;
        margin-bottom: 30px;
        text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
    }

    table {
        width: 90%;
        border-collapse: collapse;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
        background-color: #ffffff;
    }

    th {
        background-color: #1565c0;          /* Bank blue */
        color: #fff;
        font-size: 17px;
        padding: 12px 15px;
        border: 1px solid #ddd;
    }

    td {
        padding: 12px 15px;
        text-align: center;
        border: 1px solid #ddd;
        color: #333;
    }

    tr:nth-child(even) { background-color: #f4f6f7; }
    tr:hover         { background-color: #d1ecf1; transition: background-color 0.3s ease; }

    button {
        background-color: #0277bd;
        color: #fff;
        border: none;
        padding: 6px 12px;
        border-radius: 5px;
        font-size: 14px;
        cursor: pointer;
        transition: background-color 0.3s, transform 0.2s;
    }
    button:hover {
        background-color: #01579b;
        transform: scale(1.05);
    }

    /* ---- NEW “user image” rules (no HTML changes needed) ---- */

    /* Add a circular avatar in front of every user‑name cell */
    td:first-child {
        position: relative;                 /* so ::before stays anchored */
        padding-left: 50px;                 /* room for the picture */
        text-align: left;                   /* nicer with image + text */
    }
    td:first-child::before {
        content: '';
        position: absolute;
        left: 12px;                         /* inside the extra padding */
        top: 50%;
        transform: translateY(-50%);
        width: 32px;
        height: 32px;
        border-radius: 50%;
        background-image: url('https://cdn-icons-png.flaticon.com/512/149/149071.png'); /* generic avatar */
        background-size: cover;
        background-position: center;
        box-shadow: 0 0 3px rgba(0,0,0,0.25);
    }

    /* Optional: give the header row an icon too */
    th:first-child::before {
        content: '';
        margin-right: 6px;
        display: inline-block;
        width: 18px;
        height: 18px;
        background-image: url('https://cdn-icons-png.flaticon.com/512/3159/3159066.png'); /* small bank/user icon */
        background-size: contain;
        background-repeat: no-repeat;
        vertical-align: middle;
    }
</style>
</head>
<body>
<center>
<h1>All Bank User details</h1>
<%List<BankUserDetails>list=(List<BankUserDetails>)request.getAttribute("bankuserdetails"); %>
<form action="userdetailsbyusingname">
<input placeholder="Enter the user name or gender or emaild" name="username">
<input type="submit">
</form>

<table border="1">
<tr>
<th>user Name</th>
<th>user Gender</th>
<th>user Address </th>
<th>user Mobile Number</th>
<th>user aadhar number</th>
<th>user emailid</th>
<th>user Update</th>
<th>user Delete</th>
</tr>
<% for(BankUserDetails bankUserDetails:list){ 
String mobilenumber=bankUserDetails.getMobilenumber()+"";
String aadhar=bankUserDetails.getAadharnumber()+"";%>
<tr>
<td><%=bankUserDetails.getName() %></td>
<td><%=bankUserDetails.getGender() %></td>
<td><%=bankUserDetails.getAddress() %></td>
<td><%=mobilenumber.substring(0, 2)+"*****"+mobilenumber.substring(8, 10)%></td>
<td><%=aadhar.substring(0, 3)+"******"+aadhar.substring(8, 11) %></td>
<td><%=bankUserDetails.getEmailid() %></td>
<td>
<form action="deleteUsingId">
<input value=<%=bankUserDetails.getUserid()%> hidden="true" name="userid">
<button type="submit">Delete</button>
</form>
</td>
<td>
<form action="updatebyid">
<input value=<%=bankUserDetails.getUserid()%> hidden="true" name="userid">
<button type="submit">Update</button>
</form>
</td>
</tr>
<% } %>
</table>
</center>
</body>
</html>
