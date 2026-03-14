package servlet;

import dao.LeaveDAO;
import model.Employee;
import model.LeaveRequest;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LeaveApplyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Employee emp = (Employee) session.getAttribute("employee");

        String leaveType = request.getParameter("leaveType");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");
        String reason = request.getParameter("reason");

        LeaveRequest leave = new LeaveRequest(0, emp.getEmpId(), leaveType, fromDate, toDate, reason, "PENDING");

        LeaveDAO dao = new LeaveDAO();
        boolean success = dao.applyLeave(leave);

        if (success) {
            response.sendRedirect("employee-dashboard.jsp?success=1");
        } else {
            response.sendRedirect("apply-leave.jsp?error=1");
        }
    }
}
