
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>QR Request Form</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">QR Request Form</h2>
        <form id="qrRequestForm" action="/submit_qr_request" method="POST" class="p-4 border rounded shadow">
            <!-- Request Date (Read-Only) -->
            <div class="mb-3">
                <label for="request_date" class="form-label">Request Date</label>
                <input type="text" id="request_date" name="request_date" class="form-control" value="<?= date('Y-m-d H:i:s'); ?>" readonly>
            </div>

            <!-- Requested By -->
            <div class="mb-3">
                <label for="requested_by" class="form-label">Requested By</label>
                <select id="requested_by" name="requested_by" class="form-select" required>
                    <option value="">Select User</option>
                    <!-- Populate with dynamic data -->
                    <option value="1">User 1</option>
                    <option value="2">User 2</option>
                    <!-- Add more users dynamically -->
                </select>
            </div>

            <!-- Branch -->
            <div class="mb-3">
                <label for="branch_id" class="form-label">Branch</label>
                <select id="branch_id" name="branch_id" class="form-select" required>
                    <option value="">Select Branch</option>
                    <!-- Populate with dynamic data -->
                    <option value="101">Branch 101</option>
                    <option value="102">Branch 102</option>
                    <!-- Add more branches dynamically -->
                </select>
            </div>

            <!-- QR Code Type -->
            <div class="mb-3">
                <label for="qr_code_type" class="form-label">QR Code Type</label>
                <select id="qr_code_type" name="qr_code_type" class="form-select" required>
                    <option value="">Select Type</option>
                    <option value="Static">Static</option>
                    <option value="Dynamic">Dynamic</option>
                </select>
            </div>

            <!-- Amount (Optional for Static) -->
            <div class="mb-3">
                <label for="amount" class="form-label">Amount (for Dynamic QR only)</label>
                <input type="number" step="0.01" id="amount" name="amount" class="form-control" placeholder="Enter Amount">
            </div>

            <!-- Status -->
            <div class="mb-3">
                <label for="status" class="form-label">Status</label>
                <select id="status" name="status" class="form-select" required>
                    <option value="Pending" selected>Pending</option>
                    <option value="Approved">Approved</option>
                    <option value="Rejected">Rejected</option>
                    <option value="Cancelled">Cancelled</option>
                </select>
            </div>

            <!-- Remarks -->
            <div class="mb-3">
                <label for="remarks" class="form-label">Remarks</label>
                <textarea id="remarks" name="remarks" class="form-control" rows="4" placeholder="Enter any remarks"></textarea>
            </div>

            <!-- Submit Button -->
            <div class="text-center">
                <button type="submit" class="btn btn-primary">Submit Request</button>
            </div>
        </form>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script>
        // Optional: Hide the Amount field unless 'Dynamic' is selected
        const qrCodeType = document.getElementById('qr_code_type');
        const amountField = document.getElementById('amount');

        qrCodeType.addEventListener('change', () => {
            if (qrCodeType.value === 'Dynamic') {
                amountField.disabled = false;
            } else {
                amountField.disabled = true;
                amountField.value = ''; // Clear value if not Dynamic
            }
        });
    </script>
</body>
</html>

