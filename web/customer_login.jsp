<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login</title>
    <style>
        body {
            background-color: #004d40;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .container {
    width: 400px;
    background-color: rgba(245, 245, 245, 0.9); /* Transparent effect */
    margin: 100px auto;
    padding: 30px;
    border-radius: 8px;
    box-shadow:
        0 0 20px #00e5ff,
        0 0 40px #00e5ff,
        0 0 60px #00e5ff,
        0 0 80px #00e5ff; /* Intense lighting effect */
    position: relative;
    animation: pulseGlow 2s infinite ease-in-out;
}
        .logo {
            text-align: center;
            margin-bottom: 20px;
        }
        .logo img {
            width: 80px;
            height: 80px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        input[type="text"], input[type="password"] {
            width: 95%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #ccc;
            transition: box-shadow 0.3s ease;
        }
        input[type="text"]:hover, input[type="password"]:hover {
            box-shadow: 0 0 10px #66bb6a;
        }
        .buttons input {
            width: 48%;
            padding: 10px;
            border: none;
            border-radius: 5px;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }
        .buttons input[type="submit"] {
            background-color: #004d40;
        }
        .buttons input[type="submit"]:hover {
            background-color: #00695c;
            box-shadow: 0 0 10px #26a69a;
        }
        .buttons input[type="button"] {
            background-color: #888;
        }
        .buttons input[type="button"]:hover {
            background-color: #757575;
            box-shadow: 0 0 10px #aaa;
        }
        .buttons {
            display: flex;
            justify-content: space-between;
        }
        .register-link {
            margin-top: 10px;
            text-align: center;
        }
        .register-link a {
            color: #004d40;
            text-decoration: none;
        }
        .register-link a:hover {
            text-decoration: underline;
        }
    
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">
            <img src="customer.jpg" alt="Customer Logo"> <!-- Place your logo in /images -->
        </div>
        <h2>Customer Login Form</h2>
        <form action="customer_login1.jsp" method="post">
            <label>Username<span style="color: red;">*</span></label>
            <input type="text" name="username" required>

            <label>Password<span style="color: red;">*</span></label>
            <input type="password" name="password" required>

            <div class="buttons">
                <input type="submit" value="Login">
                <input type="button" value="Cancel" onclick="window.location.href='login.jsp';">
            </div>

            <div class="register-link">
                <a href="customer_register.jsp">Click here for register</a>
            </div>
        </form>
    </div>
</body>
</html>