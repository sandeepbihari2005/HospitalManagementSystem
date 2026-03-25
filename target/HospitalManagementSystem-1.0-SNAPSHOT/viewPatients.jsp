<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.hms.dao.PatientDao" %>
<%@ page import="com.hms.model.Patient" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("userObj") == null || !"admin".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Patients</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="adminDashboard.jsp">Home</a>
        <a href="addPatient.jsp">Add Patient</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Patient List</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Disease</th>
            </tr>
            <%
                PatientDao dao = new PatientDao();
                List<Patient> list = dao.getAllPatients();
                for (Patient p : list) {
            %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getAge() %></td>
                <td><%= p.getDisease() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
