<?php 
session_start();
require 'db_connection.php';

// Get the unique link from the URL
if (!isset($_GET['link']) || empty($_GET['link'])) {
    die("Invalid or missing link.");
}

$unique_link = $_GET['link'];

// Fetch the encrypted message from the database
$stmt = $conn->prepare("SELECT message, passphrase, expiry_date FROM secure_messages WHERE unique_link = ?");
$stmt->execute([$unique_link]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$row) {
    die("The message does not exist or has been deleted.");
}

// Check if the message has expired
if (new DateTime() > new DateTime($row['expiry_date'])) {
    die("This message has expired.");
}

$encrypted_data = base64_decode($row['message']); // Decode the stored message
$passphrase = $row['passphrase']; // Passphrase stored with the message

// Ensure encryption key matches the one in index.php
$encryption_key = "253c36830518a0e43b2df9c8ee9dc2e92d3c21bd2a360ded7ce1d2793230842d";
$cipher_method = "AES-256-CBC";

// Extract the IV and encrypted content
$iv_length = openssl_cipher_iv_length($cipher_method);
$iv = substr($encrypted_data, 0, $iv_length); // Extract IV
$encrypted_message = substr($encrypted_data, $iv_length); // Extract encrypted content

// Prompt for passphrase if required
if (!empty($passphrase)) {
    if (!isset($_POST['passphrase']) || $_POST['passphrase'] !== $passphrase) {
        ?>
        <!DOCTYPE html>
        <html lang="en">
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Secure Message</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>
        <body>
        <div class="container mt-5">
            <h1 class="text-center text-danger">Secure Message</h1>
            <div class="alert alert-info">This message is protected by a passphrase. Please enter the passphrase to view it.</div>
            <form method="POST">
                <div class="mb-3">
                    <label for="passphrase" class="form-label">Passphrase</label>
                    <input type="text" class="form-control" id="passphrase" name="passphrase" required>
                </div>
                <button type="submit" class="btn btn-danger w-100">View Message</button>
            </form>
        </div>
        </body>
        </html>
        <?php
        exit;
    }
}

// Decrypt the message
$decrypted_message = openssl_decrypt($encrypted_message, $cipher_method, hex2bin($encryption_key), 0, $iv);

// Error handling for decryption failure
if ($decrypted_message === false) {
    echo "Decryption failed: " . openssl_error_string(); // Show OpenSSL error message
    die("Failed to decrypt the message.");
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Message</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h1 class="text-center text-danger">Secure Message</h1>
    <div class="alert alert-success">
        <h4>Decrypted Message:</h4>
        <p><?php echo nl2br(htmlspecialchars($decrypted_message)); ?></p>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
