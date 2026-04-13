<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.sms.model.Student" %>
<%
    Student s = (Student) request.getAttribute("student");
    if (s == null) { response.sendRedirect(request.getContextPath() + "/students/list"); return; }
    String ctx = request.getContextPath();
    double cgpa = s.getCgpa();
    String cgpaCls = cgpa >= 8 ? "cgpa-high" : cgpa >= 6 ? "cgpa-mid" : "cgpa-low";
    int pct = (int)(cgpa / 10.0 * 100);
    String avClass = "Male".equals(s.getGender()) ? "" : "Female".equals(s.getGender()) ? " female" : " other";
    java.util.function.Function<String,String> safe = v -> v != null && !v.isBlank() ? v : "—";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="ctx" content="<%= ctx %>">
<title><%= s.getFullName() %> — SMS</title>
<link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
</head>
<body>
<div class="app-shell">
  <%@ include file="../includes/sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">👤 Student Profile</div>
      <div class="topbar-actions">
        <a href="<%= ctx %>/students/edit?id=<%= s.getId() %>" class="btn btn-warning btn-sm">✏️ Edit</a>
        <a href="<%= ctx %>/students/list" class="btn btn-secondary btn-sm">← Back</a>
      </div>
    </div>

    <div class="page-body">

      <!-- Breadcrumb -->
      <div class="breadcrumb mb-2">
        <a href="<%= ctx %>/dashboard">Dashboard</a><span class="breadcrumb-sep">›</span>
        <a href="<%= ctx %>/students/list">Students</a><span class="breadcrumb-sep">›</span>
        <span><%= s.getFullName() %></span>
      </div>

      <!-- Hero Banner -->
      <div class="detail-hero">
        <div class="avatar xl<%= avClass %>"><%= s.getInitials() %></div>
        <div class="detail-hero-info">
          <h2><%= s.getFullName() %></h2>
          <div class="roll">Roll: <%= s.getRollNumber() %></div>
          <div style="display:flex;gap:.6rem;flex-wrap:wrap">
            <span class="badge badge-<%= s.getStatus().toLowerCase() %>"><%= s.getStatus() %></span>
            <span class="badge" style="background:rgba(255,255,255,.15);color:#fff">
              🎓 Sem <%= s.getSemester() %>
            </span>
            <span class="badge" style="background:rgba(255,255,255,.15);color:#fff">
              <%= safe.apply(s.getGender()) %>
            </span>
          </div>
        </div>
        <div style="margin-left:auto;text-align:center;position:relative;z-index:1">
          <div style="font-size:3rem;font-weight:800;color:#fff;font-family:'DM Sans',sans-serif">
            <%= String.format("%.2f", cgpa) %>
          </div>
          <div style="font-size:.8rem;color:rgba(255,255,255,.6)">CGPA / 10.00</div>
          <div style="margin-top:.5rem;">
            <div style="background:rgba(255,255,255,.15);border-radius:99px;height:6px;width:120px">
              <div style="background:#14b8a6;height:100%;border-radius:99px;width:<%= pct %>%"></div>
            </div>
          </div>
        </div>
      </div>

      <!-- Detail Grid -->
      <div class="detail-grid">

        <!-- Personal Info Card -->
        <div class="card">
          <div class="card-header">
            <div class="card-title">👤 Personal Information</div>
          </div>
          <div class="card-body" style="display:flex;flex-direction:column;gap:1rem">
            <div class="detail-field">
              <div class="detail-field-label">Full Name</div>
              <div class="detail-field-value"><%= s.getFullName() %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Email</div>
              <div class="detail-field-value"><a href="mailto:<%= s.getEmail() %>" style="color:#0d9488"><%= s.getEmail() %></a></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Phone</div>
              <div class="detail-field-value"><%= safe.apply(s.getPhone()) %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Date of Birth</div>
              <div class="detail-field-value"><%= s.getDob() != null ? s.getDob().toString() : "—" %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Gender</div>
              <div class="detail-field-value"><%= safe.apply(s.getGender()) %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Address</div>
              <div class="detail-field-value" style="line-height:1.6"><%= safe.apply(s.getAddress()) %></div>
            </div>
          </div>
        </div>

        <!-- Academic Info Card -->
        <div class="card">
          <div class="card-header">
            <div class="card-title">📚 Academic Information</div>
          </div>
          <div class="card-body" style="display:flex;flex-direction:column;gap:1rem">
            <div class="detail-field">
              <div class="detail-field-label">Roll Number</div>
              <div class="detail-field-value"><span class="badge badge-dept"><%= s.getRollNumber() %></span></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Department</div>
              <div class="detail-field-value"><%= safe.apply(s.getDeptName()) %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Course</div>
              <div class="detail-field-value"><%= safe.apply(s.getCourseName()) %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Semester</div>
              <div class="detail-field-value">Semester <%= s.getSemester() %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Admission Year</div>
              <div class="detail-field-value"><%= s.getAdmissionYear() %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">CGPA</div>
              <div class="detail-field-value">
                <div class="cgpa-wrap <%= cgpaCls %>" style="max-width:200px">
                  <div class="cgpa-bar"><div class="cgpa-fill" style="width:<%= pct %>%"></div></div>
                  <div class="cgpa-val" style="font-size:.95rem"><%= String.format("%.2f", cgpa) %>/10</div>
                </div>
              </div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Status</div>
              <div class="detail-field-value"><span class="badge badge-<%= s.getStatus().toLowerCase() %>"><%= s.getStatus() %></span></div>
            </div>
          </div>
        </div>

      </div><!-- /detail-grid -->

      <!-- System Info -->
      <div class="card mt-2">
        <div class="card-header">
          <div class="card-title">🕐 System Information</div>
        </div>
        <div class="card-body">
          <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:1.5rem">
            <div class="detail-field">
              <div class="detail-field-label">Record ID</div>
              <div class="detail-field-value text-muted">#<%= s.getId() %></div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Created At</div>
              <div class="detail-field-value text-muted text-small">
                <%= s.getCreatedAt() != null ? s.getCreatedAt().toString().substring(0,16) : "—" %>
              </div>
            </div>
            <div class="detail-field">
              <div class="detail-field-label">Last Updated</div>
              <div class="detail-field-value text-muted text-small">
                <%= s.getUpdatedAt() != null ? s.getUpdatedAt().toString().substring(0,16) : "—" %>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Action Buttons -->
      <div style="display:flex;gap:1rem;margin-top:1.5rem;flex-wrap:wrap">
        <a href="<%= ctx %>/students/edit?id=<%= s.getId() %>" class="btn btn-warning btn-lg">✏️ Edit Student</a>
        <a href="<%= ctx %>/students/list" class="btn btn-secondary btn-lg">← Back to List</a>
        <button class="btn btn-danger btn-lg" style="margin-left:auto"
          onclick="confirmDelete('<%= ctx %>/students/delete?id=<%= s.getId() %>',
            'Permanently delete <%= s.getFullName().replace("'","\'") %>? This cannot be undone.')">
          🗑️ Delete Student
        </button>
      </div>

    </div>
  </div>
</div>

<!-- Delete Modal -->
<div class="modal-overlay" id="deleteModal">
  <div class="modal-box">
    <div class="modal-header">
      <span style="font-size:1.4rem">🗑️</span>
      <div class="modal-title">Confirm Delete</div>
    </div>
    <div class="modal-body">
      <p id="deleteMessage" style="color:#475569;font-size:.9rem">Are you sure?</p>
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
