<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Email List</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/email.css" type="text/css"/>
</head>
<body>
    <h1>Thanks for joining our email list</h1>
    <p>Here is the information that you entered:</p>

    <label>Email:</label>
    <span><c:out value="${sessionScope.user.email}"/></span><br>
    <label>First Name:</label>
    <span><c:out value="${sessionScope.user.firstName}"/></span><br>
    <label>Last Name:</label>
    <span><c:out value="${sessionScope.user.lastName}"/></span><br>

    <p>Current date: <c:out value="${requestScope.currentDate}"/></p>

    <h2>First two users in the email list</h2>
    <ol>
        <li><c:out value="${sessionScope.users[0].firstName}"/> <c:out value="${sessionScope.users[0].lastName}"/>
            (<c:out value="${sessionScope.users[0].email}"/>)</li>
        <li><c:out value="${sessionScope.users[1].firstName}"/> <c:out value="${sessionScope.users[1].lastName}"/>
            (<c:out value="${sessionScope.users[1].email}"/>)</li>
    </ol>

    <p>Customer service email: <c:out value="${initParam.custServEmail}"/></p>

    <p>To enter another email address, click Return.</p>
    <form action="${pageContext.request.contextPath}/emailList" method="get">
        <input type="hidden" name="action" value="join">
        <input type="submit" value="Return">
    </form>

    <p><a href="${pageContext.request.contextPath}/">Return to album downloads</a></p>
</body>
</html>
