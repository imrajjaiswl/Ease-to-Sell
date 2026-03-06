<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>About Us - Online Bidding System</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f4f4;
            color: #333;
        }
        .header {
            background-color: #004d40;
            color: white;
            padding: 20px;
            font-size: 28px;
            font-weight: bold;
            position: relative;
        }
             .sub-header {
            font-size: 14px;
            color: #ccc;
            margin-top: 4px;
        }

        .search-bar {
            position: absolute;
            right: 20px;
            top: 25px;
        }
        .search-bar input[type="text"] {
            padding: 6px;
            border: none;
            border-radius: 3px;
        }
        .search-bar button {
            padding: 6px 10px;
            background-color: #26a69a;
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
 .content {
            background-color: white;
            padding: 40px;
            margin: 30px;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .about-text {
            width: 65%;
            font-size: 16px;
            line-height: 1.7;
        }
        .about-slideshow {
            width: 30%;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .about-slideshow img {
            width: 100%;
            border-radius: 10px;
            height: auto;
        }
        .marquee-container {
    height: 300px; /* Set desired height */
    overflow: hidden;
    position: relative;
}

    </style>
    <script>
        let currentIndex = 0;
        const images = ["a1.jpg", "a3.jpeg", "a2.jpg", "a4.jpg"]; // Add more if needed
        function rotateImages() {
            const slideshow = document.getElementById("slideshow");
            slideshow.src = images[currentIndex];
            currentIndex = (currentIndex + 1) % images.length;
        }
        window.onload = function () {
            setInterval(rotateImages, 1000);
        };
    </script>
</head>
<body>

<div class="header">

            <div class="logo-title">EASE TO SELL</div>
            <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
        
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
        <a href="report_product.jsp">📊 REPORTS</a>
    </div>

<div class="content">
    <div class="about-text">
        <h3>About Online Bidding System</h3>
        <p>
            An online bidding is an auction which is held over the internet. Online auctions come in many different formats, 
            but most popularly they are ascending English auctions, descending Dutch auctions, first-price sealed-bid, 
            Vickrey auctions, or sometimes even a combination of multiple auctions, taking elements of one and forging them with another. 
            The scope and reach of these auctions have been propelled by the Internet to a level beyond what the initial purveyors had anticipated. 
            This is mainly because online auctions break down and remove the physical limitations of traditional auctions such as geography, 
            presence, time, space, and a small target audience. This influx in reachability has also made it easier to commit unlawful actions 
            within an auction. In 2002, online auctions were projected to account for 30% of all online e-commerce due to the rapid expansion 
            of the popularity of the form of electronic commerce.
        </p>
        <p>
            Online auctions were taking place even before the release of the first web browser for personal computers, NCSA Mosaic. 
            Instead of users selling items through the Web they were instead trading through text-based newsgroups and email discussion lists. 
            However, the first Web-based commercial activity regarding online auctions that made significant sales began in May 1995 
            with the company Onsale. In September that same year eBay also began trading. Both of these companies used ascending bid. 
            The Web offered new advantages such as the use of automated bids via electronic forms, a search engine to be able to quickly find items, 
            and the ability to allow users to view items by categories.
 </p>
    </div>

    <div class="about-slideshow">
        
        <img id="slideshow" src="a1.jpg" alt="Auction Image">
    
    </div>
</div>

</body>
</html>