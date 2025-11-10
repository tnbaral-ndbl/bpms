<?php
session_start();

// Generate CSRF token if not already set
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            background: linear-gradient(to bottom, #0f1f47, #1e3d70);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        .login-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 30px;
            width: 350px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
            text-align: center;
            backdrop-filter: blur(10px);
        }

        .login-card h3 {
            color: white;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            height: 50px;
        }

        .form-control:focus {
            background: rgba(255, 255, 255, 0.3);
            border: none;
            box-shadow: 0 0 5px #00aaff;
        }

        .form-label {
            color: white;
        }

        .btn-primary {
            background: #00aaff;
            border: none;
            width: 100%;
            height: 50px;
            margin-top: 20px;
            font-size: 16px;
            font-weight: bold;
        }

        .btn-primary:hover {
            background: #0088cc;
        }

        .forgot-password {
            color: #b5c8f0;
            font-size: 14px;
            margin-top: 15px;
        }

        .forgot-password:hover {
            text-decoration: underline;
        }

        .remember-me {
            color: white;
        }

        .btn-register {
            background: #28a745;
            border: none;
            width: 100%;
            height: 50px;
            margin-top: 15px;
            font-size: 16px;
            font-weight: bold;
        }

        .btn-register:hover {
            background: #218838;
        }
    </style>
</head>
<body>
    <div class="login-card">
        <h3 class="text-center mb-4">User Login</h3>

        <?php if (!empty($_SESSION['error'])): ?>
            <div class="alert alert-danger" role="alert">
                <?php echo htmlspecialchars($_SESSION['error']); ?>
            </div>
            <?php unset($_SESSION['error']); ?>
        <?php endif; ?>

        <form action="login_process.php" method="POST" autocomplete="off">
            <!-- CSRF Token -->
            <input type="hidden" name="csrf_token" value="<?php echo htmlspecialchars($_SESSION['csrf_token']); ?>">

            <div class="mb-3">
                <label for="username" class="form-label">Username or Email</label>
                <input type="text" class="form-control" id="username" name="username" required autofocus>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required>
            </div>

            <button type="submit" class="btn btn-primary w-100">Login</button>
        </form>

        <!-- Register Link -->
        <a href="./pages/register.php" class="btn btn-outline-secondary btn-register">Register</a>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>