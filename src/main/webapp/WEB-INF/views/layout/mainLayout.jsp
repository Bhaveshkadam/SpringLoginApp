<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title><c:out value="${pageTitle}" default="Spring MVC App"/></title>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css' />">
</head>
<body>

    <%@ include file="header.jsp" %>

    <!-- Page-specific content goes here -->
    <div class="container">
        <jsp:include page="${body}" />
    </div>

    <%@ include file="footer.jsp" %>

</body>
</html>
