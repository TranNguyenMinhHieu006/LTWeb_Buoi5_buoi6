<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/download.css" type="text/css"/>
</head>
<body>

<h1>Downloads</h1>

<h2><c:out value="${sessionScope.product.description}"/></h2>
    
<table>
<tr>
    <th>Song title</th>
    <th>Audio Format</th>
</tr>
<tr>
    <td>You Are a Star</td>
    <td><a href="/musicStore/sound/<c:out value='${sessionScope.product.ID}'/>/star.mp3">MP3</a></td>
</tr>
<tr>
    <td>Don't Make No Difference</td>
    <td><a href="/musicStore/sound/<c:out value='${sessionScope.product.ID}'/>/no_difference.mp3">MP3</a></td>
</tr>
</table>

<form class="navigation-action" action="${pageContext.request.contextPath}/download" method="get">
    <input type="hidden" name="action" value="viewAlbums">
    <button type="submit">View list of albums</button>
</form>

<form class="navigation-action" action="${pageContext.request.contextPath}/download" method="get">
    <input type="hidden" name="action" value="viewCookies">
    <button type="submit">View all cookies</button>
</form>

</body>
</html>