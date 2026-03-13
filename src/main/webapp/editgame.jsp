<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Game | GameVault</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@600&family=Poppins:wght@400;500;600&display=swap');

    body {
        font-family: 'Poppins', sans-serif;
        background: url('https://wallpaperaccess.com/full/672922.jpg');
        background-size: 300% 300%;
        animation: bgShift 10s ease infinite;
        color: #fff;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        overflow: hidden;
    }

    @keyframes bgShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .container {
        background: rgba(25, 25, 40, 0.8);
        padding: 40px 50px;
        border-radius: 18px;
        box-shadow: 0 0 25px rgba(255, 0, 255, 0.4);
        width: 700px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 0, 255, 0.3);
        position: relative;
        overflow: hidden;
        z-index: 1;
    }

    .container::before {
        content: "";
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle at center, rgba(255,0,255,0.15), transparent 70%);
        animation: spin 18s linear infinite;
        z-index: 0;
    }

    @keyframes spin {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    h1 {
        text-align: center;
        color: #FF00FF;
        margin-bottom: 10px;
        text-shadow: 0 0 15px #FF00FF;
        font-family: 'Orbitron', sans-serif;
        letter-spacing: 1px;
    }

    .tagline {
        text-align: center;
        color: #9dfcff;
        text-shadow: 0 0 10px cyan;
        font-size: 15px;
        margin-bottom: 25px;
        letter-spacing: 1px;
    }

    form {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        z-index: 1;
        position: relative;
    }

    .form-group {
        width: 48%;
        display: flex;
        flex-direction: column;
        margin-bottom: 18px;
    }

    label {
        font-size: 0.9em;
        margin-bottom: 6px;
        color: #ccc;
        font-weight: bold;
    }

    input, select {
        padding: 10px;
        border: 1px solid rgba(255,0,255,0.3);
        border-radius: 6px;
        outline: none;
        background: rgba(255,255,255,0.08);
        color: white;
        font-size: 15px;
        transition: 0.3s;
    }

    input:focus, select:focus {
        border-color: #FF00FF;
        box-shadow: 0 0 8px #FF00FF;
    }

    #preview {
        width: 100%;
        height: 200px;
        object-fit: contain;
        border-radius: 10px;
        border: 1px solid rgba(255,0,255,0.3);
        margin-top: 10px;
        display: none;
        box-shadow: 0 0 15px rgba(255,0,255,0.4);
    }

    button {
        background: linear-gradient(90deg, #FF00FF, #00FFFF);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 14px 25px;
        cursor: pointer;
        transition: 0.3s ease;
        font-size: 1.1em;
        width: 100%;
        margin-top: 20px;
        box-shadow: 0 0 20px rgba(255,0,255,0.5);
    }

    button:hover {
        background: linear-gradient(90deg, #00FFFF, #FF00FF);
        transform: scale(1.05);
        box-shadow: 0 0 30px #ff66ff;
    }

    .quick-links {
        text-align: center;
        margin-top: 15px;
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
        text-shadow: 0 0 8px #FF00FF;
    }

    footer {
        text-align: center;
        color: #bbb;
        margin-top: 20px;
        font-size: 14px;
        text-shadow: 0 0 5px #FF00FF;
        position: relative;
        z-index: 1;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>Edit Game</h1>
        <p class="tagline">⚡ Upgrade Your Game to the Next Level ⚡</p>

        <form action="update" method="post">
            <input type="hidden" name="id" value="${game.id}">

            <div class="form-group">
                <label>Game Name</label>
                <input type="text" name="name" value="${game.name}" required>
            </div>

            <div class="form-group">
                <label>Genre</label>
                <input type="text" name="genre" value="${game.genre}" required>
            </div>

            <div class="form-group">
                <label>Availability</label>
                <input type="text" name="availability" value="${game.availability}" required>
            </div>

            <div class="form-group">
                <label>Game Size (GB)</label>
                <input type="number" name="size" value="${game.size}" required>
            </div>

            <div class="form-group">
                <label>Type</label>
                <select name="type" required>
                    <option value="Free" ${game.type == 'Free' ? 'selected' : ''}>Free</option>
                    <option value="Paid" ${game.type == 'Paid' ? 'selected' : ''}>Paid</option>
                </select>
            </div>

            <div class="form-group">
                <label>Rating (out of 10)</label>
                <input type="number" name="rating" value="${game.rating}" step="0.1" required>
            </div>

            <div class="form-group">
                <label>Downloads (in millions)</label>
                <input type="number" name="downloads" value="${game.downloads}" required>
            </div>

            <div class="form-group" style="width:100%;">
                <label>Image Link</label>
                <input type="text" name="image_link" id="imageLink" value="${game.image_link}" required>
                <img id="preview" alt="Game Preview">
            </div>

            <button type="submit">Update Game</button>
        </form>

        <div class="quick-links">
            <a href="view" class="link">🎮 View Games</a> |
            <a href="home.jsp" class="link">🏠 Home</a>
        </div>

        <footer>✨ GameVault UI by Sushant ✨</footer>
    </div>
</body>
</html>
