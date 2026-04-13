<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map, java.util.List" %>
<%@ page import="com.sms.model.Student" %>
<%
    Map<String,Integer> deptStats = (Map<String,Integer>) request.getAttribute("deptStats");
    List<Student> recent = (List<Student>) request.getAttribute("recentStudents");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="ctx" content="<%= ctx %>">
<title>Dashboard — SMS</title>
<link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
<div class="app-shell">
  <%@ include file="includes/sidebar.jsp" %>

  <div class="main-content">
    <!-- Topbar -->
    <div class="topbar">
      <div class="topbar-title">📊 Dashboard</div>
      <div class="topbar-actions">
        <a href="<%= ctx %>/students/add" class="btn btn-primary btn-sm">➕ Add Student</a>
      </div>
    </div>

    <!-- Page Body -->
    <div class="page-body">

      <!-- Alert from redirect -->
      <% String success = request.getParameter("success"); if (success != null) { %>
      <div class="alert alert-success" data-auto-dismiss>✅ <%= success %> <button class="alert-close">×</button></div>
      <% } %>

      <!-- Stat Cards -->
      <div class="stats-grid">
        <div class="stat-card teal">
          <div class="stat-icon-wrap">👨‍🎓</div>
          <div class="stat-info">
            <div class="stat-number">${totalStudents}</div>
            <div class="stat-label">Total Students</div>
          </div>
        </div>
        <div class="stat-card emerald">
          <div class="stat-icon-wrap">✅</div>
          <div class="stat-info">
            <div class="stat-number">${activeStudents}</div>
            <div class="stat-label">Active</div>
          </div>
        </div>
        <div class="stat-card amber">
          <div class="stat-icon-wrap">📘</div>
          <div class="stat-info">
            <div class="stat-number">${graduatedStudents}</div>
            <div class="stat-label">Graduated</div>
          </div>
        </div>
        <div class="stat-card rose">
          <div class="stat-icon-wrap">⏸️</div>
          <div class="stat-info">
            <div class="stat-number">${inactiveStudents}</div>
            <div class="stat-label">Inactive</div>
          </div>
        </div>
        <div class="stat-card violet">
          <div class="stat-icon-wrap">🏛️</div>
          <div class="stat-info">
            <div class="stat-number">${totalDepts}</div>
            <div class="stat-label">Departments</div>
          </div>
        </div>
        <div class="stat-card sky">
          <div class="stat-icon-wrap">⭐</div>
          <div class="stat-info">
            <div class="stat-number">${avgCgpa}</div>
            <div class="stat-label">Avg CGPA</div>
          </div>
        </div>
      </div>

      <!-- Charts + Quick Links -->
      <div class="grid-2" style="margin-bottom:1.5rem;">

        <!-- Department Distribution Chart -->
        <div class="card">
          <div class="card-header">
            <div class="card-title">📊 Students by Department</div>
          </div>
          <div class="card-body">
            <div class="chart-wrap">
              <canvas id="deptChart"></canvas>
            </div>
          </div>
        </div>

        <!-- Quick Actions -->
        <div class="card">
          <div class="card-header">
            <div class="card-title">⚡ Quick Actions</div>
          </div>
          <div class="card-body" style="display:flex;flex-direction:column;gap:.85rem;">
            <a href="<%= ctx %>/students/add" class="btn btn-primary btn-lg">
              ➕ &nbsp;Add New Student
            </a>
            <a href="<%= ctx %>/students/list" class="btn btn-secondary btn-lg">
              📋 &nbsp;View All Students
            </a>
            <a href="<%= ctx %>/departments/list" class="btn btn-secondary btn-lg">
              🏛️ &nbsp;Manage Departments
            </a>
            <a href="<%= ctx %>/students/list?status=Active" class="btn btn-success btn-lg">
              ✅ &nbsp;Active Students
            </a>
          </div>
        </div>
      </div>

      <!-- Recent Students Table -->
      <div class="card">
        <div class="card-header">
          <div class="card-title">🕐 Recent Students</div>
          <a href="<%= ctx %>/students/list" class="btn btn-secondary btn-sm">View All →</a>
        </div>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>Student</th><th>Roll No.</th><th>Department</th>
                <th>Semester</th><th>CGPA</th><th>Status</th><th>Action</th>
              </tr>
            </thead>
            <tbody>
              <% if (recent != null && !recent.isEmpty()) {
                   int count = 0;
                   for (com.sms.model.Student s : recent) {
                     if (count++ >= 8) break;
                     double cgpa = s.getCgpa();
                     String cgpaCls = cgpa >= 8 ? "cgpa-high" : cgpa >= 6 ? "cgpa-mid" : "cgpa-low";
                     int pct = (int)(cgpa / 10.0 * 100);
                     String avClass = "Male".equals(s.getGender()) ? "" : "Female".equals(s.getGender()) ? " female" : " other";
              %>
              <tr>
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
                <td style="text-align:center"><strong>Sem <%= s.getSemester() %></strong></td>
                <td>
                  <div class="cgpa-wrap <%= cgpaCls %>">
                    <div class="cgpa-bar"><div class="cgpa-fill" style="width:<%= pct %>%"></div></div>
                    <div class="cgpa-val"><%= String.format("%.2f", cgpa) %></div>
                  </div>
                </td>
                <td>
                  <span class="badge badge-<%= s.getStatus().toLowerCase() %>">
                    <%= s.getStatus() %>
                  </span>
                </td>
                <td>
                  <a href="<%= ctx %>/students/view?id=<%= s.getId() %>" class="btn btn-secondary btn-sm">👁 View</a>
                </td>
              </tr>
              <% } } else { %>
              <tr><td colspan="7">
                <div class="empty-state" style="padding:2rem">
                  <div class="empty-state-icon">👨‍🎓</div>
                  <p>No students found.</p>
                </div>
              </td></tr>
              <% } %>
            </tbody>
          </table>
        </div>
      </div>

    </div><!-- /page-body -->
  </div><!-- /main-content -->
</div><!-- /app-shell -->

<script src="<%= ctx %>/assets/js/app.js"></script>
<script>
// Department distribution chart
const deptLabels = [<% if(deptStats!=null) for(String k:deptStats.keySet()) out.print("'"+k+"',"); %>];
const deptData   = [<% if(deptStats!=null) for(Integer v:deptStats.values()) out.print(v+","); %>];

new Chart(document.getElementById('deptChart'), {
  type: 'doughnut',
  data: {
    labels: deptLabels,
    datasets: [{
      data: deptData,
      backgroundColor: ['#0d9488','#8b5cf6','#f59e0b','#f43f5e','#0ea5e9','#10b981'],
      borderWidth: 2, borderColor: '#fff',
      hoverOffset: 6
    }]
  },
  options: {
    responsive: true, maintainAspectRatio: false,
    plugins: {
      legend: { position: 'bottom', labels: { padding: 16, font: { size: 11, family: 'Lato' } } }
    },
    cutout: '65%'
  }
});
</script>
</body>
</html>
