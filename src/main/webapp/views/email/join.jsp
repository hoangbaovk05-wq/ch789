<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Join our email list</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>How to develop JavaServer Pages</h1>
    <h2 class="email-heading">Join our email list</h2>
    <p>To join our email list, enter your name and email address below.</p>

    <form action="emailList" method="post" class="form-box">
        <input type="hidden" name="action" value="add">

        <label>Email:</label>
        <input type="email" name="email" value="<c:out value='${sessionScope.user.email}'/>" required><br>

        <label>First Name:</label>
        <input type="text" name="firstName" value="<c:out value='${sessionScope.user.firstName}'/>" required><br>

        <label>Last Name:</label>
        <input type="text" name="lastName" value="<c:out value='${sessionScope.user.lastName}'/>" required><br>

        <div class="submit-row">
            <input type="submit" value="Join Now">
        </div>
    </form>

    <p>&copy; Copyright <c:out value="${requestScope.currentYear}"/> Mike Murach &amp; Associates</p>
    <p><a href="loadProducts">&laquo; Back to Downloads</a></p>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
