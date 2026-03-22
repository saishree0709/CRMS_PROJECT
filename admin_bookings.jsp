<%@ page import="java.sql.*" %>
<%@ page import="main.java.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CRMS - Admin Booking Requests</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #58a6ff;
            --card-bg: rgba(22, 27, 34, 0.8);
            --card-border: rgba(255, 255, 255, 0.1);
            --text-primary: #adbac7;
            --navy-bg: #1A2F5A;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--navy-bg);
            color: var(--text-primary);
            margin: 0;
            padding: 0;
        }

        .table-container {
            background: var(--card-bg);
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
            max-width: 1100px;
            margin: 40px auto;
            border: 1px solid var(--card-border);
        }

        h2 { color: white; margin-bottom: 30px; }

        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid var(--card-border); }
        th { color: var(--primary-color); text-transform: uppercase; font-size: 0.85rem; background: rgba(88, 166, 255, 0.05); }

        .status-pending { color: #ffd700; font-weight: bold; background: rgba(255, 215, 0, 0.1); padding: 4px 8px; border-radius: 4px; }
        .status-approved { color: #2ecc71; font-weight: bold; background: rgba(46, 204, 113, 0.1); padding: 4px 8px; border-radius: 4px; }

        .btn-approve {
            background: #2ecc71;
            color: #0d1117;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .btn-approve:hover { transform: scale(1.05); background: #27ae60; }
        
        .btn-back {
            background: transparent;
            color: var(--primary-color);
            border: 1px solid var(--primary-color);
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div style="width: 90%; max-width: 1100px; margin: 40px auto;">
        <a href="dashboard.jsp" class="btn-back">&larr; Back to Dashboard</a>
        
        <div class="table-container">
            <h2>Resource Booking Requests</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User</th>
                        <th>Resource</th>
                        <th>Date</th>
                        <th>Time Slot</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    boolean hasBookings = false;
                    try (Connection con = DBConnection.getConnection()) {
                        String query = "SELECT id, user_id, res_name, booking_date, start_time, end_time, status FROM bookings ORDER BY booking_date DESC, id DESC";
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery(query);

                        while (rs.next()) {
                            hasBookings = true;
                            int id = rs.getInt("id");
                            String status = rs.getString("status");
                            String statusClass = "status-pending";
                            if ("Approved".equalsIgnoreCase(status)) statusClass = "status-approved";
                    %>
                            <tr>
                                <td>#<%= id %></td>
                                <td><%= rs.getString("user_id") %></td>
                                <td><strong><%= rs.getString("res_name") %></strong></td>
                                <td><%= rs.getString("booking_date") %></td>
                                <td><%= rs.getString("start_time") %> to <%= rs.getString("end_time") %></td>
                                <td><span class="<%= statusClass %>"><%= status %></span></td>
                                <td>
                                    <% if ("Pending".equalsIgnoreCase(status)) { %>
                                        <form action="ApproveBookingServlet" method="POST" style="display:inline;">
                                            <input type="hidden" name="bookingId" value="<%= id %>">
                                            <button type="submit" class="btn-approve">Approve</button>
                                        </form>
                                    <% } else { %>
                                        <span style="color: gray; font-size: 0.85rem;">Completed</span>
                                    <% } %>
                                </td>
                            </tr>
                    <%
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
                    }
                    
                    if (!hasBookings) {
                        out.println("<tr><td colspan='7' style='text-align:center; padding: 40px;'>No booking requests found.</td></tr>");
                    }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        if (localStorage.getItem('crms_user_role') !== "Admin") {
            window.location.href = "dashboard.jsp";
        }
    </script>
</body>
</html>