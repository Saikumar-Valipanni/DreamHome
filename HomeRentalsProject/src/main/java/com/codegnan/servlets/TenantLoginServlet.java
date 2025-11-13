package com.codegnan.servlets;

import com.codegnan.Dao.TenantDAO;
import com.codegnan.model.Tenant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/TenantLogin")
public class TenantLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        TenantDAO dao = new TenantDAO();
        Tenant tenant = dao.loginTenant(email, password);
        if (tenant != null) {
            response.sendRedirect("TenantDashboard?city=" + tenant.getCity());
            
        } else {
            request.setAttribute("error", "Invalid Email or Password!");
            request.getRequestDispatcher("tenantlogin.jsp").forward(request, response);
        }


//        if (tenant != null) {
//            request.getSession().setAttribute("tenant", tenant);
//            request.setAttribute("success", "Login Successful!");
////            request.getRequestDispatcher("tenant-home.jsp").forward(request, response);
//            response.sendRedirect("TenantDashboard");
//
//        } else {
//            request.setAttribute("error", "Invalid Email or Password!");
////            request.getRequestDispatcher("tenant-login.jsp").forward(request, response);
//        }
    }
}
