package com.sms.model;

import java.sql.Timestamp;

public class AdminUser {
    private int       id;
    private String    username;
    private String    email;
    private String    password;
    private String    fullName;
    private String    role;
    private Timestamp lastLogin;
    private Timestamp createdAt;

    public AdminUser() {}

    public int       getId()                       { return id; }
    public void      setId(int id)                 { this.id = id; }
    public String    getUsername()                 { return username; }
    public void      setUsername(String u)         { this.username = u; }
    public String    getEmail()                    { return email; }
    public void      setEmail(String e)            { this.email = e; }
    public String    getPassword()                 { return password; }
    public void      setPassword(String p)         { this.password = p; }
    public String    getFullName()                 { return fullName; }
    public void      setFullName(String n)         { this.fullName = n; }
    public String    getRole()                     { return role; }
    public void      setRole(String r)             { this.role = r; }
    public Timestamp getLastLogin()                { return lastLogin; }
    public void      setLastLogin(Timestamp t)     { this.lastLogin = t; }
    public Timestamp getCreatedAt()                { return createdAt; }
    public void      setCreatedAt(Timestamp t)     { this.createdAt = t; }

    public String getInitials() {
        if (fullName == null || fullName.isBlank()) return "A";
        String[] parts = fullName.trim().split("\\s+");
        return parts.length >= 2
            ? String.valueOf(parts[0].charAt(0)) + parts[1].charAt(0)
            : String.valueOf(parts[0].charAt(0));
    }
}
