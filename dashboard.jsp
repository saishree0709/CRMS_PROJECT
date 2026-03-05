<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.crms.DBConnection" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>CRMS - Admin Dashboard</title>
            <link rel="stylesheet" href="style.css">
            <style>
                /* Basic Table Styling */
                table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 20px;
                }

                th,
                td {
                    padding: 10px;
                    border: 1px solid #ddd;
                    text-align: left;
                }

                th {
                    background-color: #28a745;
                    color: white;
                }

                .filter-bar {
                    background: #fff;
                    padding: 15px;
                    border-radius: 5px;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
                }
            </style>
        </head>

        <body>

            <div style="width: 90%; margin: 20px auto;">
                <h2>Admin Dashboard - Booking Summary</h2>

                <div class="filter-bar">
                    <form method="GET" action="dashboard.jsp">
                        <label>Filter by Resource:</label>
                        <input type="text" name="searchResource" placeholder="e.g., Seminar Hall"
                            style="width:200px; display:inline;">

                        <label>Filter by Date:</label>
                        <input type="date" name="searchDate" style="width:150px; display:inline;">

                        <button type="submit" style="width:100px; display:inline;">Search</button>
                        <a href="dashboard.jsp" style="margin-left:10px; color:#555;">Clear Filters</a>
                    </form>
                </div>

                <table>
                    <tr>
                        <th>Date</th>
                        <th>User ID</th>
                        <th>Resource Name</th>
                        <th>Category</th>
                        <th>Time</th>
                    </tr>

                    <% // 3. Java Logic to fetch and filter data Connection con=null; PreparedStatement ps=null;
                        ResultSet rs=null; try { con=DBConnection.getConnection(); // Base Query String
                        sql="SELECT b.booking_date, b.user_id, b.res_name, r.category, b.start_time, b.end_time "
                        + "FROM bookings b LEFT JOIN resources r ON b.res_name = r.name WHERE 1=1 " ; // Get filter
                        parameters from the URL String searchRes=request.getParameter("searchResource"); String
                        searchDate=request.getParameter("searchDate"); // Dynamically append to the query if user
                        searched for something if (searchRes !=null && !searchRes.trim().isEmpty()) { sql
                        +=" AND b.res_name LIKE ? " ; } if (searchDate !=null && !searchDate.trim().isEmpty()) { sql
                        +=" AND b.booking_date = ? " ; } sql +=" ORDER BY b.booking_date DESC" ;
                        ps=con.prepareStatement(sql); // Set the dynamic parameters securely int paramIndex=1; if
                        (searchRes !=null && !searchRes.trim().isEmpty()) { ps.setString(paramIndex++, "%" + searchRes
                        + "%" ); } if (searchDate !=null && !searchDate.trim().isEmpty()) { ps.setString(paramIndex++,
                        searchDate); } rs=ps.executeQuery(); // 4. Iterate through ResultSet and print HTML rows boolean
                        hasData=false; while (rs.next()) { hasData=true; // Format null values as requested in the task
                        String category=rs.getString("category"); if (category==null)
                        category="<span style='color:gray'><i>Uncategorized</i></span>" ; String
                        startTime=rs.getString("start_time"); String endTime=rs.getString("end_time"); %>
                        <tr>
                            <td>
                                <%= rs.getString("booking_date") %>
                            </td>
                            <td>
                                <%= rs.getString("user_id") %>
                            </td>
                            <td><strong>
                                    <%= rs.getString("res_name") %>
                                </strong></td>
                            <td>
                                <%= category %>
                            </td>
                            <td>
                                <%= startTime %> to <%= endTime %>
                            </td>
                        </tr>
                        <% } if (!hasData) { out.println("<tr>
                            <td colspan='5' style='text-align:center;'>No bookings found.</td>
                            </tr>");
                            }
                            } catch (Exception e) {
                            out.println("<tr>
                                <td colspan='5' style='color:red;'>Error loading data: " + e.getMessage() + "</td>
                            </tr>");
                            } finally {
                            if(rs != null) rs.close();
                            if(ps != null) ps.close();
                            if(con != null) con.close();
                            }
                            %>
                </table>
            </div>

        </body>

        </html>