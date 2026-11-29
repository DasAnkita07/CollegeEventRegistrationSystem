<!DOCTYPE html>
<html>
<head>
    <title>Add Event | CAMPUS FEST</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <h2>CAMPUS FEST</h2>
    <a href="adminDashboard.jsp">Dashboard</a>
</nav>

<section class="registration-section">
    <h1>ADD NEW EVENT</h1>

    <form action="saveEvent.jsp" method="POST">

        <label>Event Name</label>
        <input type="text" name="eventName" required>

        <label>Event Date</label>
        <input type="date" name="eventDate" required>

        <label>Venue</label>
        <input type="text" name="venue" required>

        <label>Description</label>
        <textarea name="description" rows="4" required></textarea>

        <button type="submit" class="event-btn">ADD EVENT</button>

    </form>
</section>

</body>
</html>