<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.hms.dao.AppointmentDao" %>
<%@ page import="com.hms.model.Appointment" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("userObj") == null || !"receptionist".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Appointments</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="receptionistDashboard.jsp">Home</a>
        <a href="bookAppointment.jsp">Book Appointment</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Appointment List</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Patient Name</th>
                <th>Doctor Name</th>
                <th>Date</th>
            </tr>
            <%
                AppointmentDao dao = new AppointmentDao();
                List<Appointment> list = dao.getAllAppointments();
                for (Appointment ap : list) {
            %>
            <tr>
                <td><%= ap.getId() %></td>
                <td><%= ap.getPatientName() %></td>
                <td><%= ap.getDoctorName() %></td>
                <td><%= ap.getAppointmentDate() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
