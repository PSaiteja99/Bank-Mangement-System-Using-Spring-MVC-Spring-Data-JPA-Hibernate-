<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<!-- ✨ Added CSS Styling, fonts, background image & shadows -->
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

/* --- Global page styles --- */
body {
  margin: 0;
  padding: 0;
  font-family: 'Poppins', sans-serif;
  /* soft finance‑themed background image */
  background: url('https://images.unsplash.com/photo-1526401485004-2aa1e90b7e47?auto=format&fit=crop&w=1740&q=80') no-repeat center / cover;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
}

/* --- Form container card --- */
form {
  background: rgba(255, 255, 255, 0.9); /* subtle glass effect */
  padding: 40px 60px;
  border-radius: 24px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
  backdrop-filter: blur(4px);
}

h1 {
  margin: 0 0 24px 0;
  font-weight: 600;
  color: #333;
  position: relative;
}

/* decorative icon to the left of heading */
h1::before {
  content: '';
  position: absolute;
  top: 50%;
  left: -40px;
  transform: translateY(-50%);
  width: 32px;
  height: 32px;
  background: url('https://img.icons8.com/ios-filled/50/1abc9c/cheque.png') no-repeat center/contain;
}

/* --- Inputs --- */
input[name="amount"],
input[name="accountnumber"] {
  width: 260px;
  padding: 12px 16px;
  margin: 8px 0 16px;
  border: 1px solid #ccc;
  border-radius: 8px;
  outline: none;
  transition: box-shadow 0.3s ease, border-color 0.3s ease;
}

input[name="amount"]:focus,
input[name="accountnumber"]:focus {
  border-color: #1abc9c;
  box-shadow: 0 0 0 4px rgba(26, 188, 156, 0.2);
}

/* --- Submit button --- */
input[type="submit"] {
  width: 140px;
  padding: 12px 0;
  background: #1abc9c;
  color: #fff;
  border: none;
  border-radius: 8px;
  font-weight: 600;
  cursor: pointer;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

input[type="submit"]:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
}

/* --- Responsive tweaks --- */
@media (max-width: 480px) {
  form {
    width: 90%;
    padding: 32px 20px;
  }
  h1::before {
    display: none; /* hide icon on very small screens */
  }
}
</style>
</head>
<body>

<form action="debitrequest">
<center>
<h1>Debit amount</h1>
<input placeholder="Enter the amount" name="amount">
<br>
<input placeholder="Enter the account number" name="accountnumber">
<br>
<input type="submit">
</center>
</form>

</body>
</html>
