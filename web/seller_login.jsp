<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Seller Login - Online Bidding System</title>
    <style>
        body {
            background-color: #004d40;
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 380px;
            background-color: #ffffff;
            padding: 40px;
            border: 2px solid #00796B;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 121, 107, 0.2);
        }

        .logo {
            text-align: center;
            margin-bottom: 20px;
        }

        .logo img {
            width: 70px;
            height: 70px;
        }

        h2 {
            text-align: center;
            color: #00796B;
            margin-bottom: 25px;
        }

        label {
            font-weight: 600;
            color: #333;
            display: block;
            margin-bottom: 6px;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .buttons {
            display: flex;
            justify-content: space-between;
            margin-top: 10px;
        }

        .buttons input {
            width: 48%;
            padding: 10px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"] {
            background-color: #00796B;
        }

        input[type="submit"]:hover {
            background-color: #005a4e;
        }

        input[type="button"] {
            background-color: #9e9e9e;
        }

        input[type="button"]:hover {
            background-color: #757575;
        }

        .register-link {
            margin-top: 18px;
            text-align: center;
            font-size: 14px;
        }

        .register-link a {
            color: #00796B;
            text-decoration: none;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        .error {
            color: red;
            font-size: 13px;
            margin-top: -5px;
            margin-bottom: 10px;
            display: none;
        }
    </style>
    <script>
        function validateForm() {
            const emailInput = document.getElementById("email");
            const errorText = document.getElementById("emailError");
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!emailRegex.test(emailInput.value.trim())) {
                errorText.style.display = "block";
                return false;
            } else {
                errorText.style.display = "none";
                return true;
            }
        }
    </script>
</head>
<body>

<div class="container">
    <div class="logo">
        <img src="https://cdn-icons-png.flaticon.com/512/2922/2922510.png" alt="Seller Icon">
    </div>

    <h2>Seller Login</h2>

    <form action="seller_login1.jsp" method="post" onsubmit="return validateForm();">
        <label for="email">Email</label>
        <input type="email" id="email" name="username" placeholder="Enter your email" required>
        <div class="error" id="emailError">Please enter a valid email address.</div>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Enter your password" required>

        <div class="buttons">
            <input type="submit" value="Login">
            <input type="button" value="Cancel" onclick="window.location.href='login.jsp';">
        </div>

        <div class="register-link">
            Don't have an account? <a href="seller_register.jsp">Register here</a>
        </div>
    </form>
</div>

</body>
</html>
