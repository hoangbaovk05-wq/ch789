<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Shopping</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>Shopping</h1>
    <h2>List of albums</h2>

    <c:if test="${cookie.firstNameCookie.value != null}">
        <p>Welcome back, <c:out value="${cookie.firstNameCookie.value}"/></p>
    </c:if>

    <table>
        <tr>
            <th>Album</th>
            <th>Price</th>
            <th>Download</th>
            <th>Cart</th>
        </tr>
        <c:forEach var="product" items="${sessionScope.products}">
        <tr>
            <td><c:out value="${product.description}"/></td>
            <td><c:out value="${product.priceCurrencyFormat}"/></td>
            <td>
                <a href="download?action=checkUser&amp;productCode=<c:out value='${product.code}'/>">Download</a>
            </td>
            <td>
                <form action="cart" method="post">
                    <input type="hidden" name="action" value="cart">
                    <input type="hidden" name="productCode" value="<c:out value='${product.code}'/>">
                    <input type="submit" value="Add To Cart">
                </form>
            </td>
        </tr>
        </c:forEach>
    </table>

    <p><a href="cart?action=view">View Cart</a></p>
    <p>
        <a href="download?action=viewCookies">View all cookies</a> |
        <a href="download?action=deleteCookies">Delete cookies</a>
    </p>
    <p><a href="emailList">Email Register</a></p>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
