<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fc; font-family: 'Inter', sans-serif;}
        .navbar { background-color: #4e73df; }
        .navbar-brand, .nav-link { color: white !important; }
        .card-custom { border-radius: 10px; border: none; box-shadow: 0 4px 6px rgba(0,0,0,0.05); transition: transform 0.2s; cursor: pointer;}
        .card-custom:hover { transform: translateY(-5px); }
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
        <h2 class="mb-4">Welcome to Admin Dashboard</h2>
        <div class="row">
            <div class="col-md-6 mb-4">
                <div class="card card-custom p-4 text-center bg-white" onclick="location.href='/admin/doctors'">
                    <h3 class="text-primary">Doctors</h3>
                    <p class="text-muted">Add, View, or Delete Doctor Records</p>
                </div>
            </div>
            <div class="col-md-6 mb-4">
                <div class="card card-custom p-4 text-center bg-white" onclick="location.href='/admin/patients'">
                    <h3 class="text-success">Patients</h3>
                    <p class="text-muted">Add, View, or Delete Patient Records</p>
                </div>
            </div>
            <div class="col-md-6 mb-4">
                <div class="card card-custom p-4 text-center bg-white border-left-danger" onclick="location.href='/logout'" style="border-left: 5px solid #dc3545;">
                    <h3 class="text-danger">Logout</h3>
                    <p class="text-muted">Sign out of the system</p>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
