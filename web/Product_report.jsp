<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Product Report</title>
    <style>
    body {
        background-color: #0A4D4A; /* Dark Green */
        font-family: Arial, sans-serif;
        color: #333;
        margin: 0;
        padding: 0;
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

    table {
        width: 95%;
        margin: 10px auto;
        border-collapse: collapse;
        background-color: #fff;
        box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
    }

    th, td {
        padding: 12px;
        text-align: center;
        border: 1px solid #ccc;
        font-size: 15px;
    }

    th {
        background-color: #0A4D4A;
        color: white;
        font-size: 16px;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:nth-child(odd) {
        background-color: #ffffff;
    }

    img {
        width: 80px;
        height: 80px;
        object-fit: contain;
    }

    a {
        color: #0A4D4A;
        text-decoration: none;
        font-weight: bold;
    }

    a:hover {
        text-decoration: underline;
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
  //  <h2 style="text-align:center; color:#004d40;">Product Report</h2>

    <table>
        <tr>
            <th>Seller</th>
            <th>Image</th>
            <th>Product Title</th>
            <th>Minimum Bid</th>
            <th>Type</th>
            <th>Action</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");

                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM products");

                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("seller_name") %></td>
            <td><img src="<%= rs.getString("image") %>" /></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("min_bid") %></td>
            <td><%= rs.getString("type") %></td>
            <td><a href="edit_product.jsp?seller_name=<%= rs.getString("seller_name") %>&title=<%= rs.getString("title") %>">Edit</a></td>
        </tr>
        <%
                }
                con.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </table>
</body>
</html>