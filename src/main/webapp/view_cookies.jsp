<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/download.css" type="text/css"/>
</head>
<body>

<h1>Cookies</h1>

<p>Here's a table with all of the cookies that this 
browser is sending to the current server.</p>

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

<form class="navigation-action" action="${pageContext.request.contextPath}/download" method="get">
  <input type="hidden" name="action" value="viewAlbums">
  <button type="submit">View list of albums</button>
</form>

<form class="navigation-action" action="${pageContext.request.contextPath}/download" method="get">
  <input type="hidden" name="action" value="deleteCookies">
  <button type="submit">Delete all persistent cookies</button>
</form>

</body>
</html>