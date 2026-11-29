<%@ page import="java.sql.*" %>
<%@ page import="utils.DBConnection" %>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Registrations | CAMPUS FEST</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <h2>CAMPUS FEST</h2>
    <a href="adminDashboard.jsp">Dashboard</a>
</nav>

<section class="events-section">
    <h1>REGISTERED STUDENTS</h1>

    <div class="event-container">

<%
    try {
        con = DBConnection.getConnection();

        ps = con.prepareStatement(
            "SELECT r.student_name, r.roll_number, r.department, r.email, e.event_name " +
            "FROM registrations r JOIN events e ON r.event_id = e.event_id " +
            "ORDER BY r.registration_id"
        );

        rs = ps.executeQuery();

        while (rs.next()) {
%>

        <div class="event-card">
            <h2><%= rs.getString("student_name") %></h2>
            <p><strong>Roll Number:</strong> <%= rs.getString("roll_number") %></p>
            <p><strong>Department:</strong> <%= rs.getString("department") %></p>
            <p><strong>Email:</strong> <%= rs.getString("email") %></p>
            <p><strong>Event:</strong> <%= rs.getString("event_name") %></p>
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

    </div>
</section>

</body>
</html>