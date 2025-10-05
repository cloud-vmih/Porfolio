<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="styles/header.css">
</head>
<body>
<div class="header">
    <!-- Logo -->
    <div class="logo">
        <a href="<%= request.getContextPath() %>/homePage">
            <img alt="LOGO" src="<%= request.getContextPath() %>/images/logo.png">
        </a>
    </div>
    <!-- Nút menu cho mobile -->
    <div class="menu-toggle" onclick="toggleMenu()">☰</div>
    <!-- Menu -->
    <ul class="nav" id="navMenu">
        <li>
            <a href="<%= request.getContextPath() %>/homePage">HOME</a>
        </li>
        <li>
            <a href="<%= request.getContextPath() %>/homeWork">HOMEWORK</a>
        </li>
    </ul>
</div>
</div>
<script>
    function toggleMenu(){
        document.getElementById("navMenu").classList.toggle("active");
    }
</script>
</body>
</html>
