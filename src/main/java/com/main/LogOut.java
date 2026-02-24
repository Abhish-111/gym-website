package com.main;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;



@WebServlet("/logout")
public class LogOut extends HttpServlet{
		
	private static final long serialVersionUID = 4772888962148987041L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // Invalidate the current session
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // Optional: send JSON response
        resp.setContentType("application/json");
        resp.getWriter().write("{\"success\": true, \"message\": \"Logged out successfully\"}");
	}
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
}
