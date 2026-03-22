<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, main.java.DBConnection" %>
<!DOCTYPE html>
<html>

<head>
    <title>CRMS - Admin Dashboard</title>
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

        .dashboard-container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
        }

        .filter-bar {
            background: var(--card-bg);
            padding: 20px;
            border-radius: 12px;
            border: 1px solid var(--card-border);
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        #admin-controls {
            display: none;
            background: rgba(88, 166, 255, 0.05);
            padding: 20px;
            border-radius: 12px;
            border: 1px solid var(--primary-color);
            margin-bottom: 25px;
            animation: fadeIn 0.5s ease;
        }

        .admin-btn-group {
            display: flex;
            gap: 15px;
            margin-top: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--card-bg);
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid var(--card-border);
        }

        th {
            background: rgba(88, 166, 255, 0.1);
            color: var(--primary-color);
            padding: 15px;
            text-align: left;
            font-size: 0.9rem;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid var(--card-border);
        }

        tr:hover { background: rgba(255, 255, 255, 0.03); }

        input, button {
            padding: 10px;
            border-radius: 6px;
            border: 1px solid var(--card-border);
            background: #1c2128;
            color: white;
        }

        .btn-action {
            background: var(--primary-color);
            color: #0d1117;
            font-weight: 600;
            cursor: pointer;
            border: none;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ── STATUS STRIP ───────────────────────────────── */
        .status-strip {
            display: flex;
            flex-direction: row;
            gap: 15px;
            margin-bottom: 25px;
        }

        .status-box {
            flex: 1;
            padding: 18px;
            border-radius: 12px;
            text-align: center;
            background: var(--card-bg);
            border: 1px solid var(--card-border);
        }

        .status-box.green  { border: 1px solid #2ecc71; box-shadow: 0 0 10px rgba(46, 204, 113, 0.2); }
        .status-box.orange { border: 1px solid #f39c12; box-shadow: 0 0 10px rgba(243, 156, 18, 0.2); }
        .status-box.red    { border: 1px solid #e74c3c; box-shadow: 0 0 10px rgba(231, 76, 60, 0.2); }

        .status-box .count {
            font-size: 32px;
            font-weight: 700;
            display: block;
        }

        .status-box.green  .count { color: #2ecc71; }
        .status-box.orange .count { color: #f39c12; }
        .status-box.red    .count { color: #e74c3c; }

        .status-box .label {
            font-size: 12px;
            color: #adbac7;
            margin-top: 4px;
            display: block;
        }

        /* ── RESOURCE CARDS ─────────────────────────────── */
        .section-title {
            color: var(--primary-color);
            font-size: 1rem;
            font-weight: 600;
            margin: 0 0 15px 0;
        }

        .resource-panel {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-bottom: 30px;
        }

        .resource-card {
            background: var(--card-bg);
            border-radius: 10px;
            padding: 15px;
            display: flex;
            align-items: center;
            gap: 12px;
            border: 1px solid rgba(255,255,255,0.08);
            transition: transform 0.2s ease;
        }

        .resource-card:hover {
            transform: translateY(-5px);
            background: rgba(255, 255, 255, 0.05);
        }

        .resource-card.free  { border-left: 4px solid #2ecc71; }
        .resource-card.busy  { border-left: 4px solid #f39c12; }
        .resource-card.issue { border-left: 4px solid #e74c3c; }

        .status-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .status-dot.free  { background: #2ecc71; box-shadow: 0 0 8px #2ecc71; }
        .status-dot.busy  { background: #f39c12; box-shadow: 0 0 8px #f39c12; }
        .status-dot.issue { background: #e74c3c; box-shadow: 0 0 8px #e74c3c; }

        .resource-info h4 {
            color: #ffffff;
            margin: 0 0 3px 0;
            font-size: 13px;
            font-weight: 600;
        }

        .resource-info p {
            color: #adbac7;
            margin: 0;
            font-size: 11px;
        }

        .res-status {
            font-size: 11px;
            font-weight: 600;
            margin-top: 3px;
        }

        .res-status.free  { color: #2ecc71; }
        .res-status.busy  { color: #f39c12; }
        .res-status.issue { color: #e74c3c; }
    </style>
</head>

<body>
<div class="dashboard-container">

    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
        <h2>Admin Dashboard - Booking Summary</h2>
        <button onclick="location.href='login.html'" class="btn-action"
                style="background:#da3633; color:white;">Logout</button>
    </div>

    <div id="admin-controls">
        <h3 style="color:var(--primary-color); margin:0 0 10px 0; font-size:1.1rem;">Quick Admin Actions</h3>
        <div class="admin-btn-group">
            <button class="btn-action" onclick="location.href='admin_bookings.jsp'">Manage Booking Requests</button>
        </div>
    </div>

    <%
        int countFree = 0, countBusy = 0, countIssue = 0;
        try (Connection con = DBConnection.getConnection()) {
            // 1. Get truly unique resources from ALL relevant tables
            String busySql = "SELECT COUNT(DISTINCT res_name) FROM bookings WHERE booking_date = CURDATE() AND status = 'Approved'";
            String issueSql = "SELECT COUNT(DISTINCT res_name) FROM maintenance WHERE status = 'Pending'";
            
            // For countFree, we need the total universe of names
            String totalUniverseSql = "SELECT COUNT(DISTINCT name) FROM (" +
                                      "SELECT name FROM resources " +
                                      "UNION SELECT res_name FROM bookings WHERE booking_date = CURDATE() AND status = 'Approved' " +
                                      "UNION SELECT res_name FROM maintenance WHERE status = 'Pending'" +
                                      ") as all_res";

            Statement s1 = con.createStatement();
            ResultSet r1 = s1.executeQuery(busySql);
            if(r1.next()) countBusy = r1.getInt(1);

            Statement s2 = con.createStatement();
            ResultSet r2 = s2.executeQuery(issueSql);
            if(r2.next()) countIssue = r2.getInt(1);

            Statement s3 = con.createStatement();
            ResultSet r3 = s3.executeQuery(totalUniverseSql);
            if(r3.next()) {
                int total = r3.getInt(1);
                countFree = total - countBusy - countIssue;
                if(countFree < 0) countFree = 0;
            }
        } catch (Exception e) { e.printStackTrace(); }
    %>

    <div class="status-strip">
        <div class="status-box green">
            <span class="count"><%= countFree %></span>
            <span class="label">Available</span>
        </div>
        <div class="status-box orange">
            <span class="count"><%= countBusy %></span>
            <span class="label">Booked Today</span>
        </div>
        <div class="status-box red">
            <span class="count"><%= countIssue %></span>
            <span class="label">Maintenance Issue</span>
        </div>
    </div>

    <p class="section-title">Live Resource Status</p>
    <div class="resource-panel">
    <%
        try (Connection con = DBConnection.getConnection()) {
            // Complex query to get a unified list of all "Active" items
            String q = "SELECT all_names.name, r.category, r.capacity, " +
                       "(SELECT COUNT(*) FROM bookings b WHERE b.res_name = all_names.name AND b.booking_date = CURDATE() AND b.status='Approved') as isBooked, " +
                       "(SELECT COUNT(*) FROM maintenance m WHERE m.res_name = all_names.name AND m.status='Pending') as isIssue " +
                       "FROM (" +
                       "  SELECT name FROM resources " +
                       "  UNION SELECT res_name FROM bookings WHERE booking_date = CURDATE() " +
                       "  UNION SELECT res_name FROM maintenance WHERE status = 'Pending'" +
                       ") as all_names " +
                       "LEFT JOIN resources r ON all_names.name = r.name " +
                       "ORDER BY all_names.name";
                       
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery(q);
            while (rs.next()) {
                String name = rs.getString("name");
                String cat = rs.getString("category") != null ? rs.getString("category") : "General / Non-Inventory";
                int cap = rs.getInt("capacity");
                int booked = rs.getInt("isBooked");
                int issue = rs.getInt("isIssue");
                
                String cardClass = "free", dotClass = "free", statusLabel = "Available";
                if (issue > 0) {
                    cardClass = "issue"; dotClass = "issue"; statusLabel = "Maintenance Issue";
                } else if (booked > 0) {
                    cardClass = "busy"; dotClass = "busy"; statusLabel = "Booked Today";
                }
    %>
        <div class="resource-card <%= cardClass %>">
            <span class="status-dot <%= dotClass %>"></span>
            <div class="resource-info">
                <h4><%= name %></h4>
                <p><%= cat %> <%= cap > 0 ? "&mdash; Capacity: " + cap : "" %></p>
                <p class="res-status <%= cardClass %>"><%= statusLabel %></p>
            </div>
        </div>
    <%
            }
        } catch (Exception e) {
            out.println("<p style='color:#da3633;'>Error: " + e.getMessage() + "</p>");
        }
    %>
    </div>

    <div class="filter-bar">
        <form method="GET" action="dashboard.jsp"
              style="display:flex; align-items:center; gap:15px; width:100%;">
            <label>Resource:</label>
            <input type="text" name="searchResource" placeholder="e.g. Seminar Hall"
                   value="<%= request.getParameter("searchResource") != null ? request.getParameter("searchResource") : "" %>">
            <label>Date:</label>
            <input type="date" name="searchDate"
                   value="<%= request.getParameter("searchDate") != null ? request.getParameter("searchDate") : "" %>">
            <button type="submit" class="btn-action">Search</button>
            <a href="dashboard.jsp"
               style="color:var(--primary-color); text-decoration:none; font-size:0.9rem;">Clear Filters</a>
        </form>
    </div>

    <table>
        <thead>
            <tr>
                <th>Date</th>
                <th>User ID</th>
                <th>Resource Name</th>
                <th>Category</th>
                <th>Time Slot</th>
            </tr>
        </thead>
        <tbody>
            <%
            try (Connection con = DBConnection.getConnection()) {
                String sql = "SELECT b.booking_date, b.user_id, b.res_name, r.category, b.start_time, b.end_time "
                           + "FROM bookings b LEFT JOIN resources r ON b.res_name = r.name WHERE 1=1 ";

                String searchRes  = request.getParameter("searchResource");
                String searchDate = request.getParameter("searchDate");

                if (searchRes != null && !searchRes.trim().isEmpty()) sql += " AND b.res_name LIKE ? ";
                if (searchDate != null && !searchDate.trim().isEmpty()) sql += " AND b.booking_date = ? ";
                sql += " ORDER BY b.booking_date DESC";

                PreparedStatement ps = con.prepareStatement(sql);
                int paramIndex = 1;
                if (searchRes != null && !searchRes.trim().isEmpty()) ps.setString(paramIndex++, "%" + searchRes + "%");
                if (searchDate != null && !searchDate.trim().isEmpty()) ps.setString(paramIndex++, searchDate);

                ResultSet rs = ps.executeQuery();
                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
                    String category = rs.getString("category");
                    if (category == null) category = "N/A";
            %>
                    <tr>
                        <td><%= rs.getString("booking_date") %></td>
                        <td><%= rs.getString("user_id") %></td>
                        <td><strong><%= rs.getString("res_name") %></strong></td>
                        <td><%= category %></td>
                        <td><%= rs.getString("start_time") %> to <%= rs.getString("end_time") %></td>
                    </tr>
            <%
                }
                if (!hasData) out.println("<tr><td colspan='5' style='text-align:center; padding:30px;'>No bookings found.</td></tr>");
            } catch (Exception e) {
                out.println("<tr><td colspan='5' style='color:#da3633; padding:20px;'>Error: " + e.getMessage() + "</td></tr>");
            }
            %>
        </tbody>
    </table>
</div>

<script>
    const role = localStorage.getItem('crms_user_role');
    if (role === "Admin") {
        document.getElementById('admin-controls').style.display = 'block';
    }
</script>
</body>
</html>