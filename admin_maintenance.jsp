<%@ page import="java.sql.*" %>
    <%@ page import="main.java.DBConnection" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>CRMS - Reported Issues</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="style.css">
            <style>
                .table-container {
                    background: var(--card-bg);
                    border: 1px solid var(--card-border);
                    backdrop-filter: blur(16px);
                    -webkit-backdrop-filter: blur(16px);
                    padding: 40px;
                    border-radius: 16px;
                    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
                    max-width: 900px;
                    width: 100%;
                    margin: 0 auto;
                    animation: fadeIn 0.5s ease-out;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    color: var(--text-primary);
                    margin-top: 20px;
                    border-radius: 8px;
                    overflow: hidden;
                }

                th {
                    background: rgba(88, 166, 255, 0.15);
                    padding: 15px;
                    text-align: left;
                    font-weight: 600;
                    color: var(--primary-color);
                    border-bottom: 2px solid var(--card-border);
                    text-transform: uppercase;
                    font-size: 0.9rem;
                    letter-spacing: 0.5px;
                }

                td {
                    padding: 15px;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                    font-size: 0.95rem;
                    color: #ddd;
                }

                tr:last-child td {
                    border-bottom: none;
                }

                tr:hover td {
                    background: rgba(255, 255, 255, 0.05);
                    color: white;
                }

        /* Status badges inside table */
        .status-badge-pending {
            background: rgba(243, 156, 18, 0.1);
            color: #f39c12;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .status-badge-resolved {
            background: rgba(46, 204, 113, 0.1);
            color: #2ecc71;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        /* Standardize button */
        .btn-solve {
            background: #2ecc71;
            color: #0d1117;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, background 0.2s;
        }

        .btn-solve:hover {
            transform: scale(1.05);
            background: #27ae60;
        }

        /* Fixed column widths adjusted */
        th:nth-child(1), td:nth-child(1) { width: 10%; } /* ID */
        th:nth-child(2), td:nth-child(2) { width: 25%; } /* Resource */
        th:nth-child(3), td:nth-child(3) { width: 35%; } /* Description */
        th:nth-child(4), td:nth-child(4) { width: 15%; } /* Status */
        th:nth-child(5), td:nth-child(5) { width: 15%; } /* Action */

        .status-badge {
            background: var(--danger-color);
            color: white;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .action-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
    </style>
</head>

<body class="landing-page login-flow">

    <div class="landing-container" style="max-width: 1100px; width: 100%;">

        <div class="table-container">
            <div class="action-row">
                <h2>Reported Issues <span class="status-badge" style="margin-left: 10px;">Admin</span></h2>
                <a href="dashboard.jsp"><button type="button" class="btn-warning"
                        style="width: auto; margin:0; padding:10px 20px;">&larr; Back to Dashboard</button></a>
            </div>

            <p style="color: var(--text-secondary); margin-bottom: 20px;">Review all reported issues and problems from staff.</p>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Resource Name</th>
                        <th>Problem Description</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    boolean recordsFound = false;
                    try { 
                        Connection con = DBConnection.getConnection(); 
                        Statement stmt = con.createStatement(); 
                        String query = "SELECT id, res_name, issue_desc, status FROM maintenance ORDER BY CASE WHEN status = 'Pending' THEN 1 ELSE 2 END, id DESC"; 
                        ResultSet rs = stmt.executeQuery(query); 
                        
                        while (rs.next()) { 
                            recordsFound = true; 
                            int id = rs.getInt("id"); 
                            String resName = rs.getString("res_name"); 
                            String issueDesc = rs.getString("issue_desc"); 
                            String status = rs.getString("status");
                            
                            String badgeClass = "Resolved".equalsIgnoreCase(status) ? "status-badge-resolved" : "status-badge-pending";

                            out.println("<tr>");
                            out.println("<td>#" + id + "</td>");
                            out.println("<td style='font-weight: 500;'>" + resName + "</td>");
                            out.println("<td>" + issueDesc + "</td>");
                            out.println("<td><span class='" + badgeClass + "'>" + status + "</span></td>");
                            
                            out.println("<td>");
                            if ("Pending".equalsIgnoreCase(status)) {
                    %>
                                <form action="ResolveMaintenanceServlet" method="POST" style="margin:0;">
                                    <input type="hidden" name="maintenanceId" value="<%= id %>">
                                    <button type="submit" class="btn-solve">Solved</button>
                                </form>
                    <%
                            } else {
                                out.println("<span style='color: gray; font-size: 0.85rem;'>Resolved</span>");
                            }
                            out.println("</td>");
                            out.println("</tr>");
                        }

                        if (!recordsFound) {
                            out.println("<tr><td colspan='5' style='text-align: center; color: var(--text-secondary); padding: 40px;'>No issues have been reported. Everything is running smoothly!</td></tr>");
                        }
                        con.close();
                    } catch (Exception e) {
                        out.println("<tr><td colspan='5' style='color:#da3633;'>Error loading data: " + e.getMessage() + "</td></tr>");
                    }
                    %>
                </tbody>
            </table>
        </div>
    </div>

            <script>
                // Restrict to Admin
                const role = localStorage.getItem('crms_user_role');
                if (role !== "Admin") {
                    alert("Unauthorized Access. Redirecting to dashboard.");
                    window.location.href = "dashboard.html";
                }
            </script>
        </body>

        </html>