<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bank Statement</title>

    <!-- 🌟 Enhanced CSS Styling with Shadows and Background Image -->
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to bottom right, #dbeafe, #f0f9ff), url('https://www.transparenttextures.com/patterns/white-wall.png');
            background-repeat: repeat;
            background-size: cover;
            min-height: 100vh;
        }

        center {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding-top: 50px;
        }

        h1 {
            font-size: 2rem;
            margin-bottom: 20px;
            color: #0a2f5c;
            text-shadow: 1px 1px 2px #ccc;
        }

        form {
            margin: 12px 0;
        }

        /* 🎨 Unified button styling */
        button {
            width: 260px;
            padding: 14px 24px;
            font-size: 16px;
            font-weight: 600;
            background: linear-gradient(145deg, #0d6efd, #0a58ca);
            color: white;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            background-image: url('https://img.icons8.com/ios-filled/20/ffffff/money.png');
            background-repeat: no-repeat;
            background-position: 20px center;
            text-align: left;
            padding-left: 50px;
        }

        button:hover {
            background: linear-gradient(145deg, #004aad, #003c8f);
            transform: scale(1.03);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        button:active {
            transform: scale(0.98);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }
    </style>
</head>
<body>
    <center>
        <h1>Bank Statement</h1>

        <form action="creditpage">
            <button type="submit">Credit</button>
        </form>
        <form action="debittpage">
            <button type="submit">Debit</button>
        </form>
        <form action="checkStatementPage">
            <button type="submit">Check statement</button>
        </form>
        <form action="changePin">
            <button type="submit">Change pin</button>
        </form>
        <form action="checkBalancepage">
            <button type="submit">Check balance</button>
        </form>
        <form action="closeTheAccount">
            <button type="submit">Close account</button>
        </form>
    </center>
</body>
</html>
