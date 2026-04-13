╔══════════════════════════════════════════════════════════════════════╗
║       STUDENT MANAGEMENT SYSTEM — COMPLETE SETUP GUIDE              ║
║       Java + JSP + MySQL + Tomcat 11 + VS Code                       ║
╚══════════════════════════════════════════════════════════════════════╝

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  QUICK CHECKLIST — Do These IN ORDER
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  [1] Install required software
  [2] Install VS Code extensions
  [3] Run SQL in MySQL Workbench
  [4] Set your MySQL password in DBConnection.java
  [5] Open project in VS Code
  [6] Build with Maven (mvn clean package)
  [7] Deploy WAR to Tomcat
  [8] Open browser → localhost:8080/StudentManagementSystem/

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 1 — Software You Need
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ✅ JDK 17+         → https://adoptium.net  (choose Temurin 17)
  ✅ Maven 3.8+       → https://maven.apache.org/download.cgi
  ✅ Tomcat 11        → You already have this
  ✅ MySQL Workbench  → You already have this
  ✅ VS Code          → https://code.visualstudio.com

  → After installing JDK and Maven, open CMD/Terminal and verify:

      java -version         ← should say 17+
      mvn -version          ← should show Maven 3.8+

  → If "mvn" is not recognized, add Maven to your PATH:
      Windows: System Properties → Environment Variables → Path → Add C:\apache-maven-3.x.x\bin
      Mac/Linux: Add   export PATH=$PATH:/opt/maven/bin   to ~/.bashrc

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 2 — VS Code Extensions to Install
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Open VS Code → Press Ctrl+Shift+X → Search and install:

  1. "Extension Pack for Java"     by Microsoft   ← REQUIRED
  2. "Tomcat for Java"             by Wei Shen    ← REQUIRED
  3. "XML"                         by Red Hat
  4. "Maven for Java"              by Microsoft

  After installing, RESTART VS Code.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 3 — Set Up Database (MySQL Workbench)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  1. Open MySQL Workbench
  2. Click on your local connection (e.g. "Local instance MySQL80")
  3. Go to: File → Open SQL Script
  4. Navigate to the project folder → sql → open "setup.sql"
  5. Press Ctrl+Shift+Enter  (or click the ⚡ lightning bolt "Execute All")
  6. You should see at the bottom:
        "Database setup complete! You can now run the application."
  7. In the Schemas panel (left side), right-click → Refresh All
     You will now see "student_management_db" with tables inside.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 4 — Set Your MySQL Password  ⚠️ IMPORTANT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Open this file in VS Code:
    src/main/java/com/sms/util/DBConnection.java

  Find these lines (around line 12-13):
    private static final String DB_USER     = "root";
    private static final String DB_PASSWORD = "root";

  Change "root" (password) to YOUR actual MySQL password.
  If your MySQL username is different, change that too.

  Save the file (Ctrl+S).

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 5 — Open Project in VS Code
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  1. Open VS Code
  2. File → Open Folder
  3. Select the "StudentManagementSystem" folder
  4. VS Code will detect the Maven project (bottom-right shows loading)
  5. When prompted "Do you want to import Maven project?" → Click YES
  6. Wait for the Java Language Server to start (progress bar at bottom)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 6 — Build the Project (Creates WAR file)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Method A — Terminal (Recommended):
  -----------------------------------
  1. In VS Code, press Ctrl+` (backtick) to open Terminal
  2. Make sure terminal shows the StudentManagementSystem folder path
  3. Type this command and press Enter:

       mvn clean package

  4. Watch the output — wait for it to finish
  5. You should see:
       [INFO] BUILD SUCCESS
       [INFO] BUILD: .../target/StudentManagementSystem.war

  If you see "BUILD FAILURE":
  → Make sure you have internet connection (Maven downloads dependencies)
  → Make sure Java 17 is installed correctly (java -version)

  Method B — Maven Sidebar in VS Code:
  --------------------------------------
  1. Click the "M" Maven icon in the left sidebar
  2. Expand StudentManagementSystem → Lifecycle
  3. Double-click "clean"   (wait for it to finish)
  4. Double-click "package" (wait — this creates the WAR)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 7 — Add Tomcat to VS Code + Deploy
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  PART A — Add Tomcat Server:
  ----------------------------
  1. Press Ctrl+Shift+P  (opens command palette)
  2. Type:  Tomcat: Add Tomcat Server
  3. Press Enter
  4. Browse to your Tomcat 11 folder
     (e.g. C:\apache-tomcat-11.0.x  or  /opt/tomcat11)
  5. Click "Select Tomcat Directory"
  6. Tomcat now appears in the TOMCAT SERVERS panel on the left

  PART B — Deploy and Run:
  -------------------------
  Option 1 — Right-click on WAR file:
    1. In VS Code Explorer, find:  target/StudentManagementSystem.war
    2. Right-click it
    3. Select "Run on Tomcat Server"
    4. Choose your Tomcat 11 server
    5. Browser opens automatically! ✅

  Option 2 — Copy WAR manually:
    1. Copy:  target/StudentManagementSystem.war
    2. Paste into:  apache-tomcat-11.0.x/webapps/
    3. In VS Code Tomcat panel, right-click your server → Start
    4. Open browser: http://localhost:8080/StudentManagementSystem/

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  STEP 8 — Open the Application
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Open your browser and go to:
  ➜  http://localhost:8080/StudentManagementSystem/

  You should see the Login Page! 🎉

  ┌─────────────────────────────────────┐
  │  DEMO CREDENTIALS                   │
  │  Admin:  admin  /  Admin@123        │
  │  Staff:  staff1 /  Staff@123        │
  └─────────────────────────────────────┘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  FEATURES OF THE SYSTEM
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  📊 Dashboard
    • Live statistics (total, active, graduated, inactive students)
    • Department distribution doughnut chart (Chart.js)
    • Average CGPA display
    • Recent students table

  👨‍🎓 Student Management (Full CRUD)
    • Add new student with complete details
    • Edit existing student records
    • Delete student with confirmation modal
    • View detailed student profile page
    • Search by name / roll number / email
    • Filter by department and status
    • CGPA progress bar visualization
    • Student avatar with initials + gender color coding

  🏛️ Department Management
    • Add / Edit / Delete departments
    • Visual department cards + table view
    • Student count per department
    • HOD (Head of Department) tracking

  📚 Courses
    • Linked to departments
    • Dynamic course dropdown (loads via AJAX when dept changes)

  🔐 Authentication
    • Secure login page
    • Session management
    • Auth filter protects all pages
    • Logout

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  PROJECT STRUCTURE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  StudentManagementSystem/
  ├── pom.xml                           ← Maven config (downloads MySQL driver)
  ├── sql/setup.sql                     ← Run this in MySQL Workbench
  ├── HOW_TO_RUN.md                     ← This file
  └── src/main/
      ├── java/com/sms/
      │   ├── util/DBConnection.java    ← Change DB password here
      │   ├── model/                    ← Student, Department, Course, AdminUser
      │   ├── dao/                      ← All SQL queries (StudentDAO, etc.)
      │   ├── servlet/                  ← HTTP request handlers
      │   └── filter/AuthFilter.java    ← Protects all pages (auto login check)
      └── webapp/
          ├── index.jsp                 ← Login page
          ├── assets/css/style.css      ← All styling
          ├── assets/js/app.js          ← Frontend JavaScript
          └── WEB-INF/
              ├── web.xml               ← Tomcat configuration
              └── views/               ← All JSP pages
                  ├── dashboard.jsp
                  ├── includes/sidebar.jsp
                  ├── students/         ← list.jsp, form.jsp, view.jsp
                  ├── departments/      ← list.jsp
                  └── error/            ← 404.jsp, 500.jsp

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  COMMON ERRORS AND FIXES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  ❌ "Access denied for user 'root'@'localhost'"
  → Open DBConnection.java → Fix the DB_PASSWORD field.

  ❌ "Communications link failure"
  → MySQL is not running. Open MySQL Workbench → connect.
    Or: Windows Services → Start MySQL80 service.

  ❌ BUILD FAILURE - "package does not exist"
  → Check internet connection. Run: mvn clean package -U

  ❌ Port 8080 already in use
  → Open apache-tomcat-11.0.x/conf/server.xml
    Change: port="8080"  to  port="8081"
    Access: http://localhost:8081/StudentManagementSystem/

  ❌ 404 Not Found
  → WAR not deployed. Check webapps/ folder for StudentManagementSystem/
    Also make sure Tomcat is started.

  ❌ HTTP 500 / NullPointerException
  → DB connection failed. Check DBConnection.java password.
    Check Tomcat logs in: apache-tomcat-11.0.x/logs/catalina.out

  ❌ Changes not reflecting after edit
  → Re-run: mvn clean package
    Then re-deploy the WAR file and restart Tomcat.

  ❌ "mvn is not recognized"
  → Maven is not in PATH. Add Maven's bin folder to system PATH.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  HOW DATA FLOWS (Example: Add Student)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  User fills form (form.jsp)
         ↓  POST /students/add
  StudentServlet.doPost()
         ↓  Validates roll number + email uniqueness
         ↓  Calls StudentDAO.addStudent()
         ↓  SQL: INSERT INTO students ...
  MySQL Database ← data saved
         ↓
  redirect to /students/list?success=...
  list.jsp shows success message ✅

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  QUICK COMMANDS REFERENCE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Build project:          mvn clean package
  Build + skip tests:     mvn clean package -DskipTests
  Force re-download deps: mvn clean package -U
  App URL:                http://localhost:8080/StudentManagementSystem/
  DB name:                student_management_db
  DB config file:         src/main/java/com/sms/util/DBConnection.java

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Good luck with your college project! 🎓
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
