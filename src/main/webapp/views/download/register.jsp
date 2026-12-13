<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Download registration</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>Download registration</h1>
    <p>To register for our downloads, enter your name and email address below. Then, click on the Register button.</p>

    <form action="download" method="post" class="form-box">
        <input type="hidden" name="action" value="registerUser">

        <label>Email:</label>
        <input type="email" name="email" value="<c:out value='${sessionScope.downloadUser.email}'/>" required><br>

        <label>First Name:</label>
        <input type="text" name="firstName" value="<c:out value='${sessionScope.downloadUser.firstName}'/>" required><br>

        <label>Last Name:</label>
        <input type="text" name="lastName" value="<c:out value='${sessionScope.downloadUser.lastName}'/>" required><br>

        <div class="submit-row">
            <input type="submit" value="Register">
        </div>
    </form>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
