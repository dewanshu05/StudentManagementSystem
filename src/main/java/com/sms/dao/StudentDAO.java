package com.sms.dao;

import com.sms.model.Student;
import com.sms.util.DBConnection;

import java.sql.*;
import java.util.*;

public class StudentDAO {

    private static final String BASE_QUERY =
        "SELECT s.*, d.dept_name, c.course_name " +
        "FROM students s " +
        "LEFT JOIN departments d ON s.dept_id  = d.id " +
        "LEFT JOIN courses     c ON s.course_id = c.id ";

    // ── CREATE ────────────────────────────────────────────────
    public boolean addStudent(Student s) {
        String sql = "INSERT INTO students " +
            "(roll_number,first_name,last_name,email,phone,dob,gender," +
            " address,dept_id,course_id,semester,admission_year,cgpa,status) " +
            "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1,  s.getRollNumber());
            ps.setString(2,  s.getFirstName());
            ps.setString(3,  s.getLastName());
            ps.setString(4,  s.getEmail());
            ps.setString(5,  s.getPhone());
            ps.setDate(6,    s.getDob());
            ps.setString(7,  s.getGender());
            ps.setString(8,  s.getAddress());
            ps.setInt(9,     s.getDeptId());
            ps.setInt(10,    s.getCourseId());
            ps.setInt(11,    s.getSemester());
            ps.setInt(12,    s.getAdmissionYear());
            ps.setDouble(13, s.getCgpa());
            ps.setString(14, s.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("addStudent error: " + e.getMessage());
            return false;
        }
    }

    // ── READ ALL ──────────────────────────────────────────────
    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();
        String sql = BASE_QUERY + "ORDER BY s.created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("getAllStudents error: " + e.getMessage());
        }
        return list;
    }

    // ── READ BY ID ────────────────────────────────────────────
    public Student getStudentById(int id) {
        String sql = BASE_QUERY + "WHERE s.id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) {
            System.err.println("getStudentById error: " + e.getMessage());
        }
        return null;
    }

    // ── SEARCH ───────────────────────────────────────────────
    public List<Student> searchStudents(String keyword, String deptId, String status) {
        List<Student> list = new ArrayList<>();
        StringBuilder sql  = new StringBuilder(BASE_QUERY + "WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.isBlank()) {
            sql.append("AND (s.first_name LIKE ? OR s.last_name LIKE ? " +
                       "OR s.roll_number LIKE ? OR s.email LIKE ?) ");
            String k = "%" + keyword.trim() + "%";
            params.add(k); params.add(k); params.add(k); params.add(k);
        }
        if (deptId != null && !deptId.isBlank() && !"0".equals(deptId)) {
            sql.append("AND s.dept_id = ? ");
            params.add(Integer.parseInt(deptId));
        }
        if (status != null && !status.isBlank() && !"All".equals(status)) {
            sql.append("AND s.status = ? ");
            params.add(status);
        }
        sql.append("ORDER BY s.first_name");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            System.err.println("searchStudents error: " + e.getMessage());
        }
        return list;
    }

    // ── UPDATE ────────────────────────────────────────────────
    public boolean updateStudent(Student s) {
        String sql = "UPDATE students SET " +
            "roll_number=?,first_name=?,last_name=?,email=?,phone=?,dob=?," +
            "gender=?,address=?,dept_id=?,course_id=?,semester=?," +
            "admission_year=?,cgpa=?,status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1,  s.getRollNumber());
            ps.setString(2,  s.getFirstName());
            ps.setString(3,  s.getLastName());
            ps.setString(4,  s.getEmail());
            ps.setString(5,  s.getPhone());
            ps.setDate(6,    s.getDob());
            ps.setString(7,  s.getGender());
            ps.setString(8,  s.getAddress());
            ps.setInt(9,     s.getDeptId());
            ps.setInt(10,    s.getCourseId());
            ps.setInt(11,    s.getSemester());
            ps.setInt(12,    s.getAdmissionYear());
            ps.setDouble(13, s.getCgpa());
            ps.setString(14, s.getStatus());
            ps.setInt(15,    s.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("updateStudent error: " + e.getMessage());
            return false;
        }
    }

    // ── DELETE ────────────────────────────────────────────────
    public boolean deleteStudent(int id) {
        String sql = "DELETE FROM students WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("deleteStudent error: " + e.getMessage());
            return false;
        }
    }

    // ── STATS ─────────────────────────────────────────────────
    public int getTotalStudents()    { return countWhere("1=1"); }
    public int getActiveStudents()   { return countWhere("status='Active'"); }
    public int getInactiveStudents() { return countWhere("status='Inactive'"); }
    public int getGraduated()        { return countWhere("status='Graduated'"); }

    private int countWhere(String condition) {
        String sql = "SELECT COUNT(*) FROM students WHERE " + condition;
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("countWhere error: " + e.getMessage());
        }
        return 0;
    }

    public double getAverageCgpa() {
        String sql = "SELECT AVG(cgpa) FROM students WHERE status='Active'";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) {
            System.err.println("getAverageCgpa error: " + e.getMessage());
        }
        return 0;
    }

    public Map<String, Integer> getStudentsPerDept() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT d.dept_code, COUNT(s.id) AS cnt " +
                     "FROM departments d LEFT JOIN students s ON s.dept_id=d.id " +
                     "GROUP BY d.id ORDER BY cnt DESC";
        try (Connection con = DBConnection.getConnection();
             Statement  st  = con.createStatement();
             ResultSet  rs  = st.executeQuery(sql)) {
            while (rs.next()) map.put(rs.getString("dept_code"), rs.getInt("cnt"));
        } catch (SQLException e) {
            System.err.println("getStudentsPerDept error: " + e.getMessage());
        }
        return map;
    }

    public boolean rollNumberExists(String rollNumber, int excludeId) {
        String sql = "SELECT id FROM students WHERE roll_number=? AND id<>?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, rollNumber);
            ps.setInt(2, excludeId);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            return false;
        }
    }

    public boolean emailExists(String email, int excludeId) {
        String sql = "SELECT id FROM students WHERE email=? AND id<>?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setInt(2, excludeId);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            return false;
        }
    }

    // ── MAPPER ────────────────────────────────────────────────
    private Student mapRow(ResultSet rs) throws SQLException {
        Student s = new Student();
        s.setId(rs.getInt("id"));
        s.setRollNumber(rs.getString("roll_number"));
        s.setFirstName(rs.getString("first_name"));
        s.setLastName(rs.getString("last_name"));
        s.setEmail(rs.getString("email"));
        s.setPhone(rs.getString("phone"));
        s.setDob(rs.getDate("dob"));
        s.setGender(rs.getString("gender"));
        s.setAddress(rs.getString("address"));
        s.setDeptId(rs.getInt("dept_id"));
        s.setCourseId(rs.getInt("course_id"));
        s.setSemester(rs.getInt("semester"));
        s.setAdmissionYear(rs.getInt("admission_year"));
        s.setCgpa(rs.getDouble("cgpa"));
        s.setStatus(rs.getString("status"));
        s.setPhotoUrl(rs.getString("photo_url"));
        s.setCreatedAt(rs.getTimestamp("created_at"));
        s.setUpdatedAt(rs.getTimestamp("updated_at"));
        try { s.setDeptName(rs.getString("dept_name"));   } catch (SQLException ignored) {}
        try { s.setCourseName(rs.getString("course_name")); } catch (SQLException ignored) {}
        return s;
    }
}
