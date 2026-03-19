<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Orders – ShopCart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<nav class="navbar">
    <span class="brand">🛒 ShopCart</span>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/products">Products</a>
        <a href="${pageContext.request.contextPath}/cart">Cart</a>
        <a href="${pageContext.request.contextPath}/order">My Orders</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</nav>

<div class="container">
    <h2>My Orders</h2>

    <c:if test="${param.placed eq 'true'}">
        <p class="success">✅ Order placed successfully!</p>
    </c:if>

    <c:choose>
        <c:when test="${empty orders}">
            <p>You haven't placed any orders yet. <a href="${pageContext.request.contextPath}/products">Start Shopping</a></p>
        </c:when>
        <c:otherwise>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Order #</th>
                        <th>Date</th>
                        <th>Total</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${orders}">
                        <tr>
                            <td>#${o.id}</td>
                            <td><fmt:formatDate value="${o.createdAt}" pattern="dd-MM-yyyy HH:mm"/></td>
                            <td>₹<fmt:formatNumber value="${o.total}" pattern="#,##0.00"/></td>
                            <td><span class="badge badge-${o.status}">${o.status}</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>
