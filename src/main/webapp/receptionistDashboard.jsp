<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userObj") == null || !"receptionist".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Receptionist Dashboard</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="receptionistDashboard.jsp">Home</a>
        <a href="bookAppointment.jsp">Book Appointment</a>
        <a href="viewAppointments.jsp">View Appointments</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Welcome to Receptionist Dashboard</h2>
    </div>
</body>
</html>
