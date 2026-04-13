package com.sms.model;

import java.sql.Timestamp;

public class Course {
    private int       id;
    private String    courseName;
    private String    courseCode;
    private int       deptId;
    private int       durationYears;
    private Timestamp createdAt;
    private String    deptName; // join field

    public Course() {}

    public int       getId()                        { return id; }
    public void      setId(int id)                  { this.id = id; }
    public String    getCourseName()                { return courseName; }
    public void      setCourseName(String n)        { this.courseName = n; }
    public String    getCourseCode()                { return courseCode; }
    public void      setCourseCode(String c)        { this.courseCode = c; }
    public int       getDeptId()                    { return deptId; }
    public void      setDeptId(int d)               { this.deptId = d; }
    public int       getDurationYears()             { return durationYears; }
    public void      setDurationYears(int y)        { this.durationYears = y; }
    public Timestamp getCreatedAt()                 { return createdAt; }
    public void      setCreatedAt(Timestamp t)      { this.createdAt = t; }
    public String    getDeptName()                  { return deptName; }
    public void      setDeptName(String d)          { this.deptName = d; }
}
