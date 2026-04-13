package com.sms.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Singleton database connection utility.
 * ─────────────────────────────────────
 * ONLY EDIT THE THREE CONSTANTS BELOW:
 *   DB_URL      → change port/host if needed
 *   DB_USER     → your MySQL username
 *   DB_PASSWORD → your MySQL password
 */
public class DBConnection {

    private static final String DB_URL      = "jdbc:mysql://localhost:3306/student_management_db"
                                            + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String DB_USER     = "root";       // ← change if needed
    private static final String DB_PASSWORD = "1234";       // ← YOUR MySQL password here

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("❌ MySQL JDBC Driver not found: " + e.getMessage());
            throw new RuntimeException("MySQL JDBC Driver not found", e);
        }
    }

    /** Returns a fresh connection from DriverManager. Always use try-with-resources. */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }

    /** Quick connection test — call from a JSP or main() to verify setup. */
    public static boolean testConnection() {
        try (Connection con = getConnection()) {
            return con != null && !con.isClosed();
        } catch (SQLException e) {
            System.err.println("❌ DB test failed: " + e.getMessage());
            return false;
        }
    }
}
