<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CD list</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/main.css">
</head>
<body>
    <div class="page">
        <h2>CD list</h2>
        <table>
            <tr>
                <th>Description</th>
                <th class="index-price-column">Price</th>
                <th class="index-action-column"></th>
            </tr>
            <c:forEach var="product" items="${sessionScope.products}">
                <tr>
                    <td><c:out value="${product.description}"/></td>
                    <td class="index-price">$<fmt:formatNumber value="${product.price}" pattern="0.00"/></td>
                    <td>
                        <form action="${pageContext.request.contextPath}/cart" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="productCode" value="<c:out value='${product.ID}'/>">
                            <input type="submit" value="Add To Cart">
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
        <p><a href="${pageContext.request.contextPath}/">Back to album downloads</a></p>
    </div>
</body>
</html>
