package com.sms.servlet;

import com.sms.dao.AdminDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.regex.Pattern;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    private static final Pattern USERNAME_PATTERN = Pattern.compile("^[a-zA-Z0-9._]{3,30}$");
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect(req.getContextPath() + "/login?active=signup");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String fullName = safe(req.getParameter("fullName"));
        String username = safe(req.getParameter("username"));
        String email = safe(req.getParameter("email")).toLowerCase();
        String password = safe(req.getParameter("password"));
        String confirmPassword = safe(req.getParameter("confirmPassword"));

        req.setAttribute("activeForm", "signup");
        req.setAttribute("fullName", fullName);
        req.setAttribute("username", username);
        req.setAttribute("email", email);

        if (fullName.isBlank() || username.isBlank() || email.isBlank() || password.isBlank()
                || confirmPassword.isBlank()) {
            req.setAttribute("error", "All sign up fields are required.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        if (!USERNAME_PATTERN.matcher(username).matches()) {
            req.setAttribute("error",
                    "Username must be 3-30 chars and contain only letters, numbers, dot or underscore.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        if (!EMAIL_PATTERN.matcher(email).matches()) {
            req.setAttribute("error", "Please enter a valid email address.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Password and confirm password do not match.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        if (adminDAO.usernameExists(username)) {
            req.setAttribute("error", "Username is already taken.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        if (adminDAO.emailExists(email)) {
            req.setAttribute("error", "Email is already registered.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
            return;
        }

        boolean created = adminDAO.createUser(username, email, password, fullName, "staff");
        if (created) {
            res.sendRedirect(req.getContextPath() + "/login?signup=success");
        } else {
            req.setAttribute("error", "Unable to create account right now. Please try again.");
            req.getRequestDispatcher("/index.jsp").forward(req, res);
        }
    }

    private String safe(String value) {
        return value == null ? "" : value.trim();
    }
}
