package com.codegnan.servlets;

import com.codegnan.Dao.HouseDAO;
import com.codegnan.model.House;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateHouse")
public class UpdateHouseServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));
		int ownerId = Integer.parseInt(request.getParameter("ownerId"));
		String city = request.getParameter("city");
		String location = request.getParameter("location");
		double rent = Double.parseDouble(request.getParameter("rent"));
		String imageUrl = request.getParameter("imageUrl");
		String status = request.getParameter("status");

		House house = new House();
		house.setId(id);
		house.setOwnerId(ownerId);
		house.setCity(city);
		house.setLocation(location);
		house.setRent(rent);
		house.setImageUrl(imageUrl);
		house.setStatus(status);

		HouseDAO dao = new HouseDAO();
		boolean updated = dao.updateHouse(house);

		if (updated) {
			response.sendRedirect("OwnerDashboard?ownerId=" + ownerId);
		} else {
			response.getWriter().println("<h3 style='color:red;'>Error updating house!</h3>");
		}
	}
}
