<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;
  //  HttpSession session = request.getSession(false);
    String customeremail = (session != null) ? (String) session.getAttribute("customer_username") : null;
%>

<html>
<head>
    <title>All Products</title>

   <style>
    body {
        background-color: #005B5B;
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        color: #333;
    }

    .header {
        background-color: #0A4D4A;
        padding: 20px;
        color: white;
        text-align: left;
        font-size: 28px;
        font-weight: bold;
    }

    .sub-header {
        font-size: 14px;
        color: #ccc;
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

    .product-card {
        background: #fff;
        border-radius: 10px;
        padding: 20px;
        margin: 20px auto;
        width: 70%;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .product-card:hover {
        transform: scale(1.02);
        box-shadow: 0 6px 20px rgba(0,0,0,0.3);
    }
    .moving-image {
    position: relative;
    animation: moveLeftRight 4s infinite alternate ease-in-out;
}

@keyframes moveLeftRight {
    0% { left: 0; }
    100% { left: 80%; }
}

    .product-title {
        cursor: pointer;
        color: #0073e6;
        font-size: 20px;
        margin-bottom: 10px;
    }

    .product-info {
        display: none;
        margin-top: 20px;
    }

    .product-info table {
        width: 100%;
        max-width: 600px;
        border-collapse: collapse;
        margin-top: 10px;
        margin-bottom: 15px;
    }

    .product-info table tr:nth-child(odd) {
        background-color: #333333;
    }

    .product-info table tr:nth-child(even) {
        background-color: #f5f5f5;
    }

    .product-info table td {
        padding: 10px;
        color: white;
        border: 1px solid #ccc;
    }

    .product-info table tr:nth-child(even) td {
        color: black;
    }

    img {
        width: 200px;
        height: auto;
        border-radius: 50%;
       
        object-fit: cover;
    }

    form input[type=number], form input[type=submit] {
        padding: 8px;
        margin-top: 10px;
    }

    .countdown {
        color: green;
        font-weight: bold;
    }

    .error {
        color: red;
    }

    .success {
        color: green;
    }
</style>
    <script>
        function toggleProductInfo(id, titleElement) {
            var infoDiv = document.getElementById(id);
            if (infoDiv.style.display === 'none' || infoDiv.style.display === '') {
                infoDiv.style.display = 'block';
                titleElement.classList.add('active');
            } else {
                infoDiv.style.display = 'none';
                titleElement.classList.remove('active');
            }
        }

        function startCountdown(endTimeStr, elementId) {
            var endTime = new Date(endTimeStr).getTime();
            var countdownElement = document.getElementById(elementId);

            var x = setInterval(function () {
                var now = new Date().getTime();
                var distance = endTime - now;

                if (distance < 0) {
                    clearInterval(x);
                    countdownElement.innerHTML = "Bidding Closed";
                    return;
                }

                var days = Math.floor(distance / (1000 * 60 * 60 * 24));
                var hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
                var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
                var seconds = Math.floor((distance % (1000 * 60)) / 1000);

                countdownElement.innerHTML = days + "d " + hours + "h " + minutes + "m " + seconds + "s";
            }, 1000);
        }
    </script>

</head>

<body>
 
<div class="header">

            <div class="logo-title">EASE TO SELL</div>
            <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
</div>
            <div class="navbar">
        <a href=" Home.html">🏡 HOME</a>
        <a href="about.jsp">ℹ ABOUT US</a>
        <a href="AllProduct1.jsp">📦 ALL PRODUCTS</a>
        <a href="register.jsp">📝 REGISTER</a>
        <a href="login.jsp">🔐 LOGIN</a>
        <a href="contact_us.jsp">📱 CONTACT US</a>
    </div>

    <% 
    if (request.getParameter("msg") != null) {
        String msg = request.getParameter("msg");
        if (msg.contains("success") || msg.contains("Success")) {
    %>
        <p class="success"><%= msg %></p>
    <%  } else { %>
        <p class="error"><%= msg %></p>
    <% }
    } 

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");
        stmt = con.createStatement();
        rs = stmt.executeQuery("SELECT * FROM products");

        while (rs.next()) {
            String title = rs.getString("title");
            String seller = rs.getString("seller_name");
            String city = rs.getString("city");
            String type = rs.getString("type");
            String description = rs.getString("description");
            double minBid = rs.getDouble("min_bid");
            Date postdate = rs.getDate("post_date");
            Timestamp startTime = rs.getTimestamp("start_time");
            Timestamp endTime = rs.getTimestamp("end_time");
            String image = rs.getString("image");

            String infoId = "info_" + title.replaceAll("\\s+", "") + seller.replaceAll("\\s+", "");
            String countdownId = "countdown_" + title.replaceAll("\\s+", "") + seller.replaceAll("\\s+", "");

            Boolean isBiddingActive = endTime.after(new java.util.Date()) && startTime.before(new java.util.Date());
    %>

    <div class="product-card">
        <h3 class="product-title" onclick="toggleProductInfo('<%= infoId %>', this)"><%= title %></h3>
        <img src="<%= image %>" alt="Product Image" class="moving-image"/>
        <p><strong>Description:</strong> <%= description %></p>

        <div class="product-info" id="<%= infoId %>">
            <table>
                <tr><td><strong>Seller Name:</strong></td><td><%= seller %></td></tr>
                <tr><td><strong>Type:</strong></td><td><%= type %></td></tr>
                <tr><td><strong>City:</strong></td><td><%= city %></td></tr>
                <tr><td><strong>Post Date:</strong></td><td><%= new SimpleDateFormat("dd MMM yyyy").format(postdate) %></td></tr>
                <tr><td><strong>Minimum Bid:</strong></td><td>₹<%= minBid %>/-</td></tr>
            </table>

            <p><strong>Bid Ends In:</strong> <span class="countdown" id="<%= countdownId %>"></span></p>

            <% if (customeremail != null) { %>
                <form action="BidServlet" method="post">
                    <input type="hidden" name="title" value="<%= title %>"/>
                    <input type="hidden" name="seller_name" value="<%= seller %>"/>
                    <input type="number" name="bid_amount" placeholder="Enter Bid Amount" required min="<%= minBid + 1 %>"/>
                    <% if (isBiddingActive) { %>
                        <input type="submit" value="Place Bid"/>
                    <% } else { %>
                        <p class="error">Bidding Closed</p>
                    <% } %>
                </form>
            <% } else { %>
                <p class="error">Please <a href="login.jsp">login</a> to place a bid!</p>
            <% } %>

            <script>
                startCountdown("<%= endTime.toString().replace(" ", "T") %>", "<%= countdownId %>");
            </script>

        </div>
    </div>

    <% 
        } 
    } catch(Exception e) {
        out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (con != null) con.close();
    }
    %>

</body>
</html>