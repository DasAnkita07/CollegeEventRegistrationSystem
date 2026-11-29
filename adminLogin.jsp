<!DOCTYPE html>
<html>
<head>
    <title>Admin Login | CAMPUS FEST</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <h2>CAMPUS FEST</h2>
        <a href="index.jsp">Home</a>
    </nav>

    <section class="registration-section">
        <h1>ADMIN LOGIN</h1>

        <form action="admin.jsp" method="POST">
            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit" class="event-btn">LOGIN</button>
        </form>
    </section>

</body>
</html>