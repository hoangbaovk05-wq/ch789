<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thanks for joining</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main.css" type="text/css">
</head>
<body>
    <header class="topbar"><a href="${pageContext.request.contextPath}/loadProducts">Nhat Music Store</a></header>
    <main class="container">
    <h1>How to develop JavaServer Pages</h1>
    <h2 class="email-heading">Thanks for joining our email list</h2>

    <p>Here is the information that you entered:</p>
    <label>Email:</label>
    <span><c:out value="${sessionScope.user.email}"/></span><br>
    <label>First Name:</label>
    <span><c:out value="${sessionScope.user.firstName}"/></span><br>
    <label>Last Name:</label>
    <span><c:out value="${sessionScope.user.lastName}"/></span><br>

    <p>This email address was added to our list on <c:out value="${requestScope.currentDate}"/>.</p>

    <h2>On our list:</h2>
    <table>
        <tr>
            <th></th>
            <th>Email address</th>
            <th>First name</th>
            <th>Last name</th>
        </tr>
        <tr>
            <td>First on our list</td>
            <td><c:out value="${sessionScope.users[0].email}"/></td>
            <td><c:out value="${sessionScope.users[0].firstName}"/></td>
            <td><c:out value="${sessionScope.users[0].lastName}"/></td>
        </tr>
        <tr>
            <td>Second on our list</td>
            <td><c:out value="${sessionScope.users[1].email}"/></td>
            <td><c:out value="${sessionScope.users[1].firstName}"/></td>
            <td><c:out value="${sessionScope.users[1].lastName}"/></td>
        </tr>
    </table>

    <p>For customer service, contact <c:out value="${initParam.custServEmail}"/>.</p>
    <p>To enter another email address, click on the Back button in your browser or the Return button shown below.</p>

    <form action="emailList" method="get">
        <input type="hidden" name="action" value="join">
        <input type="submit" value="Return">
    </form>

    <p>&copy; Copyright <c:out value="${requestScope.currentYear}"/> Mike Murach &amp; Associates</p>
    <p><a href="loadProducts">&laquo; Back to Downloads</a></p>
    </main>
    <footer class="site-footer">BT ch07-08-09 &middot; Cookies, Sessions, EL &amp; JSTL</footer>
</body>
</html>
