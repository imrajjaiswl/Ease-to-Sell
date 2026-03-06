<%@ page import="java.io.*,java.sql.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>
<%@ page import="javax.servlet.annotation.MultipartConfig" %>
<%@ page import="java.nio.file.*" %>
<%@ page import="java.util.*" %>

<%
    String uploadPath = application.getRealPath("") + File.separator + "uploads";
    File uploadDir = new File(uploadPath);
    if (!uploadDir.exists()) uploadDir.mkdir();

    String message = "";
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getContentType() != null &&
        request.getContentType().toLowerCase().startsWith("multipart/")) {

        try {
            Part filePart = request.getPart("photo");
            String productId = request.getParameter("product_id");
            String userName = request.getParameter("user_name");
            String email = request.getParameter("email");
            String reason = request.getParameter("reason");

            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String filePath = uploadPath + File.separator + fileName;
            InputStream fileContent = filePart.getInputStream();
            Files.copy(fileContent, new File(filePath).toPath(), StandardCopyOption.REPLACE_EXISTING);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

            String query = "INSERT INTO product_reports (product_id, user_name, email, reason, report_date, status, photo) " +
                           "VALUES (?, ?, ?, ?, CURDATE(), 'Pending', ?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, productId);
            ps.setString(2, userName);
            ps.setString(3, email);
            ps.setString(4, reason);
            ps.setString(5, fileName);

            int result = ps.executeUpdate();
            if (result > 0) {
                message = "✅ Report submitted successfully!";
            } else {
                message = "❌ Submission failed. Please try again.";
            }

            con.close();
        } catch (Exception e) {
            message = "⚠ Error: " + e.getMessage();
        }
    }
%>



<!DOCTYPE html>
<html>
<head>
    <title>Report Product Issue</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #004d40, #00796B);
        }
        .header {
            background-color: #00332b;
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 24px;
            font-weight: bold;
        }
        .sub-header {
            font-size: 14px;
            color: #ccc;
            margin-top: 4px;
        }

        .navbar {
            background-color: #ffffff;
            padding: 12px;
            display: flex;
            justify-content: center;
            gap: 25px;
            border-bottom: 1px solid #ccc;
        }

        .navbar a {
            text-decoration: none;
            color: #004d40;
            font-weight: bold;
            padding: 8px 16px;
            border-radius: 6px;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .navbar a:hover {
            background-color: #004d40;
            color: white;
        }

        .container {
            background-color: #ffffff;
            max-width: 600px;
            margin: 40px auto;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0px 0px 30px rgba(0, 0, 0, 0.2);
        }

        h2 {
            text-align: center;
            color: #00796B;
            margin-bottom: 30px;
        }

        label {
            font-weight: bold;
            margin-top: 15px;
            display: block;
            color: #333;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="file"] {
            padding: 6px;
        }

        button {
            background-color: #00796B;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #004d40;
        }

        .message {
            margin-top: 20px;
            text-align: center;
            color: #00796B;
            font-weight: bold;
            font-size: 16px;
        }
    </style>
</head>
<body>

    <div class="header">
        EASE TO SELL%
        <div class="sub-header">A complete solution for managing online auctions, selling products and bids</div>
    </div>

    <div class="navbar">
        <a href="customer_dashboard.jsp">🏠 Home</a>
        <a href="AllProduct.jsp">📦 All Products</a>
        <a href="viewBids.jsp">📊 My Bids</a>
        <a href="report_product.jsp">🛑 Report Product</a>
        <a href="LogoutServlet">🚪 Logout</a>
    </div>

    <div class="container">
        <h2>Report a Product</h2>
        <form method="post" enctype="multipart/form-data">
            <label for="product_id">Product ID</label>
            <input type="text" name="product_id" placeholder="Enter the product ID" required>

            <label for="user_name">Your Name</label>
            <input type="text" name="user_name" placeholder="Enter your name" required>

            <label for="email">Your Email</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label for="reason">Describe the issue</label>
            <textarea name="reason" placeholder="Why are you reporting this product?" rows="4" required></textarea>

            <label for="photo">Upload Evidence (Photo)</label>
            <input type="file" name="photo" accept="image/*">

            <button type="submit">📤 Submit Report</button>
        </form>

        <div class="message"><%= message %></div>
    </div>

</body>
</html>
