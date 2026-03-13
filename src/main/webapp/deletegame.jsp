<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Delete Game</title>
<style>
    body {
        font-family: "Segoe UI", sans-serif;
        background: linear-gradient(135deg, #141E30, #243B55);
        color: #fff;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .container {
        background: rgba(255, 255, 255, 0.1);
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 0 20px rgba(0,0,0,0.3);
        width: 400px;
        text-align: center;
        backdrop-filter: blur(10px);
    }

    h1 {
        color: #FF4C4C;
        margin-bottom: 20px;
    }

    p {
        font-size: 1.1em;
        margin-bottom: 25px;
    }

    .btn {
        padding: 10px 25px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        margin: 10px;
        font-size: 1em;
        transition: 0.3s ease;
    }

    .delete {
        background-color: #FF4C4C;
        color: white;
    }

    .delete:hover {
        background-color: #E63939;
    }

    .cancel {
        background-color: #00BFFF;
        color: white;
    }

    .cancel:hover {
        background-color: #008CBA;
    }

</style>
</head>
<body>
    <div class="container">
        <h1>Confirm Deletion</h1>
        <p>Are you sure you want to delete <b>${game.name}</b> from GameVault?</p>

        <form action="delete" method="post" style="display:inline;">
            <input type="hidden" name="id" value="${game.id}">
            <button type="submit" class="btn delete">Yes, Delete</button>
        </form>

        <a href="view" style="text-decoration:none;">
            <button type="button" class="btn cancel">Cancel</button>
        </a>
    </div>
</body>
</html>
