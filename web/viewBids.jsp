<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
    <title>View All Bids</title>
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
    <a href="customer_dashboard.jsp">Home</a>

   
    <a href="AllProduct.jsp">All Product</a>
    <a href="viewBids.jsp">My Bids</a>
    <a href="LogoutServlet">Logout</a>
</div>
 
   
    <table class="bid-table">
        <thead class="table-header">
            <tr>
                <th>Product Image</th>
                <th>Product Title</th>
                <th>Seller Name</th>
                <th>Customer Email</th>
                <th>Bid Amount</th>
                <th>Bid Time</th>
                <th>Bid Status</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                try {
                    // Establish connection to the database
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");
                    
                    // SQL query to join bids and products table
                    String query = "SELECT b.title, b.seller_name, b.customer_email, b.bid_amount, b.bid_time, b.status, p.image " +
                                   "FROM bids b " +
                                   "JOIN products p ON b.title = p.title AND b.seller_name = p.seller_name " +
                                   "ORDER BY b.bid_time DESC";
                                   
                    // Prepare and execute the statement
                    ps = con.prepareStatement(query);
                    rs = ps.executeQuery();
                    
                    // Check if the result set has any data
                    while (rs.next()) {
            %>
                        <tr>
                            <td><img src="<%= rs.getString("image") %>" class="product-image" alt="Product Image"></td>
                            <td><%= rs.getString("title") %></td>
                            <td><%= rs.getString("seller_name") %></td>
                            <td><%= rs.getString("customer_email") %></td>
                            <td><%= rs.getDouble("bid_amount") %></td>
                            <td><%= rs.getTimestamp("bid_time") %></td>
                            <td><%= rs.getString("status") != null ? rs.getString("status") : "Pending" %></td>
                        </tr>
            <%
                    }
                } catch (SQLException e) {
                    out.println("<h3>Error: " + e.getMessage() + "</h3>");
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