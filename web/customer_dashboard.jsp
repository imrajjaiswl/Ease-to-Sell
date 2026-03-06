<html>

<head>
    <meta charset="UTF-8">
    <title>Customer Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #004d40;
        }

        .header {
            background-color: #004d40;
            padding: 20px 40px;
            color: white;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .header img {
            height: 50px;
        }

        .header-text {
            display: flex;
            flex-direction: column;
        }

        .header-text h1 {
            margin: 0;
            font-size: 26px;
        }

        .sub-header {
            font-size: 14px;
            color: #ddd;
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
        }

        .navbar a:hover {
            color: #ffffff;
            background-color: #004d40;
            padding: 8px 12px;
            border-radius: 5px;
        }

        .container {
            display: flex;
            background-color: #f5f5f5;
            padding: 40px;
            justify-content: space-between;
        }

        .menu {
            width: 30%;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .welcome {
            margin-bottom: 25px;
            font-size: 18px;
            font-weight: bold;
            color: #004d40;
            text-align: center;
        }

        .menu form {
            margin-bottom: 15px;
        }

        .menu button {
            width: 100%;
            padding: 14px 20px;
            background-color: #00695c;
            color: white;
            border: none;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .menu button:hover {
            background-color: #004d40;
            transform: scale(1.02);
        }

        .menu button img {
            height: 20px;
        }

        .images {
            width: 60%;
            text-align: center;
        }

        .images img {
            width: 70%;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }
    </style>
</head>

<body>

    <div class="header">
        <img src="logo.jpg" alt="Logo">
        <div class="header-text">
            <h1>ONLINE BIDDING SYSTEM</h1>
            <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
        </div>
    </div>

    <div class="navbar">
        <a href="customer_dashboard.jsp">Home</a>
        <a href="AllProduct.jsp">All Products</a>
        <a href="viewBids.jsp">My Bids</a>
        <a href="LogoutServlet">Logout</a>
    </div>

    <div class="container">
        <div class="menu">
            <div class="welcome">Welcome to Online Bidding System</div>

            <form action="AllProduct.jsp">
                <button type="submit">
                    <img src="product.jpg" alt="Products"> All Products
                </button>
            </form>

            <form action="viewBids.jsp">
                <button type="submit">
                    <img src="bids.jpg" alt="Bids"> My Bids
                </button>
            </form>

            <form action="LogoutServlet">
                <button type="submit">
                    <img src="logout.jpg" alt="Logout"> Logout
                </button>
            </form>
        </div>

        <div class="images">
            <img src="customer_1.jpg" alt="Dashboard Banner">
        </div>
    </div>

</body>

</html>