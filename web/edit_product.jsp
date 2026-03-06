<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String seller = request.getParameter("seller_name");
    String title = request.getParameter("title");

    String city = "", type = "", post_date = "", start_time = "", end_time = "", description = "";
    double min_bid = 0;
    String image = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE seller_name=? AND title=?");
        ps.setString(1, seller);
        ps.setString(2, title);
        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            city = rs.getString("city");
            type = rs.getString("type");
            post_date = rs.getString("post_date");
            start_time = rs.getString("start_time");
            end_time = rs.getString("end_time");
            description = rs.getString("description");
            min_bid = rs.getDouble("min_bid");
            image = rs.getString("image");
        }
        con.close();
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

<html>
<head>
    <title>Edit Product</title>
   
   <style> body {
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

.form-container {
    background: white;
    color: black;
    width: 60%;
    margin: 30px auto;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 8px 16px rgba(0, 255, 128, 0.2);
}

label {
    font-weight: bold;
    margin-top: 15px;
    display: block;
}

input, select, textarea {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

textarea {
    resize: vertical;
}

img {
    margin-top: 10px;
    width: 100px;
    height: 100px;
    object-fit: cover;
    border: 1px solid #ddd;
    border-radius: 5px;
}

.buttons input {
    margin-top: 20px;
    padding: 10px 20px;
    background: #004d40;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.buttons input:hover {
    background: #00695c;
}
</style>
</head>
<body>
    <div class="header">
    EASE TO SELL 
    <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
</div>
 <div class="navbar">
    <a href="seller_dashboard.jsp">Home</a>

    <a href="add_product.jsp">Add Products</a>
    <a href="Product_bids.jsp">Product Bids</a>
    <a href="Product_report.jsp">Product Report</a>
    <a href="LogoutServlet">Logout</a>
</div>
    <div class="form-container">
        <h2>Edit Product</h2>
        <form action="UpdateProduct" method="post" enctype="multipart/form-data">
            <input type="hidden" name="original_seller_name" value="<%= seller %>"/>
            <input type="hidden" name="original_title" value="<%= title %>"/>

            <label>Product Title</label>
            <input type="text" name="title" value="<%= title %>" required />

            <label>Seller Name</label>
            <input type="text" name="seller_name" value="<%= seller %>" required readonly />

            <label>City</label>
            <input type="text" name="city" value="<%= city %>" required />

            <label>Minimum Bid</label>
            <input type="number" name="min_bid" value="<%= min_bid %>" required />

            <label>Post Date</label>
            <input type="date" name="post_date" value="<%= post_date %>" required />

            <label>Start Time</label>
            <input type="datetime-local" name="start_time" value="<%= start_time.replace(" ", "T") %>" required />

            <label>End Time</label>
            <input type="datetime-local" name="end_time" value="<%= end_time.replace(" ", "T") %>" required />

            <label>Type</label>
            <input type="text" name="type" value="<%= type %>" required />

            <label>Description</label>
            <textarea name="description" required><%= description %></textarea>

            <label>Product Image</label>
            <input type="file" name="image" />
            <% if(image != null && !image.equals("")) { %>
                <img src="<%= image %>" alt="Product Image" />
            <% } %>

            <div class="buttons">
                <input type="submit" value="Update Product" />
            </div>
        </form>
    </div>
</body>
</html>