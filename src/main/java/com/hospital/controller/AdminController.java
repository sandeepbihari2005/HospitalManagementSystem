package com.hospital.controller;

import com.hospital.model.Doctor;
import com.hospital.model.Patient;
import com.hospital.model.User;
import com.hospital.service.DoctorService;
import com.hospital.service.PatientService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private DoctorService doctorService;
    
    @Autowired
    private PatientService patientService;

    private boolean isAdmin(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "ADMIN".equals(user.getRole());
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        return "admin-dashboard";
    }

    @GetMapping("/doctors")
    public String viewDoctors(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("doctors", doctorService.findAll());
        return "doctor";
    }

    @PostMapping("/doctors/add")
    public String addDoctor(@ModelAttribute Doctor doctor, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        doctorService.save(doctor);
        return "redirect:/admin/doctors";
    }

    @GetMapping("/doctors/delete/{id}")
    public String deleteDoctor(@PathVariable Long id, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        doctorService.deleteById(id);
        return "redirect:/admin/doctors";
    }

    @GetMapping("/patients")
    public String viewPatients(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/login";
        model.addAttribute("patients", patientService.findAll());
        return "patient";
    }

    @PostMapping("/patients/add")
    public String addPatient(@ModelAttribute Patient patient, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        patientService.save(patient);
        return "redirect:/admin/patients";
    }

    @GetMapping("/patients/delete/{id}")
    public String deletePatient(@PathVariable Long id, HttpSession session) {
        if (!isAdmin(session)) return "redirect:/login";
        patientService.deleteById(id);
        return "redirect:/admin/patients";
    }
}
