package com.codegnan.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/AdminLogin")
public class AdminLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final String ADMIN_EMAIL = "admin@gmail.com";
	private final String ADMIN_PASSWORD = "admin123";

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (email.equals(ADMIN_EMAIL) && password.equals(ADMIN_PASSWORD)) {
			request.setAttribute("success", "Admin Login Successful!");
			request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
		} else {
			request.setAttribute("error", "Invalid Admin Email or Password!");
			request.getRequestDispatcher("adminlogin.jsp").forward(request, response);
		}
	}
}
