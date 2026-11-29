<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if (("admin".equals(username) && "admin123".equals(password)) || "true".equals(request.getParameter("loggedIn"))) {
%>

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

        <br>

        <a href="viewRegistrations.jsp" class="event-btn">VIEW REGISTRATIONS</a>
        <a href="addEvent.jsp" class="event-btn">ADD EVENT</a>
    </section>

</body>
</html>

<%
    } else {
        out.println("<h2>Invalid username or password!</h2>");
        out.println("<a href='adminLogin.jsp'>Try Again</a>");
    }
%>