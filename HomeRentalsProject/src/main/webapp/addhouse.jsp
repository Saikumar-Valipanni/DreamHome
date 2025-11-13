<!DOCTYPE html>
<html>
<head>
<title>Add House</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<style>
.card{
 width:70%;
 margin:50px 0 0 15%;
}

</style>
<body class="bg-dark">

	<div class="container mt-4 ">
		<h3 class="text-center text-success">Add New House</h3>

		<div class="card p-4 shadow bg-body ">
			<form method="post" action="AddHouse">
				<input type="hidden" name="ownerId" value="${param.ownerId}">

				<div class="mb-3">
					<label class="form-label">City</label> <input type="text"
						name="city" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Location</label> <input type="text"
						name="location" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Rent</label> <input type="number"
						name="rent" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Image URL</label> <input type="text"
						name="imageUrl" class="form-control"
						placeholder="https://example.com/image.jpg" required>
				</div>

				<button type="submit" class="btn btn-success w-100">Add
					House</button>
			</form>


		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
