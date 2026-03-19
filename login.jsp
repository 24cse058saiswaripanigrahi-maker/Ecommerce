<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login – ShopCart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-container">
    <h2>🛒 ShopCart Login</h2>

    <c:if test="${param.registered eq 'true'}">
        <p class="success">Registration successful! Please login.</p>
    </c:if>
    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/login">
        <label>Username</label>
        <input type="text" name="username" required autofocus>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit" class="btn-primary">Login</button>
    </form>

    <p>Don't have an account? <a href="${pageContext.request.contextPath}/register">Register</a></p>
</div>
</body>
</html>
