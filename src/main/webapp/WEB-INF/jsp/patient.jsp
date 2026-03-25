<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Patients</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fc; }
        .navbar { background-color: #4e73df; }
        .navbar-brand, .nav-link { color: white !important; }
        .logout-btn { background: rgba(255, 255, 255, 0.1); border: 1px solid rgba(255, 255, 255, 0.2); transition: all 0.3s ease; border-radius: 8px; font-weight: 500;}
        .logout-btn:hover { background: #dc3545; border-color: #dc3545; color: white !important; transform: scale(1.05); }
    </style>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="/admin/dashboard"><i class="bi bi-hospital me-2"></i><b>Hospital Admin</b></a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="adminNavbar">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link" href="/admin/doctors">Manage Doctors</a></li>
                    <li class="nav-item"><a class="nav-link" href="/admin/patients">Manage Patients</a></li>
                    <li class="nav-item ms-lg-3"><a class="nav-link logout-btn px-3 py-2" href="/logout"><i class="bi bi-box-arrow-right me-2"></i>Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-4">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white"><h5 class="mb-0">Add New Patient</h5></div>
                    <div class="card-body">
                        <form action="/admin/patients/add" method="post">
                            <div class="mb-3">
                                <label>Name</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Age</label>
                                <input type="number" name="age" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label>Disease/Reason</label>
                                <input type="text" name="disease" class="form-control" required>
                            </div>
                            <button type="submit" class="btn btn-primary w-100">Add Patient</button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white"><h5 class="mb-0">Patient List</h5></div>
                    <div class="card-body p-0">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Age</th>
                                    <th>Disease</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="pat" items="${patients}">
                                    <tr>
                                        <td>${pat.id}</td>
                                        <td>${pat.name}</td>
                                        <td>${pat.age}</td>
                                        <td>${pat.disease}</td>
                                        <td><a href="/admin/patients/delete/${pat.id}" class="btn btn-sm btn-danger">Delete</a></td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty patients}">
                                    <tr><td colspan="5" class="text-center text-muted">No patients found.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
