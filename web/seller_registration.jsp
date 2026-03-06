<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");

    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String confirmPassword = request.getParameter("confirm_password");
    String sellerName = request.getParameter("seller_name");
    String contact1 = request.getParameter("contact1");
    String website = request.getParameter("website");
    String contact2 = request.getParameter("contact2");
    String city = request.getParameter("city");
    String state = request.getParameter("state");
    String country = request.getParameter("country");
    String address = request.getParameter("address");
    String description = request.getParameter("description");

    if (!password.equals(confirmPassword)) {
%>
    <script>
        alert("Passwords do not match!");
        history.back();
    </script>
<%
    } else {
        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");

            String sql = "INSERT INTO sellers (email, password, seller_name, contact1, website, contact2, city, state, country, address, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ps.setString(3, sellerName);
            ps.setString(4, contact1);
            ps.setString(5, website);
            ps.setString(6, contact2);
            ps.setString(7, city);
            ps.setString(8, state);
            ps.setString(9, country);
            ps.setString(10, address);
            ps.setString(11, description);

            int result = ps.executeUpdate();

            if (result > 0) {
%>
                <script>
                    alert("Seller registered successfully!");
                    window.location.href = "login.jsp";
                </script>
<%
            } else {
%>
                <script>
                    alert("Registration failed!");
                    history.back();
                </script>
<%
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            if (ps != null) ps.close();
            if (con != null) con.close();
        }
    }
%>