<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Email List</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/email.css" type="text/css"/>
</head>
<body>
    <h1>Join our email list</h1>
    <p>To join our email list, enter your name and email address below.</p>
    <p><c:out value="${requestScope.registrationError}"/></p>

    <form action="${pageContext.request.contextPath}/emailList" method="post">
        <input type="hidden" name="action" value="add">
        <label class="pad_top">Email:</label>
        <input type="email" name="email"
               value="<c:out value='${empty requestScope.user ? sessionScope.user.email : requestScope.user.email}'/>" required><br>
        <label class="pad_top">First Name:</label>
        <input type="text" name="firstName"
               value="<c:out value='${empty requestScope.user ? sessionScope.user.firstName : requestScope.user.firstName}'/>" required><br>
        <label class="pad_top">Last Name:</label>
        <input type="text" name="lastName"
               value="<c:out value='${empty requestScope.user ? sessionScope.user.lastName : requestScope.user.lastName}'/>" required><br>
        <label>&nbsp;</label>
        <input type="submit" value="Join Now" class="margin_left">
    </form>

    <p><a href="${pageContext.request.contextPath}/">Return to album downloads</a></p>
</body>
</html>
