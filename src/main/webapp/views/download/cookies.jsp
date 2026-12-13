<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cookies</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>Cookies</h1>
    <p>Here's a table with all of this browser's persistent cookies:</p>

    <table>
        <tr>
            <th>Name</th>
            <th>Value</th>
        </tr>
        <c:forEach var="c" items="${cookie}">
        <tr>
            <td><c:out value="${c.value.name}"/></td>
            <td><c:out value="${c.value.value}"/></td>
        </tr>
        </c:forEach>
    </table>

    <p><a href="loadProducts">View list of albums</a></p>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
