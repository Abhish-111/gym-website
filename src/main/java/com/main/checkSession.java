package com.main;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkSession")
public class checkSession extends HttpServlet{
	
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		
		resp.setContentType("application/json");
		PrintWriter out = resp.getWriter();
		
		if(session != null && session.getAttribute("currentUser") != null) {
			out.print("{\"loggedIn\": true}");
		}
		else {
			out.print("{\"loggedIn\": false}");
		}
	}
}
