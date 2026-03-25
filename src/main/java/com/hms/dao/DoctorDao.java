package com.hms.dao;
import com.hms.model.Doctor;
import com.hms.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DoctorDao {
    public boolean addDoctor(Doctor d) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO doctor(name, specialization) VALUES(?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, d.getName());
            ps.setString(2, d.getSpecialization());
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }

    public List<Doctor> getAllDoctors() {
        List<Doctor> list = new ArrayList<>();
        Doctor d = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM doctor ORDER BY id DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                d = new Doctor(rs.getInt("id"), rs.getString("name"), rs.getString("specialization"));
                list.add(d);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
