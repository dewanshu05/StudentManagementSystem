<%@ page language="java" contentType="text/html; charset=UTF-8" isErrorPage="true"%>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">
<title>500 — Server Error</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head><body style="display:flex;align-items:center;justify-content:center;min-height:100vh;background:#f0f4f8">
<div style="text-align:center">
  <div style="font-size:5rem;margin-bottom:1rem">⚠️</div>
  <h1 style="font-family:'DM Sans',sans-serif;font-size:2rem;color:#0f172a">Internal Server Error</h1>
  <p style="color:#64748b;margin:.5rem 0 1.5rem">Something went wrong. Please check the server logs.</p>
  <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">← Go to Dashboard</a>
</div></body></html>
