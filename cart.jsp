<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cart – ShopCart</title>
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
    <h2>Your Cart</h2>

    <c:choose>
        <c:when test="${empty cart}">
            <p>Your cart is empty. <a href="${pageContext.request.contextPath}/products">Shop Now</a></p>
        </c:when>
        <c:otherwise>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Qty</th>
                        <th>Subtotal</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${cart}">
                        <tr>
                            <td>${item.product.name}</td>
                            <td>₹<fmt:formatNumber value="${item.product.price}" pattern="#,##0.00"/></td>
                            <td>${item.quantity}</td>
                            <td>₹<fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/></td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/cart">
                                    <input type="hidden" name="action"    value="remove">
                                    <input type="hidden" name="productId" value="${item.product.id}">
                                    <button type="submit" class="btn-danger">Remove</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="3"><strong>Total</strong></td>
                        <td colspan="2"><strong>₹<fmt:formatNumber value="${total}" pattern="#,##0.00"/></strong></td>
                    </tr>
                </tfoot>
            </table>

            <div class="cart-actions">
                <form method="post" action="${pageContext.request.contextPath}/cart" style="display:inline">
                    <input type="hidden" name="action" value="clear">
                    <button type="submit" class="btn-secondary">Clear Cart</button>
                </form>

                <form method="post" action="${pageContext.request.contextPath}/order" style="display:inline">
                    <button type="submit" class="btn-success">Place Order</button>
                </form>
            </div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>
