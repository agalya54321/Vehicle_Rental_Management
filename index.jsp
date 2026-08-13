<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>DriveX | Vehicle Rental Management</title>

<style>

/* ================= GLOBAL ================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    font-family: Arial, Helvetica, sans-serif;
    background: #080a0d;
    color: white;
    overflow-x: hidden;
}

a {
    text-decoration: none;
}

/* ================= NAVBAR ================= */

.navbar {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 72px;

    display: flex;
    align-items: center;
    justify-content: space-between;

    padding: 0 7%;

    background: rgba(8, 10, 13, 0.94);
    backdrop-filter: blur(15px);

    border-bottom: 1px solid rgba(255,255,255,0.08);

    z-index: 9999;
}

.logo {
    font-size: 29px;
    font-weight: 800;
    color: #ffffff;
    letter-spacing: 1px;
}

.logo span {
    color: #d4af37;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 28px;
}

.nav-links a {
    color: #dddddd;
    font-size: 14px;
    font-weight: 600;
    transition: 0.3s;
}

.nav-links a:hover {
    color: #d4af37;
}

.login-btn {
    padding: 10px 20px;
    border: 1px solid #d4af37;
    border-radius: 5px;
    color: #d4af37 !important;
}

.login-btn:hover {
    background: #d4af37;
    color: #111111 !important;
}

/* ================= COMMON ================= */

.section {
    min-height: 100vh;
    padding: 120px 8% 70px;

    display: flex;
    flex-direction: column;
    justify-content: center;

    position: relative;
}

.section-title {
    text-align: center;
    margin-bottom: 50px;
}

.section-title span {
    color: #d4af37;
    letter-spacing: 4px;
    font-size: 12px;
    font-weight: bold;
}

.section-title h2 {
    font-size: clamp(35px, 5vw, 55px);
    margin-top: 12px;
}

.section-title p {
    color: #777777;
    margin-top: 15px;
}

/* ================= HOME ================= */

#home {
    background:
        radial-gradient(circle at 80% 25%, rgba(212,175,55,0.16), transparent 30%),
        radial-gradient(circle at 20% 75%, rgba(255,255,255,0.05), transparent 25%),
        #080a0d;

    text-align: center;
    align-items: center;
}

#home::before {
    content: "";
    position: absolute;

    width: 500px;
    height: 500px;

    border-radius: 50%;
    border: 1px solid rgba(212,175,55,0.18);

    animation: rotateCircle 18s linear infinite;
}

@keyframes rotateCircle {
    from {
        transform: rotate(0deg);
    }

    to {
        transform: rotate(360deg);
    }
}

.hero-content {
    position: relative;
    z-index: 2;
}

.hero-small {
    color: #d4af37;
    font-size: 14px;
    letter-spacing: 6px;
    margin-bottom: 25px;
    font-weight: bold;
}

.hero-title {
    font-size: clamp(50px, 8vw, 100px);
    line-height: 0.95;
    font-weight: 900;
    letter-spacing: -4px;
    margin-bottom: 30px;
}

.hero-title span {
    color: #d4af37;
    text-shadow: 0 0 25px rgba(212,175,55,0.35);
}

.hero-text {
    color: #aaaaaa;
    font-size: 18px;
    max-width: 680px;
    line-height: 1.7;
    margin: auto;
    margin-bottom: 35px;
}

.hero-buttons {
    display: flex;
    gap: 15px;
    justify-content: center;
    flex-wrap: wrap;
}

.btn-primary {
    padding: 16px 30px;
    background: #d4af37;
    color: #111111;
    border-radius: 5px;
    font-weight: bold;
    transition: 0.3s;
}

.btn-primary:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 30px rgba(212,175,55,0.3);
}

.btn-outline {
    padding: 15px 30px;
    border: 1px solid #555555;
    color: white;
    border-radius: 5px;
    font-weight: bold;
    transition: 0.3s;
}

.btn-outline:hover {
    border-color: #d4af37;
    color: #d4af37;
}

.stats {
    display: flex;
    justify-content: center;
    gap: 70px;
    margin-top: 65px;
    flex-wrap: wrap;
}

.stat h3 {
    font-size: 30px;
    color: #d4af37;
}

.stat p {
    color: #777777;
    font-size: 13px;
    margin-top: 6px;
}

/* ================= VEHICLES ================= */

#vehicles {
    background: #f5f5f5;
    color: #111111;
}

.vehicle-container {
    max-width: 1200px;
    width: 100%;
    margin: auto;

    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
}

.vehicle-card {
    background: white;
    border-radius: 14px;
    overflow: hidden;
    border: 1px solid #eeeeee;
    transition: 0.4s;
    position: relative;
}

.vehicle-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 20px 45px rgba(0,0,0,0.15);
}

.vehicle-image {
    height: 190px;

    background: linear-gradient(135deg, #181818, #454545);

    display: flex;
    align-items: center;
    justify-content: center;

    color: #d4af37;
    font-size: 50px;
    font-weight: 900;
}

.available {
    position: absolute;
    top: 15px;
    right: 15px;

    background: #e1f7e8;
    color: #16803c;

    padding: 6px 12px;
    border-radius: 20px;

    font-size: 11px;
    font-weight: bold;
}

.vehicle-info {
    padding: 25px;
}

.vehicle-info h3 {
    font-size: 22px;
    margin-bottom: 8px;
}

.vehicle-type {
    color: #888888;
    font-size: 14px;
    margin-bottom: 20px;
}

.vehicle-bottom {
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.price {
    font-size: 20px;
    font-weight: bold;
}

.price small {
    font-size: 12px;
    color: #888888;
    font-weight: normal;
}

.book-btn {
    padding: 10px 17px;
    background: #111111;
    color: white;
    border-radius: 5px;
    font-size: 12px;
    font-weight: bold;
}

.book-btn:hover {
    background: #d4af37;
    color: #111111;
}

/* ================= CUSTOMER ================= */

#customers {
    background: #0b0d10;
}

.form-container {
    width: 650px;
    max-width: 100%;

    margin: auto;
    padding: 40px;

    border-radius: 18px;

    background: rgba(255,255,255,0.05);
    border: 1px solid rgba(212,175,55,0.2);

    box-shadow: 0 20px 60px rgba(0,0,0,0.4);
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}

.input-group {
    margin-bottom: 18px;
}

.input-group label {
    display: block;
    color: #aaaaaa;
    font-size: 13px;
    margin-bottom: 8px;
}

.input-group input {
    width: 100%;
    padding: 15px;

    background: rgba(255,255,255,0.06);

    border: 1px solid #333333;
    border-radius: 6px;

    color: white;
    outline: none;
}

.input-group input:focus {
    border-color: #d4af37;
}

.form-button {
    width: 100%;
    padding: 15px;

    border: none;

    background: #d4af37;
    color: #111111;

    font-weight: bold;
    border-radius: 5px;

    cursor: pointer;
    transition: 0.3s;
}

.form-button:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 25px rgba(212,175,55,0.25);
}

/* ================= BOOKING ================= */

#booking {
    background: #f5f5f5;
    color: #111111;
}

.booking-container {
    width: 700px;
    max-width: 100%;
    margin: auto;
}

.booking-box {
    background: white;
    padding: 40px;
    border-radius: 18px;
    box-shadow: 0 20px 60px rgba(0,0,0,0.1);
}

.booking-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

.booking-group {
    margin-bottom: 18px;
}

.booking-group label {
    display: block;
    font-size: 13px;
    font-weight: bold;
    margin-bottom: 8px;
    color: #555555;
}

.booking-group input,
.booking-group select {
    width: 100%;
    padding: 14px;
    border: 1px solid #dddddd;
    border-radius: 6px;
    outline: none;
}

.booking-group input:focus,
.booking-group select:focus {
    border-color: #d4af37;
}

.total-box {
    background: #111111;
    color: white;

    padding: 18px;
    border-radius: 8px;

    display: flex;
    justify-content: space-between;

    margin: 10px 0 20px;
}

.total-box strong {
    color: #d4af37;
}

/* ================= RETURNS ================= */

#returns {
    background: #080a0d;
}

.table-container {
    max-width: 1100px;
    width: 100%;
    margin: auto;

    overflow-x: auto;

    border-radius: 15px;
    border: 1px solid #292929;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: #111111;
}

th {
    background: #d4af37;
    color: #111111;
    padding: 18px;
    text-align: left;
    font-size: 13px;
}

td {
    padding: 18px;
    border-bottom: 1px solid #292929;
    color: #cccccc;
    font-size: 14px;
}

.status {
    color: #45d483;
    font-weight: bold;
}

.return-btn {
    border: none;
    padding: 9px 15px;
    background: #dc2626;
    color: white;
    border-radius: 5px;
    cursor: pointer;
}

.return-btn:hover {
    background: #ef4444;
}

.footer {
    text-align: center;
    margin-top: 60px;
    color: #666666;
    font-size: 13px;
}

/* ================= RESPONSIVE ================= */

@media(max-width: 900px) {

    .vehicle-container {
        grid-template-columns: 1fr;
    }

    .nav-links {
        gap: 12px;
    }

    .nav-links a {
        font-size: 11px;
    }

    .stats {
        gap: 30px;
    }
}

@media(max-width: 600px) {

    .navbar {
        padding: 0 20px;
    }

    .nav-links a:not(.login-btn) {
        display: none;
    }

    .hero-title {
        letter-spacing: -2px;
    }

    .form-row,
    .booking-row {
        grid-template-columns: 1fr;
    }

    .form-container,
    .booking-box {
        padding: 25px;
    }
}

</style>
</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">
        Drive<span>X</span>
    </div>

    <div class="nav-links">

        <a href="#home">Home</a>
        <a href="#vehicles">Vehicles</a>
        <a href="#customers">Customers</a>
        <a href="#booking">Booking</a>
        <a href="#returns">Returns</a>

        <!-- LOGIN PAGE -->
        <a href="login.jsp" class="login-btn">LOGIN</a>

    </div>

</nav>


<!-- ================= HOME ================= -->

<section id="home" class="section">

    <div class="hero-content">

        <div class="hero-small">
            VEHICLE RENTAL MANAGEMENT SYSTEM
        </div>

        <h1 class="hero-title">
            DRIVE YOUR
            <br>
            <span>JOURNEY</span>
        </h1>

        <p class="hero-text">
            A smart and modern vehicle rental management
            platform designed to make vehicle booking,
            customer management and rental tracking simple.
        </p>

        <div class="hero-buttons">

            <a href="#vehicles" class="btn-primary">
                EXPLORE VEHICLES
            </a>

            <a href="#booking" class="btn-outline">
                RENT NOW
            </a>

        </div>

        <div class="stats">

            <div class="stat">
                <h3>50+</h3>
                <p>Vehicles</p>
            </div>

            <div class="stat">
                <h3>500+</h3>
                <p>Customers</p>
            </div>

            <div class="stat">
                <h3>1000+</h3>
                <p>Bookings</p>
            </div>

            <div class="stat">
                <h3>24/7</h3>
                <p>Support</p>
            </div>

        </div>

    </div>

</section>


<!-- ================= VEHICLES ================= -->

<section id="vehicles" class="section">

    <div class="section-title">

        <span>OUR FLEET</span>

        <h2>Choose Your Vehicle</h2>

        <p>
            Select from our collection of comfortable
            and reliable vehicles.
        </p>

    </div>


    <div class="vehicle-container">

        <div class="vehicle-card">

            <div class="vehicle-image">

                CAR

                <div class="available">
                    AVAILABLE
                </div>

            </div>

            <div class="vehicle-info">

                <h3>Toyota Innova</h3>

                <div class="vehicle-type">
                    Premium Car
                </div>

                <div class="vehicle-bottom">

                    <div class="price">
                        ₹2500
                        <small>/ day</small>
                    </div>

                    <a href="#booking" class="book-btn">
                        BOOK NOW
                    </a>

                </div>

            </div>

        </div>


        <div class="vehicle-card">

            <div class="vehicle-image">

                SUV

                <div class="available">
                    AVAILABLE
                </div>

            </div>

            <div class="vehicle-info">

                <h3>Hyundai Creta</h3>

                <div class="vehicle-type">
                    Luxury SUV
                </div>

                <div class="vehicle-bottom">

                    <div class="price">
                        ₹2200
                        <small>/ day</small>
                    </div>

                    <a href="#booking" class="book-btn">
                        BOOK NOW
                    </a>

                </div>

            </div>

        </div>


        <div class="vehicle-card">

            <div class="vehicle-image">

                BIKE

                <div class="available">
                    AVAILABLE
                </div>

            </div>

            <div class="vehicle-info">

                <h3>Royal Enfield</h3>

                <div class="vehicle-type">
                    Classic Bike
                </div>

                <div class="vehicle-bottom">

                    <div class="price">
                        ₹800
                        <small>/ day</small>
                    </div>

                    <a href="#booking" class="book-btn">
                        BOOK NOW
                    </a>

                </div>

            </div>

        </div>

    </div>

</section>


<!-- ================= CUSTOMER REGISTRATION ================= -->

<section id="customers" class="section">

    <div class="section-title">

        <span>CUSTOMER MANAGEMENT</span>

        <h2>Register Customer</h2>

        <p>
            Create a customer profile before making
            a rental booking.
        </p>

    </div>


    <div class="form-container">

        <form action="CustomerServlet" method="post">

            <div class="form-row">

                <div class="input-group">

                    <label for="customer_name">
                        Customer Name
                    </label>

                    <input
                        type="text"
                        id="customer_name"
                        name="customer_name"
                        placeholder="Enter full name"
                        required>

                </div>


                <div class="input-group">

                    <label for="phone">
                        Phone Number
                    </label>

                    <input
                        type="text"
                        id="phone"
                        name="phone"
                        placeholder="Enter phone number"
                        required>

                </div>

            </div>


            <div class="form-row">

                <div class="input-group">

                    <label for="email">
                        Email Address
                    </label>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        placeholder="Enter email"
                        required>

                </div>


                <div class="input-group">

                    <label for="address">
                        Address
                    </label>

                    <input
                        type="text"
                        id="address"
                        name="address"
                        placeholder="Enter address"
                        required>

                </div>

            </div>


            <button
                type="submit"
                class="form-button">

                REGISTER CUSTOMER

            </button>

        </form>

    </div>

</section>


<!-- ================= BOOKING ================= -->

<section id="booking" class="section">

    <div class="section-title">

        <span>RENTAL MANAGEMENT</span>

        <h2>Book Your Vehicle</h2>

        <p>
            Complete your rental booking in a few
            simple steps.
        </p>

    </div>


    <div class="booking-container">

        <div class="booking-box">

            <div class="booking-row">

                <div class="booking-group">

                    <label for="vehicle">
                        Select Vehicle
                    </label>

                    <select id="vehicle">

                        <option value="Toyota Innova">
                            Toyota Innova
                        </option>

                        <option value="Hyundai Creta">
                            Hyundai Creta
                        </option>

                        <option value="Royal Enfield">
                            Royal Enfield
                        </option>

                    </select>

                </div>


                <div class="booking-group">

                    <label for="customer">
                        Customer Name
                    </label>

                    <input
                        type="text"
                        id="customer"
                        placeholder="Enter customer name">

                </div>

            </div>


            <div class="booking-row">

                <div class="booking-group">

                    <label for="rentalDate">
                        Rental Date
                    </label>

                    <input
                        type="date"
                        id="rentalDate">

                </div>


                <div class="booking-group">

                    <label for="days">
                        Number of Days
                    </label>

                    <input
                        type="number"
                        id="days"
                        min="1"
                        placeholder="Number of days">

                </div>

            </div>


            <div class="total-box">

                <span>
                    Estimated Total
                </span>

                <strong id="total">
                    ₹0
                </strong>

            </div>


            <button
                type="button"
                class="form-button"
                onclick="confirmBooking()">

                CONFIRM BOOKING

            </button>

        </div>

    </div>

</section>


<!-- ================= RETURNS ================= -->

<section id="returns" class="section">

    <div class="section-title">

        <span>RENTAL TRACKING</span>

        <h2>Vehicle Return</h2>

        <p>
            Track active rentals and manage vehicle returns.
        </p>

    </div>


    <div class="table-container">

        <table>

            <tr>

                <th>Rental ID</th>
                <th>Vehicle</th>
                <th>Customer</th>
                <th>Amount</th>
                <th>Status</th>
                <th>Action</th>

            </tr>


            <tr>

                <td>#1001</td>
                <td>Toyota Innova</td>
                <td>Arun Kumar</td>
                <td>₹7500</td>

                <td class="status">
                    ACTIVE
                </td>

                <td>

                    <button
                        class="return-btn"
                        onclick="returnVehicle(this)">

                        RETURN

                    </button>

                </td>

            </tr>


            <tr>

                <td>#1002</td>
                <td>Hyundai Creta</td>
                <td>Priya</td>
                <td>₹4400</td>

                <td class="status">
                    ACTIVE
                </td>

                <td>

                    <button
                        class="return-btn"
                        onclick="returnVehicle(this)">

                        RETURN

                    </button>

                </td>

            </tr>

        </table>

    </div>


    <div class="footer">

        DriveX Vehicle Rental Management System

        <br>

        © 2026 All Rights Reserved

    </div>

</section>


<!-- ================= JAVASCRIPT ================= -->

<script>

const vehicleSelect = document.getElementById("vehicle");
const daysInput = document.getElementById("days");
const total = document.getElementById("total");

function calculateTotal() {

    let price = 0;

    if (vehicleSelect.value === "Toyota Innova") {

        price = 2500;

    } else if (vehicleSelect.value === "Hyundai Creta") {

        price = 2200;

    } else if (vehicleSelect.value === "Royal Enfield") {

        price = 800;

    }

    let days = parseInt(daysInput.value) || 0;

    let amount = price * days;

    total.textContent = "₹" + amount;
}

vehicleSelect.addEventListener("change", calculateTotal);

daysInput.addEventListener("input", calculateTotal);


function confirmBooking() {

    const customer =
        document.getElementById("customer").value.trim();

    const days =
        document.getElementById("days").value;

    const rentalDate =
        document.getElementById("rentalDate").value;

    if (customer === "" || days === "" || rentalDate === "") {

        alert("Please fill all booking details.");

        return;
    }

    alert("Booking confirmed successfully!");

}


function returnVehicle(button) {

    const row = button.closest("tr");

    const status = row.querySelector(".status");

    status.textContent = "RETURNED";

    status.style.color = "#d4af37";

    button.textContent = "COMPLETED";

    button.disabled = true;

}

</script>

</body>
</html>