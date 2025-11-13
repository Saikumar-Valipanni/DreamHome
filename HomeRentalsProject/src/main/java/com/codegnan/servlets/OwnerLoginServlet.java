package com.codegnan.servlets;

import com.codegnan.Dao.OwnerDAO;
import com.codegnan.model.Owner;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/OwnerLogin")
public class OwnerLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        OwnerDAO dao = new OwnerDAO();
        Owner owner = dao.loginOwner(email, password);

        if (owner != null) {
            request.getSession().setAttribute("owner", owner);
            request.setAttribute("success", "Login Successful!");
//            response.sendRedirect("ownerDashboard.jsp?ownerId=" + owner.getId());
            response.sendRedirect("OwnerDashboard?ownerId=" + owner.getId());

        } else {
            request.setAttribute("error", "Invalid Email or Password!");
            request.getRequestDispatcher("ownerlogin.jsp").forward(request, response);
        }
    }
}
