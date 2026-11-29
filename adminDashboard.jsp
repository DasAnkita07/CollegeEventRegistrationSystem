<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | CAMPUS FEST</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <h2>CAMPUS FEST</h2>
        <a href="index.jsp">Home</a>
    </nav>

    <section class="events-section">
        <h1>ADMIN DASHBOARD</h1>
        <p>Welcome, Administrator!</p>

        <%
            if ("success".equals(request.getParameter("message"))) {
        %>
            <p style="color: green;">Event added successfully!</p>
        <%
            }
        %>

        <br>

        <a href="viewRegistrations.jsp" class="event-btn">
            VIEW REGISTRATIONS
        </a>

        <a href="addEvent.jsp" class="event-btn">
            ADD EVENT
        </a>
    </section>

</body>
</html>