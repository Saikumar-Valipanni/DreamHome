<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>DreamHome — Find Your Next Home</title>


<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- AOS (Animate on Scroll) -->
<link href="https://unpkg.com/aos@2.3.4/dist/aos.css" rel="stylesheet">

<!-- Font Awesome -->
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
	rel="stylesheet">

<style>
:root {
	--bg: #f8f9fa;
	--card: #fff;
	--text: #212529;
	--muted: #6c757d;
	--accent: #198754;
}

[data-theme="dark"] {
	--bg: #0b0d0f;
	--card: #111317;
	--text: #e9ecef;
	--muted: #adb5bd;
	--accent: #20c997;
}
 #loader {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background-color: #ffffff;
      display: flex;
      justify-content: center;
      align-items: center;
      z-index: 9999;
      opacity: 1;
      transition: opacity 1s ease; /* Smooth transition */
    }

    /* Fade-out effect */
    #loader.fade-out {
      opacity: 0;
    }

    /* Optional: hide after fade */
    body.loaded #loader {
      display: none;
    }

    /* Optional aesthetic touch */
    #content {
      display: none;
      animation: fadeIn 1s ease forwards;
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

body {
	background: var(--bg);
	color: var(--text);
	font-family: "Inter", system-ui, -apple-system, "Segoe UI", Roboto,
		"Helvetica Neue", Arial;
}

/* Navbar */
.navbar-brand {
	font-weight: 700;
	color: #e63946;
}

.hero {
	height: 78vh;
	width: 90vw;
	margin-left: 55px;
	background-image:
		url('https://rent.brookfieldproperties.com/wp-content/uploads/2024/05/Atelier-PH7-08_Web.jpg');
	background-size: cover;
	background-position: center;
	border-radius: 20px;
	display: flex;
	align-items: center;
	justify-content: center;
}

.hero-overlay {
	background: rgba(0, 0, 0, 0.55);
	padding: 60px 24px;
	border-radius: 12px;
	text-align: center;
	color: white;
	max-width: 980px;
	width: 100%;
}

.search-bar {
	max-width: 720px;
	margin: 18px auto 0;
}

.featured-card img {
	height: 180px;
	object-fit: cover;
	border-radius: 10px;
}

.city-card img {
	height: 140px;
	object-fit: cover;
	border-radius: 8px;
}

.stats .stat {
	padding: 28px;
	border-radius: 12px;
	text-align: center;
	background: var(--card);
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
}

.testi {
	background: linear-gradient(180deg, rgba(0, 0, 0, 0.03), transparent);
	padding: 28px;
	border-radius: 12px;
}

.theme-toggle {
	border-radius: 999px;
	padding: 6px 10px;
	cursor: pointer;
	display: inline-flex;
	gap: 8px;
	align-items: center;
	background: var(--card);
	color: var(--text);
	box-shadow: 0 1px 6px rgba(0, 0, 0, 0.08);
}

.map-wrap {
	height: 360px;
	border-radius: 12px;
	overflow: hidden;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
}

/* footer */
footer {
	background: #081018;
	color: #cfe8e1;
	padding: 40px 0;
	margin-top: 48px;
}

/* small visual niceties */
.btn-ghost {
	background: transparent;
	border: 1px solid rgba(0, 0, 0, 0.06);
}
 /* Loader container covers the entire page */
    #loader {
      position: fixed;
      width: 100%;
      height: 100%;
      background: white;
      display: flex;
      justify-content: center;
      align-items: center;
      z-index: 9999;
    }

    /* Optional: fade-out effect */
    .fade-out {
      opacity: 0;
      transition: opacity 0.5s ease;
      pointer-events: none;
    }
</style>
</head>
<link src=style.css rel="stylesheet">
<body>
 <div id="loader">
    <!-- You can replace this spinner with a GIF or custom animation -->
    <div class="spinner-border text-primary" role="status">
      <span class="visually-hidden">Loading...</span>
    </div>
  </div>
	<!-- NAVBAR -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand" href="#">DreamHome</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navMain">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="navMain">
				<ul class="navbar-nav ms-auto align-items-center">
					<li class="nav-item me-3"><a class="nav-link" href="#featured">Featured</a></li>
					<li class="nav-item me-3"><a class="nav-link" href="#explore">Explore</a></li>
					<li class="nav-item me-3"><a class="nav-link" href="#how">How
							it Works</a></li>
					<li class="nav-item me-3"><a class="nav-link" href="#contact"
						onclick="openContactModal()">Contact</a></li>
					<!-- 🧾 Register Dropdown -->
					<li class="nav-item dropdown mx-3">
						<button class="btn btn-secondary dropdown-toggle" type="button"
							id="loginDropdown" data-bs-toggle="dropdown"
							aria-expanded="false">Register</button>
						<ul class="dropdown-menu" aria-labelledby="loginDropdown">
							<li><a class="dropdown-item text-center" href="owner.jsp">Owner</a></li>
							<li><a class="dropdown-item text-center" href="tenant.jsp">Tenant</a></li>

						</ul>
					</li>


					<!-- 🔐 Login Dropdown -->
					<li class="nav-item dropdown mx-3">
						<button class="btn btn-secondary dropdown-toggle" type="button"
							id="loginDropdown" data-bs-toggle="dropdown"
							aria-expanded="false">Log in</button>
						<ul class="dropdown-menu" aria-labelledby="loginDropdown">
							<li><a class="dropdown-item text-center"
								href="ownerlogin.jsp">Owner</a></li>
							<li><a class="dropdown-item text-center"
								href="tenantlogin.jsp">Tenant</a></li>
							<li><a class="dropdown-item text-center"
								href="adminlogin.jsp">Admin</a></li>
						</ul>
					</li>

				</ul>

			</div>
		</div>
	</nav>

	<!-- HERO with SEARCH -->
	<section class="hero mt-5">
		<div class="hero-overlay" data-aos="fade-up">
			<h1 class="display-5 fw-bold">Find your next home — fast.</h1>
			<p class="lead mb-3">Search trusted rental listings, contact
				owners directly, and move in with confidence.</p>

			<!-- Search form -> submits to TenantDashboard (change if required) -->
			<form class="d-flex gap-2 search-bar mx-auto" method="get"
				action="TenantDashboard">
				<input name="city" class="form-control form-control-lg"
					placeholder="Enter city (e.g. Hyderabad)" required>
				<button class="btn btn-success btn-lg">Search</button>
			</form>

			<div class="mt-4">
				<a class="btn btn-outline-light me-2" href="owner.jsp">Search
					All Houses</a> <a class="btn btn-light" href="tenantlogin.jsp">Sign
					in</a>
			</div>
		</div>
	</section>

	<!-- FEATURED LISTINGS -->
	<section id="featured" class="py-5">
		<div class="container">
			<h2 class="mb-4" data-aos="fade-right">Featured Rentals</h2>
			<div class="row g-4">
				<!-- Use real images or URLs -->
				<div class="col-md-4" data-aos="zoom-in" data-aos-delay="50">
					<div class="card featured-card p-3">
						<img
							src="https://saterdesign.com/cdn/shop/files/9024-Main-Image_1600x.jpg?v=1744743942"
							class="img-fluid rounded mb-3" alt="">
						<div class="d-flex justify-content-between align-items-center">
							<div>
								<h5 class="mb-0">Luxury 3BHK</h5>
								<small class="text-muted">Hyderabad • Banjara Hills</small>
							</div>
							<div class="text-end">
								<strong>₹ 35,000</strong><br> <small class="text-muted">/month</small>
							</div>
						</div>
						<div class="mt-3">
							<a href="tenantlogin.jsp" class="btn btn-success w-100">Contact
								Owner</a>
						</div>
					</div>
				</div>

				<div class="col-md-4" data-aos="zoom-in" data-aos-delay="100">
					<div class="card featured-card p-3">
						<img
							src="https://m.media-amazon.com/images/I/71S0tj6GF9L._UF1000,1000_QL80_.jpg"
							class="img-fluid rounded mb-3" alt="">
						<h5 class="mb-0">Cozy Family Home</h5>
						<small class="text-muted">Visakhapatnam • MVP Colony</small>
						<div class="mt-3 d-flex gap-2">
							<a href="tenantlogin.jsp" class="btn btn-outline-success w-50">View</a>
							<a href="tenantlogin.jsp" class="btn btn-success w-50">Contact</a>
						</div>
					</div>
				</div>

				<div class="col-md-4" data-aos="zoom-in" data-aos-delay="150">
					<div class="card featured-card p-3">
						<img
							src="https://cf.bstatic.com/xdata/images/hotel/max1024x768/594531993.jpg?k=cd349bfc0f8b766e48e5c624b38a7222fc83980d4649b3452ca94aec4531ed38&o="
							class="img-fluid rounded mb-3" alt="">
						<h5 class="mb-0">Modern Duplex</h5>
						<small class="text-muted">Bengaluru • Whitefield</small>
						<div class="mt-3">
							<a href="tenantlogin.jsp" class="btn btn-success w-100">Contact
								Owner</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- EXPLORE BY CITY -->
	<section id="explore" class="py-5 bg-light">
		<div class="container">
			<h2 class="mb-4" data-aos="fade-right">Explore by City</h2>
			<div class="row g-4">
				<div class="col-md-3" data-aos="flip-left">
					<a href="TenantDashboard?city=Hyderabad"
						class="text-decoration-none text-dark">
						<div class="card city-card p-2">
							<img
								src="https://m.media-amazon.com/images/I/71S0tj6GF9L._UF1000,1000_QL80_.jpg"
								class="img-fluid rounded mb-3" alt="">
							<div class="p-3">
								<h6 class="mb-0">Hyderabad</h6>
								<small class="text-muted">Popular neighbourhoods
									included</small>
							</div>
						</div>
					</a>
				</div>

				<div class="col-md-3" data-aos="flip-left" data-aos-delay="50">
					<a href="TenantDashboard?city=Chennai"
						class="text-decoration-none text-dark">
						<div class="card city-card p-2">
							<img
								src="https://houzone.com/wp-content/uploads/2023/10/3-bedroom-duplex-house-design-as-per-vastu-customized-indian-house-design-order-online-indiahousedesign-houzone.jpg"
								class="img-fluid">
							<div class="p-3">
								<h6 class="mb-0">Chennai</h6>
								<small class="text-muted">Coastal & calm</small>
							</div>
						</div>
					</a>
				</div>

				<div class="col-md-3" data-aos="flip-left" data-aos-delay="100">
					<a href="TenantDashboard?city=Mumbai"
						class="text-decoration-none text-dark">
						<div class="card city-card p-2">
							<img
								src="https://cf.bstatic.com/xdata/images/hotel/max1024x768/594531993.jpg?k=cd349bfc0f8b766e48e5c624b38a7222fc83980d4649b3452ca94aec4531ed38&o="
								class="img-fluid">
							<div class="p-3">
								<h6 class="mb-0">Mumbai</h6>
								<small class="text-muted">Fast-paced rentals</small>
							</div>
						</div>
					</a>
				</div>

				<div class="col-md-3" data-aos="flip-left" data-aos-delay="150">
					<a href="TenantDashboard?city=Bangalore"
						class="text-decoration-none text-dark">
						<div class="card city-card p-2">
							<img
								src="https://www.thehousedesigners.com/images/plans/01/URD/bulk/7662/the-westcoast-rendering-uprise-house-plans_m.webp"
								class="img-fluid">
							<div class="p-3">
								<h6 class="mb-0">Bengaluru</h6>
								<small class="text-muted">Tech-hub neighbourhoods</small>
							</div>
						</div>
					</a>
				</div>
			</div>
		</div>
	</section>

	<!-- HOW IT WORKS -->
	<section id="how" class="py-5">
		<div class="container">
			<h2 data-aos="fade-right">How RentEase Works</h2>
			<div class="row mt-4 g-4">
				<div class="col-md-4" data-aos="fade-up" data-aos-delay="50">
					<div class="text-center p-4">
						<i class="fa-solid fa-user-plus fa-2x text-success mb-3"></i>
						<h5>Register</h5>
						<p class="text-muted">Create an owner or tenant account
							quickly.</p>
					</div>
				</div>
				<div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
					<div class="text-center p-4">
						<i
							class="fa-solid fa-magnifying-glass-location fa-2x text-success mb-3"></i>
						<h5>Search or List</h5>
						<p class="text-muted">Search listings or post your property in
							minutes.</p>
					</div>
				</div>
				<div class="col-md-4" data-aos="fade-up" data-aos-delay="150">
					<div class="text-center p-4">
						<i class="fa-solid fa-handshake fa-2x text-success mb-3"></i>
						<h5>Connect & Move</h5>
						<p class="text-muted">Contact the owner and finalize the deal
							directly.</p>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- STATS -->
	<section class="py-5">
		<div class="container">
			<div class="row g-3 stats">
				<div class="col-md-3" data-aos="fade-up">
					<div class="stat">
						<h3>5,000+</h3>
						<p class="text-muted">Active rentals</p>
					</div>
				</div>
				<div class="col-md-3" data-aos="fade-up" data-aos-delay="50">
					<div class="stat">
						<h3>1,200+</h3>
						<p class="text-muted">Verified owners</p>
					</div>
				</div>
				<div class="col-md-3" data-aos="fade-up" data-aos-delay="100">
					<div class="stat">
						<h3>10+</h3>
						<p class="text-muted">Cities covered</p>
					</div>
				</div>
				<div class="col-md-3" data-aos="fade-up" data-aos-delay="150">
					<div class="stat">
						<h3>4.9★</h3>
						<p class="text-muted">Average rating</p>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- MAP + CONTACT + TESTIMONIALS -->
	<section class="py-5 bg-light">
		<div class="container">
			<div class="row g-4 align-items-center">
				<div class="col-md-7 mb-4 mb-md-0" data-aos="fade-right">
					<iframe id="mapFrame"
						src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3806.447654389792!2d78.47466107492741!3d17.385044983504732!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bcb978caa3b4ab3%3A0x6fdbdc2f6c20f82c!2sHyderabad%2C%20Telangana!5e0!3m2!1sen!2sin!4v1704900000000"
						class="w-100 rounded shadow-sm" style="height: 400px; border: 0;"
						allowfullscreen="" loading="lazy"
						referrerpolicy="no-referrer-when-downgrade"> </iframe>
				</div>

				<div class="col-md-5" data-aos="fade-left">
					<h4>What users say</h4>

					<div id="testiCarousel" class="carousel slide"
						data-bs-ride="carousel">
						<div class="carousel-inner">
							<div class="carousel-item active testi">
								<p>"Found a great apartment in two days — smooth
									experience!"</p>
								<p class="mb-0">
									<strong>— Priya</strong>, Tenant
								</p>
							</div>
							<div class="carousel-item testi">
								<p>"Listing my rental was quick and I got several
									enquiries."</p>
								<p class="mb-0">
									<strong>— Ramesh</strong>, Owner
								</p>
							</div>
							<div class="carousel-item testi">
								<p>"Easy to use and reliable contacts. Recommended."</p>
								<p class="mb-0">
									<strong>— Asha</strong>, Tenant
								</p>
							</div>
						</div>
						<button class="carousel-control-prev" type="button"
							data-bs-target="#testiCarousel" data-bs-slide="prev">
							<span class="carousel-control-prev-icon"></span>
						</button>
						<button class="carousel-control-next" type="button"
							data-bs-target="#testiCarousel" data-bs-slide="next">
							<span class="carousel-control-next-icon"></span>
						</button>
					</div>

					<div class="mt-4">
						<button class="btn btn-success" onclick="openContactModal()">Contact
							Support</button>
						<button class="btn btn-ghost ms-2" data-bs-toggle="modal"
							data-bs-target="#chatModal">Open Chat</button>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- BLOG / TIPS -->
	<section class="py-5">
		<div class="container">
			<h3 data-aos="fade-right">Rental Tips & Guides</h3>
			<div class="row g-4 mt-3">
				<div class="col-md-4" data-aos="fade-up">
					<div class="card h-100">
						<img
							src="https://www.thehousedesigners.com/images/plans/01/URD/bulk/6583/the-destination-front-rendering_m.webp"
							class="card-img-top">
						<div class="card-body">
							<h6>5 Things to Check Before Renting</h6>
							<p class="small text-muted">Avoid common mistakes with this
								quick checklist.</p>
						</div>
					</div>
				</div>
				<div class="col-md-4" data-aos="fade-up" data-aos-delay="50">
					<div class="card h-100">
						<img
							src="https://images.homify.com/image/upload/c_scale,h_500,w_500/v1520224068/p/photo/image/2462141/DSC00003.jpg"
							class="card-img-top">
						<div class="card-body">
							<h6>How to List Your Property Professionally</h6>
							<p class="small text-muted">Tips that help you get better
								enquiries.</p>
						</div>
					</div>
				</div>
				<div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
					<div class="card h-100">
						<img
							src="https://cf.bstatic.com/xdata/images/hotel/max1024x768/594531993.jpg?k=cd349bfc0f8b766e48e5c624b38a7222fc83980d4649b3452ca94aec4531ed38&o="
							class="card-img-top">
						<div class="card-body">
							<h6>Smart Budgeting for Renters</h6>
							<p class="small text-muted">Plan and pick the right home for
								your wallet.</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>



	<!-- FOOTER -->
	<footer>
		<div class="container">
			<div class="row gy-4">
				<div class="col-md-4">
					<h5>RentEase</h5>
					<p class="small">Find rentals across major Indian cities.
						Direct owner contact, verified listings and secure process.</p>
				</div>
				<div class="col-md-3">
					<h6>Quick Links</h6>
					<ul class="list-unstyled small">
						<li><a href="owner.jsp"
							class="text-decoration-none text-light">List property</a></li>
						<li><a href="tenantlogin.jsp"
							class="text-decoration-none text-light">Search rentals</a></li>
						<li><a href="#how" class="text-decoration-none text-light">How
								it works</a></li>
					</ul>
				</div>
				<div class="col-md-3">
					<h6>Contact</h6>
					<p class="small mb-1">
						<i class="fa-regular fa-envelope"></i> support@rentease.com
					</p>
					<p class="small">
						<i class="fa-solid fa-phone"></i> +91 98765 43210
					</p>
				</div>
				<div class="col-md-2 text-end">
					<h6>Follow</h6>
					<div class="d-flex flex-column align-items-end">
						<a href="#" class="text-light mb-1"><i
							class="fa-brands fa-facebook"></i> Facebook</a> <a href="#"
							class="text-light mb-1"><i class="fa-brands fa-instagram"></i>
							Instagram</a> <a href="#" class="text-light"><i
							class="fa-brands fa-linkedin"></i> LinkedIn</a>
					</div>
				</div>
			</div>

			<div class="text-center mt-4 small text-muted">© 2025 RentEase.
				All rights reserved.</div>
		</div>
	</footer>

	<div class="modal fade" id="contactModal" tabindex="-1">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<form action="ContactUs" method="post">
					<div class="modal-header bg-success text-white">
						<h5 class="modal-title">Contact Support</h5>
						<button type="button" class="btn-close btn-close-white"
							data-bs-dismiss="modal"></button>
					</div>
					<div class="modal-body" style="background-color: #f8f9fa;">
						<div class="mb-2">
							<label class="form-label">Full Name</label> <input name="name"
								class="form-control form-control-sm"
								placeholder="Enter your full name" required>
						</div>
						<div class="mb-2">
							<label class="form-label">Email</label> <input name="email"
								type="email" class="form-control form-control-sm"
								placeholder="Enter your email" required>
						</div>
						<div class="mb-2">
							<label class="form-label">Message</label>
							<textarea name="message" class="form-control form-control-sm"
								rows="4" placeholder="Write your message..." required></textarea>
						</div>
					</div>
					<div class="modal-footer" style="background-color: #f8f9fa;">
						<button class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
						<button class="btn btn-success" type="submit">Send</button>
					</div>
				</form>
			</div>
		</div>
	</div>


	<!-- CHATBOT MODAL (simple simulated chat) -->
	<div class="modal fade" id="chatModal" tabindex="-1">
		<div class="modal-dialog modal-dialog-bottom modal-sm">
			<div class="modal-content">
				<div class="modal-header">
					<h6 class="modal-title">Chat with RentEase</h6>
					<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
				</div>
				<div class="modal-body">
					<div id="chatBox"
						style="height: 200px; overflow: auto; background: #f4f6f7; padding: 8px; border-radius: 6px;">
						<div class="small text-muted">Hi! I'm RentEase assistant.
							How can I help?</div>
					</div>
					<div class="input-group mt-2">
						<input id="chatInput" class="form-control"
							placeholder="Type a message...">
						<button class="btn btn-success" onclick="sendChat()">Send</button>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- SCRIPTS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
	<script src="https://unpkg.com/aos@2.3.4/dist/aos.js"></script>
	<script>
  // AOS init
  AOS.init({ once:true, duration:700 });

 

  // Contact modal helper
  function openContactModal(){ var m = new bootstrap.Modal(document.getElementById('contactModal')); m.show(); }

  // Chatbot (very simple simulated responses)
  function sendChat(){
    const input = document.getElementById('chatInput');
    if(!input.value.trim()) return;
    const chat = document.getElementById('chatBox');
    const user = document.createElement('div');
    user.innerHTML = '<div class="text-end"><small><strong>You:</strong> ' + escapeHtml(input.value) + '</small></div>';
    chat.appendChild(user);
    input.value = '';
    setTimeout(()=> {
      const bot = document.createElement('div');
      bot.innerHTML = '<div class="small text-muted"><strong>RentEase:</strong> Thanks — we will get back to you soon or contact support@rentease.com</div>';
      chat.appendChild(bot);
      chat.scrollTop = chat.scrollHeight;
    }, 700);
  }

</script>
 <script>
    window.addEventListener("load", () => {
      const loader = document.getElementById("loader");
      const content = document.getElementById("content");

      // Add a slight delay before fading out (e.g., 1.2 seconds)
      setTimeout(() => {
        loader.classList.add("fade-out");

        // After the fade-out transition completes, hide loader and show content
        setTimeout(() => {
          document.body.classList.add("loaded");
          content.style.display = "block";
        }, 1000); // Matches the CSS transition duration
      }, 1200); // Delay before fade starts
    });
  </script>
</body>
</html>
