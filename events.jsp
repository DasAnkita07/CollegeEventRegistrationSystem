<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Events | Campus Fest</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="logo">CAMPUS FEST</div>

        <ul class="nav-links">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="events.jsp">Events</a></li>
        </ul>

        <a href="adminLogin.jsp" class="login-btn">ADMIN LOGIN</a>
    </nav>

    <!-- Events Section -->
    <section class="events-section">

        <h1>EXPLORE EVENTS</h1>
        <p class="events-subtitle">
            Find your passion. Showcase your talent. Be part of the celebration.
        </p>

        <div class="event-container">
            <jsp:include page="getEvents.jsp" />
        </div>

        <div style="text-align: center; margin: 40px 0;">
            <a href="registration.jsp" class="event-btn">REGISTER FOR AN EVENT</a>
        </div>

    </section>

</body>
</html>