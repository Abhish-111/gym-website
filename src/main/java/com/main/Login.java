package com.main;

import java.io.IOException;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import com.entities.User;
import com.helper.HibernateUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/loginForm")
public class Login extends HttpServlet{
	
	private static final long serialVersionUID = -7923625669721078092L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		
		// HIBERNATE CONFIGURATION
		
		SessionFactory factory = HibernateUtil.getSessionFactory();		
		Session session = factory.openSession();
		
		try {
			
			
			Query<User> query = session.createQuery(
					"FROM User WHERE email = :email AND password = :password", User.class);
			query.setParameter("email", email);
			query.setParameter("password", password);
			
			List<User> users = query.getResultList();
			
			if(users.size() == 1) {
				User user = users.get(0);
				
				HttpSession httpsession = req.getSession();
				httpsession.setAttribute("currentUser", user);
				
				
				resp.sendRedirect("index.jsp");
			}
			else {
				
				resp.sendRedirect("login.html?error=1");
			}
		}
		finally {
			session.close();
			
		}
		
	}
}
