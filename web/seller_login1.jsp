<%@ page import="java.sql.*" %>
<%
    String email = request.getParameter("username");
    String password = request.getParameter("password");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");

        String sql = "SELECT * FROM sellers WHERE email = ? AND password = ?";
        ps = con.prepareStatement(sql);
        ps.setString(1, email);
        ps.setString(2, password);

        rs = ps.executeQuery();

        if (rs.next()) {
            session.setAttribute("", email);
%>
            <script>
                alert("Login successful!");
                window.location.href = "seller_dashboard.jsp";
            </script>
<%
        } else {
%>
            <script>
                alert("Invalid username or password.");
                history.back();
            </script>
<%
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>