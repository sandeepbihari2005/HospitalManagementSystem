<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("userObj") == null || !"admin".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="adminDashboard.jsp">Home</a>
        <a href="addDoctor.jsp">Add Doctor</a>
        <a href="viewDoctors.jsp">View Doctors</a>
        <a href="addPatient.jsp">Add Patient</a>
        <a href="viewPatients.jsp">View Patients</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Welcome to Admin Dashboard</h2>
    </div>
</body>
</html>
