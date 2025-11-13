package com.codegnan.servlets;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.codegnan.Dao.HouseDAO;
import com.codegnan.Dao.OwnerDAO;
import com.codegnan.model.House;
import com.codegnan.model.Owner;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminHouses")
public class AdminHousesServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String city = request.getParameter("city");
		HouseDAO hdao = new HouseDAO();
		OwnerDAO odao = new OwnerDAO();

		List<House> houses = hdao.getHousesByCity(city);
		Map<Integer, Owner> ownerMap = new HashMap<>();
		for (House h : houses) {
			Owner o = odao.getOwnerById(h.getOwnerId());
			ownerMap.put(h.getOwnerId(), o);
		}

		request.setAttribute("houseList", houses);
		request.setAttribute("ownerMap", ownerMap);
		request.setAttribute("selectedCity", city);

		request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doPost(request, response);
	}
}
