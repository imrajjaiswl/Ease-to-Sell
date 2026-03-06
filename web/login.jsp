<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Online Bidding System</title>
    <style>
        body {
            background-color: #005950;
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .header {
            background-color: #004d40;
            color: white;
            padding: 20px;
            text-align: left;
            font-size: 28px;
            font-weight: bold;
        }
             .sub-header {
            font-size: 14px;
            color: #ccc;
            margin-top: 4px;
        }


        .search-bar {
            float: right;
            margin-top: -45px;
            margin-right: 30px;
        }

        .search-bar input[type="text"] {
            padding: 6px;
            border: none;
            border-radius: 3px;
        }

        .search-bar button {
            padding: 6px 10px;
            background-color: #004d40;
            color: white;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }

       .navbar {
            background-color: #ffffff;
            padding: 12px;
            display: flex;
            justify-content: center;
            gap: 30px;
            border-bottom: 1px solid #ccc;
        }

        .navbar a {
            text-decoration: none;
            color: #004d40;
            font-weight: bold;
            transition: all 0.3s ease;
            padding: 8px 12px;
            border-radius: 5px;
        }

        .navbar a:hover {
            background-color: #004d40;
            color: white;
        }
  .login-box {
            margin: 80px auto;
            text-align: center;
        }

        .login-title {
            color: white;
            font-size: 28px;
            margin-bottom: 40px;
        }

        .login-options {
            display: flex;
            justify-content: center;
            gap: 100px;
        }

        .login-card {
            background-color: #f8f8f8;
            padding: 30px;
            width: 220px;
            border-radius: 15px;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }

        .login-card:hover {
            transform: translateY(-20px);
            box-shadow: 0px 12px 24px rgba(0, 0, 0, 0.3);
        }

        .login-card img {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            margin-bottom: 20px;
        }

        .login-card p {
            margin: 0;
            font-size: 18px;
            font-weight: bold;
            color: #004d40;
        }
    </style>
</head>
<body>

<div class="header">

            <div class="logo-title">EASE TO SELL</div>
            <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
</div>
<div class="search-bar">
    <input type="text" placeholder="Search Here">
    <button>Search</button>
</div>

<div class="navbar">
        <a href=" Home.html">🏡 HOME</a>
        <a href="about.jsp">ℹ ABOUT US</a>
        <a href="AllProduct1.jsp">📦 ALL PRODUCTS</a>
        <a href="register.jsp">📝 REGISTER</a>
        <a href="login.jsp">🔐 LOGIN</a>
        <a href="contact_us.jsp">📱 CONTACT US</a>
        <a href="report_product.jsp">📊 REPORT</a>
    </div>


<div class="login-box">
    <div class="login-title">Login to your account</div>
    <div class="login-options">
        <div class="login-card" onclick="location.href='customer_login.jsp'">
            <img src="customer-logo.jpg" alt="Customer Login">
            <p>Customer Login</p>
        </div>
        <div class="login-card" onclick="location.href='seller_login.jsp'">
            <img src="seller-logo.jpg" alt="Seller Login">
            <p>Seller Login</p>
        </div>
    </div>
</div>

</body>
</html>