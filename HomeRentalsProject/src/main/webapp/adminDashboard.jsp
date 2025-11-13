<%@ page
	import="java.util.List, com.codegnan.model.House, com.codegnan.model.Owner, java.util.Map"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies

List<House> houses = (List<House>) request.getAttribute("houseList");
Map<Integer, Owner> ownerMap = (Map<Integer, Owner>) request.getAttribute("ownerMap");
String selectedCity = (String) request.getAttribute("selectedCity");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f8f9fa;
}

.card {
	height: 100%;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	border-radius: 15px;
	transition: transform 0.2s ease-in-out;
}

.card:hover {
	transform: scale(1.02);
}

.card-img-top {
	height: 180px;
	object-fit: cover;
	border-top-left-radius: 15px;
	border-top-right-radius: 15px;
}

.scroll-container {
	padding: 20px;
}

.card-body {
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.btn-danger {
	width: 100%;
}
</style>
</head>

<body>
	<div class="container mt-4">
		<h2 class="text-center mb-4 fs-1">Admin Dashboard</h2>

		<!-- City Selection Form -->
		<form action="AdminHouses" method="post"
			class="d-flex justify-content-center mb-4">
			<select name="city" class="form-select w-25"
				onchange="this.form.submit()">
				<option value="">-- Select City --</option>
				<option value="Hyderabad"
					<%="Hyderabad".equals(selectedCity) ? "selected" : ""%>>Hyderabad</option>
				<option value="Chennai"
					<%="Chennai".equals(selectedCity) ? "selected" : ""%>>Chennai</option>
				<option value="Mumbai"
					<%="Mumbai".equals(selectedCity) ? "selected" : ""%>>Mumbai</option>
				<option value="Bangalore"
					<%="Bangalore".equals(selectedCity) ? "selected" : ""%>>Bangalore</option>
				<option value="Delhi"
					<%="Delhi".equals(selectedCity) ? "selected" : ""%>>Delhi</option>
			</select>
		</form>

		<!-- Houses Grid -->
		<div class="scroll-container">
			<div class="row g-4 justify-content-center">
				<%
				if (houses != null && !houses.isEmpty()) {
					for (House house : houses) {
						Owner o = ownerMap != null ? ownerMap.get(house.getOwnerId()) : null;
				%>
				<div class="col-md-4 col-lg-3">
					<div class="card shadow-sm">
						<img src="<%=house.getImageUrl()%>" class="card-img-top"
							alt="House Image">

						<div class="card-body">
							<h5 class="card-title text-center"><%=house.getLocation()%></h5>
							<p class="card-text">
								<b>City:</b>
								<%=house.getCity()%><br> <b>Rent:</b> Rs:
								<%=house.getRent()%><br> <b>Owner:</b>
								<%=(o != null ? o.getName() : "N/A")%><br> <b>Phone:</b>
								<%=(o != null ? o.getPhone() : "N/A")%>
							</p>

							<form action="DeleteHouseAdmin" method="post"
								onsubmit="return confirm('Are you sure you want to delete this house?');">
								<input type="hidden" name="houseId" value="<%=house.getId()%>">
								<input type="hidden" name="city"
									value="<%=selectedCity != null ? selectedCity : ""%>">
								<button type="submit" class="btn btn-danger btn-sm mt-auto">Delete</button>
							</form>
						</div>
					</div>
				</div>
				<%
				} // end for
				} else if (selectedCity != null) {
				%>
				<p class="text-center text-danger">
					No houses found for
					<%=selectedCity%>.
				</p>
				<%
				} else {
				%>
				<p class="text-center text-muted">Please select a city to view
					houses.</p>
				<%
				}
				%>
			</div>
		</div>
	</div>
	<script>
  // Prevent going back to previous pages
  window.history.pushState(null, "", window.location.href);
  window.onpopstate = function () {
    window.location.replace("index.jsp"); // redirect to home page
  };
</script>
	
</body>
</html>
