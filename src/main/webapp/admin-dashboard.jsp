<%@ page import="model.Employee, model.LeaveRequest, dao.LeaveDAO, java.util.List" %>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if(emp == null || !emp.getRole().equals("ADMIN")) { 
        response.sendRedirect("login.jsp"); return; 
    }
    LeaveDAO dao = new LeaveDAO();
    List<LeaveRequest> leaves = dao.getAllLeaves();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; }
        .navbar {
            background: #1e293b;
            color: white;
            padding: 16px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar h2 { font-size: 18px; }
        .navbar a { color: #94a3b8; text-decoration: none; font-size: 14px; }
        .navbar a:hover { color: white; }
        .container { padding: 30px; }
        .welcome {
            background: white;
            padding: 20px 30px;
            border-radius: 12px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        .welcome h3 { color: #1e293b; margin-bottom: 4px; }
        .welcome p { color: #64748b; font-size: 14px; }
        .success {
            background: #dcfce7;
            color: #16a34a;
            padding: 10px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
        }
        table {
            width: 100%;
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            border-collapse: collapse;
        }
        th {
            background: #1e293b;
            color: white;
            padding: 14px 20px;
            text-align: left;
            font-size: 14px;
        }
        td {
            padding: 12px 20px;
            font-size: 14px;
            color: #374151;
            border-bottom: 1px solid #f1f5f9;
        }
        .status-pending { color: #d97706; font-weight: 600; }
        .status-approved { color: #16a34a; font-weight: 600; }
        .status-rejected { color: #dc2626; font-weight: 600; }
        .btn-approve {
            padding: 6px 14px;
            background: #16a34a;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
        }
        .btn-reject {
            padding: 6px 14px;
            background: #dc2626;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            margin-left: 6px;
        }
        .btn-approve:hover { background: #15803d; }
        .btn-reject:hover { background: #b91c1c; }
    </style>
</head>
<body>
    <div class="navbar">
        <h2>🏢 Leave Management System — Admin</h2>
        <a href="logout.jsp">Logout</a>
    </div>

    <div class="container">
        <div class="welcome">
            <h3>Welcome, Admin! 👋</h3>
            <p>Review and manage all employee leave requests.</p>
        </div>

        <% if(request.getParameter("updated") != null) { %>
        <div class="success">✅ Leave status updated successfully!</div>
        <% } %>

        <table>
            <tr>
                <th>Leave ID</th>
                <th>Emp ID</th>
                <th>Type</th>
                <th>From</th>
                <th>To</th>
                <th>Reason</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <% if(leaves.isEmpty()) { %>
            <tr>
                <td colspan="8" style="text-align:center; color:#94a3b8;">No leave requests found.</td>
            </tr>
            <% } else {
                for(LeaveRequest l : leaves) { %>
            <tr>
                <td><%= l.getLeaveId() %></td>
                <td><%= l.getEmpId() %></td>
                <td><%= l.getLeaveType() %></td>
                <td><%= l.getFromDate() %></td>
                <td><%= l.getToDate() %></td>
                <td><%= l.getReason() %></td>
                <td class="status-<%= l.getStatus().toLowerCase() %>"><%= l.getStatus() %></td>
                <td>
                    <% if(l.getStatus().equals("PENDING")) { %>
                    <form action="adminaction" method="post" style="display:inline;">
                        <input type="hidden" name="leaveId" value="<%= l.getLeaveId() %>"/>
                        <input type="hidden" name="status" value="APPROVED"/>
                        <button type="submit" class="btn-approve">✅ Approve</button>
                    </form>
                    <form action="adminaction" method="post" style="display:inline;">
                        <input type="hidden" name="leaveId" value="<%= l.getLeaveId() %>"/>
                        <input type="hidden" name="status" value="REJECTED"/>
                        <button type="submit" class="btn-reject">❌ Reject</button>
                    </form>
                    <% } else { %>
                    <span style="color:#94a3b8; font-size:13px;">No action needed</span>
                    <% } %>
                </td>
            </tr>
            <% } } %>
        </table>
    </div>
</body>
</html>