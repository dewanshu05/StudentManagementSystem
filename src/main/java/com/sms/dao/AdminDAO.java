package com.sms.dao;

import com.sms.model.AdminUser;
import com.sms.util.DBConnection;

import java.sql.*;

public class AdminDAO {

    public boolean usernameExists(String username) {
        String sql = "SELECT 1 FROM admin_users WHERE username = ? LIMIT 1";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.err.println("usernameExists error: " + e.getMessage());
            return false;
        }
    }

    public boolean emailExists(String email) {
        String sql = "SELECT 1 FROM admin_users WHERE email = ? LIMIT 1";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.err.println("emailExists error: " + e.getMessage());
            return false;
        }
    }

    public boolean createUser(String username, String email, String password, String fullName, String role) {
        String sql = "INSERT INTO admin_users (username, email, password, full_name, role) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, fullName);
            ps.setString(5, role);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("createUser error: " + e.getMessage());
            return false;
        }
    }

    public AdminUser login(String username, String password) {
        String sql = "SELECT * FROM admin_users WHERE (username=? OR email=?) AND password=?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, username);
            ps.setString(3, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                AdminUser admin = mapRow(rs);
                updateLastLogin(admin.getId(), con);
                return admin;
            }
        } catch (SQLException e) {
            System.err.println("login error: " + e.getMessage());
        }
        return null;
    }

    private void updateLastLogin(int adminId, Connection con) {
        String sql = "UPDATE admin_users SET last_login=NOW() WHERE id=?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, adminId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("updateLastLogin error: " + e.getMessage());
        }
    }

    public void logActivity(int adminId, String action, String description, String entityType, int entityId) {
        String sql = "INSERT INTO activity_log (admin_id,action,description,entity_type,entity_id) VALUES (?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, adminId);
            ps.setString(2, action);
            ps.setString(3, description);
            ps.setString(4, entityType);
            ps.setInt(5, entityId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("logActivity error: " + e.getMessage());
        }
    }

    private AdminUser mapRow(ResultSet rs) throws SQLException {
        AdminUser a = new AdminUser();
        a.setId(rs.getInt("id"));
        a.setUsername(rs.getString("username"));
        a.setEmail(rs.getString("email"));
        a.setPassword(rs.getString("password"));
        a.setFullName(rs.getString("full_name"));
        a.setRole(rs.getString("role"));
        a.setLastLogin(rs.getTimestamp("last_login"));
        a.setCreatedAt(rs.getTimestamp("created_at"));
        return a;
    }
}
