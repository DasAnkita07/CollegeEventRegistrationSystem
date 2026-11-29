<%@ page import="java.sql.*" %>
<%@ page import="utils.DBConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Registration | Campus Fest</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/validation.js" defer></script>
</head>
<body>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="logo">CAMPUS FEST</div>

        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="events.jsp">Events</a></li>
        </ul>
    </nav>

    <!-- Registration Form -->
    <section class="registration-section">

        <h1>EVENT REGISTRATION</h1>
        <p>Fill in your details to participate in the event.</p>

        <form action="saveRegistration.jsp" method="POST" onsubmit="return validateForm()">

            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" required>

            <label for="roll">Roll Number</label>
            <input type="text" id="roll" name="roll" required>

            <label for="department">Department</label>
            <input type="text" id="department" name="department" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" required>

            <label for="event">Select Event</label>
            <select id="event" name="event" required>
                <option value="">-- Select an Event --</option>

                <%
                    Connection con = DBConnection.getConnection();
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT event_name FROM events ORDER BY event_id");

                    while (rs.next()) {
                %>
                    <option value="<%= rs.getString("event_name") %>">
                        <%= rs.getString("event_name") %>
                    </option>
                <%
                    }
                    rs.close();
                    st.close();
                    con.close();
                %>

            </select>

            <button type="submit" class="submit-btn">REGISTER</button>

        </form>

    </section>

</body>
</html>