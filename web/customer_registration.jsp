<%@ page import="java.sql.*" %>
<%
    String username = request.getParameter("username");
    String mobile = request.getParameter("mobile");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String confirmPassword = request.getParameter("confirm_password");
    String city = request.getParameter("city");
    String state = request.getParameter("state");
    String pincode = request.getParameter("pincode");
    String address = request.getParameter("address");

    if (!password.equals(confirmPassword)) {
%>
        <script>
            alert("Password and Confirm Password do not match!");
            history.back();
        </script>
<%
    } else {
        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");
            


            String sql = "INSERT INTO customers (username, mobile, email, password, city, state, pincode, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, mobile);
            ps.setString(3, email);
            ps.setString(4, password);
            ps.setString(5, city);
            ps.setString(6, state);
            ps.setString(7, pincode);
            ps.setString(8, address);

            int i = ps.executeUpdate();

            if (i > 0) {
%>
                <script>
                    alert("Customer Registered Successfully!");
                    window.location.href = "login.jsp";
                </script>
<%
            } else {
%>
                <script>
                    alert("Failed to register. Try again!");
                    history.back();
                </script>
<%
            }

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (con != null) try { con.close(); } catch (Exception e) {}
        }
    }
%>