

<html>
<head>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(to right, #e0f7fa, #80deea);
      animation: backgroundFade 8s ease-in-out infinite alternate;
    }

    @keyframes backgroundFade {
      0% {
        background: linear-gradient(to right, #e0f7fa, #80deea);
      }
      100% {
        background: linear-gradient(to right, #b2ebf2, #4dd0e1);
      }
    }

    h2 {
      font-size: 2.5rem;
      color: #004d40;
      background-color: rgba(255, 255, 255, 0.7);
      padding: 20px 40px;
      border-radius: 15px;
      box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
      transition: all 0.3s ease-in-out;
      animation: popIn 1s ease-out;
    }

    h2:hover {
      background-color: #ffffff;
      color: #00796b;
      transform: scale(1.05);
      cursor: pointer;
    }

    @keyframes popIn {
      0% {
        transform: scale(0.85);
        opacity: 0;
      }
      100% {
        transform: scale(1);
        opacity: 1;
      }
    }

    .bank-icon {
      width: 100px;
      margin-top: 40px;
      animation: floatIcon 3s ease-in-out infinite;
    }

    @keyframes floatIcon {
      0% {
        transform: translateY(0);
      }
      50% {
        transform: translateY(-10px);
      }
      100% {
        transform: translateY(0);
      }
    }

    .button-container {
      margin-top: 40px;
    }

    .login-btn, .register-btn {
      padding: 15px 30px;
      border: none;
      border-radius: 10px;
      font-size: 1.2rem;
      cursor: pointer;
      transition: all 0.3s ease-in-out;
    }

    .login-btn {
      background-color: #00796b;
      color: #ffffff;
      margin-right: 20px;
    }

    .login-btn:hover {
      background-color: #004d40;
      transform: scale(1.05);
    }

    .register-btn {
      background-color: #ffffff;
      color: #00796b;
      border: 2px solid #00796b;
    }

    .register-btn:hover {
      background-color: #00796b;
      color: #ffffff;
      transform: scale(1.05);
    }
  </style>
</head>
<body>
  <center>
    <img class="bank-icon" src="https://cdn-icons-png.flaticon.com/512/2165/2165726.png" alt="Bank Icon" />
    <h2>Welcome Bank Login Page</h2>
    <div class="button-container">
      <button class="login-btn">Login</button>
      <button class="register-btn">Register</button>
    </div>
  </center>
</body>
</html>
 