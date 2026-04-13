<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <% if (session.getAttribute("adminUser") !=null) { response.sendRedirect(request.getContextPath() + "/dashboard" );
    return; } String error=(String) request.getAttribute("error"); String success=(String)
    request.getAttribute("success"); String activeForm=(String) request.getAttribute("activeForm"); if (activeForm==null
    || activeForm.isBlank()) activeForm="signin" ; boolean showSignup="signup" .equalsIgnoreCase(activeForm); String
    signupFullName=(String) request.getAttribute("fullName"); String signupUsername=(String)
    request.getAttribute("username"); String signupEmail=(String) request.getAttribute("email"); %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Login — Student Management System</title>
      <link rel="preconnect" href="https://fonts.googleapis.com">
      <link
        href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;600;700&family=Lato:wght@400;700&display=swap"
        rel="stylesheet">
      <style>
        *,
        *::before,
        *::after {
          box-sizing: border-box;
          margin: 0;
          padding: 0;
        }

        :root {
          --navy: #0f172a;
          --teal: #0d9488;
          --teal-l: #14b8a6;
          --rose: #f43f5e;
          --border: #e2e8f0;
          --text: #0f172a;
          --muted: #64748b;
        }

        body {
          font-family: 'Lato', sans-serif;
          background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #0f3460 100%);
          min-height: 100vh;
          display: flex;
          align-items: center;
          justify-content: center;
          padding: 1rem;
          position: relative;
          overflow: hidden;
        }

        body::before {
          content: '';
          position: absolute;
          inset: 0;
          background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%2314b8a6' fill-opacity='0.04'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
          opacity: .5;
        }

        .login-card {
          background: #fff;
          border-radius: 24px;
          width: 100%;
          max-width: 420px;
          box-shadow: 0 32px 80px rgba(0, 0, 0, .3);
          overflow: hidden;
          position: relative;
          z-index: 1;
          animation: slideUp .4s ease-out;
        }

        @keyframes slideUp {
          from {
            opacity: 0;
            transform: translateY(20px);
          }

          to {
            opacity: 1;
            transform: translateY(0);
          }
        }

        .login-header {
          background: linear-gradient(135deg, var(--navy) 0%, #1e3a5f 100%);
          padding: 2.5rem 2rem 2rem;
          text-align: center;
          position: relative;
        }

        .login-header::after {
          content: '';
          position: absolute;
          bottom: -1px;
          left: 0;
          right: 0;
          height: 40px;
          background: #fff;
          clip-path: ellipse(55% 100% at 50% 100%);
        }

        .login-logo {
          width: 64px;
          height: 64px;
          border-radius: 18px;
          background: linear-gradient(135deg, var(--teal), var(--teal-l));
          display: flex;
          align-items: center;
          justify-content: center;
          font-size: 1.8rem;
          margin: 0 auto 1rem;
          box-shadow: 0 8px 24px rgba(13, 148, 136, .4);
        }

        .login-title {
          font-family: 'DM Sans', sans-serif;
          font-size: 1.3rem;
          font-weight: 700;
          color: #fff;
          margin-bottom: .3rem;
        }

        .login-sub {
          font-size: .82rem;
          color: rgba(255, 255, 255, .55);
        }

        .login-body {
          padding: 2rem;
        }

        .form-switch {
          display: grid;
          grid-template-columns: 1fr 1fr;
          border: 1px solid var(--border);
          border-radius: 10px;
          background: #f8fafc;
          margin-bottom: 1rem;
          padding: .2rem;
        }

        .switch-btn {
          border: none;
          background: transparent;
          padding: .55rem .4rem;
          border-radius: 8px;
          font-family: 'DM Sans', sans-serif;
          font-size: .85rem;
          font-weight: 700;
          color: var(--muted);
          cursor: pointer;
          transition: all .2s;
        }

        .switch-btn.active {
          color: #fff;
          background: linear-gradient(135deg, var(--teal) 0%, var(--teal-l) 100%);
          box-shadow: 0 3px 12px rgba(13, 148, 136, .3);
        }

        .form-group {
          margin-bottom: 1.1rem;
        }

        .form-label {
          display: block;
          font-size: .75rem;
          font-weight: 700;
          color: var(--muted);
          margin-bottom: .4rem;
          text-transform: uppercase;
          letter-spacing: .5px;
        }

        .input-wrap {
          position: relative;
        }

        .input-icon {
          position: absolute;
          left: .9rem;
          top: 50%;
          transform: translateY(-50%);
          color: #94a3b8;
          font-size: .95rem;
        }

        .form-input {
          width: 100%;
          padding: .7rem .9rem .7rem 2.6rem;
          border: 1.5px solid var(--border);
          border-radius: 10px;
          font-size: .9rem;
          color: var(--text);
          outline: none;
          transition: all .2s;
          font-family: 'Lato', sans-serif;
          background: #f8fafc;
        }

        .form-input:focus {
          border-color: var(--teal);
          background: #fff;
          box-shadow: 0 0 0 3px rgba(13, 148, 136, .12);
        }

        .btn-login {
          width: 100%;
          padding: .8rem;
          background: linear-gradient(135deg, var(--teal) 0%, var(--teal-l) 100%);
          color: #fff;
          border: none;
          border-radius: 10px;
          font-family: 'DM Sans', sans-serif;
          font-size: .95rem;
          font-weight: 700;
          cursor: pointer;
          transition: all .2s;
          box-shadow: 0 4px 16px rgba(13, 148, 136, .35);
          margin-top: .5rem;
        }

        .btn-login:hover {
          filter: brightness(1.08);
          transform: translateY(-1px);
        }

        .btn-login:active {
          transform: translateY(0);
        }

        .alert-error {
          background: #fff1f2;
          color: #be123c;
          border: 1px solid #fecdd3;
          border-radius: 8px;
          padding: .75rem 1rem;
          margin-bottom: 1rem;
          font-size: .875rem;
          display: flex;
          align-items: center;
          gap: .6rem;
        }

        .alert-success {
          background: #f0fdf4;
          color: #166534;
          border: 1px solid #bbf7d0;
          border-radius: 8px;
          padding: .75rem 1rem;
          margin-bottom: 1rem;
          font-size: .875rem;
          display: flex;
          align-items: center;
          gap: .6rem;
        }

        .auth-form {
          display: none;
        }

        .auth-form.active {
          display: block;
        }

        .demo-box {
          margin-top: 1.5rem;
          padding: 1rem;
          background: #f0fdf4;
          border: 1px solid #bbf7d0;
          border-radius: 10px;
          font-size: .8rem;
        }

        .demo-box strong {
          color: #15803d;
        }

        .demo-row {
          display: flex;
          justify-content: space-between;
          margin-top: .3rem;
          color: #374151;
        }

        .login-footer {
          text-align: center;
          padding: 1rem;
          font-size: .75rem;
          color: var(--muted);
          border-top: 1px solid var(--border);
          background: #f8fafc;
        }
      </style>
    </head>

    <body>

      <div class="login-card">
        <div class="login-header">
          <div class="login-logo">🎓</div>
          <div class="login-title">Student Management System</div>
          <div class="login-sub">College Administration Portal</div>
        </div>

        <div class="login-body">
          <div class="form-switch">
            <button id="signinTab" class="switch-btn <%= showSignup ? "" : " active" %>" type="button"
              onclick="showForm('signin')">Sign In</button>
            <button id="signupTab" class="switch-btn <%= showSignup ? " active" : "" %>" type="button"
              onclick="showForm('signup')">Sign Up</button>
          </div>

          <% if (error !=null) { %>
            <div class="alert-error">⚠️ <%= error %>
            </div>
            <% } %>
              <% if (success !=null) { %>
                <div class="alert-success">✅ <%= success %>
                </div>
                <% } %>

                  <form id="signinForm" class="auth-form <%= showSignup ? "" : " active" %>"
                    action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group">
                      <label class="form-label">Username or Email</label>
                      <div class="input-wrap">
                        <span class="input-icon">👤</span>
                        <input class="form-input" type="text" name="username" placeholder="admin" required autofocus
                          value="<%= request.getParameter(" username") !=null ? request.getParameter("username") : ""
                          %>">
                      </div>
                    </div>
                    <div class="form-group">
                      <label class="form-label">Password</label>
                      <div class="input-wrap">
                        <span class="input-icon">🔒</span>
                        <input class="form-input" type="password" name="password" placeholder="••••••••" required>
                      </div>
                    </div>
                    <button class="btn-login" type="submit">Sign In →</button>
                  </form>

                  <form id="signupForm" class="auth-form <%= showSignup ? " active" : "" %>"
                    action="${pageContext.request.contextPath}/signup" method="post">
                    <div class="form-group">
                      <label class="form-label">Full Name</label>
                      <div class="input-wrap">
                        <span class="input-icon">📝</span>
                        <input class="form-input" type="text" name="fullName" placeholder="Your full name" required
                          value="<%= signupFullName != null ? signupFullName : "" %>">
                      </div>
                    </div>
                    <div class="form-group">
                      <label class="form-label">Username</label>
                      <div class="input-wrap">
                        <span class="input-icon">👤</span>
                        <input class="form-input" type="text" name="username" placeholder="john.staff" required
                          value="<%= signupUsername != null ? signupUsername : "" %>">
                      </div>
                    </div>
                    <div class="form-group">
                      <label class="form-label">Email</label>
                      <div class="input-wrap">
                        <span class="input-icon">✉️</span>
                        <input class="form-input" type="email" name="email" placeholder="name@sms.com" required
                          value="<%= signupEmail != null ? signupEmail : "" %>">
                      </div>
                    </div>
                    <div class="form-group">
                      <label class="form-label">Password</label>
                      <div class="input-wrap">
                        <span class="input-icon">🔒</span>
                        <input class="form-input" type="password" name="password" placeholder="Minimum 6 characters"
                          required>
                      </div>
                    </div>
                    <div class="form-group">
                      <label class="form-label">Confirm Password</label>
                      <div class="input-wrap">
                        <span class="input-icon">🔐</span>
                        <input class="form-input" type="password" name="confirmPassword" placeholder="Re-enter password"
                          required>
                      </div>
                    </div>
                    <button class="btn-login" type="submit">Create Account →</button>
                  </form>

                  <div class="demo-box">
                    <strong>Demo Credentials</strong>
                    <div class="demo-row"><span>Admin:</span><span>admin / Admin@123</span></div>
                    <div class="demo-row"><span>Staff:</span><span>staff1 / Staff@123</span></div>
                  </div>
        </div>

        <div class="login-footer">
          © 2024 Student Management System &mdash; College Project
        </div>
      </div>

      <script>
        function showForm(mode) {
          const signInForm = document.getElementById('signinForm');
          const signUpForm = document.getElementById('signupForm');
          const signInTab = document.getElementById('signinTab');
          const signUpTab = document.getElementById('signupTab');

          if (mode === 'signup') {
            signUpForm.classList.add('active');
            signInForm.classList.remove('active');
            signUpTab.classList.add('active');
            signInTab.classList.remove('active');
          } else {
            signInForm.classList.add('active');
            signUpForm.classList.remove('active');
            signInTab.classList.add('active');
            signUpTab.classList.remove('active');
          }
        }
      </script>

    </body>

    </html>