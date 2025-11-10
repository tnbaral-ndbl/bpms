<?php
session_start();
require 'db_connection.php';

// CSRF Token Generation
if (!isset($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'])) {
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
    <style>
	
        .text-centered {
            text-align: center;
        }
		
    </style>
</head>
<body>
<div class="container mt-3 mt-md-5">
    <h1 class="text-center text-uppercase fs-4 fs-md-3">Secure <span class="text-danger">Share</span></h1>
    <p class="text-muted fs-6 fs-md-5 text-centered">Secret message with private link.</p>
    <p class="text-muted fs-6 fs-md-5 text-centered">Keep sensitive info out of your email and chat logs.</p>

    <div class="row mt-3">
        <div class="col-12 col-md-8 col-lg-6 mx-auto">
            <!-- Display Errors -->
            <?php if (isset($error)): ?>
                <div class="alert alert-danger alert-dismissible fade show text-center p-3 rounded shadow-sm">
                    <?php echo htmlspecialchars($error); ?>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            <?php endif; ?>

            <!-- Form -->
            <form method="POST" class="row g-3 bg-light p-3 p-md-4 rounded shadow-sm">
                <input type="hidden" name="csrf_token" value="<?php echo $_SESSION['csrf_token']; ?>">
                <div class="col-12">
                    <label for="message" class="form-label">Message</label>
                    <textarea class="form-control" id="message" name="message" rows="4" placeholder="Secret message goes here..." required autocomplete="off" spellcheck="false"></textarea>
                </div>
                <div class="col-12">
                    <label for="passphrase" class="form-label">Passphrase (optional)</label>
                    <input type="text" class="form-control" id="passphrase" name="passphrase" placeholder="A word or a random set of characters...">
                    <small class="text-muted">If used, this will be required to view the message.</small>
                </div>
                <div class="col-12">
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
                <div class="col-12">
                    <button type="submit" class="btn btn-danger w-100">Generate Link</button>
                </div>
            </form>

            <!-- Display Generated Link -->
            <?php if (isset($generated_link)): ?>
                <div class="alert alert-success alert-dismissible fade show text-center p-3 rounded shadow-sm mt-4 text-wrap">
                    <p class="mb-2 fw-bold">Generated Link:</p>
                    <div class="d-flex justify-content-center align-items-center">
                        <a id="generatedLink" href="<?php echo htmlspecialchars($generated_link); ?>" target="_blank" class="text-decoration-none me-3">
                            <?php echo htmlspecialchars($generated_link); ?>
                        </a>
                        <button class="btn btn-outline-secondary btn-sm" onclick="copyToClipboard()">
                            📋 Copy
                        </button>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function copyToClipboard() {
        const link = document.getElementById('generatedLink').href;
        navigator.clipboard.writeText(link).catch(err => {
            console.error('Failed to copy link:', err);
        });
    }
</script>
</body>
</html>
