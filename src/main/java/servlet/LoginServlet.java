package servlet;

import dao.EmployeeDAO;
import model.Employee;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        EmployeeDAO dao = new EmployeeDAO();
        Employee emp = dao.login(email, password);

        if (emp != null) {
            HttpSession session = request.getSession();
            session.setAttribute("employee", emp);

            if (emp.getRole().equals("ADMIN")) {
                response.sendRedirect("admin-dashboard.jsp");
            } else {
                response.sendRedirect("employee-dashboard.jsp");
            }
        } else {
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
