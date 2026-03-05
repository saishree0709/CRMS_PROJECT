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

@WebServlet("/MaintenanceServlet")
public class MaintenanceServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String resName = request.getParameter("resName");
        String desc = request.getParameter("issueDesc");

        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO maintenance (res_name, issue_desc) VALUES (?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, resName);
            ps.setString(2, desc);

            ps.executeUpdate();
            out.println("<h3>Issue Reported. Maintenance team notified.</h3>");
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
}
