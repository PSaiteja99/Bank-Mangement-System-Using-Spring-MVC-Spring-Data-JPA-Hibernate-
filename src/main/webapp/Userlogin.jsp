<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<!-- ─── Extra CSS ──────────────────────────────────────────────── -->
<style>
    /* Page‑wide appearance */
    body{
        margin:0;
        height:100vh;
        display:flex;
        align-items:center;
        justify-content:center;
        background:#f4f7fc;
        font-family:"Segoe UI", Tahoma, Arial, sans-serif;
    }

    /* Card‑style wrapper for the form */
    form{
        width:320px;
        background:#ffffff;
        padding:2rem 2.5rem;
        border-radius:12px;
        box-shadow:0 10px 25px rgba(0,0,0,.08);
    }

    /* Heading */
    h1{
        text-align:center;
        margin-top:0;
        margin-bottom:1.5rem;
        font-size:1.6rem;
        color:#333;
        letter-spacing:.5px;
    }

    /* Text inputs */
    input[name=emailid],
    input[name=mobilenumber]{
        width:100%;
        padding:.75rem 1rem;
        margin-bottom:1rem;
        font-size:1rem;
        border:1px solid #d0d4da;
        border-radius:8px;
        transition:border-color .25s, box-shadow .25s;
    }
    input[name=emailid]:focus,
    input[name=mobilenumber]:focus{
        border-color:#007bff;
        box-shadow:0 0 0 3px rgba(0,123,255,.15);
        outline:none;
    }

    /* Submit button */
    input[type=submit]{
        width:100%;
        padding:.75rem;
        border:none;
        border-radius:8px;
        background:#007bff;
        color:#fff;
        font-size:1rem;
        font-weight:600;
        cursor:pointer;
        transition:background .25s;
    }
    input[type=submit]:hover{
        background:#005fc2;
    }

    /* Center tag gets no default styles, but remove its margin for tidiness */
    center{
        margin:0;
    }

    /* Responsive tweak */
    @media (max-width:480px){
        body{ padding:1rem; }
        form{ width:100%; padding:1.75rem; }
    }
</style>
<!-- ────────────────────────────────────────────────────────────── -->

</head>
<body>

<form action="userlogin">

<center>
<h1>user login page</h1>
<br>
<input placeholder="Enter the emailid"  name="emailid">
<br>
<input placeholder="Enter the mobile number" name="mobilenumber">
<br>

<input type="Submit">
</center>
</form>

</body>
</html>
