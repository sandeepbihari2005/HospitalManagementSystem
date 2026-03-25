package com.hms.controller;

import com.hms.dao.PatientDao;
import com.hms.model.Patient;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/addPatient")
public class AddPatientServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String disease = request.getParameter("disease");
        
        Patient p = new Patient(0, name, age, disease);
        PatientDao dao = new PatientDao();
        HttpSession session = request.getSession();
        
        if (dao.addPatient(p)) {
            session.setAttribute("succMsg", "Patient added successfully");
            response.sendRedirect("addPatient.jsp");
        } else {
            session.setAttribute("errorMsg", "Failed to add patient");
            response.sendRedirect("addPatient.jsp");
        }
    }
}
