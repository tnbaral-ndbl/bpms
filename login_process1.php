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
            $stmt = $conn->prepare("SELECT * FROM user WHERE UserName = :username OR Email = :username");
            $stmt->bindParam(':username', $username);
            $stmt->execute();
            $user = $stmt->fetch(PDO::FETCH_ASSOC);

            if ($user && password_verify($password, $user['Password'])) {
                if ($user['IsActive'] == 1) {
                    $_SESSION['user_id'] = $user['UserID'];
                    $_SESSION['username'] = $user['UserName'];
                    $_SESSION['role'] = $user['ROLE'];
                    $_SESSION['full_name'] = $user['FullName'];

                    // Update login details
                    $user_ip = getUserIP();
                    $updateStmt = $conn->prepare("UPDATE user SET LastLogin = NOW(), LoginIP = :login_ip WHERE UserID = :user_id");
                    $updateStmt->bindParam(':login_ip', $user_ip);
                    $updateStmt->bindParam(':user_id', $user['UserID']);

                    if (!$updateStmt->execute()) {
                        error_log("Error updating LoginIP: " . implode(", ", $updateStmt->errorInfo()));
                    }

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

    $_SESSION['error'] = $error;
    header("Location: index.php");
    exit;
}

/**
 * Get User IP Address Function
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
