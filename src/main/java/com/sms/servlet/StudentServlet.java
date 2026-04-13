package com.sms.servlet;

import com.sms.dao.*;
import com.sms.model.AdminUser;
import com.sms.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/students/*")
public class StudentServlet extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();
    private final DepartmentDAO departmentDAO = new DepartmentDAO();
    private final CourseDAO courseDAO = new CourseDAO();
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo(); // e.g. /list, /add, /edit, /view, /delete
        if (pathInfo == null)
            pathInfo = "/list";

        switch (pathInfo) {
            case "/list" -> handleList(req, res);
            case "/add" -> handleAddForm(req, res);
            case "/edit" -> handleEditForm(req, res);
            case "/view" -> handleView(req, res);
            case "/delete" -> handleDelete(req, res);
            default -> res.sendRedirect(req.getContextPath() + "/students/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String pathInfo = req.getPathInfo();
        if (pathInfo == null)
            pathInfo = "/list";

        switch (pathInfo) {
            case "/add" -> handleAddSubmit(req, res);
            case "/edit" -> handleEditSubmit(req, res);
            default -> res.sendRedirect(req.getContextPath() + "/students/list");
        }
    }

    // ── LIST / SEARCH ─────────────────────────────────────────
    private void handleList(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String deptId = req.getParameter("deptId");
        String status = req.getParameter("status");
        req.setAttribute("students", studentDAO.searchStudents(keyword, deptId, status));
        req.setAttribute("departments", departmentDAO.getAllDepartments());
        req.setAttribute("keyword", keyword);
        req.setAttribute("deptId", deptId);
        req.setAttribute("status", status);
        req.getRequestDispatcher("/WEB-INF/views/students/list.jsp").forward(req, res);
    }

    // ── ADD FORM ──────────────────────────────────────────────
    private void handleAddForm(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("departments", departmentDAO.getAllDepartments());
        req.setAttribute("courses", courseDAO.getAllCourses());
        req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
    }

    // ── ADD SUBMIT ────────────────────────────────────────────
    private void handleAddSubmit(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        Student s = buildStudentFromRequest(req);

        // Validation
        if (studentDAO.rollNumberExists(s.getRollNumber(), 0)) {
            req.setAttribute("error", "Roll number already exists!");
            req.setAttribute("student", s);
            req.setAttribute("departments", departmentDAO.getAllDepartments());
            req.setAttribute("courses", courseDAO.getAllCourses());
            req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
            return;
        }
        if (studentDAO.emailExists(s.getEmail(), 0)) {
            req.setAttribute("error", "Email already registered!");
            req.setAttribute("student", s);
            req.setAttribute("departments", departmentDAO.getAllDepartments());
            req.setAttribute("courses", courseDAO.getAllCourses());
            req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
            return;
        }

        if (studentDAO.addStudent(s)) {
            // Log activity
            AdminUser admin = (AdminUser) req.getSession().getAttribute("adminUser");
            if (admin != null)
                adminDAO.logActivity(admin.getId(), "ADD", "Added student: " + s.getFullName(), "student", 0);
            res.sendRedirect(req.getContextPath() + "/students/list?success=Student+added+successfully");
        } else {
            req.setAttribute("error", "Failed to add student. Please try again.");
            req.setAttribute("student", s);
            req.setAttribute("departments", departmentDAO.getAllDepartments());
            req.setAttribute("courses", courseDAO.getAllCourses());
            req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
        }
    }

    // ── EDIT FORM ─────────────────────────────────────────────
    private void handleEditForm(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Student student = studentDAO.getStudentById(id);
        if (student == null) {
            res.sendRedirect(req.getContextPath() + "/students/list");
            return;
        }
        req.setAttribute("student", student);
        req.setAttribute("departments", departmentDAO.getAllDepartments());
        req.setAttribute("courses", courseDAO.getCoursesByDept(student.getDeptId()));
        req.setAttribute("allCourses", courseDAO.getAllCourses());
        req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
    }

    // ── EDIT SUBMIT ───────────────────────────────────────────
    private void handleEditSubmit(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        Student s = buildStudentFromRequest(req);
        s.setId(id);

        if (studentDAO.rollNumberExists(s.getRollNumber(), id)) {
            req.setAttribute("error", "Roll number already exists for another student!");
            req.setAttribute("student", s);
            req.setAttribute("departments", departmentDAO.getAllDepartments());
            req.setAttribute("courses", courseDAO.getAllCourses());
            req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
            return;
        }
        if (studentDAO.emailExists(s.getEmail(), id)) {
            req.setAttribute("error", "Email already registered for another student!");
            req.setAttribute("student", s);
            req.setAttribute("departments", departmentDAO.getAllDepartments());
            req.setAttribute("courses", courseDAO.getAllCourses());
            req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
            return;
        }

        if (studentDAO.updateStudent(s)) {
            AdminUser admin = (AdminUser) req.getSession().getAttribute("adminUser");
            if (admin != null)
                adminDAO.logActivity(admin.getId(), "UPDATE", "Updated student: " + s.getFullName(), "student", id);
            res.sendRedirect(req.getContextPath() + "/students/list?success=Student+updated+successfully");
        } else {
            req.setAttribute("error", "Failed to update student.");
            req.setAttribute("student", s);
            req.setAttribute("departments", departmentDAO.getAllDepartments());
            req.setAttribute("courses", courseDAO.getAllCourses());
            req.getRequestDispatcher("/WEB-INF/views/students/form.jsp").forward(req, res);
        }
    }

    // ── VIEW ──────────────────────────────────────────────────
    private void handleView(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Student student = studentDAO.getStudentById(id);
        if (student == null) {
            res.sendRedirect(req.getContextPath() + "/students/list");
            return;
        }
        req.setAttribute("student", student);
        req.getRequestDispatcher("/WEB-INF/views/students/view.jsp").forward(req, res);
    }

    // ── DELETE ────────────────────────────────────────────────
    private void handleDelete(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Student student = studentDAO.getStudentById(id);
        if (studentDAO.deleteStudent(id)) {
            AdminUser admin = (AdminUser) req.getSession().getAttribute("adminUser");
            if (admin != null && student != null)
                adminDAO.logActivity(admin.getId(), "DELETE", "Deleted student: " + student.getFullName(), "student",
                        id);
            res.sendRedirect(req.getContextPath() + "/students/list?success=Student+deleted+successfully");
        } else {
            res.sendRedirect(req.getContextPath() + "/students/list?error=Failed+to+delete+student");
        }
    }

    // ── HELPER ────────────────────────────────────────────────
    private Student buildStudentFromRequest(HttpServletRequest req) {
        Student s = new Student();
        s.setRollNumber(req.getParameter("rollNumber"));
        s.setFirstName(req.getParameter("firstName"));
        s.setLastName(req.getParameter("lastName"));
        s.setEmail(req.getParameter("email"));
        s.setPhone(req.getParameter("phone"));
        String dob = req.getParameter("dob");
        if (dob != null && !dob.isBlank())
            s.setDob(Date.valueOf(dob));
        s.setGender(req.getParameter("gender"));
        s.setAddress(req.getParameter("address"));
        s.setDeptId(parseIntSafe(req.getParameter("deptId")));
        s.setCourseId(parseIntSafe(req.getParameter("courseId")));
        s.setSemester(parseIntSafe(req.getParameter("semester")));
        s.setAdmissionYear(parseIntSafe(req.getParameter("admissionYear")));
        s.setCgpa(parseDoubleSafe(req.getParameter("cgpa")));
        s.setStatus(req.getParameter("status"));
        return s;
    }

    private int parseIntSafe(String v) {
        try {
            return v == null || v.isBlank() ? 0 : Integer.parseInt(v.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private double parseDoubleSafe(String v) {
        try {
            return v == null || v.isBlank() ? 0 : Double.parseDouble(v.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
