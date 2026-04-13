package com.sms.servlet;

import com.google.gson.Gson;
import com.sms.dao.CourseDAO;
import com.sms.model.Course;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/api/courses")
public class CoursesAjaxServlet extends HttpServlet {

    private final CourseDAO courseDAO = new CourseDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String deptIdStr = req.getParameter("deptId");
        List<Course> courses;
        if (deptIdStr != null && !deptIdStr.isBlank()) {
            courses = courseDAO.getCoursesByDept(Integer.parseInt(deptIdStr));
        } else {
            courses = courseDAO.getAllCourses();
        }
        res.setContentType("application/json");
        res.setCharacterEncoding("UTF-8");
        res.getWriter().write(gson.toJson(courses));
    }
}
