<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.oop.model.*" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .section {
            margin-bottom: 30px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f8f9fa;
        }
        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            margin-right: 5px;
        }
        .btn-danger {
            background-color: #dc3545;
            color: white;
        }
        .btn-primary {
            background-color: #007bff;
            color: white;
        }
        .status {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
        }
        .status-active {
            background-color: #28a745;
            color: white;
        }
        .status-pending {
            background-color: #ffc107;
            color: black;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Admin Panel</h1>
        
        <div class="section">
            <h2>Students</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    List<Student> students = (List<Student>)request.getAttribute("students");
                    for(Student student : students) { 
                    %>
                    <tr>
                        <td><%= student.getId() %></td>
                        <td><%= student.getName() %></td>
                        <td><%= student.getEmail() %></td>
                        <td>
                            <span class="status <%= student.getStatus().equals("active") ? "status-active" : "status-pending" %>">
                                <%= student.getStatus() %>
                            </span>
                        </td>
                        <td>
                            <form style="display: inline" action="admin/remove-student" method="post">
                                <input type="hidden" name="studentId" value="<%= student.getId() %>">
                                <button type="submit" class="btn btn-danger">Remove</button>
                            </form>
                            <form style="display: inline" action="admin/update-student-status" method="post">
                                <input type="hidden" name="studentId" value="<%= student.getId() %>">
                                <input type="hidden" name="status" 
                                    value="<%= student.getStatus().equals("active") ? "pending" : "active" %>">
                                <button type="submit" class="btn btn-primary">
                                    <%= student.getStatus().equals("active") ? "Set Pending" : "Set Active" %>
                                </button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <div class="section">
            <h2>Tutors</h2>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Subject</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    List<Tutor> tutors = (List<Tutor>)request.getAttribute("tutors");
                    for(Tutor tutor : tutors) { 
                    %>
                    <tr>
                        <td><%= tutor.getId() %></td>
                        <td><%= tutor.getName() %></td>
                        <td><%= tutor.getEmail() %></td>
                        <td><%= tutor.getSubject() %></td>
                        <td>
                            <span class="status <%= tutor.getStatus().equals("active") ? "status-active" : "status-pending" %>">
                                <%= tutor.getStatus() %>
                            </span>
                        </td>
                        <td>
                            <form style="display: inline" action="admin/remove-tutor" method="post">
                                <input type="hidden" name="tutorId" value="<%= tutor.getId() %>">
                                <button type="submit" class="btn btn-danger">Remove</button>
                            </form>
                            <form style="display: inline" action="admin/update-tutor-status" method="post">
                                <input type="hidden" name="tutorId" value="<%= tutor.getId() %>">
                                <input type="hidden" name="status" 
                                    value="<%= tutor.getStatus().equals("active") ? "pending" : "active" %>">
                                <button type="submit" class="btn btn-primary">
                                    <%= tutor.getStatus().equals("active") ? "Set Pending" : "Set Active" %>
                                </button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html> 