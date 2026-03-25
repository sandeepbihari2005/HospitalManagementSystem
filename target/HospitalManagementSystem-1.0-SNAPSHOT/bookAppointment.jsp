<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.hms.dao.DoctorDao" %>
<%@ page import="com.hms.dao.PatientDao" %>
<%@ page import="com.hms.model.Doctor" %>
<%@ page import="com.hms.model.Patient" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("userObj") == null || !"receptionist".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="receptionistDashboard.jsp">Home</a>
        <a href="viewAppointments.jsp">View Appointments</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Book Appointment</h2>
        <%
            String msg = (String) session.getAttribute("succMsg");
            if (msg != null) {
        %>
            <p class="success"><%= msg %></p>
        <%
                session.removeAttribute("succMsg");
            }
        %>
        <form action="bookAppointment" method="post">
            <label>Patient:</label>
            <select name="patientId" required>
                <option value="">--Select Patient--</option>
                <%
                    PatientDao pDao = new PatientDao();
                    List<Patient> pList = pDao.getAllPatients();
                    for(Patient p : pList) {
                %>
                <option value="<%= p.getId() %>"><%= p.getName() %></option>
                <% } %>
            </select>
            
            <label>Doctor:</label>
            <select name="doctorId" required>
                <option value="">--Select Doctor--</option>
                <%
                    DoctorDao dDao = new DoctorDao();
                    List<Doctor> dList = dDao.getAllDoctors();
                    for(Doctor d : dList) {
                %>
                <option value="<%= d.getId() %>"><%= d.getName() %> (<%= d.getSpecialization() %>)</option>
                <% } %>
            </select>
            
            <label>Appointment Date:</label>
            <input type="date" name="appointmentDate" required>
            
            <input type="submit" value="Book Appointment">
        </form>
    </div>
</body>
</html>
