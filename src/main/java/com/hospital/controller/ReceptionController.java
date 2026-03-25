package com.hospital.controller;

import com.hospital.model.Appointment;
import com.hospital.model.User;
import com.hospital.service.AppointmentService;
import com.hospital.service.DoctorService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/reception")
public class ReceptionController {

    @Autowired
    private AppointmentService appointmentService;
    
    @Autowired
    private DoctorService doctorService; // To list doctors for appointment

    private boolean isReceptionist(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "RECEPTIONIST".equals(user.getRole());
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (!isReceptionist(session)) return "redirect:/login";
        return "reception-dashboard";
    }

    @GetMapping("/appointments")
    public String viewAppointments(HttpSession session, Model model) {
        if (!isReceptionist(session)) return "redirect:/login";
        model.addAttribute("appointments", appointmentService.findAll());
        model.addAttribute("doctors", doctorService.findAll()); // Required for booking
        return "appointment";
    }

    @PostMapping("/appointments/add")
    public String addAppointment(@ModelAttribute Appointment appointment, HttpSession session) {
        if (!isReceptionist(session)) return "redirect:/login";
        appointmentService.save(appointment);
        return "redirect:/reception/appointments";
    }
}
