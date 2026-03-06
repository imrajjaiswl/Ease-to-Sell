<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    String title = request.getParameter("title");
    String sellerName = request.getParameter("seller_name");

    Connection con = null;
    PreparedStatement ps = null;

    try {
        // Assuming you have a DataSource or JDBC connection setup
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");
        
        // Update the status of the bid to 'ACCEPT'
        String updateQuery = "UPDATE bids SET status = ? WHERE title = ? AND seller_name = ? AND status IS NULL";
        ps = con.prepareStatement(updateQuery);
        ps.setString(1, "ACCEPT");
        ps.setString(2, title);
        ps.setString(3, sellerName);
        
        int rowsAffected = ps.executeUpdate();
        
        if (rowsAffected > 0) {
            response.sendRedirect("Product_bids.jsp"); // Redirect to the page displaying all bids
        } else {
            out.println("Error: Could not accept the bid.");
        }
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        try {
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>