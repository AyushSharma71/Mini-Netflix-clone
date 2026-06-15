<%
session.invalidate();
%>
<script>
alert("Logout successful");
</script>
<%
response.sendRedirect("index.html");
%>