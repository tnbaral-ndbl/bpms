<?php
require 'db_connection.php';

// Get the unique link from the URL
if (isset($_GET['link'])) {
    $unique_link = $_GET['link'];

    // Fetch the message
    $stmt = $conn->prepare("SELECT * FROM secure_messages WHERE unique_link = ? LIMIT 1");
    $stmt->execute([$unique_link]);
    $message_data = $stmt->fetch(PDO::FETCH_ASSOC);

    // Check if the link exists and is not expired
    if (!$message_data || $message_data['expiry_date'] < date('Y-m-d H:i:s')) {
        $error = "The link is invalid or has expired.";
    } else if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Check passphrase if required
        $passphrase = $_POST['passphrase'];
        if ($message_data['passphrase'] && $message_data['passphrase'] !== $passphrase) {
            $error = "Incorrect passphrase.";
        } else {
            $message = $message_data['message'];
        }
    }
} else {
    $error = "Invalid request.";
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Message</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h1 class="text-center text-uppercase">Secure <span class="text-danger">Share</span></h1>

    <!-- Display Error -->
    <?php if (isset($error)): ?>
        <div class="alert alert-danger"><?php echo htmlspecialchars($error); ?></div>
    <?php endif; ?>

    <!-- Display Message -->
    <?php if (isset($message)): ?>
        <div class="alert alert-success">Message: <?php echo htmlspecialchars($message); ?></div>
    <?php else: ?>
        <form method="POST">
            <div class="mb-3">
                <label for="passphrase" class="form-label">Passphrase (if required)</label>
                <input type="text" class="form-control" id="passphrase" name="passphrase" placeholder="Enter passphrase to view the message">
            </div>
            <button type="submit" class="btn btn-danger">View Message</button>
        </form>
    <?php endif; ?>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
