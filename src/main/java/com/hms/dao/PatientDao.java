package com.hms.dao;
import com.hms.model.Patient;
import com.hms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PatientDao {
    public boolean addPatient(Patient p) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO patient(name, age, disease) VALUES(?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setInt(2, p.getAge());
            ps.setString(3, p.getDisease());
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }

    public List<Patient> getAllPatients() {
        List<Patient> list = new ArrayList<>();
        Patient p = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM patient ORDER BY id DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                p = new Patient(rs.getInt("id"), rs.getString("name"), rs.getInt("age"), rs.getString("disease"));
                list.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
