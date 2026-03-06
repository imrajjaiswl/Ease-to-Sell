//UpdateProduct

import java.io.*;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.io.FilenameUtils;

@WebServlet("/UpdateProduct")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,    // 2MB
                 maxFileSize = 1024 * 1024 * 10,         // 10MB
                 maxRequestSize = 1024 * 1024 * 50)      // 50MB
public class UpdateProduct extends HttpServlet {
    private static final String SAVE_DIR = "product_images";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get original identifiers
        String originalSeller = request.getParameter("original_seller_name");
        String originalTitle = request.getParameter("original_title");

        // Get updated form values
        String title = request.getParameter("title");
        String sellerName = request.getParameter("seller_name");
        String city = request.getParameter("city");
        String type = request.getParameter("type");
        String minBid = request.getParameter("min_bid");
        String postDate = request.getParameter("post_date");
        String startTime = request.getParameter("start_time");
        String endTime = request.getParameter("end_time");
        String description = request.getParameter("description");

        String imagePath = null;

        // Image upload
        Part imagePart = request.getPart("image");
        if (imagePart != null && imagePart.getSize() > 0) {
            String fileName = FilenameUtils.getName(imagePart.getSubmittedFileName());
            String appPath = request.getServletContext().getRealPath("");
            String savePath = appPath + File.separator + SAVE_DIR;
            File fileSaveDir = new File(savePath);
            if (!fileSaveDir.exists()) fileSaveDir.mkdir();

            String filePath = savePath + File.separator + fileName;
            imagePart.write(filePath);
            imagePath = SAVE_DIR + "/" + fileName;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

            String sql = "UPDATE products SET title=?, seller_name=?, city=?, type=?, min_bid=?, post_date=?, start_time=?, end_time=?, description=?"
                       + (imagePath != null ? ", image=?" : "")
                       + " WHERE seller_name=? AND title=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, sellerName);
            ps.setString(3, city);
            ps.setString(4, type);
            ps.setDouble(5, Double.parseDouble(minBid));
            ps.setDate(6, Date.valueOf(postDate));
            ps.setTimestamp(7, Timestamp.valueOf(startTime.replace("T", " ") + ":00"));
            ps.setTimestamp(8, Timestamp.valueOf(endTime.replace("T", " ") + ":00"));
            ps.setString(9, description);

            int index = 10;
            if (imagePath != null) {
                ps.setString(index++, imagePath);
            }

            ps.setString(index++, originalSeller);
            ps.setString(index, originalTitle);

            int i = ps.executeUpdate();

            if (i > 0) {
                out.println("<script>alert('Product Updated Successfully');window.location='Product_report.jsp';</script>");
            } else {
                out.println("<script>alert('Update Failed');window.history.back();</script>");
            }

            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
}