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
//import jakarta.servlet.http.HttpSession; // Import for HttpSession

@WebServlet("/OwnerDashboard")
public class OwnerDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get ownerId from query parameter
        String ownerIdParam = request.getParameter("ownerId");
        int ownerId = 0;

        if (ownerIdParam != null && !ownerIdParam.isEmpty()) {
            ownerId = Integer.parseInt(ownerIdParam);
        }

        if (ownerId > 0) {
            HouseDAO dao = new HouseDAO();
            List<House> houseList = dao.getHousesByOwner(ownerId);

            request.setAttribute("houseList", houseList);
            request.getRequestDispatcher("ownerDashboard.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp?error=Owner ID missing");
        }
    }
}


//@WebServlet("/OwnerDashboard")
//public class OwnerDashboardServlet extends HttpServlet {
//	private static final long serialVersionUID = 1L;
//
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//
//		HttpSession session = request.getSession(false);
//
//		Integer ownerId = null;
//		if (session != null) {
//
//			ownerId = (Integer) session.getAttribute("ownerId");
//		}
//
//		if (ownerId != null && ownerId > 0) {
//
//			HouseDAO dao = new HouseDAO();
//
//			List<House> houseList = dao.getHousesByOwner(ownerId);
//
//			request.setAttribute("houseList", houseList);
//
//			request.setAttribute("success", request.getParameter("success"));
//			request.setAttribute("error", request.getParameter("error"));
//
//			request.getRequestDispatcher("ownerDashboard.jsp").forward(request, response);
//		} else {
//
//			if (session != null) {
//				session.invalidate();
//			}
//
//			response.sendRedirect("login.jsp?error=Please log in to view your dashboard.");
//		}
//	}
//
//	// Optional: Add a doPost if the dashboard can be accessed via POST as well.
//	// protected void doPost(HttpServletRequest request, HttpServletResponse
//	// response)
//	// throws ServletException, IOException {
//	// doGet(request, response);
//	// }
//}