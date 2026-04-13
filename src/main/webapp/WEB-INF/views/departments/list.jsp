<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.sms.model.Department" %>
<%
    List<Department> departments = (List<Department>) request.getAttribute("departments");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="ctx" content="<%= ctx %>">
<title>Departments — SMS</title>
<link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
</head>
<body>
<div class="app-shell">
  <%@ include file="../includes/sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">🏛️ Departments</div>
      <div class="topbar-actions">
        <button class="btn btn-primary btn-sm" onclick="openModal('addDeptModal')">➕ Add Department</button>
      </div>
    </div>

    <div class="page-body">

      <!-- Alerts -->
      <% String msg = request.getParameter("success"); if (msg != null) { %>
      <div class="alert alert-success" data-auto-dismiss>✅ <%= msg %> <button class="alert-close">×</button></div>
      <% } %>

      <!-- Dept Cards Grid -->
      <div style="display:grid;grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:1.25rem;margin-bottom:1.5rem">
        <% if (departments != null) for (Department d : departments) { %>
        <div class="card" style="border-left:4px solid #0d9488">
          <div class="card-body">
            <div style="display:flex;justify-content:space-between;align-items:flex-start">
              <div style="display:flex;gap:.85rem;align-items:center">
                <div style="width:46px;height:46px;border-radius:12px;background:rgba(13,148,136,.1);
                            display:flex;align-items:center;justify-content:center;font-size:1.3rem">🏛️</div>
                <div>
                  <div style="font-family:'DM Sans',sans-serif;font-weight:700;font-size:.95rem"><%= d.getDeptName() %></div>
                  <div style="font-size:.75rem;color:#64748b;margin-top:.15rem">Code: <strong><%= d.getDeptCode() %></strong></div>
                </div>
              </div>
              <span class="badge" style="background:rgba(13,148,136,.1);color:#0d9488;font-size:.8rem">
                <%= d.getStudentCount() %> students
              </span>
            </div>

            <div style="margin-top:1rem;padding-top:.85rem;border-top:1px solid #f1f5f9">
              <div style="font-size:.75rem;color:#64748b;margin-bottom:.2rem">Head of Department</div>
              <div style="font-size:.875rem;font-weight:600"><%= d.getHod() != null ? d.getHod() : "—" %></div>
            </div>

            <div style="display:flex;gap:.5rem;margin-top:1rem">
              <button class="btn btn-warning btn-sm" style="flex:1"
                onclick="openEditDeptModal(<%= d.getId() %>,
                  '<%= d.getDeptName().replace("'","\\'") %>',
                  '<%= d.getDeptCode() %>',
                  '<%= d.getHod() != null ? d.getHod().replace("'","\\'") : "" %>')">
                ✏️ Edit
              </button>
              <button class="btn btn-danger btn-sm" style="flex:1"
                onclick="confirmDelete('<%= ctx %>/departments/delete?id=<%= d.getId() %>',
                  'Delete department <%= d.getDeptName().replace("'","\\'") %>? Students in this dept will be unlinked.')">
                🗑️ Delete
              </button>
            </div>
          </div>
        </div>
        <% } %>

        <% if (departments == null || departments.isEmpty()) { %>
        <div class="card">
          <div class="empty-state">
            <div class="empty-state-icon">🏛️</div>
            <h3>No departments yet</h3>
            <p>Add your first department to get started.</p>
          </div>
        </div>
        <% } %>
      </div>

      <!-- Table view also -->
      <div class="card">
        <div class="card-header">
          <div class="card-title">📋 All Departments</div>
        </div>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr><th>#</th><th>Department Name</th><th>Code</th><th>Head of Dept</th><th>Students</th><th>Created</th><th>Actions</th></tr>
            </thead>
            <tbody>
              <% if (departments != null) { int i=1; for (Department d : departments) { %>
              <tr>
                <td class="text-muted text-small"><%= i++ %></td>
                <td><strong><%= d.getDeptName() %></strong></td>
                <td><span class="badge badge-dept badge-pill"><%= d.getDeptCode() %></span></td>
                <td><%= d.getHod() != null ? d.getHod() : "—" %></td>
                <td style="text-align:center"><strong><%= d.getStudentCount() %></strong></td>
                <td class="text-muted text-small">
                  <%= d.getCreatedAt() != null ? d.getCreatedAt().toString().substring(0,10) : "—" %>
                </td>
                <td>
                  <div class="action-group">
                    <button class="btn btn-warning btn-sm"
                      onclick="openEditDeptModal(<%= d.getId() %>,
                        '<%= d.getDeptName().replace("'","\\'") %>',
                        '<%= d.getDeptCode() %>',
                        '<%= d.getHod() != null ? d.getHod().replace("'","\\'") : "" %>')">
                      ✏️ Edit
                    </button>
                    <button class="btn btn-danger btn-sm"
                      onclick="confirmDelete('<%= ctx %>/departments/delete?id=<%= d.getId() %>',
                        'Delete this department?')">
                      🗑️
                    </button>
                  </div>
                </td>
              </tr>
              <% } } %>
            </tbody>
          </table>
        </div>
      </div>

    </div>
  </div>
</div>

<!-- Add Department Modal -->
<div class="modal-overlay" id="addDeptModal">
  <div class="modal-box">
    <div class="modal-header">
      <span>🏛️</span>
      <div class="modal-title">Add New Department</div>
    </div>
    <form action="<%= ctx %>/departments/add" method="post">
      <div class="modal-body">
        <div class="form-group">
          <label class="form-label">Department Name <span class="req">*</span></label>
          <input class="form-control" type="text" name="deptName" required placeholder="Computer Science & Engineering">
        </div>
        <div class="form-group">
          <label class="form-label">Department Code <span class="req">*</span></label>
          <input class="form-control" type="text" name="deptCode" required placeholder="CSE" maxlength="20">
        </div>
        <div class="form-group">
          <label class="form-label">Head of Department</label>
          <input class="form-control" type="text" name="hod" placeholder="Dr. Rajesh Kumar">
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" onclick="closeModal('addDeptModal')">Cancel</button>
        <button type="submit" class="btn btn-primary">➕ Add Department</button>
      </div>
    </form>
  </div>
</div>

<!-- Edit Department Modal -->
<div class="modal-overlay" id="editDeptModal">
  <div class="modal-box">
    <div class="modal-header">
      <span>✏️</span>
      <div class="modal-title">Edit Department</div>
    </div>
    <form action="<%= ctx %>/departments/edit" method="post">
      <input type="hidden" name="id" id="editDeptId">
      <div class="modal-body">
        <div class="form-group">
          <label class="form-label">Department Name <span class="req">*</span></label>
          <input class="form-control" type="text" name="deptName" id="editDeptName" required>
        </div>
        <div class="form-group">
          <label class="form-label">Department Code <span class="req">*</span></label>
          <input class="form-control" type="text" name="deptCode" id="editDeptCode" required maxlength="20">
        </div>
        <div class="form-group">
          <label class="form-label">Head of Department</label>
          <input class="form-control" type="text" name="hod" id="editDeptHod">
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" onclick="closeModal('editDeptModal')">Cancel</button>
        <button type="submit" class="btn btn-primary">💾 Update</button>
      </div>
    </form>
  </div>
</div>

<!-- Delete Confirm Modal -->
<div class="modal-overlay" id="deleteModal">
  <div class="modal-box">
    <div class="modal-header">
      <span>🗑️</span>
      <div class="modal-title">Confirm Delete</div>
    </div>
    <div class="modal-body">
      <p id="deleteMessage" style="color:#475569;font-size:.9rem;line-height:1.6"></p>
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
