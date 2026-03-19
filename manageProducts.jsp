<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin – Manage Products</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<nav class="navbar admin-nav">
    <span class="brand">⚙️ Admin Panel</span>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/products">Products</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</nav>

<div class="container">
    <h2>Manage Products</h2>

    <%-- Add Product Form --%>
    <div class="card">
        <h3>Add New Product</h3>
        <form method="post" action="${pageContext.request.contextPath}/admin/products" class="inline-form">
            <input type="hidden" name="action" value="add">
            <input type="text"   name="name"        placeholder="Product Name"   required>
            <input type="text"   name="description" placeholder="Description"    required>
            <input type="number" name="price"       placeholder="Price (₹)"      step="0.01" min="0" required>
            <input type="number" name="stock"       placeholder="Stock Quantity"  min="0"    required>
            <input type="url"    name="imageUrl"    placeholder="Image URL">
            <button type="submit" class="btn-primary">Add Product</button>
        </form>
    </div>

    <%-- Product Table --%>
    <table class="data-table">
        <thead>
            <tr>
                <th>ID</th><th>Name</th><th>Price</th><th>Stock</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="p" items="${products}">
                <tr>
                    <td>${p.id}</td>
                    <td>${p.name}</td>
                    <td>₹<fmt:formatNumber value="${p.price}" pattern="#,##0.00"/></td>
                    <td>${p.stock}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}"
                           class="btn-secondary btn-sm">Edit</a>
                        <a href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}"
                           class="btn-danger btn-sm"
                           onclick="return confirm('Delete this product?')">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
