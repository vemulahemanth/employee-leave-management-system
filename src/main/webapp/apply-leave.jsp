<%@ page import="model.Employee" %>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if(emp == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Apply for Leave</title>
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
        .container {
            padding: 30px;
            display: flex;
            justify-content: center;
        }
        .form-box {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            width: 500px;
        }
        .form-box h3 {
            color: #1e293b;
            margin-bottom: 24px;
            font-size: 20px;
        }
        .form-group { margin-bottom: 20px; }
        label {
            display: block;
            margin-bottom: 6px;
            color: #374151;
            font-size: 14px;
            font-weight: 600;
        }
        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            font-family: 'Segoe UI', sans-serif;
        }
        input:focus, select:focus, textarea:focus { border-color: #2563eb; }
        textarea { resize: vertical; height: 100px; }
        .btn-group { display: flex; gap: 12px; }
        button {
            flex: 1;
            padding: 12px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
            font-weight: 600;
        }
        button:hover { background: #1d4ed8; }
        .btn-back {
            flex: 1;
            padding: 12px;
            background: #f1f5f9;
            color: #374151;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
            font-weight: 600;
            text-align: center;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error {
            background: #fee2e2;
            color: #dc2626;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h2>🏢 Leave Management System</h2>
        <a href="logout.jsp">Logout</a>
    </div>

    <div class="container">
        <div class="form-box">
            <h3>📋 Apply for Leave</h3>

            <% if(request.getParameter("error") != null) { %>
            <div class="error">❌ Something went wrong. Please try again!</div>
            <% } %>

            <form action="applyleave" method="post">
                <div class="form-group">
                    <label>Leave Type</label>
                    <select name="leaveType" required>
                        <option value="">-- Select Leave Type --</option>
                        <option value="Sick Leave">Sick Leave</option>
                        <option value="Casual Leave">Casual Leave</option>
                        <option value="Annual Leave">Annual Leave</option>
                        <option value="Emergency Leave">Emergency Leave</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>From Date</label>
                    <input type="date" name="fromDate" required />
                </div>
                <div class="form-group">
                    <label>To Date</label>
                    <input type="date" name="toDate" required />
                </div>
                <div class="form-group">
                    <label>Reason</label>
                    <textarea name="reason" placeholder="Enter reason for leave..." required></textarea>
                </div>
                <div class="btn-group">
                    <a href="employee-dashboard.jsp" class="btn-back">← Back</a>
                    <button type="submit">Submit Request</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>