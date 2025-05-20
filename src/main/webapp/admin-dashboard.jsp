<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.oop.model.*" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .navbar {
            background-color: #333;
            padding: 15px;
            color: white;
        }
        .navbar h1 {
            margin: 0;
            display: inline-block;
        }
        .navbar .nav-links {
            float: right;
            margin-top: 5px;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
        }
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-card h2 {
            margin: 0;
            color: #333;
            font-size: 24px;
        }
        .stat-card p {
            margin: 10px 0 0;
            color: #666;
            font-size: 16px;
        }
        .quick-actions {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .quick-actions h2 {
            margin-top: 0;
            color: #333;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 10px;
            border-radius: 4px;
            text-decoration: none;
            color: white;
            background-color: #007bff;
            transition: background-color 0.2s;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>Admin Dashboard</h1>
        <div class="nav-links">
            <a href="admin/manage-students">Manage Students</a>
            <a href="admin/manage-tutors">Manage Tutors</a>
            <a href="admin/logout">Logout</a>
        </div>
    </div>

    <div class="container">
        <div class="stats-container">
            <div class="stat-card">
                <h2>${totalStudents}</h2>
                <p>Total Students</p>
            </div>
            <div class="stat-card">
                <h2>${activeStudents}</h2>
                <p>Active Students</p>
            </div>
            <div class="stat-card">
                <h2>${totalTutors}</h2>
                <p>Total Tutors</p>
            </div>
            <div class="stat-card">
                <h2>${activeTutors}</h2>
                <p>Active Tutors</p>
            </div>
        </div>

        <div class="quick-actions">
            <h2>Quick Actions</h2>
            <a href="admin-panel.jsp" class="btn">View All Users</a>
            <a href="admin/reports" class="btn">Generate Reports</a>
            <a href="admin/settings" class="btn">System Settings</a>
        </div>
    </div>
</body>
</html> 