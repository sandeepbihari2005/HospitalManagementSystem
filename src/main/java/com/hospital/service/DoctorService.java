package com.hospital.service;

import com.hospital.model.Doctor;
import com.hospital.repository.DoctorRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DoctorService {

    @Autowired
    private DoctorRepository doctorRepository;
    
    public List<Doctor> findAll() { return doctorRepository.findAll(); }
    public void save(Doctor doctor) { doctorRepository.save(doctor); }
    public void deleteById(Long id) { doctorRepository.deleteById(id); }
}
