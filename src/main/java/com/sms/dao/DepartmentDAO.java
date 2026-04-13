package com.sms.dao;

import com.sms.model.Department;
import com.sms.util.DBConnection;

import java.sql.*;
import java.util.*;

public class DepartmentDAO {

    public List<Department> getAllDepartments() {
        List<Department> list = new ArrayList<>();
        String sql = "SELECT d.*, COUNT(s.id) AS student_count " +
                     "FROM departments d LEFT JOIN students s ON s.dept_id=d.id " +
                     "GROUP BY d.id ORDER BY d.dept_name";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            while (rs.next()) {
                Department d = mapRow(rs);
                d.setStudentCount(rs.getInt("student_count"));
                list.add(d);
            }
        } catch (SQLException e) {
            System.err.println("getAllDepartments error: " + e.getMessage());
        }
        return list;
    }

    public Department getDepartmentById(int id) {
        String sql = "SELECT *, 0 AS student_count FROM departments WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            System.err.println("getDeptById error: " + e.getMessage());
        }
        return null;
    }

    public boolean addDepartment(Department d) {
        String sql = "INSERT INTO departments (dept_name,dept_code,hod) VALUES (?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, d.getDeptName());
            ps.setString(2, d.getDeptCode());
            ps.setString(3, d.getHod());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("addDepartment error: " + e.getMessage());
            return false;
        }
    }

    public boolean updateDepartment(Department d) {
        String sql = "UPDATE departments SET dept_name=?,dept_code=?,hod=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, d.getDeptName());
            ps.setString(2, d.getDeptCode());
            ps.setString(3, d.getHod());
            ps.setInt(4, d.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("updateDepartment error: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteDepartment(int id) {
        String sql = "DELETE FROM departments WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("deleteDepartment error: " + e.getMessage());
            return false;
        }
    }

    public int getTotalDepartments() {
        String sql = "SELECT COUNT(*) FROM departments";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("getTotalDepts error: " + e.getMessage());
        }
        return 0;
    }

    private Department mapRow(ResultSet rs) throws SQLException {
        Department d = new Department();
        d.setId(rs.getInt("id"));
        d.setDeptName(rs.getString("dept_name"));
        d.setDeptCode(rs.getString("dept_code"));
        d.setHod(rs.getString("hod"));
        d.setCreatedAt(rs.getTimestamp("created_at"));
        return d;
    }
}
