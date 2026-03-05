package main.java;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ResourceServlet") // This maps the URL to this code
public class ResourceServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Retrieve data from HTML form
        String name = request.getParameter("resName"); // matches name="..." in HTML
        int capacity = Integer.parseInt(request.getParameter("resCapacity")); // Make sure HTML name matches!
        String category = request.getParameter("resCategory");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            // 2. Get Connection
            Connection con = DBConnection.getConnection();

            // 3. Create Query (PreparedStatement prevents SQL Injection)
            String sql = "INSERT INTO resources (name, capacity, category) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            // 4. Set Values
            ps.setString(1, name);
            ps.setInt(2, capacity);
            ps.setString(3, category);

            // 5. Execute
            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<h3>Resource Registered Successfully!</h3>");
                out.println("<a href='register_resource.html'>Add Another</a>");
            } else {
                out.println("<h3>Registration Failed.</h3>");
            }
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("Error: " + e.getMessage());
        }
    }
}
