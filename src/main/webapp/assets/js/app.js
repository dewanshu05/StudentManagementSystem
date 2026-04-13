/* ── Student Management System — Global JS ────────────────── */

// Auto-dismiss alerts
document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('.alert[data-auto-dismiss]').forEach(el => {
    setTimeout(() => el.style.opacity = '0', 3500);
    setTimeout(() => el.remove(), 4000);
  });

  // Alert close buttons
  document.querySelectorAll('.alert-close').forEach(btn => {
    btn.addEventListener('click', () => btn.closest('.alert').remove());
  });

  // Confirm delete
  document.querySelectorAll('[data-confirm]').forEach(el => {
    el.addEventListener('click', e => {
      if (!confirm(el.dataset.confirm || 'Are you sure?')) e.preventDefault();
    });
  });

  // Active nav highlighting
  const currentPath = window.location.pathname;
  document.querySelectorAll('.nav-item').forEach(link => {
    if (link.href && currentPath.includes(link.getAttribute('href'))) {
      link.classList.add('active');
    }
  });
});

/* ── Dynamic Course Dropdown ─────────────────────────────── */
function loadCoursesByDept(deptId, selectedCourseId) {
  const courseSelect = document.getElementById('courseId');
  if (!courseSelect) return;

  courseSelect.innerHTML = '<option value="">Loading...</option>';
  courseSelect.disabled = true;

  if (!deptId) {
    courseSelect.innerHTML = '<option value="">-- Select Department First --</option>';
    courseSelect.disabled = true;
    return;
  }

  const ctx = document.querySelector('meta[name="ctx"]')?.content || '';
  fetch(`${ctx}/api/courses?deptId=${deptId}`)
    .then(r => r.json())
    .then(courses => {
      courseSelect.innerHTML = '<option value="">-- Select Course --</option>';
      courses.forEach(c => {
        const opt = document.createElement('option');
        opt.value = c.id;
        opt.text  = `${c.courseCode} — ${c.courseName}`;
        if (selectedCourseId && parseInt(selectedCourseId) === c.id) opt.selected = true;
        courseSelect.appendChild(opt);
      });
      courseSelect.disabled = false;
    })
    .catch(() => {
      courseSelect.innerHTML = '<option value="">Error loading courses</option>';
      courseSelect.disabled = false;
    });
}

/* ── Modal Helpers ───────────────────────────────────────── */
function openModal(id)  { document.getElementById(id)?.classList.add('open'); }
function closeModal(id) { document.getElementById(id)?.classList.remove('open'); }

// Close modal on overlay click
document.addEventListener('click', e => {
  if (e.target.classList.contains('modal-overlay')) {
    e.target.classList.remove('open');
  }
});

/* ── CGPA color helper ───────────────────────────────────── */
function cgpaClass(v) {
  if (v >= 8) return 'cgpa-high';
  if (v >= 6) return 'cgpa-mid';
  return 'cgpa-low';
}

/* ── Edit Department Modal ────────────────────────────────── */
function openEditDeptModal(id, name, code, hod) {
  document.getElementById('editDeptId').value   = id;
  document.getElementById('editDeptName').value = name;
  document.getElementById('editDeptCode').value = code;
  document.getElementById('editDeptHod').value  = hod;
  openModal('editDeptModal');
}

/* ── Delete Confirm Modal ─────────────────────────────────── */
function confirmDelete(url, message) {
  document.getElementById('deleteMessage').textContent = message || 'Are you sure you want to delete this record?';
  document.getElementById('deleteConfirmBtn').onclick  = () => { window.location.href = url; };
  openModal('deleteModal');
}
