<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us</title>
    <style>
        body {
            background-color: #005f56;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .topbar {
            background-color: #00332b;
            padding: 20px 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
  .topbar .logo-title {
            font-size: 24px;
            font-weight: bold;
        }

         .sub-header {
            font-size: 14px;
            color: #ccc;
            margin-top: 4px;
        }
.search-bar {
            float: right;
            margin-top: -0px;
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


        .container {
            width: 70%;
            margin: 40px auto;
            background-color: #f9fefb;
            padding: 30px;
            border-radius: 10px;
            display: flex;
        }
        .form-section {
            flex: 2;
        }
        .form-section h2 {
            color: #003b38;
            margin-bottom: 25px;
            text-align: left;
        }
        form label {
            display: block;
            margin: 10px 0 5px;
            font-weight: bold;
        }
        form input[type="text"],
        form input[type="email"],
        form textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 14px;
        }
        form textarea {
            height: 100px;
            resize: vertical;
        }
        .btns {
            margin-top: 10px;
        }
        .btns input {
            background-color: #004d40;
            color: white;
            border: none;
            padding: 10px 20px;
            margin-right: 10px;
            font-size: 15px;
            border-radius: 5px;
            cursor: pointer;
        }
        .btns input:hover {
            background-color: #003832;
        }
        .images-section {
            flex: 1;
            padding-left: 30px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .images-section img {
            width: 100%;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }
        span {
            color: red;
        }
    </style>
</head>
<body>
    <div class="topbar">
    <div>
            <div class="logo-title">EASE TO SELL</div>
            <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
        </div>
   <div class="search-bar">
        <input type="text" placeholder="Search Here">
        <button>Search</button>
    </div>
</div>

    <div class="navbar">
        <a href=" Home.html">🏡 HOME</a>
        <a href="about.jsp">ℹ ABOUT US</a>
        <a href="AllProduct1.jsp">📦 ALL PRODUCTS</a>
        <a href="register.jsp">📝 REGISTER</a>
        <a href="login.jsp">🔐 LOGIN</a>
        <a href="contact_us.jsp">📱 CONTACT US</a>
    </div>


    <div class="container">
        <div class="form-section">
            <h2>Contact Us Form</h2>
            <form action="ContactServlet" method="post">
                <label>Name<span>*</span></label>
                <input type="text" name="name" required>

                <label>Email<span>*</span></label>
                <input type="email" name="email" required>

                <label>Phone<span>*</span></label>
                <input type="text" name="phone" required>

                <label>Subject<span>*</span></label>
                <input type="text" name="subject" required>

                <label>Message<span>*</span></label>
                <textarea name="message" required></textarea>

                <div class="btns">
                    <input type="submit" value="Submit">
                    <input type="reset" value="Reset Form">
                </div>
            </form>
        </div>

        <div class="images-section">
            <img src="a6.jpg" alt="FAQs">
            <img src="images/contactus.png" alt="Contact Us">
        </div>
    </div>
    
</body>
</html>