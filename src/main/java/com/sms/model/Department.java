package com.sms.model;

import java.sql.Timestamp;

public class Department {
    private int       id;
    private String    deptName;
    private String    deptCode;
    private String    hod;
    private Timestamp createdAt;
    private int       studentCount; // populated via join

    public Department() {}

    public int       getId()                       { return id; }
    public void      setId(int id)                 { this.id = id; }
    public String    getDeptName()                 { return deptName; }
    public void      setDeptName(String n)         { this.deptName = n; }
    public String    getDeptCode()                 { return deptCode; }
    public void      setDeptCode(String c)         { this.deptCode = c; }
    public String    getHod()                      { return hod; }
    public void      setHod(String h)              { this.hod = h; }
    public Timestamp getCreatedAt()                { return createdAt; }
    public void      setCreatedAt(Timestamp t)     { this.createdAt = t; }
    public int       getStudentCount()             { return studentCount; }
    public void      setStudentCount(int c)        { this.studentCount = c; }
}
