package filter;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
	        throws IOException, ServletException {

	    HttpServletRequest httpRequest = (HttpServletRequest) request;
	    HttpServletResponse httpResponse = (HttpServletResponse) response;

	    HttpSession session = httpRequest.getSession(false);
	    String uri = httpRequest.getRequestURI();

	    boolean isLoggedIn = (session != null && session.getAttribute("employee") != null);
	    boolean isLoginPage = uri.endsWith("login.jsp") || 
	                          uri.endsWith("loginservlet") ||
	                          uri.endsWith(".css") ||
	                          uri.endsWith(".js") ||
	                          uri.endsWith(".png");

	    if (isLoggedIn || isLoginPage) {
	        chain.doFilter(request, response);
	    } else {
	        httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
	    }
	}
}
