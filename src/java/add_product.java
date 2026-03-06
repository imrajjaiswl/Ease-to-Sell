import java.io.*;
import java.sql.*;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

import org.apache.commons.fileupload.*;
import org.apache.commons.fileupload.disk.*;
import org.apache.commons.fileupload.servlet.*;
import org.apache.commons.io.FilenameUtils;

@MultipartConfig
public class add_product extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = "", seller_name = "", city = "", type = "", post_date = "", start_time = "", end_time = "", description = "", imageName = "";
        int min_bid = 0;

        boolean isMultipart = ServletFileUpload.isMultipartContent(request);
        if (isMultipart) {
            DiskFileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);

            try {
                List<FileItem> items = upload.parseRequest(request);

                for (FileItem item : items) {
                    if (item.isFormField()) {
                        String fieldName = item.getFieldName();
                        String value = item.getString();

                        switch (fieldName) {
                            case "title": title = value; break;
                            case "seller_name": seller_name = value; break;
                            case "city": city = value; break;
                            case "type": type = value; break;
                            case "min_bid": min_bid = Integer.parseInt(value); break;
                            case "post_date": post_date = value; break;
                            case "start_time": start_time = value.replace("T", " "); break;
                            case "end_time": end_time = value.replace("T", " "); break;
                            case "description": description = value; break;
                        }
                    } else {
                        String fileName = FilenameUtils.getName(item.getName());
                        String path = getServletContext().getRealPath("/") + "product_images";
                        File dir = new File(path);
                        if (!dir.exists()) dir.mkdir();

                        File uploadedFile = new File(dir, fileName);
                        item.write(uploadedFile);
                        imageName = "product_images/" + fileName;
                    }
                }

                // Database logic
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql:///auction?useSSL=false", "root", "root");

                String query = "INSERT INTO products (title, seller_name, city, min_bid, post_date, start_time, end_time, type, image, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(query);
                ps.setString(1, title);
                ps.setString(2, seller_name);
                ps.setString(3, city);
                ps.setInt(4, min_bid);
                ps.setString(5, post_date);
                ps.setString(6, start_time);
                ps.setString(7, end_time);
                ps.setString(8, type);
                ps.setString(9, imageName);
                ps.setString(10, description);

                int i = ps.executeUpdate();
                if (i > 0) {
                    response.getWriter().println("<script>alert('Product Added Successfully');window.location='Product_report.jsp';</script>");
                } else {
                    response.getWriter().println("<script>alert('Failed to Add Product');history.back();</script>");
                }

                con.close();
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().println("Error: " + e.getMessage());
            }
        }
    }
}