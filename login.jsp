<!DOCTYPE html>
<html>
<head>
    <title>DriveX - Login</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #0b0b0b, #1a1400);
            color: white;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            position: relative;
        }

        /* Floating Login Box */
        .login-box {
            width: 400px;
            padding: 40px;
            background: #181818;
            border: 1px solid #333;
            border-radius: 15px;
            box-shadow: 0 0 30px rgba(255, 190, 0, 0.25);
            position: relative;
            z-index: 2;
            animation: floating 3s ease-in-out infinite;
        }

        @keyframes floating {
            0% {
                transform: translateY(0px);
            }
            50% {
                transform: translateY(-12px);
            }
            100% {
                transform: translateY(0px);
            }
        }

        /* Floating Background Circles */
        .circle {
            position: absolute;
            border-radius: 50%;
            background: rgba(255, 185, 0, 0.12);
            z-index: 1;
            animation: moveCircle 5s ease-in-out infinite alternate;
        }

        .circle1 {
            width: 180px;
            height: 180px;
            top: 8%;
            left: 10%;
        }

        .circle2 {
            width: 250px;
            height: 250px;
            bottom: 5%;
            right: 8%;
            animation-delay: 1s;
        }

        @keyframes moveCircle {
            from {
                transform: translateY(0px);
            }
            to {
                transform: translateY(35px);
            }
        }

        h1 {
            text-align: center;
            margin-bottom: 10px;
        }

        h1 span {
            color: #ffb900;
        }

        p {
            text-align: center;
            color: #999;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #ccc;
        }

        input {
            width: 100%;
            padding: 14px;
            margin-bottom: 20px;
            background: #252525;
            border: 1px solid #444;
            border-radius: 8px;
            color: white;
            font-size: 15px;
            outline: none;
        }

        input:focus {
            border-color: #ffb900;
            box-shadow: 0 0 8px rgba(255, 185, 0, 0.3);
        }

        button {
            width: 100%;
            padding: 14px;
            background: #ffb900;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #ffc933;
            transform: scale(1.02);
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #aaa;
            text-decoration: none;
            transition: 0.3s;
        }

        .back:hover {
            color: #ffb900;
        }
    </style>
</head>

<body>

    <div class="circle circle1"></div>
    <div class="circle circle2"></div>

    <div class="login-box">

        <h1>Drive<span>X</span></h1>

        <p>Vehicle Rental Management System</p>

        <form action="index.jsp" method="get">

            <label>Username</label>
            <input type="text"
                   name="username"
                   placeholder="Enter username"
                   required>

            <label>Password</label>
            <input type="password"
                   name="password"
                   placeholder="Enter password"
                   required>

            <button type="submit">LOGIN</button>

        </form>

        <a class="back" href="index.jsp">
            Back to Home
        </a>

    </div>

</body>
</html>