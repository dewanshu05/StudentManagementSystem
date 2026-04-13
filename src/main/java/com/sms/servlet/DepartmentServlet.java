package com.sms.servlet;

import com.sms.dao.DepartmentDAO;
import com.sms.model.Department;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/departments/*")
public class DepartmentServlet extends HttpServlet {

    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/list";

        switch (path) {
            case "/list"   -> {
                req.setAttribute("departments", departmentDAO.getAllDepartments());
                req.getRequestDispatcher("/WEB-INF/views/departments/list.jsp").forward(req, res);
            }
            case "/delete" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                departmentDAO.deleteDepartment(id);
                res.sendRedirect(req.getContextPath() + "/departments/list?success=Department+deleted");
            }
            default        -> res.sendRedirect(req.getContextPath() + "/departments/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if ("/add".equals(path)) {
            Department d = new Department();
            d.setDeptName(req.getParameter("deptName"));
            d.setDeptCode(req.getParameter("deptCode").toUpperCase());
            d.setHod(req.getParameter("hod"));
            departmentDAO.addDepartment(d);
            res.sendRedirect(req.getContextPath() + "/departments/list?success=Department+added");
        } else if ("/edit".equals(path)) {
            Department d = new Department();
            d.setId(Integer.parseInt(req.getParameter("id")));
            d.setDeptName(req.getParameter("deptName"));
            d.setDeptCode(req.getParameter("deptCode").toUpperCase());
            d.setHod(req.getParameter("hod"));
            departmentDAO.updateDepartment(d);
            res.sendRedirect(req.getContextPath() + "/departments/list?success=Department+updated");
        }
    }
}
