<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Hospital Management System - Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); height: 100vh; display: flex; align-items: center; justify-content: center; font-family: 'Inter', sans-serif;}
        .login-card { border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); border: none; padding: 2rem; background: white; max-width: 400px; width: 100%;}
        .btn-primary { background-color: #4e73df; border: none; border-radius: 8px; padding: 10px; font-weight: bold; width: 100%;}
        .btn-primary:hover { background-color: #2e59d9; }
        .form-control { border-radius: 8px; padding: 10px; }
    </style>
</head>
<body>
    <div class="login-card">
        <h3 class="text-center mb-4" style="color: #4e73df; font-weight: 700;">HMS Login</h3>
        <c:if test="${not empty error}">
            <div class="alert alert-danger" role="alert">${error}</div>
        </c:if>
        <form action="/login" method="post">
            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" name="username" class="form-control" required placeholder="admin / reception">
            </div>
            <div class="mb-4">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required placeholder="password">
            </div>
            <button type="submit" class="btn btn-primary">Sign In</button>
        </form>
        <div class="mt-3 text-center text-muted" style="font-size: 0.85rem;">
            Default Accounts:<br>
            Admin: admin / admin<br>
            Reception: reception / reception
        </div>
    </div>
</body>
</html>