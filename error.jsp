<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head><title>Error</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-container">
    <h2>⚠️ Something went wrong</h2>
    <p>Error code: <%= response.getStatus() %></p>
    <a href="${pageContext.request.contextPath}/products" class="btn-primary">Go Home</a>
</div>
</body>
</html>
