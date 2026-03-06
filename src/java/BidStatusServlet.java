import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BidStatusServlet")
public class BidStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String title = request.getParameter("title");
        String customer = request.getParameter("customer");
        String action = request.getParameter("action"); // accept or reject

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/auction?allowPublicKeyRetrieval=true&useSSL=false", "root", "root");

            if ("accept".equals(action)) {
                // Accept current bid
                PreparedStatement ps = con.prepareStatement("UPDATE bids SET status='Accepted' WHERE title=? AND customer_name=?");
                ps.setString(1, title);
                ps.setString(2, customer);
                ps.executeUpdate();

                // Reject all other bids on the same product
                PreparedStatement ps2 = con.prepareStatement("UPDATE bids SET status='Rejected' WHERE title=? AND customer_name<>?");
                ps2.setString(1, title);
                ps2.setString(2, customer);
                ps2.executeUpdate();
            } else if ("reject".equals(action)) {
                PreparedStatement ps = con.prepareStatement("UPDATE bids SET status='Rejected' WHERE title=? AND customer_name=?");
                ps.setString(1, title);
                ps.setString(2, customer);
                ps.executeUpdate();
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("ProductBids.jsp");
    }
}