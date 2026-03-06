<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Add Product</title>
    <style>
        body {
            background-color: #004d40;
            font-family: Arial, sans-serif;
            color: #333;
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

    .header {
            background-color: #004d40;
            padding: 20px;
            color: white;
            text-align: left;
            font-size: 26px;
            font-weight: bold;
        }
        .sub-header {
            font-size: 14px;
            color: #eee;
        }
   
        .container {
            background: #f4f4f4;
            width: 80%;
            margin: 30px auto;
            padding: 30px;
            display: flex;
            justify-content: space-between;
        }
        form {
            width: 60%;
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
        input, select, textarea {
            width: 95%;
            padding: 8px;
            margin-top: 5px;
        }
        textarea {
            height: 100px;
        }
        .buttons {
            margin-top: 20px;
        }
        .buttons input {
            background-color: #004d40;
            color: white;
            border: none;
            padding: 10px 20px;
            margin-right: 10px;
            cursor: pointer;
        }
        .images {
            width: 35%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }
        .images img {
            width: 100%;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    
<div class="header">
    ONLINE BIDDING SYSTEM
    <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
      </div>
    <div class="navbar">
    <a href="seller_dashboard.jsp">Home</a>

    <a href="add_product.jsp">Add Products</a>
    <a href="Product_bids.jsp">Product Bids</a>
    <a href="Product_report.jsp">Product Report</a>
    <a href="LogoutServlet">Logout</a>
</div>

    <div class="container">
        <form action="add_product" method="post" enctype="multipart/form-data">
            <h2>Product Form</h2>

            <label>Product Title*</label>
            <input type="text" name="title" required />

            <label for="seller_name">Seller Name*</label>
<input type="text" name="seller_name" required>

            <label for="Product City">Product City*</label>
            <input type="text" name="city" required>
                
            <label>Minimum Bid*</label>
            <input type="number" name="min_bid" required />

            <label>Post Date*</label>
            <input type="date" name="post_date" required />

            <label>Bid Start Time*</label>
            <input type="datetime-local" name="start_time" required />

            <label>Bid End Time*</label>
            <input type="datetime-local" name="end_time" required />

            <label for="Product Type">Product Type*</label>
            <input type="text" name="type" required>
                

            <label>Product Image*</label>
            <input type="file" name="image" accept="image/*" required />

            <label>Product Description*</label>
            <textarea name="description" required></textarea>

            <div class="buttons">
                <input type="submit" value="Save Product" />
                <input type="reset" value="Reset Form" />
            </div>
        </form>

        <div class="images">
            <img src="a3.jpg" alt="Bidding Scene" />
            <img src="a1.jpg" alt="Auction Gavel" />
        </div>
    </div>
</body>
</html>