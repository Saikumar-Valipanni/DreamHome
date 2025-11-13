<%@ page import="java.util.*, com.codegnan.model.House"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
List<House> houseList = (List<House>) request.getAttribute("houseList");
String ownerId = request.getParameter("ownerId");
%>

<!DOCTYPE html>
<html>
<head>
<title>Owner Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
.card {
	height: 100%;
	border-radius: 15px;
	overflow: hidden;
	transition: transform 0.2s;
}

.card:hover {
	transform: scale(1.03);
}

.card img {
	height: 200px;
	object-fit: cover;
}
</style>
</head>

<body class="bg-light">
	<div class="container mt-4">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h3 class="text-success">Your Houses</h3>
			<a href="addhouse.jsp?ownerId=<%=ownerId%>" class="btn btn-primary">Add
				House</a>
		</div>

		<%
		if (houseList == null || houseList.isEmpty()) {
		%>
		<div class="alert alert-info text-center">No houses found for
			this owner. Click "Add House" to create one.</div>
		<%
		} else {
		%>
		<div class="row gy-4">
			<%
			for (House h : houseList) {
			%>
			<div class="col-md-4">
				<div class="card shadow-sm border-0">
					<img src="<%=h.getImageUrl()%>" class="card-img-top"
						alt="House Image">
					<div class="card-body">
						<h5 class="card-title"><%=h.getCity()%></h5>
						<p class="card-text">
							<strong>Location:</strong>
							<%=h.getLocation()%></p>
						<p class="card-text">
							<strong>Rent:</strong> Rs:
							<%=h.getRent()%></p>

						<!-- Delete form -->
						<form action="DeleteHouse" method="post"
							onsubmit="return confirm('Are you sure you want to delete this house?');">
							<input type="hidden" name="houseId" value="<%=h.getId()%>">
							<input type="hidden" name="ownerId" value="<%=ownerId%>">
							<button type="submit" class="btn btn-danger w-100">Delete</button>
						</form>
					</div>
				</div>
			</div>
			<%
			}
			%>
		</div>
		<%
		}
		%>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

	<script>
		// Prevent going back to previous pages
		window.history.pushState(null, "", window.location.href);
		window.onpopstate = function() {
			window.location.replace("index.jsp"); // Redirect to home page
		};
	</script>



</body>
</html>



