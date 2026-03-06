<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product_bids</title>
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

.content {
    padding: 20px;
    text-align: center;
}

.content h2 {
    color: white;
    margin-bottom: 20px;
}

.bid-table {
    width: 95%;
    margin: 0 auto;
    border-collapse: collapse;
    background-color: #ffffff;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
}

.bid-table th, .bid-table td {
    padding: 15px;
    border: 1px solid #ccc;
    text-align: center;
    font-size: 15px;
}

.bid-table th {
    background-color: #005B5B;
    color: white;
    font-size: 16px;
}

.bid-table tr:nth-child(even) {
    background-color: #f2f2f2;
}

.bid-table tr:nth-child(odd) {
    background-color: #ffffff;
}

.product-image {
    width: 80px;
    height: 80px;
    object-fit: contain;
}

button {
    background-color: #005B5B;
    color: white;
    padding: 6px 12px;
    border: none;
    cursor: pointer;
    font-weight: bold;
}

button:hover {
    background-color: #004444;
}

span {
    font-weight: bold;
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
    
    
    
    <table class="bid-table">
        <thead>
            <tr>
                <th>Product Image</th>
                <th>Product Title</th>
                <th>Seller Name</th>
                <th>Customer Name</th>
                <th>Bid Amount</th>
                <th>Bid Time</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                try {
                    // Assuming you have a DataSource or JDBC connection setup
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");
                    String query = "SELECT b.title, b.seller_name, b.customer_email, b.bid_amount, b.bid_time, p.image, b.status FROM bids b JOIN products p ON b.title = p.title AND b.seller_name = p.seller_name ORDER BY b.bid_time DESC";
                    ps = con.prepareStatement(query);
                    rs = ps.executeQuery();
                    while (rs.next()) {
            %>
                        <tr>
                            <td><img src="<%= rs.getString("image") %>" class="product-image" alt="Product Image"></td>
                            <td><%= rs.getString("title") %></td>
                            <td><%= rs.getString("seller_name") %></td>
                            <td><%= rs.getString("customer_email") %></td>
                            <td><%= rs.getDouble("bid_amount") %></td>
                            <td><%= rs.getTimestamp("bid_time") %></td>
                            <td>
                                <% 
                                    String status = rs.getString("status");
                                    if (status == null || status.isEmpty()) {
                                %>
                                        <form action="acceptBid.jsp" method="post">
                                            <input type="hidden" name="title" value="<%= rs.getString("title") %>">
                                            <input type="hidden" name="seller_name" value="<%= rs.getString("seller_name") %>">
                                            <button type="submit" name="action" value="ACCEPT">ACCEPT</button>
                                        </form>
                                <% 
                                    } else {
                                %>
                                        <span><%= status %></span>
                                <% 
                                    }
                                %>
                            </td>
                        </tr>
            <%
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (ps != null) ps.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
        </tbody>
    </table>
</body>
</html>