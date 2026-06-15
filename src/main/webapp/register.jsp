<%@ page import="java.sql.*" %>

<%
String username = request.getParameter("username");
String name = request.getParameter("name");
String password = request.getParameter("password");
String confirm = request.getParameter("confirmpassword");




%>

<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("org.postgresql.Driver");

    con = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5432/netflix",
        "postgres",
        "24bcsi52"
    );

    
    String check = "SELECT * FROM users WHERE username=?";
    ps = con.prepareStatement(check);
    ps.setString(1, username);
    rs = ps.executeQuery();

    if(rs.next()){
%>
<script>
alert("Username already exists");
window.history.back();
</script>
<%
return;
    }

    
    String query = "INSERT INTO users(username, name, password,confirmpassword) VALUES (?,?, ?, ?)";
    ps = con.prepareStatement(query);

    ps.setString(1, username);
    ps.setString(2, name);
    ps.setString(3, password);
	ps.setString(4, confirm);
    ps.executeUpdate();
%>
<script>
alert("Registration Successful");
window.location.href="signin.html";
</script>
<%

}catch(Exception e){
%>
<script>
alert("Error: <%= e.getMessage() %>");
</script>
<%
}
%>