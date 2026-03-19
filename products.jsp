<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Products – ShopCart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%-- Navbar --%>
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
    <h2>All Products</h2>

    <c:if test="${empty products}">
        <p>No products available right now.</p>
    </c:if>

    <div class="product-grid">
        <c:forEach var="p" items="${products}">
            <div class="product-card">
                <img src="${p.imageUrl}" alt="${p.name}" onerror="this.src='https://via.placeholder.com/300x200?text=No+Image'">
                <div class="product-info">
                    <h3>${p.name}</h3>
                    <p class="desc">${p.description}</p>
                    <p class="price">₹<fmt:formatNumber value="${p.price}" pattern="#,##0.00"/></p>
                    <p class="stock ${p.stock == 0 ? 'out-of-stock' : ''}">
                        ${p.stock > 0 ? 'In Stock ('.concat(p.stock).concat(')') : 'Out of Stock'}
                    </p>

                    <c:if test="${p.stock > 0}">
                        <form method="post" action="${pageContext.request.contextPath}/cart">
                            <input type="hidden" name="action"    value="add">
                            <input type="hidden" name="productId" value="${p.id}">
                            <input type="number" name="quantity" value="1" min="1" max="${p.stock}" class="qty-input">
                            <button type="submit" class="btn-primary">Add to Cart</button>
                        </form>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
