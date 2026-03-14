<%@ page import="model.Employee, model.LeaveRequest, dao.LeaveDAO, java.util.List" %>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if(emp == null) { response.sendRedirect("login.jsp"); return; }
    LeaveDAO dao = new LeaveDAO();
    List<LeaveRequest> leaves = dao.getLeavesByEmployee(emp.getEmpId());
%>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Dashboard</title>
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
        .navbar a {
            color: #94a3b8;
            text-decoration: none;
            font-size: 14px;
        }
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
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: #2563eb;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 24px;
        }
        .btn:hover { background: #1d4ed8; }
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
            overflow: hidden;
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
    </style>
</head>
<body>
    <div class="navbar">
        <h2>🏢 Leave Management System</h2>
        <a href="logout.jsp">Logout</a>
    </div>

    <div class="container">
        <div class="welcome">
            <h3>Welcome, <%= emp.getEmpName() %>! 👋</h3>
            <p>Manage your leave requests here.</p>
        </div>

        <% if(request.getParameter("success") != null) { %>
        <div class="success">✅ Leave applied successfully!</div>
        <% } %>

        <a href="apply-leave.jsp" class="btn">+ Apply for Leave</a>

        <table>
            <tr>
                <th>Leave ID</th>
                <th>Type</th>
                <th>From</th>
                <th>To</th>
                <th>Reason</th>
                <th>Status</th>
            </tr>
            <% if(leaves.isEmpty()) { %>
            <tr>
                <td colspan="6" style="text-align:center; color:#94a3b8;">No leave requests found.</td>
            </tr>
            <% } else {
                for(LeaveRequest l : leaves) { %>
            <tr>
                <td><%= l.getLeaveId() %></td>
                <td><%= l.getLeaveType() %></td>
                <td><%= l.getFromDate() %></td>
                <td><%= l.getToDate() %></td>
                <td><%= l.getReason() %></td>
                <td class="status-<%= l.getStatus().toLowerCase() %>"><%= l.getStatus() %></td>
            </tr>
            <% } } %>
        </table>
    </div>
</body>
</html>