<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

    
    if(username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()){
%>
        <script>
            alert("All fields are required");
            window.history.back();
        </script>
<%
        return;
    }

  
    if(password.length() < 6){
%>
        <script>
            alert("Password must be at least 6 characters long");
            window.history.back();
        </script>
<%
        return;
    }

  
    Class.forName("org.postgresql.Driver");

    
    con = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/netflix",
        "postgres",
        "24bcsi52"
    );

    
    String query = "SELECT * FROM users WHERE username=? AND password=?";
    ps = con.prepareStatement(query);
    ps.setString(1, username);
    ps.setString(2, password);

    rs = ps.executeQuery();

    if(rs.next()){
       
        session.setAttribute("username", rs.getString("username"));
        session.setAttribute("name", rs.getString("name"));
%>
        <script>
            alert("Login Successful");
            window.location.href = "home.jsp";   
        </script>
<%
    } else {
%>
        <script>
            alert("Invalid Username or Password");
            window.history.back();
        </script>
<%
    }

} catch(Exception e){
%>
    <script>
        alert("Error: <%= e.getMessage() %>");
        window.history.back();
    </script>
<%
} finally {
    try { if(rs != null) rs.close(); } catch(Exception e){}
    try { if(ps != null) ps.close(); } catch(Exception e){}
    try { if(con != null) con.close(); } catch(Exception e){}
}
%>