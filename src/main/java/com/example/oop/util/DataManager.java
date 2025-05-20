package com.example.oop.util;

import com.example.oop.model.Student;
import com.example.oop.model.Tutor;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class DataManager {
    private static final String STUDENT_FILE = "D:/manuka/OOP/data/students.txt";
    private static final String TUTOR_FILE = "C:/Users/gihin/Downloads/tutors.txt";

    public static void saveStudent(Student student) throws IOException {
        File file = new File(STUDENT_FILE);
        file.getParentFile().mkdirs();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(String.format("%s,%s,%s,%s\n", 
                student.getId(), student.getName(), student.getEmail(), student.getStatus()));
        }
    }

    public static void saveTutor(Tutor tutor) throws IOException {
        File file = new File(TUTOR_FILE);
        file.getParentFile().mkdirs();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(String.format("%s,%s,%s,%s,%s\n", 
                tutor.getId(), tutor.getName(), tutor.getEmail(), tutor.getStatus(), tutor.getSubject()));
        }
    }

    public static List<Student> getAllStudents() throws IOException {
        List<Student> students = new ArrayList<>();
        File file = new File(STUDENT_FILE);
        if (!file.exists()) return students;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                students.add(new Student(parts[0], parts[1], parts[2], parts[3]));
            }
        }
        return students;
    }

    public static List<Tutor> getAllTutors() throws IOException {
        List<Tutor> tutors = new ArrayList<>();
        File file = new File(TUTOR_FILE);
        if (!file.exists()) return tutors;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                tutors.add(new Tutor(parts[0], parts[1], parts[2], parts[3], parts[4]));
            }
        }
        return tutors;
    }

    public static void removeStudent(String studentId) throws IOException {
        List<Student> students = getAllStudents();
        File file = new File(STUDENT_FILE);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Student student : students) {
                if (!student.getId().equals(studentId)) {
                    writer.write(String.format("%s,%s,%s,%s\n", 
                        student.getId(), student.getName(), student.getEmail(), student.getStatus()));
                }
            }
        }
    }

    public static void removeTutor(String tutorId) throws IOException {
        List<Tutor> tutors = getAllTutors();
        File file = new File(TUTOR_FILE);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Tutor tutor : tutors) {
                if (!tutor.getId().equals(tutorId)) {
                    writer.write(String.format("%s,%s,%s,%s,%s\n", 
                        tutor.getId(), tutor.getName(), tutor.getEmail(), tutor.getStatus(), tutor.getSubject()));
                }
            }
        }
    }

    public static void updateStudentStatus(String studentId, String status) throws IOException {
        List<Student> students = getAllStudents();
        File file = new File(STUDENT_FILE);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Student student : students) {
                if (student.getId().equals(studentId)) {
                    student.setStatus(status);
                }
                writer.write(String.format("%s,%s,%s,%s\n", 
                    student.getId(), student.getName(), student.getEmail(), student.getStatus()));
            }
        }
    }

    public static void updateTutorStatus(String tutorId, String status) throws IOException {
        List<Tutor> tutors = getAllTutors();
        File file = new File(TUTOR_FILE);
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (Tutor tutor : tutors) {
                if (tutor.getId().equals(tutorId)) {
                    tutor.setStatus(status);
                }
                writer.write(String.format("%s,%s,%s,%s,%s\n", 
                    tutor.getId(), tutor.getName(), tutor.getEmail(), tutor.getStatus(), tutor.getSubject()));
            }
        }
    }
} 