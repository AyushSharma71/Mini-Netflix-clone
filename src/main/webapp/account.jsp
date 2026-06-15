<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
String username = (String) session.getAttribute("username");
String name = (String) session.getAttribute("name");


if(username == null){
    response.sendRedirect("signin.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Account</title>

    <style>
        body {
            background-color: #141414;
            color: white;
            font-family: Arial;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            padding: 20px;
            background: black;
        }

        .navbar a {
            color: red;
            text-decoration: none;
            font-weight: bold;
        }

        .container {
            text-align: center;
            margin-top: 40px;
        }

        .card {
            background: #222;
            padding: 20px;
            width: 300px;
            margin: auto;
            border-radius: 10px;
        }

        .history {
            margin-top: 50px;
            padding: 20px;
        }

        .movies {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
        }

        .movie-card {
            background: #222;
            padding: 10px;
            border-radius: 10px;
            text-align: center;
            width: 150px;
        }

        .movie-card img {
            width: 100%;
            border-radius: 10px;
        }
    </style>
</head>

<body>


<div class="navbar">
    <h2>My Account</h2>
    <div>
        <a href="home.jsp">Home</a> |
        <a href="logout.jsp">Logout</a>
    </div>
</div>


<div class="container">
    <h1>Welcome, <%= name %></h1>

    <div class="card">
        <p><strong>Username:</strong> <%= username %></p>
        <p><strong>Name:</strong> <%= name %></p>
    </div>
</div>


<div class="history">
    <h2 style="text-align:center;">Your Watch History</h2>

    <div class="movies">
<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("org.postgresql.Driver");

    con = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/netflix",
        "postgres",
        "24bcsi52"
    );

    String query = "SELECT * FROM history WHERE username=? ORDER BY watched_at DESC";
    ps = con.prepareStatement(query);
    ps.setString(1, username);

    rs = ps.executeQuery();

    while(rs.next()){
%>
        <div class="movie-card">
            <img src="<%= rs.getString("movie_image") %>" alt="movie">
            <p><%= rs.getString("movie_title") %></p>
        </div>
<%
    }

} catch(Exception e){
%>
        <p style="color:red;">Error: <%= e.getMessage() %></p>
<%
} finally {
    try { if(rs != null) rs.close(); } catch(Exception e){}
    try { if(ps != null) ps.close(); } catch(Exception e){}
    try { if(con != null) con.close(); } catch(Exception e){}
}
%>
    </div>
</div>

</body>
</html>