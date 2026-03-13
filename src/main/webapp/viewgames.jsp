<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dto.Game"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Games | GameVault</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@600&family=Poppins:wght@400;500;600&display=swap');

    body {
        font-family: 'Poppins', sans-serif;
        background: url('https://wallpapercave.com/wp/wp9371780.jpg') center/cover no-repeat fixed;
        color: #fff;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: start;
        min-height: 100vh;
        overflow-x: hidden;
    }

    .container {
        background: rgba(0, 0, 0, 0.7);
        border-radius: 16px;
        box-shadow: 0 0 25px rgba(0, 255, 255, 0.5);
        width: 90%;
        max-width: 1200px;
        margin-top: 20px;
        margin-bottom: 20px;
        padding: 0px 40px 30px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(0,255,255,0.3);
        position: relative;
        overflow: hidden;
        z-index: 1;
    }

    .container::before {
        content: "";
        position: absolute;
        top: -50%; left: -50%;
        width: 200%; height: 200%;
        background: radial-gradient(circle at center, rgba(0,255,255,0.1), transparent 70%);
        animation: rotate 10s linear infinite;
        z-index: 0;
    }
    @keyframes rotate {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    h1 {
        font-family: 'Orbitron', sans-serif;
        text-align: center;
        color: #00BFFF;
        margin-bottom: 10px;
        text-shadow: 0 0 15px cyan;
        position: relative;
        z-index: 1;
        font-size: 32px;
    }

    .tagline {
        text-align: center;
        font-size: 16px;
        color: #0ff;
        text-shadow: 0 0 10px cyan;
        margin-bottom: 30px;
        position: relative;
        z-index: 1;
    }

    .grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 25px;
        justify-items: center;
        position: relative;
        z-index: 1;
    }

    .card {
        background: rgba(255, 255, 255, 0.08);
        border: 1px solid rgba(0,255,255,0.3);
        border-radius: 18px;
        box-shadow: 0 0 20px rgba(0,255,255,0.3);
        padding: 20px;
        width: 280px;
        text-align: center;
        transition: 0.3s;
    }

    .card:hover {
        transform: translateY(-5px) scale(1.03);
        box-shadow: 0 0 30px rgba(0,255,255,0.6);
    }

    img {
        width: 100%;
        height: 200px;
        border-radius: 12px;
        object-fit: contain;
        margin-bottom: 15px;
        border: 1px solid rgba(0,255,255,0.3);
        background-color: rgba(0,0,0,0.3);
    }

    h3 {
        color: #00BFFF;
        margin-bottom: 10px;
        font-size: 1.3rem;
        text-shadow: 0 0 6px #00BFFF;
    }

    p {
        margin: 4px 0;
        font-size: 0.95em;
        color: #ccc;
    }

    .bar-container {
        width: 100%;
        height: 10px;
        background: rgba(255,255,255,0.1);
        border-radius: 6px;
        margin: 5px 0 12px 0;
        overflow: hidden;
    }

    .downloads-bar {
        height: 100%;
        background: linear-gradient(90deg, #00FFFF, #00BFFF);
        border-radius: 6px;
    }

    .rating-bar {
        height: 100%;
        background: linear-gradient(90deg, #FFD700, #FFA500);
        border-radius: 6px;
    }

    .bar-label {
        font-size: 0.8em;
        color: #ccc;
        margin-bottom: 3px;
        text-align: left;
    }

    button {
        background: linear-gradient(90deg, #00BFFF, #008CBA);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 10px 18px;
        cursor: pointer;
        font-size: 0.9em;
        margin: 5px 3px;
        transition: 0.3s;
        box-shadow: 0 0 15px rgba(0,191,255,0.5);
    }

    button:hover {
        background: linear-gradient(90deg, #008CBA, #00FFFF);
        transform: scale(1.05);
        box-shadow: 0 0 25px cyan;
    }

    a {
        text-decoration: none;
    }

    .quick-links {
        text-align: center;
        margin-top: 30px;
        position: relative;
        z-index: 1;
    }

    .link {
        color: #00FFFF;
        text-decoration: none;
        margin: 0 10px;
        transition: 0.3s;
    }

    .link:hover {
        color: #fff;
        text-shadow: 0 0 8px cyan;
    }

    footer {
        text-align: center;
        color: #bbb;
        margin-top: 25px;
        font-size: 14px;
        text-shadow: 0 0 5px #00BFFF;
        position: relative;
        z-index: 1;
    }

    .no-games {
        text-align: center;
        color: #aaa;
        font-size: 1.1rem;
        margin-top: 30px;
        text-shadow: 0 0 10px #00FFFF;
    }
</style>
</head>
<body>

    <div class="container">
        <h1>🎮 GameVault Library</h1>
        <p class="tagline">Explore the Ultimate Collection of Games!</p>

        <div class="grid">
            <%
                List<Game> games = (List<Game>) request.getAttribute("games");
                if (games != null && !games.isEmpty()) {
                    for (Game game : games) {
            %>
                <div class="card">
                    <img src="<%=game.getImage_link()%>" alt="Game Image">
                    <h3><%=game.getName()%></h3>
                    <p><b>Genre:</b> <%=game.getGenre()%></p>
                    <p><b>Availability:</b> <%=game.getAvailability()%></p>
                    <p><b>Size:</b> <%=game.getSize()%> GB</p>
                    <p><b>Type:</b> <%=game.getType()%></p>

                    <div class="bar-label">⭐ Rating: <%=game.getRating()%>/10</div>
                    <div class="bar-container">
                        <div class="rating-bar" style="width:<%= (game.getRating() * 10) %>%"></div>
                    </div>

                    <div class="bar-label">📥 Downloads: <%=game.getDownloads()%>M</div>
                    <div class="bar-container">
                        <div class="downloads-bar" style="width:<%= Math.min(game.getDownloads() * 2, 100) %>%"></div>
                    </div>

                    <a href="edit?id=<%=game.getId()%>"><button>🛠 Edit</button></a>
                    <a href="delete?id=<%=game.getId()%>"><button>🗑 Delete</button></a>
                </div>
            <%
                    }
                } else {
            %>
                <p class="no-games">No games added yet. Add some from the GameVault!</p>
            <%
                }
            %>
        </div>

        <div class="quick-links">
            <a href="add" class="link">➕ Add New Game</a> |
            <a href="home.jsp" class="link">🏠 Home</a>
        </div>

        <footer>🎮 A Treat for Gaming Fans by Sushant 🎮</footer>
    </div>

    <% if (request.getAttribute("message") != null) { %>
    <script>
        alert("${message}");
    </script>
    <% } %>

</body>
</html>
