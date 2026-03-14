# 🏢 Employee Leave Management System

A full-stack web application built using **Java Servlets, JSP, JDBC, and Oracle SQL** that allows employees to apply for leaves and admins to approve or reject them.

---

## 🛠️ Tech Stack

| Technology | Usage |
|---|---|
| Java Servlets | Backend request handling |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| Oracle SQL | Data storage |
| HTML & CSS | Frontend styling |
| Apache Tomcat | Web server |
| Git & GitHub | Version control |

---

## 📁 Project Structure
```
EmployeeLeaveSystem/
├── src/main/java/
│   ├── db/
│   │   └── DBConnection.java        # Oracle DB connection
│   ├── model/
│   │   ├── Employee.java            # Employee entity
│   │   └── LeaveRequest.java        # Leave request entity
│   ├── dao/
│   │   ├── EmployeeDAO.java         # Employee DB operations
│   │   └── LeaveDAO.java            # Leave DB operations
│   ├── servlet/
│   │   ├── LoginServlet.java        # Handles login
│   │   ├── LeaveApplyServlet.java   # Handles leave application
│   │   └── AdminServlet.java        # Handles admin actions
│   └── filter/
│       └── AuthFilter.java          # Session authentication filter
├── webapp/
│   ├── login.jsp                    # Login page
│   ├── employee-dashboard.jsp       # Employee dashboard
│   ├── apply-leave.jsp              # Apply for leave page
│   ├── admin-dashboard.jsp          # Admin dashboard
│   └── logout.jsp                   # Logout handler
└── WEB-INF/
    └── web.xml                      # Servlet & filter mappings
```

---

## ⚙️ Features

### Employee
- ✅ Secure login with session management
- ✅ View personal leave request history
- ✅ Apply for different types of leaves
- ✅ Real-time status tracking (Pending/Approved/Rejected)

### Admin
- ✅ View all employee leave requests
- ✅ Approve or Reject leave requests
- ✅ Secure admin-only access

### Security
- ✅ Filter-based authentication on all pages
- ✅ Session management
- ✅ Role-based access (Employee vs Admin)

---

## 🚀 How to Run

### Prerequisites
- Java JDK 8 or above
- Apache Tomcat 10+
- Oracle Database (XE or higher)
- Oracle JDBC Driver (`ojdbc8.jar`)
- Eclipse IDE (Java EE)

### Database Setup
Run these SQL queries in Oracle SQL:
```sql
CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(100),
    email VARCHAR2(100),
    password VARCHAR2(50),
    role VARCHAR2(10)
);

CREATE TABLE leave_requests (
    leave_id NUMBER PRIMARY KEY,
    emp_id NUMBER,
    leave_type VARCHAR2(50),
    from_date DATE,
    to_date DATE,
    reason VARCHAR2(255),
    status VARCHAR2(20) DEFAULT 'PENDING',
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE SEQUENCE seq_leave START WITH 1 INCREMENT BY 1;

INSERT INTO employees VALUES (1, 'Admin', 'admin@company.com', 'admin123', 'ADMIN');
INSERT INTO employees VALUES (2, 'Your Name', 'employee@company.com', 'emp123', 'EMPLOYEE');
COMMIT;
```

### Steps
1. Clone the repository
```bash
   git clone https://github.com/vemulahemanth/employee-leave-management-system.git
```
2. Open in Eclipse → Import → Existing Projects into Workspace
3. Add `ojdbc8.jar` to Build Path
4. Add Apache Tomcat as Server Runtime
5. Update DB credentials in `DBConnection.java`
6. Right click project → Run As → Run on Server

---

## 💻 Sample Screenshots

### Login Page
- Clean login form with email and password
- Error message on invalid credentials

### Employee Dashboard
- Welcome message with employee name
- Leave history table with status
- Apply for Leave button

### Admin Dashboard
- All employee leave requests
- Approve and Reject buttons for pending requests

---

## 👨‍💻 Author

**Hemanth Vemula**
Java Backend Developer
📧 vemulahemanth194509@gmail.com
🔗 [LinkedIn](https://linkedin.com/in/vemula-hemanth)
⌨ [GitHub](https://github.com/vemulahemanth)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
