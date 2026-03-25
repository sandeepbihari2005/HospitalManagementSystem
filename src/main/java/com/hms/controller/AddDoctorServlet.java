package com.hms.controller;

import com.hms.dao.DoctorDao;
import com.hms.model.Doctor;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/addDoctor")
public class AddDoctorServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String spec = request.getParameter("specialization");
        
        Doctor d = new Doctor(0, name, spec);
        DoctorDao dao = new DoctorDao();
        HttpSession session = request.getSession();
        
        if (dao.addDoctor(d)) {
            session.setAttribute("succMsg", "Doctor added successfully");
            response.sendRedirect("addDoctor.jsp");
        } else {
            session.setAttribute("errorMsg", "Failed to add doctor");
            response.sendRedirect("addDoctor.jsp");
        }
    }
}
