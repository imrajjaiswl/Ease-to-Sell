<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Seller Registration</title>
    <style>
        body {
            background-color: #004d40;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #003d33;
            color: white;
            padding: 20px;
            text-align: left;
            font-size: 28px;
            font-weight: bold;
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
            padding: 8px 12px;
            border-radius: 5px;
            transition: all 0.3s ease;
        }
        .navbar a:hover {
            background-color: #004d40;
            color: white;
        }
        .container {
            background-color: #f8f8f8;
            margin: 30px auto;
            padding: 30px;
            width: 90%;
            display: flex;
            justify-content: space-between;
            gap: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
        }
        form {
            flex: 1;
        }
        h2, h3 {
            color: #333;
        }
        .form-group {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 15px;
        }
        .form-group-half {
            width: 48%;
        }
        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        input[type="text"],
        input[type="email"],
        input[type="password"],
        textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        textarea {
            height: 80px;
        }
        .buttons {
            margin-top: 20px;
        }
        .buttons input {
            background-color: #004d40;
            color: #fff;
            padding: 10px 20px;
            border: none;
            margin-right: 15px;
            border-radius: 5px;
            cursor: pointer;
        }
        .buttons input:hover {
            background-color: #00332d;
        }
        .image-section {
            width: 30%;
        }
        .image-section img {
            width: 100%;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 0 8px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>

<div class="header">ONLINE BIDDING SYSTEM</div>

<div class="navbar">
    <a href="Home.html">HOME</a>
    <a href="about.jsp">ABOUT US</a>
    <a href="products.jsp">ALL PRODUCTS</a>
    <a href="register.jsp">REGISTER</a>
    <a href="login.jsp">LOGIN</a>
    <a href="contact_us.jsp">CONTACT US</a>
</div>

<div class="container">
    <form action="seller_registration.jsp" method="post">
        <h2>Seller Registration Form</h2>

        <div class="form-group">
            <div class="form-group-half">
                <label>Email*</label>
                <input type="email" name="email" required pattern="^[a-zA-Z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,4}$" title="Enter a valid email address.">
            </div>
            <div class="form-group-half">
                <label>Password*</label>
                <input type="password" name="password" required minlength="6">
            </div>
            <div class="form-group-half">
                <label>Confirm Password*</label>
                <input type="password" name="confirm_password" required minlength="6">
            </div>
        </div>

        <h3>Seller Details</h3>

        <div class="form-group">
            <div class="form-group-half">
                <label>Seller Name*</label>
                <input type="text" name="seller_name" required maxlength="50">
            </div>
            <div class="form-group-half">
                <label>Contact Number*</label>
                <input type="text" name="contact1" required pattern="[0-9]{10}" title="Enter 10-digit number">
            </div>
            <div class="form-group-half">
                <label>Alternate Contact*</label>
                <input type="text" name="contact2" required pattern="[0-9]{10}" title="Enter 10-digit number">
            </div>
            <div class="form-group-half">
                <label>Website</label>
                <input type="text" name="website">
            </div>
        </div>

        <div class="form-group">
            <div class="form-group-half">
                <label>City*</label>
                <input type="text" name="city" required>
            </div>
            <div class="form-group-half">
                <label>State*</label>
                <input type="text" name="state" required>
            </div>
            <div class="form-group-half">
                <label>Country*</label>
                <input type="text" name="country" required>
            </div>
        </div>

        <div class="form-group">
            <div class="form-group-half">
                <label>Address*</label>
                <textarea name="address" required></textarea>
            </div>
            <div class="form-group-half">
                <label>Description*</label>
                <textarea name="description" required></textarea>
            </div>
        </div>

        <div class="buttons">
            <input type="submit" value="Register">
            <input type="reset" value="Clear">
        </div>
    </form>

    <div class="image-section">
        <img src="a3.jpg" alt="Auction">
        <img src="a1.jpg" alt="Bidding">
    </div>
</div>

</body>
</html>
