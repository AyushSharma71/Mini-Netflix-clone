<%@ page import="java.sql.*" %>

<%
request.setCharacterEncoding("UTF-8"); 
String username = (String) session.getAttribute("username");

if(username == null){	
    return;
}

String title = request.getParameter("title");
String image = request.getParameter("image");

Connection con = null;
PreparedStatement ps = null;

try {
    Class.forName("org.postgresql.Driver");

    con = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/netflix",
        "postgres",
        "24bcsi52"
    );

    String query = "INSERT INTO history(username, movie_title, movie_image) VALUES (?, ?, ?)";
    ps = con.prepareStatement(query);

    ps.setString(1, username);
    ps.setString(2, title);
    ps.setString(3, image);

    ps.executeUpdate();

} catch(Exception e){
    
} finally {
    try { if(ps != null) ps.close(); } catch(Exception e){}
    try { if(con != null) con.close(); } catch(Exception e){}
}
%>
