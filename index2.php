<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
	<link href="../css/stylelogin.css" rel="stylesheet">

</head>
<body>
    <div class="login-container">
        <div class="login-box">
            <h1 class="title">NAKIVO<sup>®</sup><br>Backup & Replication</h1>
            <form action="authenticate.php" method="POST">
                <div class="input-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required>
                </div>
                <div class="input-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <div class="options">
                    <label>
                        <input type="checkbox" name="remember_me"> Remember me
                    </label>
                    <a href="#" class="forgot-password">Forgot the password?</a>
                </div>
                <button type="submit" class="login-btn">LOG IN</button>
            </form>
        </div>
        <footer>
            <p>NAKIVO | support@nakivo.com</p>
            <p>Powered by NAKIVO v11.0.0</p>
        </footer>
    </div>
</body>
</html>
