package com.codegnan.servlets;

import com.codegnan.Dao.OwnerDAO;
import com.codegnan.model.Owner;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/OwnerDetails")
public class OwnerDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int ownerId = Integer.parseInt(request.getParameter("ownerId"));
        OwnerDAO dao = new OwnerDAO();
        Owner owner = dao.getOwnerById(ownerId);

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        if (owner != null) {
            out.print("{");
            out.print("\"name\":\"" + owner.getName() + "\",");
            out.print("\"phone\":\"" + owner.getPhone() + "\"");
            out.print("}");
            

        } else {
            out.print("{\"error\":\"Owner not found\"}");
        }
        out.flush();
    }
    
}
