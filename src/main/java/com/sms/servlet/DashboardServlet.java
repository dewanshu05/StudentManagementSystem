package com.sms.servlet;

import com.sms.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final StudentDAO    studentDAO    = new StudentDAO();
    private final DepartmentDAO departmentDAO = new DepartmentDAO();
    private final CourseDAO     courseDAO     = new CourseDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setAttribute("totalStudents",    studentDAO.getTotalStudents());
        req.setAttribute("activeStudents",   studentDAO.getActiveStudents());
        req.setAttribute("inactiveStudents", studentDAO.getInactiveStudents());
        req.setAttribute("graduatedStudents",studentDAO.getGraduated());
        req.setAttribute("totalDepts",       departmentDAO.getTotalDepartments());
        req.setAttribute("totalCourses",     courseDAO.getTotalCourses());
        req.setAttribute("avgCgpa",          String.format("%.2f", studentDAO.getAverageCgpa()));
        req.setAttribute("deptStats",        studentDAO.getStudentsPerDept());
        req.setAttribute("recentStudents",   studentDAO.searchStudents("", "", "Active"));

        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, res);
    }
}
