<%@ page import="java.sql.*, main.java.DBConnection" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CRMS - Book Resource</title>
        <link rel="stylesheet" href="style.css">
    </head>

    <body>
        <div class="form-container">
            <h2>Book a Resource</h2>
            <form id="bookingForm" action="BookingServlet" method="POST" onsubmit="return validateBookingForm()">

                <div class="form-group">
                    <label>User ID</label>
                    <input type="text" id="userId" name="userId" placeholder="Enter ID">
                    <span class="error-msg" id="userError"></span>
                </div>

                <div class="form-group">
                    <label>Event Name</label>
                    <input type="text" id="eventName" name="eventName" placeholder="e.g. Annual Meeting">
                    <span class="error-msg" id="eventError"></span>
                </div>

                <div class="form-group">
                    <label>Venue (Resource)</label>
                    <select id="venue" name="venue">
                        <option value="">Select Venue</option>
                        <% try { Connection con=DBConnection.getConnection(); Statement stmt=con.createStatement();
                            ResultSet rs=stmt.executeQuery("SELECT name FROM resources"); while (rs.next()) { String
                            resourceName=rs.getString("name"); %>
                            <option value="<%= resourceName %>">
                                <%= resourceName %>
                            </option>
                            <% } con.close(); } catch (Exception e) { e.printStackTrace(); } %>
                    </select>
                    <span class="error-msg" id="venueError"></span>
                </div>

                <div class="form-group">
                    <label>Date</label>
                    <input type="date" id="bookDate" name="bookDate">
                    <span class="error-msg" id="dateError"></span>
                </div>

                <div class="form-group">
                    <label>Start Time</label>
                    <input type="time" id="startTime" name="startTime">
                    <span class="error-msg" id="startError"></span>
                </div>

                <div class="form-group">
                    <label>End Time</label>
                    <input type="time" id="endTime" name="endTime">
                    <span class="error-msg" id="endError"></span>
                </div>

                <button type="submit">Submit Request</button>
            </form>
        </div>
        <script src="script.js"></script>
    </body>

    </html>