package com.codegnan.servlets;

import com.codegnan.Dao.HouseDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/DeleteHouseAdmin")
public class DeleteHouseAdminServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int houseId = Integer.parseInt(request.getParameter("houseId"));
		String city = request.getParameter("city");

		HouseDAO hdao = new HouseDAO();
		hdao.deleteHouse(houseId);

		// Redirect to reload updated city houses
		response.sendRedirect("AdminHouses?city=" + city);
	}
}
