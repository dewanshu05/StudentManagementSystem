<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.sms.model.Student, com.sms.model.Department" %>
<%
    List<Student> students = (List<Student>) request.getAttribute("students");
    List<Department> depts = (List<Department>) request.getAttribute("departments");
    String keyword = request.getAttribute("keyword") != null ? (String)request.getAttribute("keyword") : "";
    String selDept = request.getAttribute("deptId")  != null ? (String)request.getAttribute("deptId")  : "";
    String selStat = request.getAttribute("status")  != null ? (String)request.getAttribute("status")  : "";
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="ctx" content="<%= ctx %>">
<title>Students — SMS</title>
<link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
</head>
<body>
<div class="app-shell">
  <%@ include file="../includes/sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">👨‍🎓 Students</div>
      <div class="topbar-actions">
        <a href="<%= ctx %>/students/add" class="btn btn-primary btn-sm">➕ Add Student</a>
      </div>
    </div>

    <div class="page-body">

      <!-- Alerts -->
      <% String success = request.getParameter("success");
         String error   = request.getParameter("error");
         if (success != null) { %>
      <div class="alert alert-success" data-auto-dismiss>✅ <%= success %> <button class="alert-close">×</button></div>
      <% } if (error != null) { %>
      <div class="alert alert-error" data-auto-dismiss>❌ <%= error %> <button class="alert-close">×</button></div>
      <% } %>

      <!-- Search & Filter -->
      <form method="get" action="<%= ctx %>/students/list">
        <div class="filter-bar">
          <div class="search-wrap">
            <span class="search-icon">🔍</span>
            <input class="search-input" type="text" name="keyword"
                   placeholder="Search by name, roll no, email..."
                   value="<%= keyword %>">
          </div>
          <select class="form-control" name="deptId" style="width:auto;min-width:170px;">
            <option value="0">All Departments</option>
            <% if (depts != null) for (Department d : depts) { %>
            <option value="<%= d.getId() %>" <%= String.valueOf(d.getId()).equals(selDept) ? "selected" : "" %>>
              <%= d.getDeptCode() %> — <%= d.getDeptName() %>
            </option>
            <% } %>
          </select>
          <select class="form-control" name="status" style="width:auto;min-width:130px;">
            <option value="All" <%= "All".equals(selStat) || selStat.isEmpty() ? "selected":"" %>>All Status</option>
            <option value="Active"    <%= "Active".equals(selStat)    ? "selected":"" %>>Active</option>
            <option value="Inactive"  <%= "Inactive".equals(selStat)  ? "selected":"" %>>Inactive</option>
            <option value="Graduated" <%= "Graduated".equals(selStat) ? "selected":"" %>>Graduated</option>
            <option value="Dropped"   <%= "Dropped".equals(selStat)   ? "selected":"" %>>Dropped</option>
          </select>
          <button class="btn btn-primary" type="submit">🔍 Search</button>
          <a href="<%= ctx %>/students/list" class="btn btn-secondary">✕ Clear</a>
        </div>
      </form>

      <!-- Table Card -->
      <div class="card">
        <div class="card-header">
          <div class="card-title">📋 Student Records
            <span style="font-size:.75rem;font-weight:400;color:#64748b;margin-left:.5rem;">
              (<%= students != null ? students.size() : 0 %> found)
            </span>
          </div>
          <div style="display:flex;gap:.5rem">
            <span style="font-size:.78rem;color:#64748b;align-self:center;">Sort by: <strong>Latest</strong></span>
          </div>
        </div>

        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>#</th>
                <th>Student</th>
                <th>Roll Number</th>
                <th>Department</th>
                <th>Course</th>
                <th>Semester</th>
                <th>CGPA</th>
                <th>Year</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              <% if (students != null && !students.isEmpty()) {
                   int i = 1;
                   for (Student s : students) {
                     double cgpa = s.getCgpa();
                     String cgpaCls = cgpa >= 8 ? "cgpa-high" : cgpa >= 6 ? "cgpa-mid" : "cgpa-low";
                     int pct = (int)(cgpa / 10.0 * 100);
                     String avClass = "Male".equals(s.getGender()) ? "" : "Female".equals(s.getGender()) ? " female" : " other";
              %>
              <tr>
                <td class="text-muted text-small"><%= i++ %></td>
                <td>
                  <div class="student-cell">
                    <div class="av<%= avClass %>"><%= s.getInitials() %></div>
                    <div>
                      <div class="student-name"><%= s.getFullName() %></div>
                      <div class="student-roll"><%= s.getEmail() %></div>
                    </div>
                  </div>
                </td>
                <td><span class="badge badge-dept badge-pill"><%= s.getRollNumber() %></span></td>
                <td><%= s.getDeptName() != null ? s.getDeptName() : "—" %></td>
                <td style="font-size:.8rem;color:#64748b;max-width:120px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">
                  <%= s.getCourseName() != null ? s.getCourseName() : "—" %>
                </td>
                <td style="text-align:center"><strong>Sem <%= s.getSemester() %></strong></td>
                <td>
                  <div class="cgpa-wrap <%= cgpaCls %>">
                    <div class="cgpa-bar"><div class="cgpa-fill" style="width:<%= pct %>%"></div></div>
                    <div class="cgpa-val"><%= String.format("%.2f", cgpa) %></div>
                  </div>
                </td>
                <td class="text-muted"><%= s.getAdmissionYear() %></td>
                <td><span class="badge badge-<%= s.getStatus().toLowerCase() %>"><%= s.getStatus() %></span></td>
                <td>
                  <div class="action-group">
                    <a href="<%= ctx %>/students/view?id=<%= s.getId() %>"
                       class="btn btn-secondary btn-sm" title="View">👁</a>
                    <a href="<%= ctx %>/students/edit?id=<%= s.getId() %>"
                       class="btn btn-warning btn-sm" title="Edit">✏️</a>
                    <button class="btn btn-danger btn-sm" title="Delete"
                      onclick="confirmDelete('<%= ctx %>/students/delete?id=<%= s.getId() %>',
                        'Delete <%= s.getFullName().replace("'","\'") %>? This cannot be undone.')">🗑️</button>
                  </div>
                </td>
              </tr>
              <% } } else { %>
              <tr><td colspan="10">
                <div class="empty-state">
                  <div class="empty-state-icon">🔍</div>
                  <h3>No students found</h3>
                  <p>Try changing your search criteria or <a href="<%= ctx %>/students/add" style="color:#0d9488">add a new student</a>.</p>
                </div>
              </td></tr>
              <% } %>
            </tbody>
          </table>
        </div>
      </div>

    </div>
  </div>
</div>

<!-- Delete Confirm Modal -->
<div class="modal-overlay" id="deleteModal">
  <div class="modal-box">
    <div class="modal-header">
      <span style="font-size:1.4rem">🗑️</span>
      <div class="modal-title">Confirm Delete</div>
    </div>
    <div class="modal-body">
      <p id="deleteMessage" style="color:#475569;font-size:.9rem;line-height:1.6">Are you sure?</p>
    </div>
    <div class="modal-footer">
      <button class="btn btn-secondary" onclick="closeModal('deleteModal')">Cancel</button>
      <a id="deleteConfirmBtn" href="#" class="btn btn-danger">Yes, Delete</a>
    </div>
  </div>
</div>

<script src="<%= ctx %>/assets/js/app.js"></script>
</body>
</html>
