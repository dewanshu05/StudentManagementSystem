package com.sms.servlet;

import com.sms.dao.AdminDAO;
import com.sms.model.AdminUser;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        // Already logged in
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("adminUser") != null) {
            res.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }
        String active = req.getParameter("active");
        if ("signup".equalsIgnoreCase(active)) {
            req.setAttribute("activeForm", "signup");
        } else {
            req.setAttribute("activeForm", "signin");
        }

        if ("success".equalsIgnoreCase(req.getParameter("signup"))) {
            req.setAttribute("success", "Account created successfully. Please sign in.");
            req.setAttribute("activeForm", "signin");
        }

        req.getRequestDispatcher("/index.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if (username == null || username.isBlank() || password == null || password.isBlank()) {
            req.setAttribute("error", "Username and password are required.");
            req.setAttribute("activeForm", "signin");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        AdminUser admin = adminDAO.login(username.trim(), password.trim());
        if (admin != null) {
            HttpSession session = req.getSession(true);
            session.setAttribute("adminUser", admin);
            session.setAttribute("adminId", admin.getId());
            session.setAttribute("adminName", admin.getFullName());
            session.setAttribute("adminRole", admin.getRole());
            session.setMaxInactiveInterval(60 * 60); // 1 hour
            res.sendRedirect(req.getContextPath() + "/dashboard");
        } else {
            req.setAttribute("error", "Invalid credentials. Please try again.");
            req.setAttribute("activeForm", "signin");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
        }
    }
}
