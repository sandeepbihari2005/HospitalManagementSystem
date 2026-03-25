<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Hospital Management System - Login</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div class="container">
        <h2>Hospital Management System Login</h2>
        <%
            String errorMsg = (String) session.getAttribute("errorMsg");
            if (errorMsg != null) {
        %>
            <p class="error"><%= errorMsg %></p>
        <%
                session.removeAttribute("errorMsg");
            }
            String succMsg = (String) session.getAttribute("succMsg");
            if (succMsg != null) {
        %>
            <p class="success"><%= succMsg %></p>
        <%
                session.removeAttribute("succMsg");
            }
        %>
        <form action="login" method="post">
            <label>Username:</label>
            <input type="text" name="username" required>
            <label>Password:</label>
            <input type="password" name="password" required>
            <input type="submit" value="Login">
        </form>
    </div>
</body>
</html>
