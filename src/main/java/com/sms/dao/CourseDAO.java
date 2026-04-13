package com.sms.dao;

import com.sms.model.Course;
import com.sms.util.DBConnection;

import java.sql.*;
import java.util.*;

public class CourseDAO {

    public List<Course> getAllCourses() {
        List<Course> list = new ArrayList<>();
        String sql = "SELECT c.*, d.dept_name FROM courses c LEFT JOIN departments d ON c.dept_id=d.id ORDER BY c.course_name";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("getAllCourses error: " + e.getMessage());
        }
        return list;
    }

    public List<Course> getCoursesByDept(int deptId) {
        List<Course> list = new ArrayList<>();
        String sql = "SELECT c.*, d.dept_name FROM courses c LEFT JOIN departments d ON c.dept_id=d.id WHERE c.dept_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, deptId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("getCoursesByDept error: " + e.getMessage());
        }
        return list;
    }

    public boolean addCourse(Course c) {
        String sql = "INSERT INTO courses (course_name,course_code,dept_id,duration_years) VALUES (?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getCourseName());
            ps.setString(2, c.getCourseCode());
            ps.setInt(3,    c.getDeptId());
            ps.setInt(4,    c.getDurationYears());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("addCourse error: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteCourse(int id) {
        String sql = "DELETE FROM courses WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("deleteCourse error: " + e.getMessage());
            return false;
        }
    }

    public int getTotalCourses() {
        String sql = "SELECT COUNT(*) FROM courses";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("getTotalCourses error: " + e.getMessage());
        }
        return 0;
    }

    private Course mapRow(ResultSet rs) throws SQLException {
        Course c = new Course();
        c.setId(rs.getInt("id"));
        c.setCourseName(rs.getString("course_name"));
        c.setCourseCode(rs.getString("course_code"));
        c.setDeptId(rs.getInt("dept_id"));
        c.setDurationYears(rs.getInt("duration_years"));
        c.setCreatedAt(rs.getTimestamp("created_at"));
        try { c.setDeptName(rs.getString("dept_name")); } catch (SQLException ignored) {}
        return c;
    }
}
