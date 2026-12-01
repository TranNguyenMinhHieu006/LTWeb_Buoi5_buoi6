<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/download.css" type="text/css"/>
</head>
<body>

<h1>List of albums</h1>

<c:if test="${not empty cookie.firstNameCookie.value}">
    <p>Welcome back, <c:out value="${cookie.firstNameCookie.value}"/></p>
</c:if>
<p>User Email: <c:out value="${cookie.userEmail.value}"/></p>

<p>
<a href="download?action=checkUser&amp;productCode=8601">
    86 (the band) - True Life Songs and Pictures
</a><br>

<a href="download?action=checkUser&amp;productCode=pf01">
    Paddlefoot - The First CD
</a><br>

<a href="download?action=checkUser&amp;productCode=pf02">
    Paddlefoot - The Second CD
</a><br>

<a href="download?action=checkUser&amp;productCode=jr01">
    Joe Rut - Genuine Wood Grained Finish
</a>
</p>

<p><a href="${pageContext.request.contextPath}/email/">Open Email List exercise (Chapter 8)</a></p>
<p><a href="${pageContext.request.contextPath}/loadProducts">Open dynamic CD list (Chapter 9)</a></p>

</body>
</html>