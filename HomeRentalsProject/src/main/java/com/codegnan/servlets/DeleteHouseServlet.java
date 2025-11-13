package com.codegnan.servlets;

import com.codegnan.Dao.HouseDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteHouse")
public class DeleteHouseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int houseId = Integer.parseInt(request.getParameter("houseId"));
        int ownerId = Integer.parseInt(request.getParameter("ownerId"));

        HouseDAO dao = new HouseDAO();
        boolean deleted = dao.deleteHouse(houseId);

        if (deleted) {
            response.sendRedirect("OwnerDashboard?ownerId=" + ownerId);
        } else {
            response.getWriter().println("Error deleting house.");
        }
    }
}
