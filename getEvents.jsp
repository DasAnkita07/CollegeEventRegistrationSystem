<%@ page import="utils.DBConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.util.*" %>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = DBConnection.getConnection();

        ps = con.prepareStatement("SELECT * FROM events ORDER BY event_id");
        rs = ps.executeQuery();

        while (rs.next()) {
%>

            <div class="event-card">
                <h2><%= rs.getString("event_name") %></h2>
                <p><strong>Date:</strong> <%= rs.getDate("event_date") %></p>
                <p><strong>Venue:</strong> <%= rs.getString("venue") %></p>
                <p><%= rs.getString("description") %></p>

            </div>

<%
        }

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>