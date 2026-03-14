package dao;

import db.DBConnection;
import model.LeaveRequest;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LeaveDAO {

    // Apply for leave
    public boolean applyLeave(LeaveRequest leave) {
        String sql = "INSERT INTO leave_requests VALUES (seq_leave.NEXTVAL, ?, ?, TO_DATE(?, 'YYYY-MM-DD'), TO_DATE(?, 'YYYY-MM-DD'), ?, 'PENDING')";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, leave.getEmpId());
            ps.setString(2, leave.getLeaveType());
            ps.setString(3, leave.getFromDate());
            ps.setString(4, leave.getToDate());
            ps.setString(5, leave.getReason());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Apply leave error: " + e.getMessage());
            return false;
        }
    }

    // Get leaves by employee
    public List<LeaveRequest> getLeavesByEmployee(int empId) {
        List<LeaveRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM leave_requests WHERE emp_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, empId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new LeaveRequest(
                    rs.getInt("leave_id"),
                    rs.getInt("emp_id"),
                    rs.getString("leave_type"),
                    rs.getString("from_date"),
                    rs.getString("to_date"),
                    rs.getString("reason"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Get leaves error: " + e.getMessage());
        }
        return list;
    }

    // Get all leaves (for admin)
    public List<LeaveRequest> getAllLeaves() {
        List<LeaveRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM leave_requests";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new LeaveRequest(
                    rs.getInt("leave_id"),
                    rs.getInt("emp_id"),
                    rs.getString("leave_type"),
                    rs.getString("from_date"),
                    rs.getString("to_date"),
                    rs.getString("reason"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Get all leaves error: " + e.getMessage());
        }
        return list;
    }

    // Update leave status (admin approve/reject)
    public boolean updateLeaveStatus(int leaveId, String status) {
        String sql = "UPDATE leave_requests SET status=? WHERE leave_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, leaveId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Update status error: " + e.getMessage());
            return false;
        }
    }
}
