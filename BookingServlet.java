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

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve form data
        String userId = request.getParameter("userId");
        String eventName = request.getParameter("eventName"); // New field
        String venue = request.getParameter("venue"); // New field
        String date = request.getParameter("bookDate"); // Fixed name to match HTML
        String start = request.getParameter("startTime"); // Fixed name to match HTML
        String end = request.getParameter("endTime"); // Fixed name to match HTML

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO bookings (user_id, res_name, event_name, venue, booking_date, start_time, end_time) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, userId);
            ps.setString(2, venue); // res_name traditionally mapped to venue
            ps.setString(3, eventName);
            ps.setString(4, venue);
            ps.setString(5, date); // String format YYYY-MM-DD works for MySQL DATE
            ps.setString(6, start);
            ps.setString(7, end);

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<h3>Booking Request Submitted!</h3>");
            }
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
}
