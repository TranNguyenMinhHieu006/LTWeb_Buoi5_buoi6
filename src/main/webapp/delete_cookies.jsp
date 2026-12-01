<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/download.css" type="text/css"/>
</head>
<body>

<h1>Cookies</h1>

<p>The saved email cookies and current session have been removed. Return to the album list and select an album to register again. A new temporary JSESSIONID may appear as you continue browsing.</p>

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