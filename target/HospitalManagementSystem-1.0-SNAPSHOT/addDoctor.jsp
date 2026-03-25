<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userObj") == null || !"admin".equals(((com.hms.model.User)session.getAttribute("userObj")).getRole())) {
        response.sendRedirect("index.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Doctor</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="adminDashboard.jsp">Home</a>
        <a href="viewDoctors.jsp">View Doctors</a>
        <a href="logout">Logout</a>
    </div>
    <div class="container">
        <h2>Add Doctor</h2>
        <%
            String msg = (String) session.getAttribute("succMsg");
            if (msg != null) {
        %>
            <p class="success"><%= msg %></p>
        <%
                session.removeAttribute("succMsg");
            }
        %>
        <form action="addDoctor" method="post">
            <label>Name:</label>
            <input type="text" name="name" required>
            <label>Specialization:</label>
            <input type="text" name="specialization" required>
            <input type="submit" value="Add Doctor">
        </form>
    </div>
</body>
</html>
