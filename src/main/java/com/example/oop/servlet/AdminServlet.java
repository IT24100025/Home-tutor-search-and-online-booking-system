package com.example.oop.servlet;

import com.example.oop.util.DataManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action == null) {
            request.setAttribute("students", DataManager.getAllStudents());
            request.setAttribute("tutors", DataManager.getAllTutors());
            request.getRequestDispatcher("/admin-panel.jsp").forward(request, response);
            return;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if ("/remove-student".equals(action)) {
            String studentId = request.getParameter("studentId");
            DataManager.removeStudent(studentId);
        } else if ("/remove-tutor".equals(action)) {
            String tutorId = request.getParameter("tutorId");
            DataManager.removeTutor(tutorId);
        } else if ("/update-student-status".equals(action)) {
            String studentId = request.getParameter("studentId");
            String status = request.getParameter("status");
            DataManager.updateStudentStatus(studentId, status);
        } else if ("/update-tutor-status".equals(action)) {
            String tutorId = request.getParameter("tutorId");
            String status = request.getParameter("status");
            DataManager.updateTutorStatus(tutorId, status);
        }
        
        response.sendRedirect(request.getContextPath() + "/admin");
    }
} 