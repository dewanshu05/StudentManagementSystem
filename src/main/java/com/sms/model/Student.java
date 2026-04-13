package com.sms.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Student {
    private int       id;
    private String    rollNumber;
    private String    firstName;
    private String    lastName;
    private String    email;
    private String    phone;
    private Date      dob;
    private String    gender;
    private String    address;
    private int       deptId;
    private int       courseId;
    private int       semester;
    private int       admissionYear;
    private double    cgpa;
    private String    status;
    private String    photoUrl;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    // Join fields (populated by DAO queries)
    private String deptName;
    private String courseName;

    public Student() {}

    // ── Getters & Setters ─────────────────────────────────────
    public int       getId()                          { return id; }
    public void      setId(int id)                    { this.id = id; }
    public String    getRollNumber()                  { return rollNumber; }
    public void      setRollNumber(String r)          { this.rollNumber = r; }
    public String    getFirstName()                   { return firstName; }
    public void      setFirstName(String f)           { this.firstName = f; }
    public String    getLastName()                    { return lastName; }
    public void      setLastName(String l)            { this.lastName = l; }
    public String    getFullName()                    { return firstName + " " + lastName; }
    public String    getEmail()                       { return email; }
    public void      setEmail(String e)               { this.email = e; }
    public String    getPhone()                       { return phone; }
    public void      setPhone(String p)               { this.phone = p; }
    public Date      getDob()                         { return dob; }
    public void      setDob(Date d)                   { this.dob = d; }
    public String    getGender()                      { return gender; }
    public void      setGender(String g)              { this.gender = g; }
    public String    getAddress()                     { return address; }
    public void      setAddress(String a)             { this.address = a; }
    public int       getDeptId()                      { return deptId; }
    public void      setDeptId(int d)                 { this.deptId = d; }
    public int       getCourseId()                    { return courseId; }
    public void      setCourseId(int c)               { this.courseId = c; }
    public int       getSemester()                    { return semester; }
    public void      setSemester(int s)               { this.semester = s; }
    public int       getAdmissionYear()               { return admissionYear; }
    public void      setAdmissionYear(int y)          { this.admissionYear = y; }
    public double    getCgpa()                        { return cgpa; }
    public void      setCgpa(double c)                { this.cgpa = c; }
    public String    getStatus()                      { return status; }
    public void      setStatus(String s)              { this.status = s; }
    public String    getPhotoUrl()                    { return photoUrl; }
    public void      setPhotoUrl(String p)            { this.photoUrl = p; }
    public Timestamp getCreatedAt()                   { return createdAt; }
    public void      setCreatedAt(Timestamp t)        { this.createdAt = t; }
    public Timestamp getUpdatedAt()                   { return updatedAt; }
    public void      setUpdatedAt(Timestamp t)        { this.updatedAt = t; }
    public String    getDeptName()                    { return deptName; }
    public void      setDeptName(String d)            { this.deptName = d; }
    public String    getCourseName()                  { return courseName; }
    public void      setCourseName(String c)          { this.courseName = c; }

    /** Avatar initials for display */
    public String getInitials() {
        return (firstName != null && !firstName.isEmpty() ? String.valueOf(firstName.charAt(0)) : "")
             + (lastName  != null && !lastName.isEmpty()  ? String.valueOf(lastName.charAt(0))  : "");
    }
}
