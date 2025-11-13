<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Owner Registration</title>
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
    rel="stylesheet">
<style>
    body {
        background-color: #2d2d2d;
    }
    .card {
        max-width: 600px; /* increased width */
        margin: 50px auto;
        background-color: #343a40;
        color: white;
    }
    label {
        color: white;
    }
    /* Make form inputs smaller */
    .form-control {
        height: 38px;
        padding: 4px 10px;
        font-size: 0.9rem;
    }
    .mb-2 {
        margin-bottom: 0.5rem !important; /* smaller spacing between fields */
    }
</style>
</head>
<body>

<div class="container">
    <!-- Alert if already registered -->
    <%
        String alertMsg = (String) request.getAttribute("alertMsg");
        String alertType = (String) request.getAttribute("alertType"); // "warning" or "success"
        if (alertMsg != null) {
    %>
        <div class="alert alert-<%=alertType%> alert-dismissible fade show mt-3" role="alert">
            <%= alertMsg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <%
        }
    %>

    <div class="card p-4 shadow-lg">
        <div class="text-center mb-3">
            <h3>Owner Registration</h3>
        </div>
        <form id="ownerForm" class="needs-validation" novalidate method="post" action="OwnerRegistration">

            <div class="mb-2">
                <label for="ownerName" class="form-label">Full Name</label>
                <input type="text" class="form-control" name="ownerName" placeholder="Enter full name" required>
                <div class="invalid-feedback">Please enter your name.</div>
            </div>

            <div class="mb-2">
                <label for="ownerEmail" class="form-label">Email address</label>
                <input type="email" class="form-control" name="ownerEmail" placeholder="Enter email" required>
                <div class="invalid-feedback">Please enter a valid email.</div>
            </div>

            <div class="mb-2">
                <label for="ownerPhone" class="form-label">Phone Number</label>
                <input type="tel" class="form-control" name="ownerPhone" placeholder="10-digit number" pattern="[0-9]{10}" required>
                <div class="invalid-feedback">Please enter a valid 10-digit phone number.</div>
            </div>

            <div class="mb-2">
                <label for="ownerCity" class="form-label">City</label>
                <input type="text" class="form-control" name="ownerCity" placeholder="Enter city" required>
                <div class="invalid-feedback">Please enter your city.</div>
            </div>

            <div class="mb-2">
                <label for="ownerPassword" class="form-label">Password</label>
                <input type="password" class="form-control" name="ownerPassword" placeholder="Enter password" minlength="6" required>
                <div class="invalid-feedback">Password must be at least 6 characters.</div>
            </div>

            <div class="mb-3">
                <label for="confirmPassword" class="form-label">Confirm Password</label>
                <input type="password" class="form-control" name="confirmPassword" placeholder="Confirm password" required>
                <div class="invalid-feedback">Passwords must match.</div>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-success">Register</button>
            </div>

        </form>

        <p class="text-center mt-3 text-white">
            Already have an account? <a href="owner-login.jsp" class="text-success text-decoration-none">Login</a>
        </p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<script>
(function () {
    'use strict'
    var forms = document.querySelectorAll('.needs-validation')
    Array.prototype.slice.call(forms).forEach(function (form) {
        form.addEventListener('submit', function (event) {
            if (!form.checkValidity()) {
                event.preventDefault()
                event.stopPropagation()
            }
            form.classList.add('was-validated')
        }, false)
    })
})();
</script>

</body>
</html>
