<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="dto.Game"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add New Game | GameVault</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: url('https://wallpaperaccess.com/full/49379.jpg') center/cover no-repeat fixed;
        color: #fff;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        overflow: hidden;
    }

    .container {
        background: rgba(0, 0, 0, 0.7);
        height: 650px;
        padding: 0px 45px 50px;
        border-radius: 16px;
        box-shadow: 0 0 25px rgba(0, 255, 255, 0.5);
        width: 800px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(0,255,255,0.3);
        position: absolute;
        left: 340px;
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
        text-align: center;
        color: #00BFFF;
        margin-bottom: 15px;
        text-shadow: 0 0 15px cyan;
        position: relative;
        z-index: 1;
        font-size: 30px;
    }

    .tagline {
        text-align: center;
        font-size: 16px;
        color: #0ff;
        text-shadow: 0 0 10px cyan;
        margin-bottom: 25px;
        letter-spacing: 1px;
        position: relative;
        z-index: 1;
    }

    form {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        align-items: center;
        position: relative;
        z-index: 1;
    }

    .form-group {
        display: flex;
        flex-direction: column;
        width: 48%;
        margin-bottom: 18px;
    }

    label {
        font-size: 0.9em;
        margin-bottom: 5px;
        color: #aad;
        font-weight: bold;
    }

    input, select {
        padding: 10px;
        border: 1px solid rgba(0,255,255,0.3);
        border-radius: 6px;
        outline: none;
        background: rgba(255, 255, 255, 0.1);
        color: white;
        font-size: 15px;
        transition: 0.3s;
    }

    input:focus, select:focus {
        border-color: #00BFFF;
        box-shadow: 0 0 8px #00BFFF;
    }

    #preview {
        display: none;
        margin-top: 10px;
        max-height: 150px;
        border-radius: 10px;
        border: 1px solid rgba(0,255,255,0.3);
        box-shadow: 0 0 15px rgba(0,255,255,0.3);
        transition: 0.3s;
    }

    button {
        background: linear-gradient(90deg, #00BFFF, #008CBA);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 14px 25px;
        cursor: pointer;
        transition: 0.3s ease;
        font-size: 1.1em;
        width: 100%;
        margin-top: 20px;
        box-shadow: 0 0 15px rgba(0,191,255,0.6);
    }

    button:hover {
        background: linear-gradient(90deg, #008CBA, #00FFFF);
        transform: scale(1.05);
        box-shadow: 0 0 25px cyan;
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
        text-shadow: 0 0 8px cyan;
    }

    footer {
        text-align: center;
        color: #bbb;
        margin-top: 20px;
        font-size: 14px;
        text-shadow: 0 0 5px #00BFFF;
        position: relative;
        z-index: 1;
    }
</style>
</head>
<body>

    <div class="container">
        <h1>Add New Game</h1>
        <p class="tagline">Welcome to GameVault — Add New Adventures!</p>

        <form action="submit" method="post">
            <div class="form-group">
                <label>Game Name</label>
                <input type="text" name="name" placeholder="Enter game name" required>
            </div>

            <div class="form-group">
                <label>Genre</label>
                <input type="text" name="genre" placeholder="e.g. Action, Adventure" required>
            </div>

            <div class="form-group">
                <label>Availability</label>
                <input type="text" name="availability" placeholder="Online / Offline" required>
            </div>

            <div class="form-group">
                <label>Game Size (GB)</label>
                <input type="number" name="size" placeholder="e.g. 5" required>
            </div>

            <div class="form-group">
                <label>Type</label>
                <select name="type" required>
                    <option value="Free">Free</option>
                    <option value="Paid">Paid</option>
                </select>
            </div>

            <div class="form-group">
                <label>Rating (out of 10)</label>
                <input type="number" step="0.1" name="rating" placeholder="e.g. 9.2" required>
            </div>

            <div class="form-group">
                <label>Downloads (in millions)</label>
                <input type="number" name="downloads" placeholder="e.g. 120" required>
            </div>

            <div class="form-group" style="width:100%;">
                <label>Image Link</label>
                <input type="text" name="image_link" id="imageLink" placeholder="Paste image URL" required>
                <img id="preview" alt="Game Preview">
            </div>

            <button type="submit">Add Game</button>
        </form>

        <div class="quick-links">
            <a href="view" class="link">🎮 View Games</a> |
            <a href="home.jsp" class="link">🏠 Home</a>
        </div>

        <footer>🎮 A Treat for Gaming Fans by Sushant 🎮</footer>
    </div>
</body>
</html>
