<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Your cart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>Your cart</h1>

    <table>
        <tr>
            <th>Quantity</th>
            <th>Description</th>
            <th>Price</th>
            <th>Amount</th>
            <th></th>
        </tr>
        <c:forEach var="item" items="${sessionScope.cart.items}">
        <tr>
            <td>
                <form action="cart" method="post">
                    <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                    <input type="number" min="0" name="quantity" aria-label="Quantity" value="<c:out value='${item.quantity}'/>" class="qty-input">
                    <input type="submit" value="Update">
                </form>
            </td>
            <td><c:out value="${item.product.description}"/></td>
            <td><c:out value="${item.product.priceCurrencyFormat}"/></td>
            <td><c:out value="${item.totalCurrencyFormat}"/></td>
            <td>
                <form action="cart" method="post">
                    <input type="hidden" name="productCode" value="<c:out value='${item.product.code}'/>">
                    <input type="hidden" name="quantity" value="0">
                    <input type="submit" value="Remove Item">
                </form>
            </td>
        </tr>
        </c:forEach>
    </table>

    <p><b>To change the quantity</b>, enter the new quantity and click on the Update button.</p>

    <form action="cart" method="post" class="btn-form">
        <input type="hidden" name="action" value="shop">
        <input type="submit" value="Continue Shopping">
    </form>
    <form action="cart" method="post" class="btn-form">
        <input type="hidden" name="action" value="checkout">
        <input type="submit" value="Checkout">
    </form>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
