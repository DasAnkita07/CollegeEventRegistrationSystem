<%@ page import="java.sql.*" %>
<%@ page import="utils.DBConnection" %>

<%
    String eventName = request.getParameter("eventName");
    String eventDate = request.getParameter("eventDate");
    String venue = request.getParameter("venue");
    String description = request.getParameter("description");

    Connection con = null;
    PreparedStatement ps = null;

    try {
        con = DBConnection.getConnection();

        ps = con.prepareStatement(
            "INSERT INTO events (event_name, event_date, venue, description) VALUES (?, ?, ?, ?)"
        );

        ps.setString(1, eventName);
        ps.setDate(2, Date.valueOf(eventDate));
        ps.setString(3, venue);
        ps.setString(4, description);

        ps.executeUpdate();

        out.println("<script>alert('Event added successfully!'); window.location='adminDashboard.jsp';</script>");

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>