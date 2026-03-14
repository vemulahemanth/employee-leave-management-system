package model;

public class Employee {
    private int empId;
    private String empName;
    private String email;
    private String password;
    private String role;

    public Employee(int empId, String empName, String email, String password, String role) {
        this.empId = empId;
        this.empName = empName;
        this.email = email;
        this.password = password;
        this.role = role;
    }

    public int getEmpId() { return empId; }
    public String getEmpName() { return empName; }
    public String getEmail() { return email; }
    public String getPassword() { return password; }
    public String getRole() { return role; }
}
