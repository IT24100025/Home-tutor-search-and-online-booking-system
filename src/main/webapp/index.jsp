<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Learning Management System - Admin</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .header {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 2rem 0;
        }
        .header h1 {
            margin: 0;
            font-size: 2.5rem;
        }
        .header p {
            margin: 10px 0 0;
            font-size: 1.2rem;
            opacity: 0.8;
        }
        .container {
            max-width: 600px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .card {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 40px;
            text-align: center;
            transition: transform 0.2s;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card h2 {
            color: #333;
            margin-top: 0;
            font-size: 2rem;
        }
        .card p {
            color: #666;
            margin: 20px 0;
            line-height: 1.6;
            font-size: 1.1rem;
        }
        .btn-admin {
            display: inline-block;
            padding: 15px 40px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.2s;
            margin-top: 20px;
            font-size: 1.1rem;
        }
        .btn-admin:hover {
            background-color: #218838;
        }
        .footer {
            text-align: center;
            padding: 20px;
            background-color: #333;
            color: white;
            position: fixed;
            bottom: 0;
            width: 100%;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Learning Management System</h1>
        <p>Administrative Portal</p>
    </div>

    <div class="container">
        <div class="card">
            <h2>Admin Portal</h2>
            <p>Welcome to the administrative dashboard. Manage users, monitor system activity, and maintain the platform. Keep everything running smoothly with our comprehensive admin tools.</p>
            <a href="admin-login.jsp" class="btn-admin">Admin Login</a>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2024 Learning Management System. All rights reserved.</p>
    </div>
</body>
</html> 