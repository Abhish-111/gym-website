package com.main;

import java.io.IOException;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.entities.User;
import com.helper.HibernateUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@SuppressWarnings("serial")
@WebServlet("/signUpForm")
public class Gym extends HttpServlet{
	
	SessionFactory factory = HibernateUtil.getSessionFactory();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("Servlet Colled");
		
		Session session = null;
		Transaction transaction = null;
		
		try {
			
			System.out.println("Servlet Colled");
			
			String name = req.getParameter("name");
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			int age = Integer.parseInt(req.getParameter("age"));
			String gender = req.getParameter("gender");
			long phonenumber = Long.parseLong(req.getParameter("phonenumber"));
			String address = req.getParameter("address");
			
			User user = new User();
			
			user.setName(name);
			user.setEmail(email);
			user.setPassword(password);
			user.setAge(age);
			user.setGender(gender);
			user.setPhonenumber(phonenumber);
			user.setAddress(address);
			
			
			session = factory.openSession();
			
			 User existingUser = session.createQuery(
	                    "FROM User WHERE email = :email", User.class)
	                    .setParameter("email", email)
	                    .uniqueResult();

	        if(existingUser != null) {
	        	resp.getWriter().write("Email already exists");
	        	return;
	        }
	        
            transaction = session.beginTransaction();
			
            session.save(user);
			
			transaction.commit();
			
			resp.getWriter().write("success");
		}
		catch(Exception e) {
			if(transaction != null) {
				transaction.rollback();
			}
			e.printStackTrace();
			resp.getWriter().write("fail");
		}
		finally {
		    if (session != null) session.close();  // 🔥 Always close
		}	
	}
}
