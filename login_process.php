<?php
session_start();
require 'includes/db_connection.php';

// CSRF Token validation
if (!isset($_POST['csrf_token']) || !hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'])) {
    die("CSRF token validation failed.");
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username']);
    $password = trim($_POST['password']);
    $error = '';

    if (empty($username) || empty($password)) {
        $error = "Both fields are required.";
    } else {
        try {
            // Query to fetch user details based on username or email
            $stmt = $conn->prepare("SELECT * FROM `user` WHERE username = :username OR email = :username LIMIT 1");
            $stmt->bindParam(':username', $username);
            $stmt->execute();
            $user = $stmt->fetch(PDO::FETCH_ASSOC);

            // Check if user exists and verify password
            if ($user && password_verify($password, $user['password'])) {
                if ($user['isactive'] == 1) {
                    // Set user session data
                    $_SESSION['user_id']       = $user['uid'];
                    $_SESSION['username']      = $user['username'];
                    $_SESSION['fullname']      = $user['fullname'];
                    $_SESSION['role']          = $user['role'];
                    $_SESSION['branchcode']    = $user['branchcode'];
                    $_SESSION['departmentcode']= $user['departmentcode'];
                    $_SESSION['groupcode']     = $user['groupcode'];
                    $_SESSION['canviewotherbranch'] = $user['canviewotherbranch'];

                    // Capture user IP
                    $user_ip = getUserIP();

                    // Update login info
                    $updateStmt = $conn->prepare("
                        UPDATE `user`
                        SET lastlogin = NOW(), loginip = :loginip
                        WHERE uid = :uid
                    ");
                    $updateStmt->bindParam(':loginip', $user_ip);
                    $updateStmt->bindParam(':uid', $user['uid']);
                    $updateStmt->execute();

                    // (Optional) Insert into audit log table
                    /*
                    $logStmt = $conn->prepare("
                        INSERT INTO user_audit_log (uid, action, ip_address)
                        VALUES (:uid, 'login', :ip)
                    ");
                    $logStmt->execute([':uid' => $user['uid'], ':ip' => $user_ip]);
                    */

                    // Redirect to dashboard
                    header("Location: ./pages/dashboard.php");
                    exit;
                } else {
                    $error = "Your account is inactive. Please contact the administrator.";
                }
            } else {
                $error = "Invalid username or password.";
            }
        } catch (PDOException $e) {
            $error = "Database error: " . $e->getMessage();
        }
    }

    // Store error message and redirect back
    $_SESSION['error'] = $error;
    header("Location: index.php");
    exit;
}

/**
 * Get the user's IP address safely.
 */
function getUserIP() {
    if (!empty($_SERVER['HTTP_CLIENT_IP'])) {
        return $_SERVER['HTTP_CLIENT_IP'];
    } elseif (!empty($_SERVER['HTTP_X_FORWARDED_FOR'])) {
        return explode(',', $_SERVER['HTTP_X_FORWARDED_FOR'])[0];
    }
    return $_SERVER['REMOTE_ADDR'];
}
?>
