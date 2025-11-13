package com.codegnan.servlets;

import java.io.IOException;

import com.codegnan.Dao.OwnerDAO;
import com.codegnan.model.Owner;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/OwnerRegistration")
public class OwnerRegistrationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Step 1: Get form inputs
        String name = request.getParameter("ownerName");
        String email = request.getParameter("ownerEmail");
        String phone = request.getParameter("ownerPhone");
        String city = request.getParameter("ownerCity");
        String password = request.getParameter("ownerPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Step 2: Validate passwords
        if (!password.equals(confirmPassword)) {
            request.setAttribute("alertType", "danger");
            request.setAttribute("alertMsg", "Passwords do not match!");
            request.getRequestDispatcher("owner.jsp").forward(request, response);
            return;
        }

        // Step 3: Create Owner object
        Owner owner = new Owner();
        owner.setName(name);
        owner.setEmail(email);
        owner.setPhone(phone);
        owner.setCity(city);
        owner.setPassword(password);

        // Step 4: Save in DB using DAO
        OwnerDAO dao = new OwnerDAO();
        boolean status = dao.registerOwner(owner);

        // Step 5: Set alert message and forward
        if (status) {
            request.setAttribute("alertType", "success");
            request.setAttribute("alertMsg", "Owner registered successfully!");
            request.getRequestDispatcher("ownerlogin.jsp").forward(request, response);
        } else {
            request.setAttribute("alertType", "danger");
            request.setAttribute("alertMsg", "Registration failed! Try again.");
            request.getRequestDispatcher("owner.jsp").forward(request, response);
        }
    }
}
