package com.hms.dao;
import com.hms.model.Appointment;
import com.hms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDao {
    public boolean bookAppointment(Appointment ap) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO appointment(patient_id, doctor_id, appointment_date) VALUES(?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, ap.getPatientId());
            ps.setInt(2, ap.getDoctorId());
            ps.setDate(3, ap.getAppointmentDate());
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }

    public List<Appointment> getAllAppointments() {
        List<Appointment> list = new ArrayList<>();
        Appointment ap = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT a.id, a.patient_id, a.doctor_id, a.appointment_date, p.name AS patient_name, d.name AS doctor_name " +
                         "FROM appointment a " +
                         "JOIN patient p ON a.patient_id = p.id " +
                         "JOIN doctor d ON a.doctor_id = d.id " +
                         "ORDER BY a.appointment_date DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ap = new Appointment();
                ap.setId(rs.getInt("id"));
                ap.setPatientId(rs.getInt("patient_id"));
                ap.setDoctorId(rs.getInt("doctor_id"));
                ap.setAppointmentDate(rs.getDate("appointment_date"));
                ap.setPatientName(rs.getString("patient_name"));
                ap.setDoctorName(rs.getString("doctor_name"));
                list.add(ap);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
