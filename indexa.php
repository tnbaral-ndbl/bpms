
<?php
session_start();
require 'db_connection.php';

// CSRF Token Generation
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if ($_POST['csrf_token'] !== $_SESSION['csrf_token']) {
        die("Invalid CSRF token.");
    }

    $message = $_POST['message'];
    $passphrase = $_POST['passphrase'] ?? null;
    $expiry_hours = (float)$_POST['expiry_days'];

    // Validate inputs
    if (empty($message)) {
        $error = "Message cannot be empty.";
    } elseif ($expiry_hours <= 0) {
        $error = "Invalid expiry duration.";
    } else {
        // Encryption key
        $encryption_key = "253c36830518a0e43b2df9c8ee9dc2e92d3c21bd2a360ded7ce1d2793230842d";
        $cipher_method = "AES-256-CBC";

        // Generate an initialization vector (IV)
        $iv_length = openssl_cipher_iv_length($cipher_method);
        $iv = openssl_random_pseudo_bytes($iv_length);

        // Encrypt the message
        $encrypted_message = openssl_encrypt($message, $cipher_method, hex2bin($encryption_key), 0, $iv);
        if ($encrypted_message === false) {
            die("Encryption failed.");
        }

        // Encode the IV and encrypted message together for storage
        $message_to_store = base64_encode($iv . $encrypted_message);

        // Generate unique link
        $unique_link = bin2hex(random_bytes(16));
        $expiry_date = date('Y-m-d H:i:s', strtotime("+$expiry_hours hours")); // Calculate expiry in hours

        // Insert into database
        $stmt = $conn->prepare("INSERT INTO secure_messages (message, passphrase, unique_link, expiry_date) VALUES (?, ?, ?, ?)");
        if ($stmt->execute([$message_to_store, $passphrase, $unique_link, $expiry_date])) {
            $generated_link = "http://localhost:8081/bpms/view.php?link=$unique_link";
        } else {
            $error = "Error saving the message. Please try again.";
        }
    }
}
?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Share</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h1 class="text-center text-uppercase">Secure <span class="text-danger">Share</span></h1>
    <p class="text-center text-muted">Secret message with private link. Keep sensitive info out of your email and chat logs.</p>

    

    <!-- Display Errors -->
    <?php if (isset($error)): ?>
        <div class="alert alert-danger"><?php echo htmlspecialchars($error); ?></div>
    <?php endif; ?>

    <!-- Form -->
    <form method="POST" class="mt-4">
        <input type="hidden" name="csrf_token" value="<?php echo $_SESSION['csrf_token']; ?>">
        <div class="mb-3">
            <label for="message" class="form-label">Message</label>
            <textarea class="form-control" id="message" name="message" rows="4" placeholder="Secret message goes here....." required></textarea>
        </div>
        <div class="mb-3">
            <label for="passphrase" class="form-label">Passphrase (optional)</label>
            <input type="text" class="form-control" id="passphrase" name="passphrase" placeholder="A word or a random set of characters...">
            <small class="text-muted">If used, this will be required to view the message.</small>
        </div>
		
		<div class="mb-3">
			<label for="expiry_days" class="form-label">Expires After</label>
			<select class="form-select" id="expiry_days" name="expiry_days" required>
			<option value="0.5">30 Minutes</option>
			<option value="1">1 Hour</option>
			<option value="2">2 Hours</option>
			<option value="4">4 Hours</option>
			<option value="6">6 Hours</option>
			<option value="24">1 Day</option>
			<option value="168">7 Days</option>
			<option value="720">30 Days</option>
			</select>
		</div>
<!--
        <div class="mb-3">
            <label for="expiry_days" class="form-label">Expires After</label>
            <select class="form-select" id="expiry_days" name="expiry_days" required>
                <option value="1">1 Day</option>
                <option value="7" selected>7 Days</option>
                <option value="30">30 Days</option>
            </select>
        </div>
			-->
        <button type="submit" class="btn btn-danger w-100">Generate Link</button>
    </form>

	
	<!-- Display Generated Link -->
    <?php if (isset($generated_link)): ?>
        <div class="alert alert-success">
            Generated Link: <a href="<?php echo htmlspecialchars($generated_link); ?>" target="_blank"><?php echo htmlspecialchars($generated_link); ?></a>
        </div>
    <?php endif; ?>
	
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
