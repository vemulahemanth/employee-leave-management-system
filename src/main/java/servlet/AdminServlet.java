package servlet;

import dao.LeaveDAO;
import model.Employee;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Employee emp = (Employee) session.getAttribute("employee");

        if (emp == null || !emp.getRole().equals("ADMIN")) {
            response.sendRedirect("login.html");
            return;
        }

        int leaveId = Integer.parseInt(request.getParameter("leaveId"));
        String status = request.getParameter("status");

        LeaveDAO dao = new LeaveDAO();
        dao.updateLeaveStatus(leaveId, status);

        response.sendRedirect("admin-dashboard.jsp?updated=1");
    }
}
