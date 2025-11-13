package com.codegnan.servlets;

import java.io.IOException;
import java.util.List;

import com.codegnan.Dao.HouseDAO;
import com.codegnan.model.House;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/TenantDashboard")
public class TenantDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String city = request.getParameter("city");

        if (city == null || city.trim().isEmpty()) {
            request.setAttribute("errorMsg", "Please provide a city to search houses.");
            request.getRequestDispatcher("tenantlogin.jsp").forward(request, response);
            return;
        }

        HouseDAO dao = new HouseDAO();
        List<House> houseList = dao.getHousesByCity(city);

        request.setAttribute("houseList", houseList);
        request.setAttribute("city", city);
        request.getRequestDispatcher("tenantDashboard.jsp").forward(request, response);
    }
}
