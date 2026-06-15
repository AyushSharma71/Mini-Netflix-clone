<%
String username = (String) session.getAttribute("username");

if(username == null){
    response.sendRedirect("signin.html");
    return;
}
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Netflix</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css">
    <link rel="stylesheet" href="home.css">
</head>
<body>
   
    <header>
        <div class="navbar">
            
            <h4>Home</h4>
            <input type="text" placeholder="search" id="search">
            <button id="btn"> <i class="fa-solid fa-magnifying-glass"></i></button>
            <a href="account.jsp" id="account">Account</a>
            
        </div>
    </header><br>

    <div class="main-page">
    <h1 id="trending-movies">Trending Movies</h1><br><br>
<br><br>
    <main>
        <div id="movies">
        </div>
    </main>
<br><br><br><br>
    <div class="popup">
        <div id="popup-content">
            <span id="close">&times;</span>
            <div class="popup-left">
                <img id="popup-img" src="" alt="Movie Poster">
            </div>
            <div class="popup-right">
                <span class="title"></span>
                <span id="desc"></span>
            </div>
        </div>
    </div>
<br><br><br><br>
    <footer style="text-align: center;">
        <h3>Love to hear you</h3> <br> <p>  copyright reserved</p>
    </footer>
    </div>
</body>
<script src="home.js"></script>
</html>