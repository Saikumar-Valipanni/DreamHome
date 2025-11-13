<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Tenant Login Page</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
<link rel="stylesheet" href="style.css">
</head>
<body class="bg-dark">

	<div
		class="container d-flex justify-content-center align-items-center vh-100">
		<div class="card shadow-lg p-4" style="width: 28rem;">
			<h3 class="text-center mb-4 text-success">Tenant Login</h3>

			<!-- Display Alert if Error Exists -->
			<%
			String error = (String) request.getAttribute("error");
			String success = (String) request.getAttribute("success");
			if (error != null) {
			%>
			<div class="alert alert-warning alert-dismissible fade show"
				role="alert">
				<strong><%=error%></strong> If you are not registered, please <a
					href="tenant.jsp" class="alert-link">register here</a>.
				<button type="button" class="btn-close" data-bs-dismiss="alert"
					aria-label="Close"></button>
			</div>
			<%
			} else if (success != null) {
			%>
			<div class="alert alert-success alert-dismissible fade show"
				role="alert">
				<strong><%=success%></strong>
				<button type="button" class="btn-close" data-bs-dismiss="alert"
					aria-label="Close"></button>
			</div>
			<%
			}
			%>

			<form method="post" action="TenantLogin" id="loginForm">
				<!-- Email Field -->
				<div class="mb-3">
					<label for="email" class="form-label">Email address</label> <input
						type="email" class="form-control" id="email" name="email"
						placeholder="Enter your email" required>
				</div>

				<!-- Password Field -->
				<div class="mb-3">
					<label for="password" class="form-label">Password</label> <input
						type="password" class="form-control" id="password" name="password"
						placeholder="Enter your password" required>
				</div>

				<div class="d-grid">
					<button type="submit" class="btn btn-success">Login</button>
				</div>
			</form>

			<p class="text-center mt-3">
				Don't have an account? <a href="tenant.jsp"
					class="text-decoration-none text-success">Register</a>
			</p>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
</body>
</html>
