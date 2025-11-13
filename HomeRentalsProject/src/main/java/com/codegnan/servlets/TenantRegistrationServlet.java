package com.codegnan.servlets;

import java.io.IOException;

import com.codegnan.Dao.TenantDAO;
import com.codegnan.model.Tenant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/TenantRegistration")
public class TenantRegistrationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Step 1: Get form inputs
        String name = request.getParameter("tenantName");
        String email = request.getParameter("tenantEmail");
        String phone = request.getParameter("tenantPhone");
        String city = request.getParameter("tenantCity");
        String password = request.getParameter("tenantPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Step 2: Validate password (simple check)
        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMsg", "Passwords do not match!");
            request.getRequestDispatcher("tenant.jsp").forward(request, response);
            return;
        }

        // Step 3: Create Tenant object
        Tenant tenant = new Tenant();
        tenant.setName(name);
        tenant.setEmail(email);
        tenant.setPhone(phone);
        tenant.setCity(city);
        tenant.setPassword(password);

        // Step 4: Call DAO
        TenantDAO dao = new TenantDAO();
        boolean registered = dao.registerTenant(tenant);

        // Step 5: Redirect based on status
        if (registered) {
            request.setAttribute("successMsg", "Registration successful! Please login.");
            request.getRequestDispatcher("tenantlogin.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMsg", "Registration failed! Try again.");
            request.getRequestDispatcher("tenant.jsp").forward(request, response);
        }
    }
}
