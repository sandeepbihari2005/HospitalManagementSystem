<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userObj") == null || !"admin".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Patient</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="adminDashboard.jsp">Home</a>
        <a href="viewPatients.jsp">View Patients</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Add Patient</h2>
        <%
            String msg = (String) session.getAttribute("succMsg");
            if (msg != null) {
        %>
            <p class="success"><%= msg %></p>
        <%
                session.removeAttribute("succMsg");
            }
        %>
        <form action="addPatient" method="post">
            <label>Name:</label>
            <input type="text" name="name" required>
            <label>Age:</label>
            <input type="number" name="age" required>
            <label>Disease:</label>
            <input type="text" name="disease" required>
            <input type="submit" value="Add Patient">
        </form>
    </div>
</body>
</html>
