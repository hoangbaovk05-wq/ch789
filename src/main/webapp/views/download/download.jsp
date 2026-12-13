<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Download page</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>Download page</h1>

    <p>Thanks for registering, <c:out value="${not empty sessionScope.downloadUser.firstName ? sessionScope.downloadUser.firstName : cookie.firstNameCookie.value}"/>.</p>
    <p>Product code: <c:out value="${sessionScope.product.code}"/></p>
    <p>Your download would start here.</p>

    <p><a href="loadProducts">Return to the list of albums</a></p>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
