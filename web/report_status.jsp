<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Product Report Status</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #005950;
            color: white;
            margin: 0;
            padding: 0;
        }

        .container {
            background-color: white;
            color: black;
            max-width: 800px;
            margin: 40px auto;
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

        table, th, td {
            border: 1px solid #ccc;
        }

        th {
            background-color: #004d40;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
            text-align: center;
        }

        .status-pending {
            color: orange;
            font-weight: bold;
        }

        .status-accepted {
            color: green;
            font-weight: bold;
        }

        .status-rejected {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Product Report Status</h2>
        <table>
            <tr>
                <th>Report ID</th>
                <th>Product ID</th>
                <th>User Name</th>
                <th>Reason</th>
                <th>Report Date</th>
                <th>Status</th>
            </tr>

            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT report_id, product_id, user_name, reason, report_date, status FROM product_reports");

                    while (rs.next()) {
                        String status = rs.getString("status");
                        String cssClass = "";
                        if (status.equalsIgnoreCase("Pending")) {
                            cssClass = "status-pending";
                        } else if (status.equalsIgnoreCase("Accepted")) {
                            cssClass = "status-accepted";
                        } else if (status.equalsIgnoreCase("Rejected")) {
                            cssClass = "status-rejected";
                        }
            %>
                        <tr>
                            <td><%= rs.getString("report_id") %></td>
                            <td><%= rs.getString("product_id") %></td>
                            <td><%= rs.getString("user_name") %></td>
                            <td><%= rs.getString("reason") %></td>
                            <td><%= rs.getDate("report_date") %></td>
                            <td class="<%= cssClass %>"><%= status %></td>
                        </tr>
            <%
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
                }
            %>
        </table>
    </div>
</body>
</html>
