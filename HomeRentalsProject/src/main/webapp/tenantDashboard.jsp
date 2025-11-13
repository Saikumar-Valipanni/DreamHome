<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.codegnan.model.House"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tenant Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body class="bg-light">

	<nav class="navbar navbar-expand-lg navbar-dark bg-success">
		<div class="container-fluid">
			<a class="navbar-brand" href="#">DreamHomes</a>
		</div>
	</nav>

	<div class="container mt-4">

		<%
		List<House> houses = (List<House>) request.getAttribute("houseList");
		String city = (String) request.getAttribute("city");
		if (houses == null || houses.isEmpty()) {
		%>
		<!-- Show alert if no houses found -->
		<div class="alert alert-warning text-center" role="alert">
			No listings available in <strong><%=city%></strong> yet. Please
			check back later or explore other cities.
		</div>
		<%
		} else {
		%>
		<h3 class="text-center mb-4 text-success">
			Houses Available in
			<%=city%></h3>

		<%
		for (House h : houses) {
		%>
		<div class="card mb-3 shadow-sm">
			<div class="row g-0">
				<div class="col-md-4">
					<img src="<%=h.getImageUrl()%>" class="img-fluid rounded-start"
						alt="House Image"
						style="height: 220px; width: 100%; object-fit: cover;">
				</div>
				<div class="col-md-8">
					<div class="card-body">
						<h5 class="card-title"><%=h.getLocation()%></h5>
						<p class="card-text">
							<strong>City:</strong>
							<%=h.getCity()%><br> <strong>Rent:</strong> ₹<%=h.getRent()%>
							/ month
						</p>
						<button class="btn btn-success btn-sm"
							onclick="showOwnerDetails(<%=h.getOwnerId()%>)">Contact
							Owner</button>
					</div>
				</div>
			</div>
		</div>
		<%
		}
		%>
		<%
		}
		%>

	</div>

	<!-- 🪟 Bootstrap Modal -->
	<div class="modal fade" id="ownerModal" tabindex="-1"
		aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<div class="modal-header bg-success text-white">
					<h5 class="modal-title">Owner Details</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
				</div>
				<div class="modal-body" id="ownerInfo">Loading...</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script>
function showOwnerDetails(ownerId) {
  fetch('OwnerDetails?ownerId=' + ownerId)
    .then(res => res.json())
    .then(data => {
      if (data.error) {
        document.getElementById('ownerInfo').innerHTML = "<div class='text-danger'>" + data.error + "</div>";
      } else {
        document.getElementById('ownerInfo').innerHTML =
          "<p><b>Name:</b> " + data.name + "</p>" +
          "<p><b>Phone:</b> " + data.phone + "</p>";
      }
      var modal = new bootstrap.Modal(document.getElementById('ownerModal'));
      modal.show();
    })
    .catch(err => {
      document.getElementById('ownerInfo').innerHTML = "<div class='text-danger'>Error loading owner details.</div>";
      var modal = new bootstrap.Modal(document.getElementById('ownerModal'));
      modal.show();
    });
}

// Prevent going back to previous pages
window.history.pushState(null, "", window.location.href);
window.onpopstate = function () {
  window.location.replace("index.jsp"); // redirect to home page
};
</script>

</body>
</html>
