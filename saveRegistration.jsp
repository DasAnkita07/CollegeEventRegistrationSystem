<%@ page import="java.sql.*" %>
<%@ page import="utils.DBConnection" %>

<%
    String name = request.getParameter("name");
    String roll = request.getParameter("roll");
    String department = request.getParameter("department");
    String email = request.getParameter("email");
    String eventName = request.getParameter("event");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = DBConnection.getConnection();

        ps = con.prepareStatement(
            "SELECT event_id FROM events WHERE event_name = ?"
        );
        ps.setString(1, eventName);
        rs = ps.executeQuery();

        if (rs.next()) {
            int eventId = rs.getInt("event_id");

            rs.close();
            ps.close();

            ps = con.prepareStatement(
                "INSERT INTO registrations (student_name, roll_number, department, email, event_id) VALUES (?, ?, ?, ?, ?)"
            );

            ps.setString(1, name);
            ps.setString(2, roll);
            ps.setString(3, department);
            ps.setString(4, email);
            ps.setInt(5, eventId);

            ps.executeUpdate();

            response.sendRedirect("confirmation.jsp");
        } else {
            out.println("Selected event not found.");
        }

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>