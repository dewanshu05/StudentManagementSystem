<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Calendar" %>
<%@ page import="com.sms.model.Student, com.sms.model.Department, com.sms.model.Course" %>
<%
    Student s = (Student) request.getAttribute("student");
    List<Department> departments = (List<Department>) request.getAttribute("departments");
    List<Course> courses = (List<Course>) request.getAttribute("allCourses");
    if (courses == null) courses = (List<Course>) request.getAttribute("courses");
    boolean isEdit = (s != null && s.getId() > 0);
    String formTitle  = isEdit ? "Edit Student" : "Add New Student";
    String formAction = isEdit ? "edit" : "add";
    String ctx = request.getContextPath();
    int currentYear = Calendar.getInstance().get(Calendar.YEAR);

    // Helper: safe string
    java.util.function.Function<String,String> safe = v -> v != null ? v : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="ctx" content="<%= ctx %>">
<title><%= formTitle %> — SMS</title>
<link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
</head>
<body>
<div class="app-shell">
  <%@ include file="../includes/sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title"><%= isEdit ? "✏️ Edit" : "➕ Add" %> Student</div>
      <div class="topbar-actions">
        <a href="<%= ctx %>/students/list" class="btn btn-secondary btn-sm">← Back to List</a>
      </div>
    </div>

    <div class="page-body">

      <!-- Breadcrumb -->
      <div class="breadcrumb mb-2">
        <a href="<%= ctx %>/dashboard">Dashboard</a><span class="breadcrumb-sep">›</span>
        <a href="<%= ctx %>/students/list">Students</a><span class="breadcrumb-sep">›</span>
        <span><%= formTitle %></span>
      </div>

      <!-- Error Alert -->
      <% String err = (String) request.getAttribute("error"); if (err != null) { %>
      <div class="alert alert-error">⚠️ <%= err %> <button class="alert-close">×</button></div>
      <% } %>

      <form action="<%= ctx %>/students/<%= formAction %>" method="post" id="studentForm">
        <% if (isEdit) { %><input type="hidden" name="id" value="<%= s.getId() %>"><% } %>

        <!-- Section 1: Personal Info -->
        <div class="form-section">
          <div class="form-section-title">👤 Personal Information</div>
          <div class="grid-3">
            <div class="form-group">
              <label class="form-label">First Name <span class="req">*</span></label>
              <input class="form-control" type="text" name="firstName" required maxlength="60"
                     placeholder="Rahul"
                     value="<%= isEdit ? safe.apply(s.getFirstName()) : "" %>">
            </div>
            <div class="form-group">
              <label class="form-label">Last Name <span class="req">*</span></label>
              <input class="form-control" type="text" name="lastName" required maxlength="60"
                     placeholder="Sharma"
                     value="<%= isEdit ? safe.apply(s.getLastName()) : "" %>">
            </div>
            <div class="form-group">
              <label class="form-label">Gender <span class="req">*</span></label>
              <select class="form-control" name="gender" required>
                <option value="">-- Select --</option>
                <% String[] genders = {"Male","Female","Other"};
                   for (String g : genders) { %>
                <option value="<%= g %>" <%= isEdit && g.equals(s.getGender()) ? "selected" : "" %>><%= g %></option>
                <% } %>
              </select>
            </div>
            <div class="form-group">
              <label class="form-label">Date of Birth</label>
              <input class="form-control" type="date" name="dob"
                     value="<%= isEdit && s.getDob() != null ? s.getDob().toString() : "" %>">
            </div>
            <div class="form-group">
              <label class="form-label">Phone</label>
              <input class="form-control" type="tel" name="phone" maxlength="15"
                     placeholder="9876543210"
                     value="<%= isEdit ? safe.apply(s.getPhone()) : "" %>">
            </div>
            <div class="form-group">
              <label class="form-label">Email <span class="req">*</span></label>
              <input class="form-control" type="email" name="email" required maxlength="120"
                     placeholder="student@example.com"
                     value="<%= isEdit ? safe.apply(s.getEmail()) : "" %>">
            </div>
          </div>
          <div class="form-group">
            <label class="form-label">Address</label>
            <textarea class="form-control" name="address" rows="2" maxlength="500"
                      placeholder="Full residential address"><%= isEdit ? safe.apply(s.getAddress()) : "" %></textarea>
          </div>
        </div>

        <!-- Section 2: Academic Info -->
        <div class="form-section">
          <div class="form-section-title">📚 Academic Information</div>
          <div class="grid-3">
            <div class="form-group">
              <label class="form-label">Roll Number <span class="req">*</span></label>
              <input class="form-control" type="text" name="rollNumber" required maxlength="30"
                     placeholder="CSE2024001"
                     value="<%= isEdit ? safe.apply(s.getRollNumber()) : "" %>">
              <div class="form-hint">Unique roll number</div>
            </div>
            <div class="form-group">
              <label class="form-label">Department <span class="req">*</span></label>
              <select class="form-control" name="deptId" id="deptId" required
                      onchange="loadCoursesByDept(this.value, '<%= isEdit ? s.getCourseId() : "" %>')">
                <option value="">-- Select Department --</option>
                <% if (departments != null) for (Department d : departments) { %>
                <option value="<%= d.getId() %>"
                  <%= isEdit && d.getId() == s.getDeptId() ? "selected" : "" %>>
                  <%= d.getDeptCode() %> — <%= d.getDeptName() %>
                </option>
                <% } %>
              </select>
            </div>
            <div class="form-group">
              <label class="form-label">Course <span class="req">*</span></label>
              <select class="form-control" name="courseId" id="courseId" required>
                <option value="">-- Select Department First --</option>
                <% if (isEdit && courses != null) {
                     for (Course c : courses) {
                       if (c.getDeptId() == s.getDeptId()) { %>
                <option value="<%= c.getId() %>" <%= c.getId() == s.getCourseId() ? "selected" : "" %>>
                  <%= c.getCourseCode() %> — <%= c.getCourseName() %>
                </option>
                <%   }
                     }
                   } %>
              </select>
            </div>
            <div class="form-group">
              <label class="form-label">Semester <span class="req">*</span></label>
              <select class="form-control" name="semester" required>
                <% for (int sem = 1; sem <= 8; sem++) { %>
                <option value="<%= sem %>" <%= isEdit && s.getSemester() == sem ? "selected" : "" %>>
                  Semester <%= sem %>
                </option>
                <% } %>
              </select>
            </div>
            <div class="form-group">
              <label class="form-label">Admission Year <span class="req">*</span></label>
              <select class="form-control" name="admissionYear" required>
                <option value="">-- Year --</option>
                <% for (int yr = currentYear; yr >= 2015; yr--) { %>
                <option value="<%= yr %>" <%= isEdit && s.getAdmissionYear() == yr ? "selected" : "" %>><%= yr %></option>
                <% } %>
              </select>
            </div>
            <div class="form-group">
              <label class="form-label">CGPA</label>
              <input class="form-control" type="number" name="cgpa" min="0" max="10" step="0.01"
                     placeholder="8.75"
                     value="<%= isEdit ? s.getCgpa() : "" %>">
              <div class="form-hint">Scale: 0.00 – 10.00</div>
            </div>
          </div>

          <div class="form-group" style="max-width:250px">
            <label class="form-label">Status <span class="req">*</span></label>
            <select class="form-control" name="status" required>
              <% String[] statuses = {"Active","Inactive","Graduated","Dropped"};
                 for (String st : statuses) { %>
              <option value="<%= st %>" <%= isEdit && st.equals(s.getStatus()) ? "selected" : "" %>><%= st %></option>
              <% } %>
            </select>
          </div>
        </div>

        <!-- Form Actions -->
        <div style="display:flex;gap:1rem;align-items:center;padding:.5rem 0">
          <button type="submit" class="btn btn-primary btn-lg">
            <%= isEdit ? "💾 Update Student" : "➕ Add Student" %>
          </button>
          <a href="<%= ctx %>/students/list" class="btn btn-secondary btn-lg">Cancel</a>
          <% if (isEdit) { %>
          <button type="button" class="btn btn-danger btn-lg" style="margin-left:auto"
            onclick="confirmDelete('<%= ctx %>/students/delete?id=<%= s.getId() %>',
              'Delete this student record? This cannot be undone.')">
            🗑️ Delete Student
          </button>
          <% } %>
        </div>
      </form>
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
      <p id="deleteMessage" style="color:#475569;font-size:.9rem">Are you sure?</p>
    </div>
    <div class="modal-footer">
      <button class="btn btn-secondary" onclick="closeModal('deleteModal')">Cancel</button>
      <a id="deleteConfirmBtn" href="#" class="btn btn-danger">Yes, Delete</a>
    </div>
  </div>
</div>

<script src="<%= ctx %>/assets/js/app.js"></script>
<script>
// On edit page, pre-load courses for selected dept
<% if (isEdit && s.getDeptId() > 0) { %>
window.addEventListener('load', () => {
  loadCoursesByDept(<%= s.getDeptId() %>, '<%= s.getCourseId() %>');
});
<% } %>

// Form validation
document.getElementById('studentForm').addEventListener('submit', function(e) {
  const cgpa = parseFloat(document.querySelector('[name="cgpa"]').value);
  if (cgpa && (cgpa < 0 || cgpa > 10)) {
    e.preventDefault();
    alert('CGPA must be between 0 and 10.');
  }
});
</script>
</body>
</html>
