<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>QR Approval Flow</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">QR Approval Flow</h2>
        <form id="qrApprovalForm" action="/submit_qr_approval" method="POST" class="p-4 border rounded shadow">
            <!-- Request ID -->
            <div class="mb-3">
                <label for="request_id" class="form-label">QR Request ID</label>
                <select id="request_id" name="request_id" class="form-select" required>
                    <option value="">Select QR Request</option>
                    <!-- Populate dynamically -->
                    <option value="1">Request 1</option>
                    <option value="2">Request 2</option>
                </select>
            </div>

            <!-- Approver ID -->
            <div class="mb-3">
                <label for="approver_id" class="form-label">Approver</label>
                <select id="approver_id" name="approver_id" class="form-select" required>
                    <option value="">Select Approver</option>
                    <!-- Populate dynamically -->
                    <option value="101">Approver 1</option>
                    <option value="102">Approver 2</option>
                </select>
            </div>

            <!-- Role -->
            <div class="mb-3">
                <label for="role" class="form-label">Role</label>
                <select id="role" name="role" class="form-select" required>
                    <option value="">Select Role</option>
                    <option value="Approver">Approver</option>
                    <option value="Checker">Checker</option>
                    <option value="Maker">Maker</option>
                    <option value="Admin">Admin</option>
                </select>
            </div>

            <!-- Approval Status -->
            <div class="mb-3">
                <label for="approval_status" class="form-label">Approval Status</label>
                <select id="approval_status" name="approval_status" class="form-select" required>
                    <option value="Pending" selected>Pending</option>
                    <option value="Approved">Approved</option>
                    <option value="Rejected">Rejected</option>
                </select>
            </div>

            <!-- Approval Date -->
            <div class="mb-3">
                <label for="approval_date" class="form-label">Approval Date</label>
                <input type="datetime-local" id="approval_date" name="approval_date" class="form-control">
            </div>

            <!-- Comments -->
            <div class="mb-3">
                <label for="comments" class="form-label">Comments</label>
                <textarea id="comments" name="comments" class="form-control" rows="4" placeholder="Enter any comments"></textarea>
            </div>

            <!-- Submit Button -->
            <div class="text-center">
                <button type="submit" class="btn btn-primary">Submit Approval</button>
            </div>
        </form>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
</body>
</html>
