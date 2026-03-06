import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class BidServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String sellerName = request.getParameter("seller_name");
        String bidAmountStr = request.getParameter("bid_amount");

        HttpSession session = request.getSession(false);
        String customeremail = (session != null) ? (String) session.getAttribute("customer_username") : null;

        if (customeremail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            double bidAmount = Double.parseDouble(bidAmountStr);
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");

            // Validate product
            PreparedStatement psProduct = con.prepareStatement("SELECT * FROM products WHERE title=? AND seller_name=?");
            psProduct.setString(1, title);
            psProduct.setString(2, sellerName);
            ResultSet rs = psProduct.executeQuery();

            if (!rs.next()) {
                response.sendRedirect("AllProduct.jsp?msg=Product+not+found");
                return;
            }

            double minBid = rs.getDouble("min_bid");
            Timestamp startTime = rs.getTimestamp("start_time");
            Timestamp endTime = rs.getTimestamp("end_time");
            Timestamp currentTime = new Timestamp(System.currentTimeMillis());

            if (currentTime.before(startTime) || currentTime.after(endTime)) {
                response.sendRedirect("AllProduct.jsp?msg=Bidding+time+is+over");
                return;
            }

            if (bidAmount <= minBid) {
                response.sendRedirect("AllProduct.jsp?msg=Bid+must+be+greater+than+minimum+bid");
                return;
            }

            // Check existing bid
            PreparedStatement psCheck = con.prepareStatement("SELECT * FROM bids WHERE title=? AND seller_name=? AND customer_email=?");
            psCheck.setString(1, title);
            psCheck.setString(2, sellerName);
            psCheck.setString(3, customeremail);
            ResultSet rsCheck = psCheck.executeQuery();

            if (rsCheck.next()) {
                response.sendRedirect("AllProduct.jsp?msg=You+have+already+placed+a+bid+for+this+product");
                return;
            }

            // Insert new bid
            PreparedStatement psInsert = con.prepareStatement(
                    "INSERT INTO bids (title, seller_name, customer_email, bid_amount) VALUES (?, ?, ?, ?)");
            psInsert.setString(1, title);
            psInsert.setString(2, sellerName);
            psInsert.setString(3, customeremail);
            psInsert.setDouble(4, bidAmount);
            psInsert.executeUpdate();

            response.sendRedirect("AllProduct.jsp?msg=Bid+successfully+submitted");

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AllProduct.jsp?msg=An+error+occurred");
        }
    }
}