<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.hms.dao.DoctorDao" %>
<%@ page import="com.hms.model.Doctor" %>
<%@ page import="java.util.List" %>
<%
    if (session.getAttribute("userObj") == null || !"admin".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Doctors</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="adminDashboard.jsp">Home</a>
        <a href="addDoctor.jsp">Add Doctor</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Doctor List</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Specialization</th>
            </tr>
            <%
                DoctorDao dao = new DoctorDao();
                List<Doctor> list = dao.getAllDoctors();
                for (Doctor d : list) {
            %>
            <tr>
                <td><%= d.getId() %></td>
                <td><%= d.getName() %></td>
                <td><%= d.getSpecialization() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
