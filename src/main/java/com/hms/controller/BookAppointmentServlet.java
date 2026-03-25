package com.hms.controller;

import com.hms.dao.AppointmentDao;
import com.hms.model.Appointment;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/bookAppointment")
public class BookAppointmentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        Date appDate = Date.valueOf(request.getParameter("appointmentDate"));
        
        Appointment ap = new Appointment();
        ap.setPatientId(patientId);
        ap.setDoctorId(doctorId);
        ap.setAppointmentDate(appDate);
        
        AppointmentDao dao = new AppointmentDao();
        HttpSession session = request.getSession();
        
        if (dao.bookAppointment(ap)) {
            session.setAttribute("succMsg", "Appointment booked successfully");
            response.sendRedirect("bookAppointment.jsp");
        } else {
            session.setAttribute("errorMsg", "Failed to book appointment");
            response.sendRedirect("bookAppointment.jsp");
        }
    }
}
