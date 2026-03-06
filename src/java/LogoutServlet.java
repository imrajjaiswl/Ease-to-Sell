import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false); // Get current session, don't create new
        if (session != null) {
            session.invalidate(); // Invalidate session
        }
        response.sendRedirect("login.jsp"); // Redirect to login page
    }
}