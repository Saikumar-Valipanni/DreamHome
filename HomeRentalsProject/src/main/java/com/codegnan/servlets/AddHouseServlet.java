package com.codegnan.servlets;

import java.io.IOException;

import com.codegnan.Dao.HouseDAO;
import com.codegnan.model.House;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddHouse")
public class AddHouseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	int ownerId = Integer.parseInt(request.getParameter("ownerId"));
    	String city = request.getParameter("city");
    	String location = request.getParameter("location");
    	int rent = Integer.parseInt(request.getParameter("rent"));
    	 String imageUrl = request.getParameter("imageUrl");

        House house = new House();
        house.setOwnerId(ownerId);
        house.setCity(city);
        house.setLocation(location);
        house.setRent(rent);
        house.setImageUrl(imageUrl);  

        HouseDAO dao = new HouseDAO();
        boolean status = dao.addHouse(house);

        if (status) {
            
                response.sendRedirect("OwnerDashboard?success=House Added&ownerId=" + ownerId);
          
        } else {
            response.sendRedirect("addHouse.jsp?error=Failed to add house");
        }
    }
}
