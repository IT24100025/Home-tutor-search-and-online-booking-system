package com.example.oop.model;

public class Tutor {
    private String id;
    private String name;
    private String email;
    private String status; // "active" or "pending"
    private String subject;

    public Tutor(String id, String name, String email, String status, String subject) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.status = status;
        this.subject = subject;
    }

    // Getters and setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }
} 