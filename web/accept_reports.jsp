<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Product Reports</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #005950;
            color: white;
            margin: 0;
        }

        .container {
            background-color: white;
            color: black;
            max-width: 1000px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            color: #00796B;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #004d40;
            color: white;
        }

        select, button {
            padding: 6px 10px;
            font-size: 14px;
        }

        .btn-update {
            background-color: #00796B;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn-update:hover {
            background-color: #004d40;
        }

        .success {
            text-align: center;
            color: green;
            font-weight: bold;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<%
    String successMessage = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String reportId = request.getParameter("report_id");
        String newStatus = request.getParameter("status");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
           Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

            String sql = "UPDATE product_reports SET status = ? WHERE report_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, newStatus);
            ps.setString(2, reportId);
            int result = ps.executeUpdate();

            if (result > 0) {
                successMessage = "Report status updated successfully!";
            }
            con.close();
        } catch (Exception e) {
            successMessage = "Error: " + e.getMessage();
        }
    }
%>

<div class="container">
    <h2>Manage Product Reports</h2>

    <% if (!successMessage.equals("")) { %>
        <div class="success"><%= successMessage %></div>
    <% } %>

    <table>
        <tr>
            <th>Report ID</th>
            <th>Product ID</th>
            <th>User Name</th>
            <th>Email</th>
            <th>Reason</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
               Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM product_reports");

                while (rs.next()) {
        %>
        <tr>
            <form method="post">
                <td><%= rs.getString("report_id") %></td>
                <td><%= rs.getString("product_id") %></td>
                <td><%= rs.getString("user_name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("reason") %></td>
                <td>
                    <select name="status">
                        <option value="Pending" <%= rs.getString("status").equals("Pending") ? "selected" : "" %>>Pending</option>
                        <option value="Accepted" <%= rs.getString("status").equals("Accepted") ? "selected" : "" %>>Accepted</option>
                        <option value="Rejected" <%= rs.getString("status").equals("Rejected") ? "selected" : "" %>>Rejected</option>
                    </select>
                </td>
                <td>
                    <input type="hidden" name="report_id" value="<%= rs.getString("report_id") %>">
                    <button class="btn-update" type="submit">Update</button>
                </td>
            </form>
        </tr>
        <%
                }
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</div>

</body>
</html>
