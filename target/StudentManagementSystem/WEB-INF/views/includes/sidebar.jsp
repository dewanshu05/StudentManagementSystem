<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ page import="com.sms.model.AdminUser" %>
    <% AdminUser currentAdmin=(AdminUser) session.getAttribute("adminUser"); String adminName=currentAdmin !=null ?
      currentAdmin.getFullName() : "Admin" ; String adminRole=currentAdmin !=null ? currentAdmin.getRole() : "" ; String
      adminInitials=currentAdmin !=null ? currentAdmin.getInitials() : "A" ; String uri=request.getRequestURI(); %>
      <aside class="sidebar">

        <!-- Brand -->
        <div class="sidebar-brand">
          <div class="brand-icon">🎓</div>
          <div class="brand-text">
            <div class="brand-title">SMS Portal</div>
            <div class="brand-sub">Management System</div>
          </div>
        </div>

        <!-- Navigation -->
        <nav class="sidebar-nav">

          <div class="nav-section-title">Main</div>

          <a href="<%= ctx %>/dashboard" class="nav-item <%= uri.contains(" /dashboard") ? "active" : "" %>">
            <span class="nav-icon">📊</span>
            <span>Dashboard</span>
          </a>

          <a href="<%= ctx %>/students/list" class="nav-item <%= uri.contains(" /students") ? "active" : "" %>">
            <span class="nav-icon">👨‍🎓</span>
            <span>Students</span>
          </a>

          <div class="nav-section-title">Academics</div>

          <a href="<%= ctx %>/departments/list" class="nav-item <%= uri.contains(" /departments") ? "active" : "" %>">
            <span class="nav-icon">🏛️</span>
            <span>Departments</span>
          </a>

          <div class="nav-section-title">System</div>

          <a href="<%= ctx %>/logout" class="nav-item">
            <span class="nav-icon">🚪</span>
            <span>Logout</span>
          </a>

        </nav>

        <!-- Admin Profile Footer -->
        <div class="sidebar-footer">
          <div class="admin-profile">
            <div class="avatar">
              <%= adminInitials %>
            </div>
            <div class="admin-info">
              <div class="admin-name">
                <%= adminName %>
              </div>
              <div class="admin-role">
                <%= adminRole %>
              </div>
            </div>
          </div>
        </div>

      </aside>