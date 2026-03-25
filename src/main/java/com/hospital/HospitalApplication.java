package com.hospital;

import com.hospital.model.Doctor;
import com.hospital.model.Patient;
import com.hospital.model.User;
import com.hospital.repository.DoctorRepository;
import com.hospital.repository.PatientRepository;
import com.hospital.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class HospitalApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(HospitalApplication.class, args);
    }

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(HospitalApplication.class);
    }

    @Bean
    public CommandLineRunner initData(UserRepository userRepository, DoctorRepository doctorRepository, PatientRepository patientRepository) {
        return args -> {
            // Seed Users
            if (userRepository.findByUsername("admin") == null) {
                userRepository.save(new User("admin", "admin", "ADMIN"));
                userRepository.save(new User("reception", "reception", "RECEPTIONIST"));
                System.out.println(">>> 2 Users Created!");
            }

            // Seed 15 Doctors
            if (doctorRepository.count() == 0) {
                doctorRepository.save(new Doctor("Dr. Sandeep Kumar", "Cardiologist"));
                doctorRepository.save(new Doctor("Dr. Priya Sharma", "Pediatrician"));
                doctorRepository.save(new Doctor("Dr. Rahul Verma", "Neurologist"));
                doctorRepository.save(new Doctor("Dr. Anjali Gupta", "Dermatologist"));
                doctorRepository.save(new Doctor("Dr. Amit Patel", "Orthopedic"));
                doctorRepository.save(new Doctor("Dr. Meera Iyer", "Gynecologist"));
                doctorRepository.save(new Doctor("Dr. Vikram Rathore", "Surgeon"));
                doctorRepository.save(new Doctor("Dr. Sneha Kapoor", "Oncologist"));
                doctorRepository.save(new Doctor("Dr. Rajesh Mehra", "Psychiatrist"));
                doctorRepository.save(new Doctor("Dr. Kavita Singh", "Ophthalmologist"));
                doctorRepository.save(new Doctor("Dr. Sameer Deshmukh", "Urologist"));
                doctorRepository.save(new Doctor("Dr. Neha Malik", "ENT Specialist"));
                doctorRepository.save(new Doctor("Dr. Aditya Rawat", "Dentist"));
                doctorRepository.save(new Doctor("Dr. Pooja Desai", "Physiotherapist"));
                doctorRepository.save(new Doctor("Dr. Rohan Das", "Radiologist"));
                System.out.println(">>> 15 Doctors Seeded!");
            }

            // Seed 15 Patients
            if (patientRepository.count() == 0) {
                patientRepository.save(new Patient("Amit Kumar", 45, "Fever"));
                patientRepository.save(new Patient("Suman Singh", 29, "Headache"));
                patientRepository.save(new Patient("Rohit Malhotra", 34, "Leg Injury"));
                patientRepository.save(new Patient("Priyanka Joshi", 50, "Diabetes"));
                patientRepository.save(new Patient("Vikas Gupta", 62, "Hypertension"));
                patientRepository.save(new Patient("Meena Devi", 41, "Asthma"));
                patientRepository.save(new Patient("Sunil Reddy", 37, "Back Pain"));
                patientRepository.save(new Patient("Arjun Khanna", 22, "Common Cold"));
                patientRepository.save(new Patient("Deepika Rao", 31, "Stomach Ache"));
                patientRepository.save(new Patient("Karan Singh", 19, "Sprain"));
                patientRepository.save(new Patient("Anita Bajaj", 55, "Arthritis"));
                patientRepository.save(new Patient("Rajesh Tiwari", 48, "Cough"));
                patientRepository.save(new Patient("Sneha Jain", 26, "Skin Allergy"));
                patientRepository.save(new Patient("Mohit Suri", 40, "Migraine"));
                patientRepository.save(new Patient("Kavita Mehta", 33, "Infection"));
                System.out.println(">>> 15 Patients Seeded!");
            }
        };
    }
}
