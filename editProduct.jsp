<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Product – Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<nav class="navbar admin-nav">
    <span class="brand">⚙️ Admin Panel</span>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/products">Back to Products</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</nav>

<div class="container">
    <div class="card" style="max-width:500px;margin:auto">
        <h2>Edit Product</h2>

        <form method="post" action="${pageContext.request.contextPath}/admin/products">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id"     value="${product.id}">

            <label>Name</label>
            <input type="text" name="name" value="${product.name}" required>

            <label>Description</label>
            <input type="text" name="description" value="${product.description}" required>

            <label>Price (₹)</label>
            <input type="number" name="price" value="${product.price}" step="0.01" min="0" required>

            <label>Stock</label>
            <input type="number" name="stock" value="${product.stock}" min="0" required>

            <label>Image URL</label>
            <input type="url" name="imageUrl" value="${product.imageUrl}">

            <button type="submit" class="btn-primary">Update Product</button>
            <a href="${pageContext.request.contextPath}/admin/products" class="btn-secondary">Cancel</a>
        </form>
    </div>
</div>

</body>
</html>
