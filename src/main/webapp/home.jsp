<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>GameVault | Home</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: url('https://img.uhdpaper.com/wallpaper/black-myth-wukong-forest-mountain-scenery-427@2@a') center/cover no-repeat fixed;
        color: rgb(235, 227, 227);
        margin: 0;
        padding: 0;
    }

    header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 50px;
        background: rgba(255, 255, 255, 0);
        backdrop-filter: blur(8px);
    }

    header h1 {
        font-size: 28px;
        color: #0f5268;
        text-shadow: 0 0 15px cyan;
    }

    nav a {
        color: rgb(80, 45, 45);
        text-decoration: none;
        margin: 0 15px;
        font-weight: 1000;
    }

    nav a:hover {
        color: #00BFFF;
        text-shadow: 0 0 10px #00BFFF;
    }

    .hero {
        text-align: center;
/*         background: url('https://tse1.mm.bing.net/th/id/OIP.fdGFuCKtTDgNikX4-lonlgAAAA?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3') center/cover no-repeat; */
        height: 400px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        position: relative;
    }

    .hero::after {
        content: "";
        position: absolute;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0,0,0,0.6);
    }

    .hero h2 {
        position: relative;
        z-index: 1;
        font-size: 42px;
        text-shadow: 0 0 15px cyan;
    }

    .hero p {
        position: relative;
        z-index: 1;
        font-size: 20px;
        color: #ccc;
        margin-top: 10px;
    }

    .hero button {
        position: relative;
        z-index: 1;
        margin-top: 25px;
        background: #00BFFF;
        border: none;
        border-radius: 8px;
        color: white;
        padding: 12px 25px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .hero button:hover {
        background: #009ACD;
        transform: scale(1.05);
    }

    .featured {
        text-align: center;
        padding: 40px 20px;
    }

    .featured h3 {
        color: #00BFFF;
        text-shadow: 0 0 10px #00BFFF;
        margin-bottom: 30px;
    }

    .game-grid {
        display: flex;
        justify-content: center;
        flex-wrap: wrap;
        gap: 25px;
    }

    .game-card {
        width: 250px;
        background: rgba(68, 67, 67, 0.836);
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 0 15px rgba(0,0,0,0.4);
        transition: 0.3s;
    }

    .game-card:hover {
        transform: scale(1.05);
        box-shadow: 0 0 25px cyan;
    }

    .game-card img {
        width: 100%;
        height: 150px;
        object-fit: cover;
    }

    .game-card p {
        margin: 10px 0;
        font-weight: bold;
    }

    footer {
        text-align: center;
        padding: 15px;
        margin-top: 30px;
        background: rgba(46, 43, 43, 0.904);
        font-size: 20px;
        color: #bcb4b4;
    }
</style>
</head>
<body>

<header>
    <h1>🎮 GameVault</h1>
    <nav>
        <a href="home.jsp">Home</a>
        <a href="add">Add Game</a>
        <a href="view">View Games</a>
    </nav>
</header>

<section class="hero">
    <h2>Welcome to GameVault</h2>
    <p>Where Legends are Born 🎮</p>
    <a href="view"><button>Explore Games</button></a>
</section>

<section class="featured">
    <h3>🔥 Featured Games 🔥</h3>
    <div class="game-grid">
        <div class="game-card">
            <img src="https://tse2.mm.bing.net/th/id/OIP.IuzMPOgbOqudVVmXeExuggHaEK?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3" alt="Valorant">
            <p>Valorant</p>
        </div>
        <div class="game-card">
            <img src="https://tse3.mm.bing.net/th/id/OIP.H_PUapbDpU5WlLstUNeIVAHaEK?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3" alt="PUBG">
            <p>PUBG</p>
        </div>
        <div class="game-card">
            <img src="https://tse1.mm.bing.net/th/id/OIP.FaXNLlLCBMC9jv6ZLjgwWAHaEK?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3" alt="Fall-Guys">
            <p>Fall Guys</p>
        </div>
    </div>
</section>

<footer>
    ⚡ A Treat for Gaming fans by Sushant ⚡
</footer>

        <% if (request.getAttribute("message") != null) { %>
        <script>alert("${message}");</script>
        <% } %>
</body>
</html>
